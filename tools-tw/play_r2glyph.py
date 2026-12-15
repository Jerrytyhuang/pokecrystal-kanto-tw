#!/usr/bin/env python3
"""Round-2 glyph / palette repro (task 2026-12-15, owner [pt142u]).

Real joypad input only (save = an in-game save made on Route 4, KTW_RAM).  A per-frame LCD
watcher runs during every segment:
  * swap:  a glyph cell on the LCD (VRAM BG map + VRAM tile pixels) that showed a known
           hanzi turns into something else while its BG-map entry (tile id + bank) is unchanged
           (= the slot / its tiles were overwritten under a visible cell: cases A, C, E)
  * badkey: glyph_check.garbled(): a cell whose cached owner key does not match VRAM (case B)
  * pal7:  a non-text cell (pic / HUD tile) shown with BG palette 7 (the lavender text-box
           palette) on the LCD, i.e. a blue/lavender flash (case D)
usage: KTW_RAM=route4.sav play_r2glyph.py SEGMENT   (env R2_TAG = shot prefix)
"""
from __future__ import annotations
import os, sys
import play_slice2 as s2
from play_slice2 import v, pb, p1, need, log, mash_text
import glyph_check as gc

M, A = s2.M, s2.A
TAG = os.environ.get("R2_TAG", "r2")
EV = []            # (frame, kind, detail)
SHOTS = [0]
_state = {}
_on = [False]
_orig_tick = v.tick


_DEC = {}


def _decode(raw):
    """64 bytes (4 tiles TL TR BL BR) -> font char, ' ' for blank, None if not a glyph."""
    ch = _DEC.get(raw, 0)
    if ch != 0:
        return ch
    ink = set()
    for k, (ox, oy) in enumerate(((0, 0), (8, 0), (0, 8), (8, 8))):
        for r in range(8):
            lo, hi = raw[k * 16 + 2 * r], raw[k * 16 + 2 * r + 1]
            m = lo | hi
            for c in range(8):
                if m >> (7 - c) & 1:
                    ink.add((ox + c, oy + r))
    ch = " " if not ink else gc._rev().get(gc._norm(ink))
    _DEC[raw] = ch
    return ch


def _vram():
    bg = pb.memory[0, 0x9800:0x9800 + 32 * 18]
    at = pb.memory[1, 0x9800:0x9800 + 32 * 18]
    t0 = pb.memory[0, 0x8000:0x9800]
    t1 = pb.memory[1, 0x8000:0x9800]
    return bg, at, t0, t1


def _cells():
    """{(x, y): (tile, bank, char)} for the 2x2 glyph cells of the LCD BG map."""
    bg, at, t0, t1 = _vram()
    out = {}
    for y in range(17):
        for x in range(19):
            t, a = bg[y * 32 + x], at[y * 32 + x]
            bank = 1 if a & 8 else 0
            ring = (bank == 0 and 0x80 <= t < 0xE0) or (bank == 1 and t < 0x78)
            if not ring or t % 4 or bg[y * 32 + x + 1] != t + 1 or bg[(y + 1) * 32 + x] != t + 2:
                continue
            base = (0x1000 if t < 0x80 else 0) + t * 16
            src = t1 if bank else t0
            out[(x, y)] = (t, bank, _decode(bytes(src[base:base + 64])))
    return out, bg, at


def _pal7(bg, at):
    bad = []
    for y in range(18):
        for x in range(20):
            t, a = bg[y * 32 + x], at[y * 32 + x]
            # $75 = the font's ellipsis "……" (battle text 效果不太理想……), $7f = space
            if (a & 7) == 7 and not (a & 8) and t < 0x79 and t not in (0x75, 0x7f):
                bad.append((x, y, t))
    return bad


def _keys_bad(cells):
    """cells whose slot owner key is a known hanzi but the LCD pixels show something else"""
    k2c = p1.key_to_char()
    g = v.addr("wTWSlotGlyph")
    raw = pb.memory[2, g:g + 108]
    mode = p1.alt_mode()
    bad = []
    for (x, y), (t, bank, ch) in cells.items():
        sl = p1._slot_of(t, 8 if bank else 0, mode)
        if sl is None:
            continue
        key = raw[2 * sl] | raw[2 * sl + 1] << 8
        want = k2c.get(key & 0x7fff)
        if want and not key & 0x8000 and ch != want and {want, ch} != {"一", "—"}:
            bad.append((x, y, want, ch))
    return bad


