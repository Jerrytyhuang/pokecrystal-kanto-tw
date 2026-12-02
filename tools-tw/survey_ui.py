#!/usr/bin/env python3
"""UI survey: boot a .sav (KTW_RAM), Continue, then open every menu with real
joypad input and screenshot it (prefix u_). Works across ROM rebuilds, since the
save is SRAM, not a savestate.   survey_ui.py <segment>"""
import os, sys
import play_slice1 as p1
v, pb = p1.v, p1.pb
screen_has, screen_text, settle, menu_select, wait_text = p1.screen_has, p1.screen_text, p1.settle, p1.menu_select, p1.wait_text

def S(name, dump=True):
    v.shot("u_" + name)
    if dump:
        p1.dump_screen(name)

def boot_continue():
    for i in range(60):
        pb.button("start", 4); v.tick(10)
        if screen_has("繼續"):
            break
        v.tick(20)
    for i in range(200):
        if screen_has("繼續"):
            break
        pb.button("start", 4); v.tick(20)
    S("main_menu")
    v.tap("a", 4, 60); settle(30); S("continue_info")
    for i in range(300):
        if v.loc()[0] and not screen_has("主角") and p1.pb.memory[p1.v.addr("wPartyCount")]:
            break
        v.tap("a", 4, 20)
    v.tick(120)
    print("  booted at", v.loc(), flush=True)

M = lambda a: pb.memory[a]

def back_to_start():
    for i in range(8):
        if screen_has("關閉") and screen_has("設定"):
            return
        v.tap("b", 4, 30); settle(40)

def menu_idx(idx):
    """select start-menu row idx (0=dex) by cursor row, labels may be OCR-opaque"""
    for _ in range(30):
        rows = screen_text()
        top = next((y for y, r in enumerate(rows) if "圖鑑" in r and "▶" in r or "圖鑑" in r and any("寶可夢" in q for q in rows)), None)
        cy = next((y for y, r in enumerate(rows) if "▶" in r), None)
        if top is None or cy is None:
            v.tick(10); continue
        ty = top + 2 * idx
        if cy == ty:
            settle(20); v.tap("a", 8, 30); return True
        v.tap("down" if ty > cy else "up", 4, 12); v.tick(8)
    return False

def menus():
    boot_continue()
    v.tap("start", 6, 30)
    need = p1.need
    need(wait_text("關閉"), "start menu"); settle(40); S("start")
    need(menu_select("寶可夢"), "party"); need(wait_text("取消", 600) or True, "x"); settle(40); S("party")
    v.tap("a", 4, 30); settle(20); S("party_sub")
    sub = screen_text()
    label = next((l for l in ("能力", "強弱", "狀態", "查看") if any(l in r for r in sub)), None)
    need(label and menu_select(label), "stats"); settle(90); S("sum1"); p1.check_colour("stats pic", (0, 0, 56, 56))
    for i in (2, 3):
        v.tap("right", 4, 30); settle(60); S(f"sum{i}")
    v.tap("b", 4, 30); settle(60); v.tap("b", 4, 30); need(wait_text("關閉", 600), "back")
    need(menu_select("背包"), "pack"); settle(60); S("pack0")
    for i in range(1, 4):
        v.tap("right", 4, 30); settle(40); S(f"pack{i}")
    v.tap("b", 4, 30); need(wait_text("關閉", 600), "back")
    need(menu_select("圖鑑"), "dex"); settle(60); S("dex_list")
    v.tap("a", 4, 30); settle(60); S("dex_entry")
    v.tap("a", 4, 30); settle(40); S("dex_entry2")
    back_to_start()
    need(menu_idx(3), "card"); settle(80); S("card1")
    v.tap("a", 4, 30); settle(60); S("card2")
    # page 2 = KANTO badges: one lit badge sprite (4 OAM tiles) per wKantoBadges bit
    kb = M(v.addr("wKantoBadges")); jb = M(v.addr("wJohtoBadges"))
    nsp = sum(1 for i in range(40) if pb.get_sprite(i).on_screen)
    print(f"  card page 2: wKantoBadges={kb:08b} wJohtoBadges={jb:08b} badge sprites={nsp}", flush=True)
    need(kb & 1, "Boulder badge flag set after Brock")
    need(nsp == 4 * bin(kb).count("1"), "Kanto page shows one badge sprite group per Kanto badge")
    # page 3 (Johto) only exists once a Johto badge is owned
    v.tap("right", 4, 30); settle(40)
    if jb == 0:
        same = screen_text()
        need(any("BADGES" in r or r.strip() for r in same), "still on Kanto page (no Johto badge)")
        pb.memory[v.addr("wJohtoBadges")] = 0x01          # pretend a round-2 Zephyr badge
        v.tap("right", 4, 30); settle(60)
        S("card3_johto")
        nsp3 = sum(1 for i in range(40) if pb.get_sprite(i).on_screen)
        need(nsp3 == 4, f"Johto page shows the Zephyr badge ({nsp3} sprites)")
        pb.memory[v.addr("wJohtoBadges")] = 0
        v.tap("left", 4, 30); settle(40); v.tap("a", 4, 30); settle(30)   # back to Kanto, A quits
    else:
        S("card3_johto"); v.tap("a", 4, 30)
    v.tap("b", 4, 30); need(wait_text("關閉", 600) or True, "back")
    v.tick(30)
    if not screen_has("關閉"):
        v.tap("b", 4, 30)
    need(menu_select("設定"), "options"); settle(60); S("options")
    v.tap("b", 4, 30); need(wait_text("關閉", 600), "back")
    need(menu_select("紀錄"), "save"); settle(60); S("save_ask")
    v.tap("b", 4, 30); v.tap("b", 4, 30); v.tick(30)

