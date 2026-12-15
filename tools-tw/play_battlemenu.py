#!/usr/bin/env python3
"""Battle main menu glyph check (task 2026-12-11 00:34, owner [pt127u]): after FIGHT -> back,
or PKMN / PACK -> back, the main menu must still read 戰鬥 / 寶可夢 / 背包 / 逃走.
Real joypad input; reads the menu back from VRAM pixels (screen_text) + glyph_check.garbled().
usage: play_battlemenu.py SEGMENT   (env BM_FROM = checkpoint, BM_TAG = shot prefix)"""
from __future__ import annotations
import sys, os
import play_slice2 as s2
from play_slice2 import v, pb, p1, save, load, need, log, screen_has, mash_text
import glyph_check as gc

M, A = s2.M, s2.A
TAG = os.environ.get("BM_TAG", "bm")
WANT = ["戰鬥", "寶可夢", "背包", "逃走"]


def start():
    """KTW_RAM=<save> -> boot + Continue (works on any ROM build); else load checkpoint BM_FROM."""
    if os.environ.get("KTW_RAM"):
        import play_surfpika as sp
        sp.continue_game()
        v.tick(30)
        for _ in range(20):   # the continue info box may still be up (slower draw)
            if not (s2.screen_has("主角") or s2.screen_has("時間")):
                break
            v.tap("a", 4, 30)
        v.tick(30)
    else:
        load(os.environ.get("BM_FROM", "l10_pikachu"))


def menu_rows():
    rows = p1.screen_text()
    return rows[12:18]


def menu_ok(label):
    rows = menu_rows()
    txt = "\n".join(rows)
    bad = [w for w in WANT if w not in txt.replace(" ", "")]
    g = gc.garbled()
    st = gc.stale_keys()
    bd = bgmap_diff()
    log(f"MENU {label}: rows {rows} missing {bad} garbled {g} stale_keys {st} bgmap_diff {bd[:6]}{'...' if len(bd) > 6 else ''}")
    return not bad and not g and not st and not bd, rows


class Found(Exception):
    pass


def _stop(*a, **k):
    raise Found()


def find_battle():
    """Pace in Route 1 grass until a wild battle starts, then wait for the main menu."""
    spots = [(6, 28), (7, 28), (6, 29), (7, 29)]
    i = 0
    v.handle_battle = p1.handle_battle = s2.fight_battle = _stop
    try:
        for _ in range(400):
            if v.in_battle():
                break
            x, y = spots[i % 4]; i += 1
            v.walk_to(x, y, timeout_repath=4)
    except Found:
        pass
    need(v.in_battle(), "wild battle found")
    for _ in range(300):
        v.tick(20)
        if p1.battle_menu_visible():
            v.tick(20)
            if p1.battle_menu_visible():
                break
        else:
            v.tap("a", 3, 10)
    need(p1.battle_menu_visible(), "battle menu up")
    v.tick(30)


def bgmap_diff():
    """Cells where the BG map the LCD shows (VRAM $9800, bank 0 tile ids / bank 1 attrs) differs from
    wTilemap / wAttrmap (only meaningful when no transfer is pending: hBGMapMode 0 or after WaitBGMap)."""
    base, ab = v.addr("wTilemap"), v.addr("wAttrmap")
    out = []
    for y in range(18):
        for x in range(20):
            t = pb.memory[base + y * 20 + x]
            a = pb.memory[ab + y * 20 + x] & 0x0f
            bt = pb.memory[0, 0x9800 + y * 32 + x]
            ba = pb.memory[1, 0x9800 + y * 32 + x] & 0x0f
            if t != bt or a != ba:
                out.append((x, y, t, bt, a, ba))
    return out


