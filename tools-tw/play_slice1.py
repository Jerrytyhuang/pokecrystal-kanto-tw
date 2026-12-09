#!/usr/bin/env python3
"""Segmented joypad-only slice 1 playthrough with PyBoy save-state checkpoints.

Usage: play_slice1.py <segment> [--rom ROM]
Each segment loads the previous checkpoint (save state, not RAM pokes) and
drives the game only via joypad input.  Set KTW_ROM to choose the ROM (the
test build with wild encounters disabled lives outside the shipped patch).
"""
from __future__ import annotations
import os, re, sys
from pathlib import Path
sys.argv = [sys.argv[0]] + sys.argv[1:]
import verify_slice1 as v  # creates v.pb on KTW_ROM

STATES = Path(os.environ.get("KTW_STATES", "/workspace/ktw-states"))
STATES.mkdir(parents=True, exist_ok=True)
pb = v.pb
BATTLES = []


def battle_menu_visible():
    # BattleMenuHeader box: (6,12)-(19,17)
    return v.tile_at(6, 12) == 0x79 and v.tile_at(19, 17) == 0x7e


def handle_battle(timeout=6000):
    """Leave a wild battle with real input: pick 逃走 (bottom-right)."""
    if not v.in_battle():
        return False
    start = pb.frame_count
    BATTLES.append(start)
    if len(BATTLES) == 1: save("battle_start")
    print(f"  wild battle #{len(BATTLES)} at frame {start} — running", flush=True)
    if len(BATTLES) == 1:
        v.shot("p_battle_first")
    tries = 0
    for i in range(timeout // 10):
        if os.environ.get("KTW_BATTLE_DEBUG") and i % 12 == 0:
            v.shot(f"pbd_{len(BATTLES)}_{i:04d}")
        if not v.in_battle():
            v.tick(60)
            print(f"  left battle after {pb.frame_count - start} frames, {tries} run attempts, loc={v.loc()}", flush=True)
            return True
        if battle_menu_visible():
            v.tick(10)
            if len(BATTLES) == 1 and tries == 0:
                v.shot("p_battle_menu"); check_colour("battle pics", (0, 0, 160, 100), 200); check_battle_pics("battle")
            # drive the 2x2 cursor to 逃走 (row 2, col 2) from wherever it is
            for _ in range(4):
                cy, cx = pb.memory[v.addr("wMenuCursorY")], pb.memory[v.addr("wMenuCursorX")]
                if (cy, cx) == (2, 2):
                    break
                v.tap("down" if cy != 2 else "right", 3, 8)
            v.tap("a", 3, 20)
            tries += 1
            continue
        # never wander into the party/pack screens: B backs out of them
        v.tap("b" if screen_has("取消") else "a", 3, 8)
    v.shot("fail_battle")
    v.fail("could not leave battle")


v.handle_battle = handle_battle


def step_dir(dx, dy, timeout=10):
    """One tile per call: press once, then wait for the step to finish."""
    btn = {(0, -1): "up", (0, 1): "down", (-1, 0): "left", (1, 0): "right"}[(dx, dy)]
    for _ in range(timeout):
        if v.in_battle():
            handle_battle()
        g0, n0, x0, y0, _ = v.loc()
        pb.button(btn, 6)
        for f in range(40):
            v.tick(1)
            if v.in_battle():
                break
            g, n, x, y, _ = v.loc()
            if (g, n) != (g0, n0) and g not in (0, None):
                v.tick(30)
                return "map"
            if (x, y) != (x0, y0):
                v.tick(20)  # let the 16-frame step finish, no input held
                return "ok"
    return "stuck"


v.step_dir = step_dir


HI_RANGES = [(0x01, 0x13), (0x17, 0x1E), (0x20, 0x21), (0x23, 0x23), (0x26, 0x37),
             (0x3A, 0x3E), (0x40, 0x48), (0x4D, 0x4D)]
_KEY2CH = None
ORPHANS = []
ENGLISH_GAPS = {}   # tag -> sample line: untranslated Crystal shared text (known gap, logged)
CLIPPED = []
MIXED = []
COLOUR_FAIL = []
NAME_FAIL = []


def key_to_char():
    global _KEY2CH
    if _KEY2CH is None:
        ranks, r = {}, 0
        for a, b in HI_RANGES:
            for h in range(a, b + 1):
                ranks[h] = r
                r += 1
        _KEY2CH = {}
        for k, ch in v.load_charmap().items():
            if len(k) == 2 and k[0] in ranks:
                lo = k[1]
                lr = lo - 1 if lo < 0x50 else lo - 2
                _KEY2CH[ranks[k[0]] * 254 + lr + 1] = ch
    return _KEY2CH


SMALL = {0x7F: " ", 0xE7: "!", 0xE6: "?", 0xE8: ".", 0xF3: "/", 0xE3: "-", 0xED: "▶",
         0xEF: "♂", 0xF5: "♀", 0xF1: "×", 0xF4: ","}


def alt_mode():
    """wTWAltOK: 0 overworld (main ring only), 1 bank-1 alt ring, 2 bank-0 low ring (mart)."""
    try:
        return pb.memory[v.addr("wTWAltOK")]
    except Exception:
        return 0


def _slot_of(t, attr, mode=1):
    """Glyph slot of a tile (main ring bank 0 $80-$DF, alt ring bank 1 $00-$77,
    or with `mode` 2 the low ring bank 0 $00-$5F)."""
    if attr & 0x08:
        return 24 + t // 4 if t < 0x78 and mode != 2 else None
    if mode == 2 and t < 0x60:
        return 24 + t // 4
    return (t - 0x80) // 4 if 0x80 <= t < 0xE0 else None


def _pixel_char(t, bank=1):
    """Character of an alt-ring 2x2 glyph cell at tile t, identified from its VRAM pixels."""
    import glyph_check as gc
    try:
        cell = gc.cell_bits(t, bank)
        ink = {p for p, c in cell.items() if c}
        if not ink:
            return " "
        return gc._rev().get(gc._norm(ink))
    except Exception:
        return None


def screen_text():
    """Read the screen back as text: DFS glyphs via the slot owner table."""
    k2c = key_to_char()
    g = v.addr("wTWSlotGlyph")
    keys = [(pb.memory[2, g + 2 * i] | pb.memory[2, g + 2 * i + 1] << 8) & 0x7fff for i in range(54)]  # bit 15 = inverted copy
    base = v.addr("wTilemap")
    tm = [pb.memory[base + i] for i in range(360)]
    ab = v.addr("wAttrmap")
    am = [pb.memory[ab + i] for i in range(360)]
    rows = []
    mode = alt_mode()
    for y in range(18):
        out = []
        x = 0
        while x < 20:
            t, at = tm[y * 20 + x], am[y * 20 + x]
            sl = _slot_of(t, at, mode)
            if sl is not None and t % 4 == 0:
                ch = k2c.get(keys[sl])
                if ch is None and sl >= 24:
                    ch = _pixel_char(t, 1 if at & 0x08 else 0)   # alt rings: owner not recorded, read the pixels
                out.append(ch or "□")
                x += 2
                continue
            if sl is not None:
                x += 1
                continue
            if at & 0x08:
                out.append(" ")
            elif 0xF6 <= t <= 0xFF:
                out.append(str(t - 0xF6))
            elif t in SMALL:
                out.append(SMALL[t])
            else:
                out.append(" ")
            x += 1
        rows.append("".join(out).rstrip())
    return rows


def orphans():
    """Glyph-ring tiles on screen that are not part of a 2x2 glyph (e.g. a stray
    1-byte Latin letter, whose old font tile is now a glyph slot)."""
    mode = alt_mode()
    base, ab = v.addr("wTilemap"), v.addr("wAttrmap")
    tm = [pb.memory[base + i] for i in range(360)]
    am = [pb.memory[ab + i] for i in range(360)]
    covered = set()
    for y in range(17):
        for x in range(19):
            t, at = tm[y * 20 + x], am[y * 20 + x]
            if _slot_of(t, at, mode) is not None and t % 4 == 0 \
                    and tm[y * 20 + x + 1] == t + 1 and tm[(y + 1) * 20 + x] == t + 2:
                covered |= {(x, y), (x + 1, y), (x, y + 1), (x + 1, y + 1)}
            elif _slot_of(t, at, mode) is not None and t % 4 == 0 and tm[(y + 1) * 20 + x] == t + 2:
                covered |= {(x, y), (x, y + 1)}  # half-width glyph (punctuation)
    return [(x, y, tm[y * 20 + x]) for y in range(18) for x in range(20)
            if 0x80 <= tm[y * 20 + x] < 0xE0 and not am[y * 20 + x] & 0x08 and (x, y) not in covered]


def label_boxes():
    """Glyph cells whose BG palette differs from an adjacent blank cell on the same
    row (a white box behind a label on the coloured stats pages).  Returns [(x, y)]."""
    mode = alt_mode()
    base, ab = v.addr("wTilemap"), v.addr("wAttrmap")
    tm = [pb.memory[base + i] for i in range(360)]
    am = [pb.memory[ab + i] for i in range(360)]
    out = []
    for y in range(18):
        for x in range(20):
            t, at = tm[y * 20 + x], am[y * 20 + x]
            if _slot_of(t, at, mode) is None or t % 4 != 0:
                continue
            for nx in (x - 1, x + 2):
                if 0 <= nx < 20 and tm[y * 20 + nx] == 0x7F and (am[y * 20 + nx] & 7) != (at & 7):
                    out.append((x, y))
                    break
    return out


def _tile_blank(t, at):
    bank = 1 if at & 0x08 else 0
    a0 = (0x9000 if t < 0x80 else 0x8000) + t * 16   # BG tiles: $8800 addressing
    return not any(pb.memory[bank, a0 + i] for i in range(16))


def clipped():
    """Glyph cells that lost ink: a 12x12 glyph cell (2x2 tiles) whose right or
    lower tile on screen is not its own tile although that tile has pixels,
    i.e. something (a level, a number, a border) was drawn over the glyph.
    Returns [(x, y, 'right'|'below'|'corner')]."""
    mode = alt_mode()
    base, ab = v.addr("wTilemap"), v.addr("wAttrmap")
    tm = [pb.memory[base + i] for i in range(360)]
    am = [pb.memory[ab + i] for i in range(360)]
    out = []
    for y in range(17):
        for x in range(19):
            t, at = tm[y * 20 + x], am[y * 20 + x]
            if _slot_of(t, at, mode) is None or t % 4:
                continue
            for dx, dy, k, name in ((1, 0, 1, "right"), (0, 1, 2, "below"), (1, 1, 3, "corner")):
                i = (y + dy) * 20 + x + dx
                if tm[i] != t + k or (am[i] ^ at) & 0x08:
                    if not _tile_blank(t + k, at):
                        out.append((x, y, name))
    # a full-screen frame (corners at the screen corners) must keep its side bars
    if (tm[0], tm[19], tm[340], tm[359]) == (0x79, 0x7B, 0x7D, 0x7E):
        out += [(x, y, "border") for y in range(1, 17) for x in (0, 19) if tm[y * 20 + x] != 0x7C]
    return out


def mixed_digits():
    """8 px tile digits sitting right next to a 12 px glyph cell on the same row:
    the digit is small and sits lower than the glyph (the clock-intro bug)."""
    mode = alt_mode()
    base, ab = v.addr("wTilemap"), v.addr("wAttrmap")
    tm = [pb.memory[base + i] for i in range(360)]
    am = [pb.memory[ab + i] for i in range(360)]
    out = []
    for y in range(18):
        for x in range(20):
            if 0xF6 <= tm[y * 20 + x] <= 0xFF and not am[y * 20 + x] & 0x08:
                for nx in (x - 1, x + 1):
                    if 0 <= nx < 20 and _slot_of(tm[y * 20 + nx], am[y * 20 + nx], mode) is not None:
                        out.append((x, y))
                        break
    return out


def colourful(x0, y0, x1, y1, thresh=40):
    """Number of clearly coloured (non-grey) pixels in a screen rectangle, for
    checking that a Pokemon pic really has its CGB palette (not black/white)."""
    im = pb.screen.image.convert("RGB").crop((x0, y0, x1, y1))
    return sum(1 for r, g, b in im.getdata() if max(r, g, b) - min(r, g, b) > thresh)


def check_colour(tag, box, minpx=60, thresh=40):
    n = colourful(*box, thresh)
    print(f"  colour check {tag}: {n} coloured px", flush=True)
    if n < minpx:
        COLOUR_FAIL.append((tag, n))


# Player back pic is 6x6 at tile (2,6); enemy front pic 7x7 at (12,0).
# Inset boxes avoid the HUD and the command textbox.
BACK_PIC_BOX = (16, 48, 64, 96)
FRONT_PIC_BOX = (104, 8, 152, 48)


def check_battle_pics(tag):
    check_colour(f"{tag} player back pic", BACK_PIC_BOX, 200)
    check_colour(f"{tag} enemy front pic", FRONT_PIC_BOX, 80, thresh=20)


def screen_has(s):
    return any(s in r for r in screen_text())


def wait_text(s, frames=600, step=10):
    for _ in range(0, frames, step):
        if screen_has(s):
            return True
        v.tick(step)
    return False


def dump_screen(tag=""):
    o = orphans()
    c = clipped()
    print(f"  --- screen {tag}" + (f"  ORPHAN TILES: {o[:8]}" if o else "") + (f"  CLIPPED GLYPHS: {c[:8]}" if c else ""))
    m = mixed_digits()
    if m:
        print(f"  MIXED small digits next to glyphs: {m[:8]}")
        MIXED.append((tag, m[:8]))
    if o:
        ORPHANS.append((tag, o[:8]))
    if c:
        CLIPPED.append((tag, c[:8]))
    for r in screen_text():
        if r.strip():
            print("   |" + r)


_EVENTS = None


def event_index(name):
    global _EVENTS
    if _EVENTS is None:
        _EVENTS, n, aliases = {}, 0, {}
        for line in (v.ROOT / "constants/event_flags.asm").read_text().splitlines():
            t = line.split(";")[0].split()
            if not t:
                continue
            if t[0] == "const_def":
                n = 0
            elif t[0] == "const_skip":
                n += int(t[1], 0) if len(t) > 1 else 1
            elif t[0] == "const_next":
                n = int(t[1])
            elif t[0] == "const":
                _EVENTS[t[1]] = n
                n += 1
            elif t[0] == "DEF" and len(t) >= 4 and t[2] == "EQU":
                aliases[t[1]] = t[3]
        for k, tgt in aliases.items():
            if tgt in _EVENTS:
                _EVENTS[k] = _EVENTS[tgt]
    return _EVENTS[name]


def event_set(name):
    i = event_index(name)
    return bool(pb.memory[1, 0xDA72 + i // 8] >> (i % 8) & 1)


def bag_pocket(num_addr, max_n=40, pairs=True):
    n = pb.memory[1, num_addr]
    out = []
    for k in range(min(n, max_n)):
        if pairs:
            out.append((pb.memory[1, num_addr + 1 + 2 * k], pb.memory[1, num_addr + 2 + 2 * k]))
        else:
            out.append(pb.memory[1, num_addr + 1 + k])
    return out
_orig_fail = v.fail


def fail(msg):
    try:
        save("fail_last")
    except Exception:
        pass
    _orig_fail(msg)


v.fail = fail


def save(name):
    with (STATES / f"{name}.state").open("wb") as f:
        pb.save_state(f)
    print(f"[checkpoint] {name} loc={v.loc()}", flush=True)


def load(name):
    with (STATES / f"{name}.state").open("rb") as f:
        pb.load_state(f)
    v.tick(2)
    if os.environ.get("KTW_FORCE_HOUR"):
        # Shift the game clock (wStartHour offset) so the segment runs at
        # the given hour: morning/night take different code paths.
        want = int(os.environ["KTW_FORCE_HOUR"])
        cur = pb.memory[0xFF94]
        pb.memory[1, 0xD4B7] = (pb.memory[1, 0xD4B7] + want - cur) % 24
        v.tick(4)
        print(f"  [clock] hour {cur} -> {pb.memory[0xFF94]}", flush=True)
    print(f"[load] {name} loc={v.loc()}", flush=True)


def seg_boot():
    for i in range(80):
        pb.button("start", 4); v.tick(8)
        pb.button("a", 4); v.tick(12)
        if v.tile_at(0, 12) == 0x79:  # textbox: new game / clock / Oak
            note_dialogue("boot")
    for i in range(400):
        if v.name_menu_visible():
            break
        note_dialogue("boot")
        pb.button("a", 4); v.tick(22)
    if ORPHANS:
        # untranslated 1-byte Latin text: its font tiles are now glyph slots
        v.fail(f"stray Latin tiles in the intro / clock dialogue: {ORPHANS}")
    if not v.name_menu_visible():
        v.fail("no player name menu")
    for _ in range(90):
        v.tick(2)
    v.shot("p_name_menu")
    save("s0_name_menu")


def probe_naming():
    load("s0_name_menu")
    v.tap("a", 4, 20)
    for i in range(200):
        v.tick(4)
        if i % 20 == 0:
            r = pb.register_file
            print(i, "PC=%04x" % r.PC, "LCDC=%02x" % pb.memory[0xFF40], "IE=%02x" % pb.memory[0xFFFF],
                  "grid", v.naming_screen_visible(), flush=True)
    v.shot("p_naming_probe")



def _symtab():
    import re
    syms = []
    for l in open(v.SYM):
        m = re.match(r'([0-9a-f]+):([0-9a-f]+) (\S+)', l)
        if m:
            syms.append((int(m.group(1), 16), int(m.group(2), 16), m.group(3)))
    return syms


def symname(addr, bank=None):
    best = None
    for b, a, n in SYMS:
        if a <= addr and ((addr < 0x4000 and b == 0) or (addr >= 0x4000 and (bank is None or b == bank))):
            if best is None or a > best[1]:
                best = (b, a, n)
    return f"{best[2]}+{addr-best[1]:x}" if best else hex(addr)


SYMS = []


def probe_naming2():
    global SYMS
    SYMS = _symtab()
    load("s0_name_menu")
    v.tap("a", 4, 20)
    v.tick(200)
    r = pb.register_file
    sp = r.SP
    rb = pb.memory[0xFF97] if False else None
    print("PC", symname(r.PC), "SP=%04x" % sp, "wOptions=%02x" % pb.memory[v.addr('wOptions')],
          "tbflags=%02x" % pb.memory[v.addr('wTextboxFlags')], "hROMBank=%02x" % pb.memory[v.addr('hROMBank')])
    for i in range(0, 40, 2):
        w = pb.memory[sp + i] | (pb.memory[sp + i + 1] << 8)
        print("  stack+%02x %04x %s" % (i, w, symname(w, pb.memory[v.addr('hROMBank')]) if 0x100 <= w < 0x8000 else ""))



def seg_player_name():
    load("s0_name_menu")
    if not v.pick_new_name_and_type([(9, 2, 2), (11, 1, 2)], "p_player"):
        v.fail("custom player name")
    name = v.decode_name("wPlayerName")
    print("  player name:", name, flush=True)
    if name != "小智":
        v.fail(f"player name mismatch {name!r}")
    for i in range(400):
        g, n, *_ = v.loc()
        if (g, n) == (v.GROUP_PALLET, v.MAP_REDS_HOUSE_2F):
            break
        note_dialogue("seg")
        pb.button("a", 4); v.tick(20)
    else:
        v.fail("bedroom")
    v.tick(120)
    v.shot("p_bedroom")
    save("s1_bedroom")



def seg_to_pallet():
    load("s1_bedroom")
    if not v.walk_to(7, 0):
        v.walk_to(7, 3); v.walk_to(7, 0)
    v.hold("up", 24)
    if not v.wait_map(v.GROUP_PALLET, v.MAP_REDS_HOUSE_1F, timeout=400):
        v.fail("house 1F")
    v.tick(30)
    if not v.walk_to(2, 7) and not v.walk_to(3, 7):
        v.fail("house door")
    v.hold("down", 24)
    if not v.wait_map(v.GROUP_PALLET, v.MAP_PALLET_TOWN, timeout=400):
        v.fail("pallet from house")
    v.tick(30)
    v.shot("p_pallet")
    save("s2_pallet")


def seg_oak_left_column():
    """Oak's Route 1 scene entered on the left path column (x 10). Oak used to
    spawn on the player's tile there. Checks the player steps aside, Oak stops
    behind, and the scene still warps to the lab. Saves no checkpoint."""
    load("s2_pallet")
    if not v.walk_to(8, 0):
        v.fail("pallet north exit, left column")
    pb.button("up", 40); v.tick(60)
    g, n, x, y, _ = v.loc()
    if (x, y) != (10, 35):
        v.fail(f"expected to stop at route 1 (10, 35), got {v.loc()}")
    seen_close = False
    for i in range(300):
        if screen_has("好險"):
            g, n, x, y, _ = v.loc()
            if (x, y) != (10, 33):
                v.fail(f"player not moved up for Oak: {v.loc()}")
            if not seen_close:
                v.shot("p_oak_left_column")
            seen_close = True
        if (v.loc()[0], v.loc()[1]) == (v.GROUP_PALLET, v.MAP_OAKS_LAB):
            break
        note_dialogue("oak_left")
        pb.button("a", 3); v.tick(20)
    if not seen_close or (v.loc()[0], v.loc()[1]) != (v.GROUP_PALLET, v.MAP_OAKS_LAB):
        v.fail(f"Oak scene (left column) did not reach the lab: {v.loc()} close={seen_close}")
    print("  oak scene left column OK ->", v.loc(), flush=True)


def seg_lab():
    """Oak stops you on Route 1, lab, Pikachu (custom nickname), rival (custom name)."""
    global FACING_CHECK
    FACING_CHECK = True
    load("s2_pallet")
    if not v.walk_off("N", prefer_x=9):
        v.fail("pallet to route 1")
    nick_done = rival_done = False
    for i in range(0, 12000, 8):
        if v.reset_to_title():
            v.fail("reset during oak/lab")
        if not nick_done and v.yes_no_visible() and v.mem("wPartyCount"):
            v.tick(30)
            v.shot("p_nick_prompt")
            save("s2b_nick_prompt")
            v.tap("a", 4, 40)  # 是
            ok = False
            for _ in range(300):
                if v.naming_screen_visible():
                    ok = True; break
                v.tick(4)
            if not ok:
                v.fail("nickname grid did not open")
            v.tick(60)
            v.shot("p_nick_grid")
            if not v.type_on_grid([(5, 3, 0), (5, 3, 0)], "p_nick"):
                v.fail("type nickname")
            nick_done = True
            print("  nickname:", v.decode_name("wPartyMonNicknames"), flush=True)
            continue
        if nick_done and not rival_done and v.name_menu_visible():
            if not v.pick_new_name_and_type([(9, 2, 2), (11, 2, 2)], "p_rival"):
                v.fail("rival custom name")
            rival_done = True
            print("  rival:", v.decode_name("wRivalName"), flush=True)
            continue
        if v.mem("wPartyCount") and not nick_done:
            # slow down near the nickname question
            note_dialogue("seg")
            pb.button("a", 1); v.tick(24)
            continue
        if nick_done and not rival_done:
            for _ in range(25):
                if v.name_menu_visible():
                    break
                v.tick(2)
            if v.name_menu_visible():
                continue
            note_dialogue("seg")
            pb.button("a", 1); v.tick(24)
            continue
        note_dialogue("seg")
        pb.button("a", 3); v.tick(8)
        if i % 1600 == 0:
            print(f"  lab wait {i} loc={v.loc()}", flush=True)
        if rival_done:
            # wait for the scene to end: player free to move in the lab
            g, n, x, y, _ = v.loc()
            if (g, n) == (v.GROUP_PALLET, v.MAP_OAKS_LAB) and i % 80 == 0:
                if script_idle():
                    break
    v.tick(60)
    FACING_CHECK = False
    if TALK_AIR:
        v.fail(f"scripted lines with nobody in front of the player (talking to air): {TALK_AIR}")
    g, n, x, y, _ = v.loc()
    if (x, y) != (4, 3):
        v.fail(f"Pikachu hand-over must end at Oak's table (4, 3): got {v.loc()}")
    v.shot("p_lab_after")
    nick = v.decode_name("wPartyMonNicknames"); rival = v.decode_name("wRivalName")
    print("  after lab", v.loc(), "nick", nick, "rival", rival, flush=True)
    if nick != "皮皮" or rival != "小茂":
        v.fail(f"names {nick!r} {rival!r}")
    save("s3_lab_done")


def script_idle():
    """True if no script/text is running (overworld idle)."""
    a = v.addr("wScriptRunning")
    if a is not None and v.rd(a):  # bank-1 read: a battle transition maps another WRAM bank
        return False
    return not v.yes_no_visible() and v.tile_at(0, 12) not in (0x79, 0x7a)



def seg_leave_lab():
    """Walk to the door: the rival (Eevee) runs in and battles; then leave."""
    global FACING_CHECK
    load("s3_lab_done")
    for _ in range(6):
        v.hold("b", 8)
    # nothing may trigger before the door row
    if not v.walk_to(4, 9):
        v.fail("lab aisle")
    if v.in_battle():
        v.fail("rival battle started too early")
    FACING_CHECK = True
    v.hold("down", 12)
    battle = False
    won = None
    for i in range(1500):
        if v.in_battle() and v.mem("wEnemyMonSpecies") == 0 and not battle:
            note_dialogue("leave_lab")      # loadtrainer sets the battle mode before the intro text/transition
            pb.button("a", 3); v.tick(12)
            continue
        if v.in_battle():
            if not battle:
                battle = True
                v.tick(60)
                v.shot("p_rival_battle")
                print("  rival battle: enemy species", v.mem("wEnemyMonSpecies"), flush=True)
                if v.mem("wEnemyMonSpecies") != 133:
                    v.fail("rival must use Eevee (133)")
            v.tap("a", 3, 14)
            continue
        if battle:
            if v.loc()[:2] != (v.GROUP_PALLET, v.MAP_OAKS_LAB):
                v.fail(f"left the lab during the rival battle: {v.loc()}")
            if script_idle():
                v.tick(30)
                if script_idle():
                    break
        note_dialogue("leave_lab")
        pb.button("a", 3); v.tick(12)
    FACING_CHECK = False
    if not battle:
        v.fail("no rival battle when leaving the lab")
    if TALK_AIR:
        v.fail(f"scripted lines with nobody in front of the player (talking to air): {TALK_AIR}")
    v.shot("p_after_rival")
    if v.in_battle():
        v.fail("still in battle")
    if not v.walk_to(4, 10) and not v.walk_to(5, 10):
        v.fail("lab door row")
    v.hold("down", 32)
    if not v.wait_map(v.GROUP_PALLET, v.MAP_PALLET_TOWN, timeout=400):
        v.fail("leave lab")
    v.tick(60)
    v.shot("p_pallet_follower")
    save("s4_pallet_follower")


def seg_to_viridian():
    load("s4_pallet_follower")
    if not v.walk_off("N", prefer_x=9):
        v.fail("pallet to route1")
    v.tick(20)
    v.shot("p_route1")
    if v.loc()[0:2] != (v.GROUP_PALLET, v.MAP_ROUTE_1):
        v.fail(f"expected Route 1, got {v.loc()}")
    save("s5_route1_south")
    if not v.walk_off("N", prefer_x=9):
        v.fail("route1 to viridian")
    v.tick(40)
    v.shot("p_viridian")
    if v.loc()[0:2] != (v.GROUP_VIRIDIAN, v.MAP_VIRIDIAN_CITY):
        v.fail(f"expected Viridian, got {v.loc()}")
    save("s6_viridian")


def seg_mart():
    global FACING_CHECK
    load("s6_viridian")
    FACING_CHECK = True
    vir = v.map_grid((v.GROUP_VIRIDIAN, v.MAP_VIRIDIAN_CITY))
    reached = False
    if not v.walk_to(29, 20, timeout_repath=8):
        v.fail("viridian mart door")
    step_dir(0, -1)
    if not v.wait_map(v.GROUP_VIRIDIAN, v.MAP_VIRIDIAN_MART, timeout=600):
        v.fail("enter mart")
    v.tick(20)
    v.shot("p_mart")
    shots = 0
    for i in range(0, 6000, 10):
        if v.script_idle() if hasattr(v, "script_idle") else False:
            pass
        if i > 200 and script_idle():
            break
        note_dialogue("seg")
        pb.button("a", 3)
        v.tick(10)
        if i in (300, 900) :
            v.shot(f"p_mart_text_{i}")
    v.tick(30)
    FACING_CHECK = False
    if TALK_AIR:
        v.fail(f"scripted lines with nobody in front of the player (talking to air): {TALK_AIR}")
    v.shot("p_mart_parcel")
    if not event_set("EVENT_GOT_OAKS_PARCEL"):
        v.fail("parcel event not set")
    print("  key items:", bag_pocket(0xD8BC, pairs=False))
    save("s7_mart_parcel")


def walk_off_robust(edge, prefer_x=None, tries=6, prefer_y=None):
    key = v.loc()[0:2]
    for t in range(tries):
        if v.walk_off(edge, prefer_x=prefer_x, prefer_y=prefer_y):
            return True
        if v.loc()[0:2] != key:
            v.tick(30)
            return True
        v.tick(10)
    return v.loc()[0:2] != key


DIALOGUE = {}


TALK_AIR = []
FACING_CHECK = False        # set by the scripted-scene segments


def npc_at(tx, ty):
    """Object-struct index of a loaded NPC standing on map tile (tx, ty), or None."""
    base = v.addr("wObjectStructs")
    for i in range(1, 13):
        o = base + i * 0x28
        if pb.memory[o] and pb.memory[o + 0x10] - 4 == tx and pb.memory[o + 0x11] - 4 == ty:
            return i
    return None


def facing_tile():
    x, y = v.loc()[2], v.loc()[3]
    d = v.rd(v.addr("wPlayerDirection")) & 0x0C
    dx, dy = {0: (0, 1), 4: (0, -1), 8: (-1, 0), 12: (1, 0)}[d]
    return x + dx, y + dy


def check_talking_to_air(tag, box):
    """Scripted scenes: while a textbox is up the player must face a loaded NPC
    (Oak, the rival, ...).  Catches speakers that are off screen, unspawned or
    in the wrong place ("talking to air")."""
    if not FACING_CHECK or not box:
        return
    a = v.addr("wScriptRunning")
    if a is None or not v.rd(a):
        return
    if v.tile_at(0, 12) not in (0x79, 0x7a) or v.in_battle():   # battle intro/transition frames are not scene lines
        return
    if all(set(b) <= set("□ ") for b in box):     # leftover battle HUD/transition tiles, not a scene line
        return
    t = facing_tile()
    x, y = v.loc()[2], v.loc()[3]
    t2 = (2 * t[0] - x, 2 * t[1] - y)       # an NPC behind a counter is fine
    if npc_at(*t) is None and npc_at(*t2) is None:
        TALK_AIR.append((tag, v.loc(), t, box[0]))
        v.shot(f"fail_air_{len(TALK_AIR)}")


SPRITE_AUDIT = {"n": 0, "last": -10**9, "selftest": False}


def sprite_audit(tag, force=False):
    """Absolute check (follower_vram.py): every loaded object's VRAM tiles must be its own
    sprite's graphics -- the follower Pikachu must never wear an NPC's (or the player's) tiles.
    The first call proves the detector works by corrupting the follower's tile and expecting
    it to be reported."""
    import follower_vram as F
    if v.in_battle() or v.loc()[0] == 0:
        return
    SPRITE_AUDIT["n"] += 1
    if not force and SPRITE_AUDIT["n"] % 4:
        return
    ws = v.addr("wObjectStructs")
    if pb.memory[ws] == 0:         # player object not (re)built yet: map reload / fade in flight
        return
    f = F.follower_struct(pb, ws)
    if f is not None and not SPRITE_AUDIT["selftest"]:
        SPRITE_AUDIT["selftest"] = True
        tile = f[2]
        bank = 1 if tile < 0x80 else 0
        a = 0x8000 + 16 * (tile & 0x7F) + 3
        old = pb.memory[bank, a]
        pb.memory[bank, a] = old ^ 0xFF
        seen = F.object_problems(pb, ws)
        pb.memory[bank, a] = old
        if not any("follower" in x for x in seen):
            v.fail("sprite audit self-test: a corrupted follower tile was NOT detected")
        print("  sprite audit self-test ok", flush=True)
    probs = F.object_problems(pb, ws)
    if probs:                      # a map load / sprite refresh may be mid-flight: look again
        v.tick(45)
        probs = F.object_problems(pb, ws)
    STATS_AUDIT["checks"] = STATS_AUDIT.get("checks", 0) + 1
    if probs:
        v.shot(f"fail_sprite_tiles")
        v.fail(f"sprite tiles in VRAM are wrong ({tag}): {probs[:3]}")


STATS_AUDIT = {}


def note_dialogue(tag):
    """Record textbox lines and any stray (non-glyph) tiles inside the box."""
    if v.mem("wScriptRunning") and not v.in_battle():
        sprite_audit("dialogue " + tag)
    rows = screen_text()
    box = [r.strip() for r in rows[-4:] if r.strip()]
    check_talking_to_air(tag, box)
    for line in box:
        DIALOGUE.setdefault(line, tag)
    # only inside an open textbox: some Crystal interiors (the cafe tables) use bank-0 map
    # tiles in the font range, which are not stray text once the box has closed
    box_open = v.tile_at(0, 12) == 0x79
    bad = [o for o in orphans() if o[1] >= 12] if box_open else []
    if bad:  # same mid-draw race as below: re-check after the glyph's bottom half lands
        v.tick(6)
        bad = [o for o in orphans() if o[1] >= 12 and o in bad]
    latin = [l for l in box if re.search(r"[Ａ-Ｚａ-ｚ]{3}", l)]
    if bad and latin:
        # untranslated English (Crystal shared text): a known gap, logged instead of failing
        if tag not in ENGLISH_GAPS:
            ENGLISH_GAPS[tag] = latin[0]
            print(f"  KNOWN GAP english text ({tag}): {latin[0]}", flush=True)
            v.shot(f"gap_english_{len(ENGLISH_GAPS)}")
        bad = []
    if bad:
        ORPHANS.append((f"dialogue {tag}", bad[:6]))
        if len(ORPHANS) <= 3:
            v.shot(f"fail_orphans_{len(ORPHANS)}")
    clip = [c for c in clipped() if c[1] >= 12]
    if clip:
        # the 12 px engine draws a glyph's top tiles and bottom tiles on different
        # frames: a cell caught mid-draw is not clipped. Re-check once it settles.
        v.tick(6)
        clip = [c for c in clipped() if c[1] >= 12 and c in clip]
    if clip:
        CLIPPED.append((f"dialogue {tag}", clip[:6]))


def mash_until_idle(max_frames=4000, shots=(), tag="t", min_frames=120):
    i = 0
    while i < max_frames:
        if i > min_frames and script_idle():
            v.tick(30)
            if script_idle():
                return True
        if v.yes_no_visible():
            v.fail(f"unexpected yes/no in {tag}")
        note_dialogue(tag)
        pb.button("a", 3)
        v.tick(12)
        i += 15
        if i in shots:
            v.shot(f"p_{tag}_{i}")
    return False


def seg_return_oak():
    load("s7_mart_parcel")
    if not v.walk_to(3, 7) and not v.walk_to(2, 7):
        v.fail("mart exit tile")
    v.hold("down", 16)
    if not v.wait_map(v.GROUP_VIRIDIAN, v.MAP_VIRIDIAN_CITY, timeout=400):
        v.fail("leave mart")
    v.tick(40)
    if not walk_off_robust("S", prefer_x=29):
        v.fail("viridian to route1")
    if v.loc()[0:2] != (v.GROUP_PALLET, v.MAP_ROUTE_1):
        v.fail(f"expected Route 1, got {v.loc()}")
    v.shot("p_route1_back")
    if not walk_off_robust("S", prefer_x=9):
        v.fail("route1 to pallet")
    if v.loc()[0:2] != (v.GROUP_PALLET, v.MAP_PALLET_TOWN):
        v.fail(f"expected Pallet, got {v.loc()}")
    v.tick(30)
    if not v.walk_to(12, 12):
        v.fail("lab front")
    step_dir(0, -1)
    if not v.wait_map(v.GROUP_PALLET, v.MAP_OAKS_LAB, timeout=400):
        v.fail("enter lab")
    v.tick(40)
    if not v.walk_to(4, 3):
        v.fail("in front of oak")
    v.hold("up", 4)
    v.tick(10)
    v.shot("p_oak_front")
    save("s8_lab_parcel")
    pb.button("a", 3)
    v.tick(20)
    mash_until_idle(shots=(150, 450, 750, 1050, 1350), tag="oak_dex")
    v.shot("p_oak_after_dex")
    ok = event_set("EVENT_DELIVERED_OAKS_PARCEL") and event_set("EVENT_GOT_POKEDEX_KANTO")
    dexflag = pb.memory[1, 0xD84C] & 1
    balls = bag_pocket(0xD8D7)
    keys = bag_pocket(0xD8BC, pairs=False)
    print(f"  delivered/dex events={ok} ENGINE_POKEDEX={dexflag} balls={balls} key={keys}")
    if not ok or not dexflag or (5, 5) not in balls and (4, 5) not in balls:
        v.fail("parcel/pokedex/balls not given")
    save("s9_dex")


def settle(n=60):
    for _ in range(n):
        v.tick(4)


def cursor_row():
    for y, r in enumerate(screen_text()):
        if "▶" in r:
            return y, r
    return None, None


def pack_from_start():
    """Start menu already requested: pick 背包; if the menu never opened (a lost START press
    on mGBA), close whatever is up and press START again."""
    for attempt in range(3):
        if attempt:
            v.tap("b", 4, 20); settle(20)
            v.tap("start", 4, 30); settle(10)
        if menu_select("背包", max_moves=6):
            return True
    return False


def menu_select(label, max_moves=10):
    """Move the ▶ cursor of a vertical menu to the row with label, press A."""
    for _ in range(max_moves * 2):
        rows = screen_text()
        cy = next((y for y, r in enumerate(rows) if "▶" in r), None)
        ty = next((y for y, r in enumerate(rows) if label in r and (cy is None or abs(y - cy) < 16)), None)
        if cy is None or ty is None:
            v.tick(10)
            continue
        if "▶" + label in rows[cy].replace(" ", "") or (cy == ty and label in rows[cy]):
            # menus with a description box redraw slowly: let the cursor
            # settle and confirm it is still on the label before pressing A
            settle(20)
            rows2 = screen_text()
            cy2 = next((y for y, r in enumerate(rows2) if "▶" in r), None)
            if cy2 is None or label not in rows2[cy2]:
                continue
            v.tap("a", 8, 30)
            return True
        v.tap("down" if ty > cy else "up", 4, 12)
        v.tick(8)
    v.shot(f"fail_menu_{label}")
    dump_screen(f"menu_select {label} failed")
    return False


def need(cond, msg):
    if not cond:
        v.shot("fail_need")
        dump_screen(msg)
        v.fail(msg)



def leave_mart_to_viridian():
    if not v.walk_to(3, 7) and not v.walk_to(2, 7):
        v.fail("mart exit tile")
    v.hold("down", 16)
    if not v.wait_map(v.GROUP_VIRIDIAN, v.MAP_VIRIDIAN_CITY, timeout=400):
        v.fail("leave mart")
    v.tick(40)


def seg_north_blocked():
    """Before the parcel is delivered the north exit must turn the player back."""
    load("s7_mart_parcel")
    leave_mart_to_viridian()
    # Gen 1 Viridian: the sleeping old man and his granddaughter block
    # (17,9)/(18,9); stepping onto (19,9) triggers the "private property" text
    for t in range(6):
        if v.walk_to(19, 10, timeout_repath=8):
            break
        v.tick(60)
    else:
        v.fail("viridian north path (blocked check)")
    step_dir(0, -1)
    need(wait_text("不准過去", 400), "north blocked text")
    settle(90)
    v.shot("p_north_blocked"); dump_screen("north blocked")
    mash_until_idle(max_frames=1500, tag="north_blocked")
    v.tick(30)
    g, n, x, y, _ = v.loc()
    need((g, n) == (v.GROUP_VIRIDIAN, v.MAP_VIRIDIAN_CITY) and y >= 10,
         f"pushed back south, got {v.loc()}")
    print(f"  north exit blocked before delivery, player at {v.loc()}")


def seg_north_gate():
    """After delivery: Oak's lab -> Pallet -> Route 1 -> Viridian -> Route 2."""
    load("s10_menus")
    for _ in range(4):
        v.hold("b", 8)
    if not v.walk_to(4, 11) and not v.walk_to(5, 11):
        v.fail("lab door (north gate)")
    v.hold("down", 32)
    if not v.wait_map(v.GROUP_PALLET, v.MAP_PALLET_TOWN, timeout=400):
        v.fail("leave lab (north gate)")
    v.tick(40)
    if not walk_off_robust("N", prefer_x=9):
        v.fail("pallet to route1 (north gate)")
    need(v.loc()[0:2] == (v.GROUP_PALLET, v.MAP_ROUTE_1), f"route 1, got {v.loc()}")
    if not walk_off_robust("N", prefer_x=9):
        v.fail("route1 to viridian (north gate)")
    need(v.loc()[0:2] == (v.GROUP_VIRIDIAN, v.MAP_VIRIDIAN_CITY), f"viridian, got {v.loc()}")
    v.tick(30)
    save("s11_viridian_after")
    # the wandering gramps can stand in the way: let the walker repath
    if not walk_off_robust("N", prefer_x=19, tries=10):
        v.fail("viridian north exit")
    v.tick(40)
    need(not screen_has("不准過去"), "no blocked text after delivery")
    need(v.loc()[0:2] == (v.GROUP_VIRIDIAN, v.MAP_ROUTE_2), f"route 2, got {v.loc()}")
    v.shot("p_route2")
    print(f"  reached Route 2 at {v.loc()}")
    save("s12_route2")

def seg_menus():
    load("s9_dex")
    v.tap("start", 6, 30)
    need(wait_text("關閉"), "start menu")
    settle(40); v.shot("m_start"); dump_screen("start menu")
    # 1) Pokedex
    need(menu_select("圖鑑"), "select dex")
    settle(60)
    v.shot("m_dex_list"); dump_screen("dex list")
    seen = sum(bin(pb.memory[1, 0xDEB9 + i]).count("1") for i in range(32))
    own = sum(bin(pb.memory[1, 0xDE99 + i]).count("1") for i in range(32))
    print(f"  dex seen={seen} own={own} mode={pb.memory[v.addr("wCurDexMode")]}")
    so, cu = v.addr("wDexListingScrollOffset"), v.addr("wDexListingCursor")
    for _ in range(60):
        idx = pb.memory[so] + pb.memory[cu]
        if idx == 24:
            break
        v.tap("down" if idx < 24 else "up", 4, 10)
        v.tick(6)
    settle(30)
    print(f"  dex cursor index={pb.memory[so] + pb.memory[cu]}")
    v.shot("m_dex_list_pika"); dump_screen("dex list at 025")
    need(screen_has("皮卡丘"), "pikachu in dex list")
    v.tap("a", 4, 30)
    need(wait_text("身高", 600), "dex entry height")
    settle(30)
    v.shot("m_dex_entry"); dump_screen("dex entry"); check_colour("dex entry pic", (8, 8, 56, 56))
    need(screen_has("體重"), "dex entry weight")
    v.tap("a", 4, 30); settle(40)
    v.shot("m_dex_entry_2"); dump_screen("dex entry page 2")
    v.tap("b", 4, 30); settle(60)
    v.tap("b", 4, 30)
    need(wait_text("關閉", 600), "back to start menu from dex")
    # 2) Party
    need(menu_select("寶可夢"), "select party")
    need(wait_text("皮皮", 600), "party list")
    settle(20)
    v.shot("m_party"); dump_screen("party")
    v.tap("a", 4, 30)
    need(wait_text("取消", 300), "party submenu")
    settle(10)
    v.shot("m_party_sub"); dump_screen("party submenu")
    need(menu_select("取消"), "party 取消")
    settle(30)
    v.shot("m_party_after_cancel"); dump_screen("after 取消")
    need(not screen_has("取消") or screen_has("皮皮"), "submenu closed")
    v.tap("a", 4, 30)
    need(wait_text("取消", 300), "party submenu 2")
    sub = screen_text()
    label = next((l for l in ("能力", "強弱", "狀態", "查看") if any(l in r for r in sub)), None)
    need(label is not None, "stats item in submenu")
    need(menu_select(label), "select stats")
    settle(90)
    v.shot("m_stats1"); dump_screen("stats 1"); check_colour("stats pic", (0, 0, 56, 56))
    v.tap("right", 4, 30); settle(60); v.shot("m_stats2"); dump_screen("stats 2")
    v.tap("right", 4, 30); settle(60); v.shot("m_stats3"); dump_screen("stats 3")
    v.tap("b", 4, 30); settle(60)
    v.tap("b", 4, 30)
    need(wait_text("關閉", 600), "back to start menu from party")
    # 3) Pack
    need(menu_select("背包"), "select pack")
    settle(60)
    v.shot("m_pack0"); dump_screen("pack 0")
    for i in range(1, 4):
        v.tap("right", 4, 30); settle(40); v.shot(f"m_pack{i}"); dump_screen(f"pack {i}")
    v.tap("b", 4, 30)
    need(wait_text("關閉", 600), "back to start menu from pack")
    # 4) Trainer card
    need(menu_select("小智"), "select card")
    settle(80); v.shot("m_card"); dump_screen("card")
    v.tap("b", 4, 30)
    need(wait_text("關閉", 600), "back from card")
    # 5) Options
    need(menu_select("設定"), "select options")
    settle(60); v.shot("m_options"); dump_screen("options")
    v.tap("b", 4, 30)
    need(wait_text("關閉", 600), "back from options")
    need(menu_select("關閉"), "close menu")
    settle(30)
    print("  orphan tile screens:", ORPHANS)
    print("  sprite VRAM audits:", STATS_AUDIT.get("checks", 0), flush=True)
    save("s10_menus")


if __name__ == "__main__":
    globals()[sys.argv[1]]()
    for line, tag in DIALOGUE.items():
        print(f"  [dialogue {tag}] {line}")
    if COLOUR_FAIL:
        print("  Pokemon pic without colour:", COLOUR_FAIL)
        v.fail(f"pokemon pics drawn black and white (wrong CGB palette): {COLOUR_FAIL}")
    if CLIPPED:
        print("  CLIPPED glyph cells (text drawn over a glyph):", CLIPPED)
        v.fail(f"glyph cells clipped by neighbouring text/borders: {CLIPPED}")
    if ORPHANS:
        print("  stray tiles:", ORPHANS)
        v.fail(f"stray glyph tiles (text wrapped past the box edge or untranslated Latin text): {ORPHANS}")
