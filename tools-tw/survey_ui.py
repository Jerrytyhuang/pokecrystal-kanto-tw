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

def menus():
    boot_continue()
    v.tap("start", 6, 30)
    need = p1.need
    need(wait_text("關閉"), "start menu"); settle(40); S("start")
    need(menu_select("寶可夢"), "party"); need(wait_text("取消", 600) or True, "x"); settle(40); S("party")
    v.tap("a", 4, 30); settle(20); S("party_sub")
    sub = screen_text()
    label = next((l for l in ("能力", "強弱", "狀態", "查看") if any(l in r for r in sub)), None)
    need(label and menu_select(label), "stats"); settle(90); S("sum1")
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
    need(menu_select("小智"), "card"); settle(80); S("card1")
    v.tap("a", 4, 30); settle(60); S("card2")
    v.tap("a", 4, 30); settle(60); S("card3")
    v.tap("b", 4, 30); need(wait_text("關閉", 600) or True, "back")
    v.tick(30)
    if not screen_has("關閉"):
        v.tap("b", 4, 30)
    need(menu_select("設定"), "options"); settle(60); S("options")
    v.tap("b", 4, 30); need(wait_text("關閉", 600), "back")
    need(menu_select("紀錄"), "save"); settle(60); S("save_ask")
    v.tap("b", 4, 30); v.tap("b", 4, 30); v.tick(30)

if __name__ == "__main__":
    globals()[sys.argv[1]]()