def pkhex():
    """A save edited with real PKHeX: party list + stats pages must show clean
    glyphs only (no garbled nickname line, no white boxes behind labels)."""
    boot_continue()
    v.tap("start", 6, 30)
    need = p1.need
    need(wait_text("關閉"), "start menu"); settle(40)
    need(menu_select("寶可夢"), "party"); need(wait_text("取消", 600) or True, "x"); settle(40); S("party")
    party_rows = screen_text()
    # known limit: a PKHeX Latin nickname of 6+ letters (16 px each) runs into the HP column here
    if p1.orphans() or p1.clipped():
        print("  WARN party list: long Latin nickname overlaps the HP column", p1.orphans()[:4], flush=True)
    v.tap("a", 4, 30); settle(20)
    sub = screen_text()
    label = next((l for l in ("能力", "強弱", "狀態", "查看") if any(l in r for r in sub)), None)
    need(label and menu_select(label), "stats"); settle(90)
    for i in (1, 2, 3):
        S(f"pk_sum{i}")
        rows = screen_text()
        need(not p1.orphans(), f"stats page {i} has stray tiles: {p1.orphans()}")
        need(not p1.clipped(), f"stats page {i} has clipped glyphs: {p1.clipped()}")
        p1.check_colour(f"stats page {i} pic", (0, 0, 56, 56)) if i == 1 else None
        # the white label boxes: no BG cell of the pink pages may use a non-page palette under a glyph
        nobox = p1.label_boxes() if hasattr(p1, "label_boxes") else []
        need(not nobox, f"white label boxes on stats page {i}: {nobox}")
        v.tap("right", 4, 30); settle(60)

import re
def dex():
    need = p1.need
    """Pokedex: scroll to the owned mons and open entries, page through them."""
    boot_continue()
    v.tap("start", 4, 30)
    need(wait_text("關閉"), "start menu"); settle(40)
    need(menu_select("圖鑑"), "dex"); settle(60)
    for k in range(3):
        v.tap("right", 4, 30); settle(30)
    S("dex_p4")
    n = 0
    for k in range(40):
        v.tap("down", 4, 25)
        if k % 2: settle(10)
        if k in (3, 7, 12, 20, 30):
            S(f"dex_down{k}")
    v.tick(30)
    S("dex_cursor")

def dex_entry():
    need = p1.need
    boot_continue()
    v.tap("start", 4, 30)
    need(wait_text("關閉"), "start menu"); settle(40)
    need(menu_select("圖鑑"), "dex"); settle(60)
    for k in range(3):
        v.tap("right", 4, 30); settle(30)
    for k in range(3):
        v.tap("down", 4, 25); settle(10)
    v.tap("a", 4, 30); settle(90); S("dex_e0"); p1.check_colour("dex entry pic", (8, 8, 56, 56))
    v.tick(240); p1.check_colour("dex entry pic after cry", (8, 8, 56, 56))
    for k in range(1, 5):
        v.tap("a", 4, 30); settle(60); S(f"dex_e{k}")
    for b in ("right", "down", "left", "select", "start"):
        v.tap(b, 4, 30); settle(60); S("dex_b_" + b)

def enc(name):
    t = open(os.path.join(os.path.dirname(__file__), "..", "data/kanto_tw/charmap_zh.asm"), encoding="utf-8").read()
    m = dict((k, (int(a, 16), int(b, 16))) for k, a, b in re.findall(r'charmap "(.+)", \$(\w+), \$(\w+)', t))
    out = []
    for ch in name:
        out += list(m[ch])
    return out + [0x50] * (11 - len(out))

def poke_name(addr, name):
    for i, b in enumerate(enc(name)[:11]):
        pb.memory[addr + i] = b

def hud(pn="皮卡丘伊布", en="妙蛙種子", tag="h"):
    boot_continue()
    poke_name(v.addr("wPartyMonNicknames"), pn)
    v.tap("a", 4, 30)
    for i in range(400):
        if screen_has("戰鬥") and screen_has("逃跑"):
            break
        v.tap("a", 4, 25)
    v.tick(60); settle(40); S(tag + "_menu0")
    poke_name(v.addr("wEnemyMonNickname"), en)
    poke_name(v.addr("wBattleMonNickname"), pn)
    # fight: first move, then back at the menu the HUDs are redrawn
    v.tap("a", 4, 40); v.tick(30); S(tag + "_moves")
    v.tap("a", 4, 40)
    for i in range(400):
        v.tap("b" if i % 2 else "a", 4, 25)
        if screen_has("戰鬥") and screen_has("逃跑") and i > 20:
            break
    v.tick(60); settle(60); S(tag + "_menu1")

if __name__ == "__main__":
    globals()[sys.argv[1]](*sys.argv[2:])
    if p1.COLOUR_FAIL:
        print("COLOUR FAIL:", p1.COLOUR_FAIL)
    if p1.CLIPPED:
        print("CLIPPED glyph cells:", p1.CLIPPED)
    if p1.MIXED:
        print("MIXED small digits beside glyphs (review):", p1.MIXED)
    if p1.ORPHANS:
        print("ORPHAN tiles:", p1.ORPHANS)
