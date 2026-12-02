#!/usr/bin/env python3
"""Battle HUD survey: Continue a pre-gym .sav (KTW_RAM), walk into the Pewter
gym with the joypad and fight the camper.  Nicknames are poked into WRAM
before each turn (cosmetic layout probe only) so the HUDs show 2-5 glyph names.
   survey_battle.py hud"""
import os, sys
import play_slice2 as ps2
import survey_ui as su
v, pb, p1 = ps2.v, ps2.pb, ps2.p1
NAMES = [("皮皮", "沙奈朵"), ("皮卡丘伊", "妙蛙種子"), ("皮卡丘伊布", "三合一磁怪"), ("三隻", "迷你龍"), ("丘", "拉普拉斯")]

def hud():
    su.boot_continue()
    print("entering gym", flush=True)
    ps2.enter_door(16, 17, "PEWTER_GYM")
    print("in gym", v.loc(), flush=True)
    v.tick(30)
    for tgt in ((3, 12), (3, 10), (3, 9), (3, 8), (3, 7)):
        v.walk_to(*tgt, timeout_repath=6)
        if v.in_battle():
            break
        v.tick(20)
    print("walked", v.loc(), v.in_battle(), flush=True)
    for _ in range(600):
        if v.in_battle() and p1.battle_menu_visible():
            break
        v.tap("a", 4, 20)
    v.tick(30)
    print("menu", p1.battle_menu_visible(), flush=True)
    v.shot("b_menu0")
    # real (unpoked) names: the HUD must show the table name of each species
    import re, pathlib
    tbl = re.findall(r'dname "([^"]*)"', (pathlib.Path(__file__).resolve().parents[1] / "data/pokemon/names.asm").read_text(encoding="utf-8"))
    for lbl, addr in (("enemy", "wEnemyMonSpecies"),):  # the player mon shows its nickname
        sp = pb.memory[v.addr(addr)]
        want = tbl[sp - 1]
        have = p1.screen_has(want)
        print(f"real {lbl} name: species {sp} want {want!r} on screen: {have}", flush=True)
        if not have:
            p1.NAME_FAIL.append((lbl, sp, want))
    v.shot("b_real_names")
    for i, (pn, en) in enumerate(NAMES):
        if not p1.battle_menu_visible():
            break
        su.poke_name(v.addr("wBattleMonNickname"), pn)
        su.poke_name(v.addr("wEnemyMonNickname"), en)
        v.tap("a", 4, 40); v.tick(20)       # FIGHT
        v.tick(60)
        v.tap("down", 4, 20); v.tap("down", 4, 20); v.tap("a", 4, 40)   # Double Team
        for j in range(900):
            v.tap("b" if j % 2 else "a", 4, 25)
            if not v.in_battle() or (p1.battle_menu_visible() and j > 12):
                break
        v.tick(60)
        v.shot(f"b_hud{i}"); p1.dump_screen(f"b_hud{i}")
        print("shot", i, pn, en, flush=True)


def shop():
    su.boot_continue()
    ps2.enter_door(23, 17, "PEWTER_MART")
    for _ in range(4):
        v.hold("up", 16); v.tick(8)
    v.hold("left", 16); v.tick(8)
    v.hold("left", 3); v.tick(8)
    print("at", v.loc(), flush=True)
    v.tap("a", 4, 60)
    for i in range(12):
        v.tick(50)
        v.shot(f"s_{i}")
        if p1.screen_has("買") and p1.screen_has("賣"):
            break
        v.tap("a", 4, 20)
    su.S("s_menu")
    v.tap("a", 4, 60); v.tick(60); su.S("s_buy_list")
    v.tap("a", 4, 60); v.tick(60); su.S("s_qty")
    v.tap("up", 4, 30); v.tick(30); su.S("s_qty2")
    for _ in range(6):
        v.tap("b", 4, 40)
    v.tick(60); su.S("s_after_b")
    # sell side: B out to the menu, pick 賣
    v.tap("down", 4, 20); v.tap("a", 4, 60); v.tick(60); su.S("s_sell_list")
    v.tap("a", 4, 60); v.tick(60); su.S("s_sell_qty")
    for _ in range(6):
        v.tap("b", 4, 40)



# Player back pic is a 6x6 at tile (2,6); enemy front pic is 7x7 at (12,0).
BACK_BOX = (16, 48, 64, 96)
FRONT_BOX = (96, 0, 152, 56)


def _attr_pals(x, y, w, h):
    base = v.addr("wAttrmap")
    pals = []
    for r in range(h):
        pals.append([pb.memory[base + (y + r) * 20 + x + c] & 7 for c in range(w)])
    flat = [p for row in pals for p in row]
    return pals, sorted(set(flat))