def lcd_rows(y0=12, y1=18):
    """What the LCD shows in rows y0..y1: glyph cells decoded from the BG map in VRAM + the tile
    pixels (not from wTilemap / the owner table)."""
    out = []
    for y in range(y0, y1):
        line = ""
        x = 0
        while x < 20:
            t = pb.memory[0, 0x9800 + y * 32 + x]
            a = pb.memory[1, 0x9800 + y * 32 + x]
            bank = 1 if a & 8 else 0
            ring = (bank == 0 and 0x80 <= t < 0xE0) or (bank == 1 and t < 0x78)
            if ring and t % 4 == 0:
                c = p1._pixel_char(t, bank)
                line += c if c else "□"
                x += 2
            elif ring:
                x += 1
            else:
                line += " "
                x += 1
        out.append(line.rstrip())
    return out


def trace_fight_back(frames=140, press_b_at=None):
    seen = []
    n_frame = [0]
    def probe(tag):
        r = (tuple(lcd_rows()), f"{tag}{len(seen)}@{n_frame[0]}")
        if not seen or seen[-1][0] != r[0]:
            seen.append(r)
    for f in range(frames):
        v.tick(1); n_frame[0] += 1; probe("f")
    return seen


def lcd_cells(y0=0, y1=18):
    """{(x, y): (tile, bank, char)} for ring glyph cells on the LCD (BG map in VRAM + tile pixels)."""
    out = {}
    for y in range(y0, y1):
        for x in range(0, 20):
            t = pb.memory[0, 0x9800 + y * 32 + x]
            a = pb.memory[1, 0x9800 + y * 32 + x]
            bank = 1 if a & 8 else 0
            if ((bank == 0 and 0x80 <= t < 0xE0) or (bank == 1 and t < 0x78)) and t % 4 == 0:
                out[(x, y)] = (t, bank, p1._pixel_char(t, bank))
    return out


def corrupt_cells(base, now):
    """Cells that show the same tile ids as the stable `base` screen but different glyph pixels
    (a slot recycled while its old cell was still on the LCD)."""
    tm = v.addr("wTilemap")
    return sorted((x, y, b[2], now[(x, y)][2]) for (x, y), b in base.items()
                  if (x, y) in now and now[(x, y)][:2] == b[:2] and now[(x, y)][2] != b[2]
                  and pb.memory[tm + y * 20 + x] != b[0])    # wTilemap no longer wants this cell's tiles: stale cell


def screen_blank():
    """True when the rendered frame is a single colour (palettes faded out): nothing is visible."""
    import numpy as np
    a = pb.screen.ndarray
    return len(np.unique(a.reshape(-1, a.shape[-1]), axis=0)) <= 1


def watch_transition(label, btn, frames=150, base=None):
    """Press btn, then step frame by frame; return flagged frames."""
    base = base if base is not None else lcd_cells()
    v.tap(btn, 3, 0)
    flagged, last = [], None
    for f in range(frames):
        v.tick(1)
        bad = corrupt_cells(base, lcd_cells())
        if bad and screen_blank():
            bad = []     # faded to white: not visible
        if bad:
            rows = lcd_rows(0, 18)
            flagged.append((f, bad))
            if last is None or last[1] != bad:
                v.shot(f"{TAG}_{label}_corrupt{len(flagged)}")
        last = (f, bad)
    n = len(flagged)
    log(f"WATCH {label}: {n} corrupt frames" + (f" first@{flagged[0][0]} last@{flagged[-1][0]} e.g. {flagged[0][1][:4]}" if n else ""))
    return flagged


def slots(label):
    k2c = p1.key_to_char()
    g = v.addr("wTWSlotGlyph")
    keys = [(pb.memory[2, g + 2 * i] | pb.memory[2, g + 2 * i + 1] << 8) for i in range(54)]
    ch = [k2c.get(k & 0x7fff, "." if not k & 0x7fff else "?") for k in keys]
    log(f"SLOTS {label}: altOK={p1.alt_mode()} font={M(A('wTWFontSlot'))} altptr={M(A('wTWAltPtr'))} main={''.join(ch[:24])} alt={''.join(ch[24:])}")