_TM = {}


def _bank_miss():
    """cells whose wAttrmap says VRAM bank 1 (a bank-1 glyph) while the LCD shows the same tile id
    from bank 0 (the 逃走 HP-bar pieces, the overworld bold 'EF/GH' letters)"""
    if not _TM:
        _TM["t"], _TM["a"] = v.addr("wTilemap"), v.addr("wAttrmap")
    tm = pb.memory[_TM["t"]:_TM["t"] + 360]
    am = pb.memory[_TM["a"]:_TM["a"] + 360]
    base = (pb.memory[0xFFD6] | pb.memory[0xFFD7] << 8)
    mb = base & 0xFC00
    m0 = pb.memory[0, mb:mb + 0x3FF] + [pb.memory[0, mb + 0x3FF]]
    m1 = pb.memory[1, mb:mb + 0x3FF] + [pb.memory[1, mb + 0x3FF]]
    bad = []
    for y in range(18):
        for x in range(20):
            i = y * 20 + x
            if not am[i] & 8 or tm[i] >= 0x78:
                continue
            off = (base - mb + y * 32 + x) & 0x3FF
            if m0[off] == tm[i] and not m1[off] & 8:
                bad.append((x, y, tm[i]))
    return bad


def watch_frame():
    f = pb.frame_count
    cells, bg, at = _cells()
    prev = _state.get("cells", {})
    for k, (t, bank, ch) in cells.items():
        p = prev.get(k)
        if p and p[0] == t and p[1] == bank and p[2] not in (None, " ") and ch != p[2]:
            EV.append((f, "swap", (k, p[2], ch)))
    _state["cells"] = cells
    if v.in_battle():
        b = _pal7(bg, at)
        if b:
            EV.append((f, "pal7", b[:4] + [len(b)]))
    bm = _bank_miss()
    if bm:
        EV.append((f, "bankmiss", bm[:4] + [len(bm)]))
    if f % 4 == 0:
        kb = _keys_bad(cells)
        if kb:
            EV.append((f, "badkey", kb[:4]))
    if EV and EV[-1][0] == f and SHOTS[0] < 60:
        SHOTS[0] += 1
        v.shot(f"{TAG}_ev{SHOTS[0]:02d}_{EV[-1][1]}")
        print("   EV", SHOTS[0], EV[-1], flush=True)


def tick(n=1):
    if not _on[0]:
        return _orig_tick(n)
    for _ in range(n):
        pb.tick(1, True)
        watch_frame()


v.tick = tick


def report(label):
    kinds = {}
    for f, k, d in EV:
        kinds[k] = kinds.get(k, 0) + 1
    log(f"R2 {label}: events {kinds}")
    for e in EV[:25]:
        log(f"   {e}")
    return kinds


def start():
    import play_surfpika as sp
    sp.continue_game()
    v.tick(30)
    for _ in range(20):   # the continue info box may still be up (slower draw)
        if not (s2.screen_has("主角") or s2.screen_has("時間")):
            break
        v.tap("a", 4, 30)
    v.tick(60)


def walk_cerulean_rival():
    import play_round1 as r1
    for _ in range(4):
        if r1.where()[0] == r1.key("CERULEAN_CITY"):
            break
        p1.walk_off_robust("E", tries=6)
    need(v.wait_map(*r1.key("CERULEAN_CITY"), timeout=300), f"cerulean, at {v.loc()}")
    v.tick(60)
    for _ in range(5):
        if v.walk_to(20, 7, timeout_repath=8) and r1.where()[1:] == (20, 7):
            break
        if v.in_battle() or not p1.script_idle():
            break
        v.tick(90)
    v.hold("up", 6)