def report_pics(tag, expect_back=True):
    bp, bset = _attr_pals(2, 6, 6, 6)
    fp, fset = _attr_pals(12, 0, 7, 7)
    bn = p1.colourful(*BACK_BOX)
    fn = p1.colourful(*FRONT_BOX)
    print(f"  [{tag}] back pals={bset} color={bn}  front pals={fset} color={fn}", flush=True)
    base = v.addr("wAttrmap")
    print(f"    attrmap pals {tag}:", flush=True)
    for r in range(18):
        row = [pb.memory[base + r * 20 + c] & 7 for c in range(20)]
        print("    " + "".join(str(x) for x in row), flush=True)
    v.shot(f"bp_{tag}")
    if expect_back and bn < 200:
        p1.COLOUR_FAIL.append((f"player back pic {tag}", bn))
    if expect_back and (7 in bset and 0 not in bset):
        p1.COLOUR_FAIL.append((f"player back pic attrs pal7 {tag}", bset))
    return bn, bset


def _to_menu_cursor(want, taps=8):
    for _ in range(taps):
        cy, cx = pb.memory[v.addr("wMenuCursorY")], pb.memory[v.addr("wMenuCursorX")]
        if (cy, cx) == want:
            return True
        if cy != want[0]:
            v.tap("up" if cy > want[0] else "down", 3, 8)
        else:
            v.tap("left" if cx > want[1] else "right", 3, 8)
    return False


def backpic():
    """Joypad survey of the player back-pic palette at several battle points."""
    # play_slice2 installs an auto-fighter; this survey must drive the battle itself.
    def _hold_battle(*a, **k):
        return False
    v.handle_battle = p1.handle_battle = ps2.v.handle_battle = ps2.fight_battle = _hold_battle
    import verify_slice1 as _vs
    _vs.handle_battle = _hold_battle
    su.boot_continue()
    nparty = pb.memory[v.addr("wPartyCount")]
    print("party", nparty, "entering gym", flush=True)
    ps2.enter_door(16, 17, "PEWTER_GYM")
    v.tick(30)
    saw_battle = False
    for tgt in ((3, 12), (3, 10), (3, 9), (3, 8), (3, 7), (3, 6)):
        if v.in_battle():
            break
        v.walk_to(*tgt, timeout_repath=6)
        v.tick(10)
    # Battle start / send-out: sample until the command menu appears
    for i in range(800):
        if v.in_battle() and not saw_battle:
            saw_battle = True
            report_pics("battle_start", expect_back=False)
        if saw_battle and i % 8 == 0 and not p1.battle_menu_visible():
            report_pics(f"sendout_{i}", expect_back=False)
        if p1.battle_menu_visible():
            v.tick(20)
            report_pics("after_sendout_menu")
            break
        v.tap("a", 3, 10)
    else:
        print("never reached battle menu", flush=True)
        return

    # Open the bag and return without using an item
    if not _to_menu_cursor((2, 1)):
        print("could not reach bag cursor", flush=True)
    else:
        v.tap("a", 4, 40)
        for _ in range(80):
            if not p1.battle_menu_visible():
                break
            v.tick(4)
        v.tick(40)
        v.shot("bp_bag")
        for _ in range(80):
            if p1.battle_menu_visible():
                break
            v.tap("b", 4, 20)
        v.tick(30)
        report_pics("after_bag")

    # Use a move, wait for the menu to come back
    if _to_menu_cursor((1, 1)):
        v.tap("a", 4, 30)
        for _ in range(40):
            if not p1.battle_menu_visible():
                break
            v.tick(4)
        v.tap("a", 4, 30)  # first move
        for j in range(600):
            if p1.battle_menu_visible() and j > 20:
                v.tick(20)
                report_pics("after_move")
                break
            v.tap("b" if j % 2 else "a", 3, 10)
        else:
            print("menu did not return after move", flush=True)

    # Switch if we have another party mon
    if nparty >= 2 and p1.battle_menu_visible():
        if _to_menu_cursor((1, 2)):
            v.tap("a", 4, 40)
            for _ in range(80):
                if p1.screen_has("取消") or p1.screen_has("切換"):
                    break
                v.tick(4)
            v.shot("bp_party")
            v.tap("down", 4, 20)
            v.tap("a", 4, 30)
            for _ in range(40):
                v.tap("a", 3, 12)
                if not p1.screen_has("切換") and v.in_battle():
                    break
            for j in range(800):
                if p1.battle_menu_visible() and j > 30:
                    v.tick(20)
                    report_pics("after_switch")
                    break
                v.tap("a", 3, 10)
            else:
                print("menu did not return after switch", flush=True)
    else:
        print("skip switch: party count", nparty, flush=True)

if __name__ == "__main__":
    globals()[sys.argv[1]](*sys.argv[2:])
    if p1.COLOUR_FAIL:
        print("COLOUR FAIL:", p1.COLOUR_FAIL)
    if p1.NAME_FAIL:
        print("NAME FAIL:", p1.NAME_FAIL)
    if p1.CLIPPED:
        print("CLIPPED glyph cells:", p1.CLIPPED)
    if p1.MIXED:
        print("MIXED small digits beside glyphs (review):", p1.MIXED)
    if p1.ORPHANS:
        print("ORPHAN tiles:", p1.ORPHANS)