def snap(tag):
    v.shot(f"{TAG}_{tag}")


def seg_bm_watch():
    """Per-frame corruption watch over every battle-menu transition (FIGHT, PKMN, PACK, STATS screen)."""
    start()
    if os.environ.get("BM_PALLET"):
        need(p1.walk_off_robust("N", prefer_x=9, tries=8), "pallet -> route 1")
        v.tick(20)
    find_battle()
    total = {}
    base = lcd_cells()
    def settle_menu():
        for _ in range(40):
            if p1.battle_menu_visible():
                break
            v.tap("b", 3, 10); v.tick(10)
        v.tick(60)
    # FIGHT and back (with a browse of the move list)
    total["FIGHT open"] = watch_transition("fight_open", "a", 150, base)
    v.tick(40)
    for d in ("down", "down", "up"):
        v.tap(d, 3, 20); v.tick(10)
    total["FIGHT back"] = watch_transition("fight_back", "b", 150, lcd_cells())
    settle_menu()
    base = lcd_cells()
    # PKMN: right, A
    v.tap("right", 3, 15); v.tick(10)
    base = lcd_cells()
    total["PKMN open"] = watch_transition("pkmn_open", "a", 200, base)
    v.tick(40)
    pk = lcd_cells()
    # party submenu -> STATS (A on the mon, then pick STATS) if the party menu is up
    v.tap("a", 3, 20); v.tick(40)
    log("PARTY SUBMENU: " + " | ".join(r for r in p1.screen_text() if r.strip()))
    need(p1.menu_select("能力"), "能力 in battle party submenu")
    wait_stable()
    log("STATS screen: " + " | ".join(r for r in p1.screen_text() if r.strip()))
    base = lcd_cells()
    total["STATS back"] = watch_transition("stats_back", "b", 200, base)
    v.tick(40)
    base = lcd_cells()
    for _ in range(3):
        v.tap("b", 3, 10); v.tick(30)
    total["PKMN back"] = []
    settle_menu()
    # PACK: from FIGHT go down
    v.tap("left", 3, 15); v.tick(5); v.tap("down", 3, 15); v.tick(10)
    base = lcd_cells()
    total["PACK open"] = watch_transition("pack_open", "a", 200, base)
    v.tick(60)
    base = lcd_cells()
    total["PACK back"] = watch_transition("pack_back", "b", 200, base)
    settle_menu()
    ok, _ = menu_ok("end")
    bad = {k: len(vv) for k, vv in total.items()}
    log(f"RESULT {'OK' if ok and not any(bad.values()) else 'BUG'} corrupt-frames {bad}")


def seg_bm_trace():
    """Per-frame LCD decode of rows 12-17 around FIGHT -> move menu -> B -> menu."""
    start()
    if os.environ.get("BM_PALLET"):
        need(p1.walk_off_robust("N", prefer_x=9, tries=8), "pallet -> route 1")
        v.tick(20)
    find_battle()
    def run(label, btn, frames):
        v.tap(btn, 3, 0)
        seen = trace_fight_back(frames)
        for rows, tg in seen:
            log(f"TRACE {label} {tg}: " + " | ".join(r for r in rows if r))
    run("A (FIGHT)", "a", 120)
    run("B (back)", "b", 120)
    log("final menu_ok: " + str(menu_ok("end")[0]))