def battle_turns(max_turns=12):
    """Rival battle with real input: every turn open FIGHT, move the cursor through all moves
    (move-info box redraws), back out once, FIGHT again, use move 0."""
    turn = 0
    idle = [0]
    while v.in_battle() and turn < max_turns:
        if p1.battle_menu_visible():
            v.tick(10)
            if not p1.battle_menu_visible():
                continue
            for _ in range(120):
                if s2.screen_has("逃走"):
                    break
                v.tick(2)
            v.tick(10)
            turn += 1
            v.shot(f"{TAG}_t{turn:02d}_menu")
            v.tap("up", 3, 10); v.tap("left", 3, 10)
            v.tap("a", 3, 30)                       # FIGHT
            for _ in range(3):
                v.tap("down", 3, 20)                  # info box redraw per move
            v.shot(f"{TAG}_t{turn:02d}_moves")
            v.tap("b", 3, 40)                         # back to the main menu
            v.shot(f"{TAG}_t{turn:02d}_back")
            if turn == 1 and os.environ.get("R2_SAVE_STATE"):
                with open(os.environ["R2_SAVE_STATE"], "wb") as fh:
                    pb.save_state(fh)
            for _ in range(120):                      # menu back up
                if p1.battle_menu_visible() and s2.screen_has("逃走"):
                    break
                v.tick(2)
            v.tick(10)
            v.tap("up", 3, 10); v.tap("left", 3, 10)
            v.tap("a", 3, 30)                         # FIGHT again
            for _ in range(60):
                if s2.screen_has("摔打"):
                    break
                v.tick(2)
            pp = [v.rd(A("wBattleMonPP") + i) & 0x3F for i in range(4)]
            k = next((i for i in range(4) if pp[i]), 0)
            for _ in range(8):                        # the move list wraps around
                if v.rd(A("wMenuCursorY")) == k + 1:
                    break
                v.tap("up", 3, 15)
            v.tap("a", 3, 10)                         # use the first move with PP left
        else:
            if s2.screen_has("派出"):                 # case A: trainer send-out, shoot densely
                so = _state.setdefault("so", [0])
                for _ in range(40):
                    if not s2.screen_has("派出") or so[0] >= 120:
                        break
                    v.shot(f"{TAG}_so{so[0]:03d}")
                    so[0] += 1
                    v.tick(3)
            if s2.screen_has("摔打"):
                v.tap("b", 3, 20)                     # stray move list (no PP etc.)
            elif s2.screen_has("是") and v.yes_no_visible():
                v.tap("b", 3, 20)                     # "switch Pokemon?" -> no
            else:
                v.tap("a", 3, 10)
            v.tick(6)
            idle[0] += 1
            if idle[0] % 40 == 0:
                v.shot(f"{TAG}_idle{idle[0]:04d}")


def seg_rival():
    if os.environ.get("R2_LOAD_STATE"):
        with open(os.environ["R2_LOAD_STATE"], "rb") as fh:
            pb.load_state(fh)
        _on[0] = True
    else:
        start()
        walk_cerulean_rival()
        _on[0] = True
        for _ in range(300):
            if v.in_battle():
                break
            v.tap("a", 3, 10)
        need(v.in_battle(), "rival battle started")
        for i in range(90):                      # intro + send-out (case A)
            v.tick(5)
            v.shot(f"{TAG}_intro{i:02d}")
            if p1.battle_menu_visible() and s2.screen_has("逃走"):
                break
            if i % 6 == 5:
                v.tap("a", 3, 2)
        if os.environ.get("R2_INTRO_ONLY"):
            report("intro")
            return
    battle_turns(int(os.environ.get("R2_TURNS", "25")))
    report("battle")
    n = len(EV)
    # after-battle rival dialogue (case B): advance slowly, shooting each page
    for i in range(60):
        v.tick(30)
        if p1.script_idle() and not v.in_battle() and i > 10:
            break
        v.shot(f"{TAG}_after{i:02d}")
        v.tap("a", 3, 10)
    del EV[:n]
    report("after battle")
    if os.environ.get("R2_BRIDGE"):
        # case B, second place in the user's video: Nugget Bridge (Route 24) first trainer
        n = len(EV)
        import play_round1 as r1
        for _ in range(3):
            if r1.where()[0] != r1.key("CERULEAN_CITY"):
                break
            p1.walk_off_robust("N", tries=6)
        log(f"bridge: at {v.loc()}")
        for i in range(120):
            v.hold("up", 8)
            if not p1.script_idle() or v.in_battle():
                break
        for i in range(40):
            v.tick(20)
            v.shot(f"{TAG}_bridge{i:02d}")
            if v.in_battle():
                break
            v.tap("a", 3, 6)
        del EV[:n]
        report("bridge")
        if v.in_battle():
            n = len(EV)
            battle_turns(15)
            del EV[:n]
            report("bridge battle")



