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

if __name__ == "__main__":
    globals()[sys.argv[1]](*sys.argv[2:])
    if p1.NAME_FAIL:
        print("NAME FAIL:", p1.NAME_FAIL)
    if p1.CLIPPED:
        print("CLIPPED glyph cells:", p1.CLIPPED)
    if p1.MIXED:
        print("MIXED small digits beside glyphs (review):", p1.MIXED)
    if p1.ORPHANS:
        print("ORPHAN tiles:", p1.ORPHANS)