def seg_bm_repro():
    start()
    if os.environ.get("BM_PALLET"):      # s50_pallet: walk north to the Route 1 grass
        need(p1.walk_off_robust("N", prefer_x=9, tries=8), "pallet -> route 1")
        v.tick(20)
    log(f"party lv/moves: {s2.party()[0]} {s2.party()[3]}")
    find_battle()
    slots("fresh")
    ok0, _ = menu_ok("fresh")
    snap("0_fresh")
    fails = []
    if not ok0:
        fails.append("fresh")
    for n in range(1, 6):
        # FIGHT -> move menu -> B
        v.tap("a", 3, 20)
        for _ in range(30):
            if s2.move_menu_visible():
                break
            v.tick(4)
        need(s2.move_menu_visible(), "move menu")
        v.tick(30)
        if n == 1:
            snap("1_movemenu")
            log("MOVEMENU: " + " | ".join(p1.screen_text()[1:18]))
            slots("movemenu")
        if os.environ.get("BM_BROWSE"):      # move the cursor through all moves (info box redraws per move)
            for d in ("down", "down", "down", "up", "up", "up"):
                v.tap(d, 3, 20); v.tick(20)
                if n == 1 and d == "down":
                    log("INFOBOX: " + " | ".join(p1.screen_text()[7:12]))
        v.tap("b", 3, 20)
        for _ in range(30):
            if p1.battle_menu_visible():
                break
            v.tick(4)
        v.tick(30)
        slots(f"back{n}")
        ok, _ = menu_ok(f"after FIGHT/back #{n}")
        snap(f"2_back_{n}")
        if not ok:
            fails.append(f"fight-back #{n}")
            break
    log("RESULT " + ("OK" if not fails else f"BUG {fails}"))
    save(os.environ.get("BM_OUT", "bm_state"))