def seg_diag():
    import play_surfpika as sp
    for i in range(200):
        pb.button("start", 4); v.tick(20)
        if s2.screen_has("繼續"):
            break
    v.shot(f"{TAG}_d0")
    v.tap("a", 4, 60)
    for i in range(12):
        v.tick(30)
        v.shot(f"{TAG}_d{i+1:02d}")
        log(f"d{i+1} loc={v.loc()} pc={pb.register_file.PC:04x}")
        v.tap("a", 4, 20)



def seg_diag2():
    start()
    log(f"after start loc={v.loc()}")
    v.shot(f"{TAG}_w0")
    for i in range(10):
        v.hold("right", 16)
        v.shot(f"{TAG}_w{i+1:02d}")
        log(f"w{i+1} loc={v.loc()} pc={pb.register_file.PC:04x}")



def seg_diag3():
    for i in range(200):
        pb.button("start", 4); v.tick(20)
        if s2.screen_has("繼續"):
            break
    v.tap("a", 4, 60)
    for i in range(6):
        v.tick(20)
        log(f"i{i} loc={v.loc()} party={M(A('wPartyCount'))} time={s2.screen_has('時間')} idle={p1.script_idle()}")
        log(" | ".join(r for r in p1.screen_text() if r.strip()))
        v.tap("a", 4, 20)



def seg_diag4():
    for i in range(200):
        pb.button("start", 4); v.tick(20)
        if s2.screen_has("繼續"):
            break
    v.tap("a", 4, 1)
    last = None
    for f in range(150):
        v.tick(1)
        t = "".join(r.strip() for r in p1.screen_text() if r.strip())
        if t != last:
            log(f"f{f} bgmode={M(0xffd4)} valid={M(A('wTWLcdValid'))} {t}")
            last = t



def seg_prof():
    syms = {}
    for line in open(os.environ["KTW_ROM"].replace(".gbc", ".sym")):
        p = line.split()
        if len(p) == 2 and ":" in p[0]:
            b, a = p[0].split(":")
            syms[p[1]] = (int(b, 16), int(a, 16))
    rec = []
    def mk(name):
        def cb(_):
            rec.append((name, pb.frame_count, pb.memory[0xFF44], pb.memory[0xFFD4]))
        return cb
    for n in ["TW_LcdScan", "TW_LcdScan.attrs", "TW_LcdScan.mark", "TW_AtomicBGTransfer", "TW_AllocSlot", "TW_PicFramesBegin"]:
        if n in syms:
            b, a = syms[n]
            pb.hook_register(b, a, mk(n), None)
    for i in range(200):
        pb.button("start", 4); v.tick(20)
        if s2.screen_has("繼續"):
            break
    v.tap("a", 4, 1)
    for f in range(200):
        v.tick(1)
    for r in rec[:80]:
        log(str(r))
    log(f"total {len(rec)}")



def seg_evo():
    """Case E (the user's dex_a/dex_b = the evolution screen): Ivysaur L31 + Rare Candy
    (WRAM poked after Continue; the rest is real joypad input)."""
    start()
    W = lambda a, x: v.wr(a, x) if hasattr(v, "wr") else None
    for a, x in ((A("wNumItems"), 1), (A("wItems"), 0x20), (A("wItems") + 1, 1), (A("wItems") + 2, 0xFF),
                 (A("wPartySpecies"), 2), (A("wPartyMon1Species"), 2), (A("wPartyMon1Level"), 31),
                 (A("wPartyMon1Species") + 1, 0)):
        pb.memory[1, a] = x
    v.tick(30)
    _on[0] = True
    p1.settle(20)
    v.tap("start", 4, 30); p1.settle(10)
    need(p1.pack_from_start(), "start menu: pack")
    p1.settle(30)
    s2._bag_cursor_to_item(0x20, "rare candy")
    ok = False
    for _ in range(3):
        v.tap("a", 4, 30); p1.settle(10)
        if p1.menu_select("使用", max_moves=4):
            ok = True
            break
    need(ok, "bag: use")
    p1.settle(40)
    s2.menu_cursor_to(1)
    v.tap("a", 4, 20)
    for i in range(70):
        v.tick(20)
        v.shot(f"{TAG}_evo{i:02d}")
        if i % 3 == 2:
            v.tap("a", 3, 4)
        if M(A("wPartyMon1Species")) == 3 and i > 30 and p1.script_idle():
            pass
    report("evolution")
    log(f"species now {M(A('wPartyMon1Species'))}")


if __name__ == "__main__":
    globals()[sys.argv[1]]()