def back_to_menu(frames=2400):
    """After a turn: mash B/A through battle text until the main menu is back (wild may faint -> battle ends)."""
    for _ in range(frames // 20):
        v.tick(20)
        if not v.in_battle():
            return False
        if p1.battle_menu_visible():
            v.tick(40)
            if p1.battle_menu_visible():
                return True
        else:
            v.tap("a", 3, 10)
    return False


def seg_bm_moves():
    """Use each move in turn (watch the enemy not die: low-power Pikachu moves only)."""
    start()
    if os.environ.get("BM_PALLET"):
        need(p1.walk_off_robust("N", prefer_x=9, tries=8), "pallet -> route 1")
        v.tick(20)
    find_battle()
    ok, _ = menu_ok("fresh"); snap("0_fresh")
    fails = [] if ok else ["fresh"]
    order = [int(c) for c in os.environ.get("BM_ORDER", "0123")]
    for n in order:
        v.tap("a", 3, 20)
        for _ in range(30):
            if s2.move_menu_visible():
                break
            v.tick(4)
        need(s2.move_menu_visible(), "move menu")
        v.tick(20)
        for _ in range(n):
            v.tap("down", 3, 20); v.tick(10)
        v.tap("a", 3, 20)
        up = back_to_menu()
        if not up:
            log("battle ended"); break
        slots(f"after move {n}")
        ok, _ = menu_ok(f"after move #{n}")
        snap(f"3_move_{n}")
        if not ok:
            fails.append(f"move #{n}"); break
    log("RESULT " + ("OK" if not fails else f"BUG {fails}"))


def seg_bm_menus():
    """PKMN and PACK, back out with B."""
    start()
    if os.environ.get("BM_PALLET"):
        need(p1.walk_off_robust("N", prefer_x=9, tries=8), "pallet -> route 1")
        v.tick(20)
    find_battle()
    ok, _ = menu_ok("fresh"); fails = [] if ok else ["fresh"]
    for name, key in (("PKMN", "right"), ("PACK", "down"), ("PKMN2", "right")):
        for _ in range(3):
            cy, cx = M(A("wMenuCursorY")), M(A("wMenuCursorX"))
            log(f"cursor {cy},{cx}")
            break
        # move cursor from FIGHT: right -> PKMN; from PKMN: down -> RUN; so PACK = down from FIGHT
        if name == "PKMN":
            v.tap("right", 3, 15)
        elif name == "PACK":
            v.tap("left", 3, 15); v.tap("down", 3, 15)
        else:
            v.tap("up", 3, 15); v.tap("right", 3, 15)
        v.tap("a", 3, 20); v.tick(90)
        snap(f"4_{name}_open")
        log(f"{name} screen: " + " | ".join(p1.screen_text()[:12]))
        v.tap("b", 3, 20); v.tick(40)
        for _ in range(30):
            if p1.battle_menu_visible():
                break
            v.tap("b", 3, 10); v.tick(10)
        v.tick(40)
        ok, _ = menu_ok(f"after {name}/back")
        snap(f"5_{name}_back")
        if not ok:
            fails.append(name); break
    log("RESULT " + ("OK" if not fails else f"BUG {fails}"))


def to_overworld():
    start()
    for _ in range(4):
        v.tick(30)
        if not v.in_battle():
            break
    v.tick(30)


def open_start(label):
    for _ in range(3):
        v.tap("start", 6, 30); p1.settle(20)
        if s2.screen_has("紀錄"):
            break
        v.tap("b", 4, 20)
    need(p1.menu_select(label), f"start menu {label}")


def seg_save_ow():
    """Start -> 紀錄 -> 是 -> overwrite prompt; watch the info box + prompt text every frame."""
    to_overworld()
    open_start("紀錄")
    for i in range(500):
        v.tick(6)
        if v.yes_no_visible():
            break
    snap("s0_askbox"); log("SAVE ask: " + " | ".join(r for r in p1.screen_text() if r.strip()))
    v.tick(30)
    v.tap("a", 4, 0)
    seen = []
    for f in range(900):
        v.tick(2)
        txt = " | ".join(r for r in p1.screen_text() if r.strip())
        if not seen or seen[-1][1] != txt:
            seen.append((f, txt))
            if len(seen) <= 14:
                snap(f"s1_prompt{len(seen)}")
        if v.yes_no_visible() and "覆蓋" in txt:
            v.tick(30); break
    for f, t in seen:
        log(f"SAVE@{f}: {t}")
    snap("s2_overwrite")
    v.tap("a", 4, 40)
    v.tick(240)
    snap("s3_after")
    log("SAVE end: " + " | ".join(r for r in p1.screen_text() if r.strip()))


def seg_card_ow():
    """Start -> trainer card (name entry) -> page 1/2/3 with real joypad input."""
    to_overworld()
    open_start("小智")
    v.tick(60); wait_stable()
    snap("c1_card")
    log("CARD p1: " + " | ".join(r for r in p1.screen_text() if r.strip()))
    for i in (2, 3):
        v.tap("a", 4, 0); v.tick(50); wait_stable()
        snap(f"c{i}_card")
        log(f"CARD p{i}: " + " | ".join(r for r in p1.screen_text() if r.strip()))
    v.tap("b", 4, 60)


def wait_stable(frames=40, limit=60):
    """tick until the decoded screen text stays the same for `frames` frames (slow page draws)."""
    last = None
    for _ in range(limit):
        t = "\n".join(p1.screen_text())
        if t == last:
            break
        last = t
        v.tick(frames)
    v.tick(10)


def dump_maps(y0=0, y1=18, tag="MAP"):
    base, ab = v.addr("wTilemap"), v.addr("wAttrmap")
    for y in range(y0, y1):
        a = " ".join(f"{pb.memory[base+y*20+x]:02x}/{pb.memory[ab+y*20+x]:02x}" for x in range(20))
        b = " ".join(f"{pb.memory[0,0x9800+y*32+x]:02x}/{pb.memory[1,0x9800+y*32+x]:02x}" for x in range(20))
        log(f"{tag} y{y:02d} WRAM {a}")
        log(f"{tag} y{y:02d} VRAM {b}")


def vram_tile(bank, base, t):
    return bytes(pb.memory[bank, base + t * 16 + i] for i in range(16))


def dump_vram_overlap(tag):
    """Which bank-1 $9000 tiles (alt glyph ring) equal pic data in bank 0 $9000 / bank 1 $8000?"""
    b0 = {vram_tile(0, 0x9000, t): t for t in range(0x31) if any(vram_tile(0, 0x9000, t))}
    b1s = {vram_tile(1, 0x8000, t): t for t in range(0x80) if any(vram_tile(1, 0x8000, t))}
    hit = []
    for t in range(0x78):
        d = vram_tile(1, 0x9000, t)
        if not any(d):
            continue
        if d in b0:
            hit.append((t, "pic0:%02x" % b0[d]))
        elif d in b1s:
            hit.append((t, "pic1_8000:%02x" % b1s[d]))
    log(f"{tag} alt tiles equal to pic data: {hit}")


def seg_stats_ow():
    """Start -> 寶可夢 -> mon -> 能力; flip through the 3 pages and back."""
    to_overworld()
    open_start("寶可夢")
    for _ in range(40):
        v.tick(10)
        if s2.screen_has("選擇一隻"):
            break
    v.tick(40); snap("p0_party")
    for _ in range(4):
        v.tap("a", 4, 40); v.tick(30)
        if s2.screen_has("能力"):
            break
    log("PARTY menu: " + " | ".join(r for r in p1.screen_text() if r.strip()))
    need(p1.menu_select("能力"), "能力")
    wait_stable()
    for k, n in enumerate((1, 2, 3, 1, 2)):
        tag = f"p{n}" if k < 3 else f"p{n}b"
        snap(f"{tag}_stats")
        dump_vram_overlap(tag)
        slots(tag); log("altfirst=" + (str(M(A("wTWAltFirst"))) if A("wTWAltFirst") else "n/a"))
        if os.environ.get("BM_DUMP"):
            dump_maps(6, 18, f"p{n}")
        log(f"STATS p{n}: " + " | ".join(r for r in p1.screen_text() if r.strip()) + f" garbled={gc.garbled()} bgd={len(bgmap_diff())}")
        v.tap("right", 4, 0); v.tick(10); wait_stable()
    v.tap("b", 4, 0); v.tick(30); wait_stable()
    snap("p9_back")
    log("PARTY back: " + " | ".join(r for r in p1.screen_text() if r.strip()))


def seg_dbg():
    to_overworld()
    for i in range(3):
        v.tap("start", 6, 30); p1.settle(20); v.tick(30)
        slots(f"start{i}"); snap(f"dbg_start{i}")
        log("TEXT: " + " | ".join(p1.screen_text()))
        base, ab = v.addr("wTilemap"), v.addr("wAttrmap")
        for y in range(0, 12):
            log(" ".join(f"{pb.memory[base+y*20+x]:02x}" for x in range(20)) + "   " + " ".join(f"{pb.memory[ab+y*20+x]:02x}" for x in range(10, 20)))


def pal_bytes():
    out = []
    for name in ("wBGPals1", "wBGPals2", "wOBPals1", "wOBPals2"):
        a = v.addr(name)
        out.append(bytes(pb.memory[5, a + i] for i in range(64)))
    return out


def mon_colors():
    """mean RGB of the enemy pic (top right) and the player back pic (bottom left), non-white pixels."""
    import numpy as np
    a = pb.screen.ndarray[:, :, :3].astype(int)
    def region(x0, y0, x1, y1):
        r = a[y0:y1, x0:x1].reshape(-1, 3)
        r = r[(r.sum(axis=1) < 700)]
        return tuple(int(x) for x in r.mean(axis=0)) if len(r) else (255, 255, 255)
    return region(96, 8, 152, 56), region(8, 48, 72, 96)


def seg_pal():
    """Battle palettes: after every kind of action the mon colours + palette RAM must match the fresh menu.
    (test scaffolding: the wild mon's HP is raised so it survives our hits; all input is real joypad)"""
    start()
    if os.environ.get("BM_PALLET"):
        need(p1.walk_off_robust("N", prefer_x=9, tries=8), "pallet -> route 1")
        v.tick(20)
    find_battle()
    for nm in ("wEnemyMonHP", "wEnemyMonMaxHP"):
        a = v.addr(nm)
        pb.memory[a] = 0x03; pb.memory[a + 1] = 0xe7
    v.tick(30)
    ref_pal, ref_col = pal_bytes(), mon_colors()
    ab0 = v.addr("wAttrmap")
    log("PAL fresh attr rows: " + " | ".join("".join(f"{pb.memory[ab0+y*20+x]:x}" for x in range(20)) for y in range(12)))
    log("PAL fresh VRAM attr: " + " | ".join("".join(f"{pb.memory[1,0x9800+y*32+x]:x}" for x in range(20)) for y in range(12)))
    log(f"PAL fresh colors {ref_col}")
    snap("pal_fresh")
    bad = []
    def check(label):
        p, c = pal_bytes(), mon_colors()
        diff = [n for n, a, b in zip(("BGPals1", "BGPals2", "OBPals1", "OBPals2"), ref_pal, p) if a[:16] != b[:16]]  # pics only (HP-bar pals legitimately change)
        dc = max(abs(x - y) for a, b in zip(ref_col, c) for x, y in zip(a, b))
        log(f"PAL {label}: colors {c} (max diff {dc}) pal-ram diffs {diff}")
        if diff:
            for n, a, b in zip(("BGPals1", "BGPals2", "OBPals1", "OBPals2"), ref_pal, p):
                if a[:16] != b[:16]:
                    log(f"PAL   {n} fresh {a[:16].hex()} now {b[:16].hex()}")
        ab = v.addr("wAttrmap")
        log("PAL   attr rows: " + " | ".join("".join(f"{pb.memory[ab+y*20+x]:x}" for x in range(20)) for y in range(12)))
        log("PAL   VRAM attr: " + " | ".join("".join(f"{pb.memory[1,0x9800+y*32+x]:x}" for x in range(20)) for y in range(12)))
        log(f"PAL   hCGBPalUpdate={M(A('hCGBPalUpdate'))} enemymove={M(A('wCurEnemyMove'))} playermove={M(A('wCurPlayerMove'))} wBGP={M(A('wBGP')):02x} rBGP={pb.memory[0xff47]:02x}")
        snap("pal_" + label.replace(" ", "_"))
        if dc > 40 or diff:
            bad.append(label)
    for name, key in (("PKMN", "right"), ("PACK", "down")):
        if name == "PKMN":
            v.tap("right", 3, 15)
        else:
            v.tap("left", 3, 15); v.tap("down", 3, 15)
        v.tap("a", 3, 20); v.tick(90)
        for _ in range(30):
            if p1.battle_menu_visible():
                break
            v.tap("b", 3, 10); v.tick(10)
        v.tick(60)
        check(f"after {name}")
    order = os.environ.get("BM_ORDER", "0123")
    v.tap("up", 3, 15); v.tap("left", 3, 15); v.tick(20)
    for n in [int(c) for c in order]:
        v.tap("a", 3, 20)
        for _ in range(30):
            if s2.move_menu_visible():
                break
            v.tick(4)
        v.tick(20)
        for _ in range(n):
            v.tap("down", 3, 20); v.tick(10)
        v.tap("a", 3, 20)
        # sample colours during the animation as well
        samples = []
        for _ in range(60):
            v.tick(20)
            samples.append(mon_colors())
            if p1.battle_menu_visible():
                v.tick(40)
                if p1.battle_menu_visible():
                    break
            else:
                v.tap("a", 3, 10)
        if not v.in_battle():
            log("battle ended"); break
        log(f"PAL move {n} anim colour samples: {sorted(set(samples))[:6]} ...")
        check(f"after move {n}")
    log("RESULT " + ("OK" if not bad else f"PALETTE BUG {bad}"))


if __name__ == "__main__":
    globals()[sys.argv[1]]()
