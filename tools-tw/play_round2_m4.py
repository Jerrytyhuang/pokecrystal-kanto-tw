#!/usr/bin/env python3
"""Round 2, milestone 4: Violet (after Falkner, M3 save) -> Elm's aide (Togepi egg) -> Route 32 south ->
Union Cave -> Route 33 -> Azalea -> Slowpoke Well (Team Rocket, Kurt) -> Bugsy (Hive Badge) -> 阿銀 ->
Ilex Forest (Farfetch'd, HM01) -> the Route 34 gate (M4 boundary).  Joypad input only, per-segment
checkpoints (same helpers as play_round2.py).  `--list` prints the segments."""
from __future__ import annotations
import sys
SEGMENTS = ["seg30_start", "seg30_egg", "seg31_route32", "seg31_union_cave", "seg32_azalea",
            "seg32_slowpoke_well", "seg33_bugsy", "seg33_rival", "seg34_ilex", "seg34_fish", "seg34_boundary",
            "seg35_save", "seg35_continue"]
if __name__ == "__main__" and len(sys.argv) > 1 and sys.argv[1] == "--list":
    print(" ".join(SEGMENTS)); sys.exit(0)

import os, io
import play_round1 as r1
import play_round1_m2 as m2
import play_slice2 as s2
import play_round2 as R
from play_slice2 import (v, pb, p1, save, load, need, log, STATS, interact, enter_door, push_until_map,
                         where, key, mash_text, fight_battle)
from play_round1 import take_warp, go_edge, follower_present
from play_round2 import scene, safe_walk, check_johto_battles, trainer_card, land

M, A = s2.M, s2.A


def seg30_start():
    """Boot with KTW_RAM=<M3 save after Falkner (r2_final.sav)>, Continue -> Violet City."""
    import play_surfpika as sp
    sp.continue_game()
    for _ in range(20):
        if not (s2.screen_has("主角") or s2.screen_has("時間")):
            break
        v.tap("a", 4, 30)
    v.tick(60)
    need(where()[0] == key("VIOLET_CITY"), f"continued in Violet City, at {where()}")
    need(p1.event_set("EVENT_BEAT_FALKNER") and M(A("wJohtoBadges")) & 1, "M3 save: Falkner beaten")
    log(f"M4 start at {where()} team {m2.team_str()}")
    v.shot("m4_start_violet")
    save("s82_m4_violet")


def wait_screen(sub, frames=600):
    for _ in range(frames // 10):
        if s2.screen_has(sub):
            return True
        v.tick(10)
    return s2.screen_has(sub)


def pc_deposit(slot, tag="pc deposit"):
    """At a Pokecenter PC (facing it): 正輝的電腦 -> 存放寶可夢 -> party slot -> 存放 -> 再見 -> 關機."""
    n0 = M(A("wPartyCount"))
    v.tap("a", 4, 20)
    for _ in range(10):
        if wait_screen("要連線到誰的電腦", 100):
            break
        v.tap("a", 4, 20)
    need(s2.screen_has("要連線到誰的電腦"), f"{tag}: whose PC menu")
    wait_screen("關機", 300); v.tick(20)
    v.shot("m4_pc_menu")
    need(s2.screen_has("正輝的電腦") and s2.screen_has("大木博士電腦") and s2.screen_has("關機"), f"{tag}: PC menu in Chinese")
    v.tap("a", 4, 30)                                  # 正輝的電腦
    for _ in range(12):
        if s2.screen_has("存放寶可夢"):
            break
        v.tap("a", 4, 40)
    need(s2.screen_has("領取寶可夢") and s2.screen_has("存放寶可夢") and s2.screen_has("更換盒子"), f"{tag}: Bill's PC menu")
    v.shot("m4_pc_bill_menu")
    v.tap("down", 4, 20); v.tap("a", 4, 30)
    need(wait_screen("請選擇寶可夢"), f"{tag}: deposit list")
    need(s2.screen_has("同行寶可夢"), f"{tag}: party list title")
    v.tick(60)
    names = [l.strip() for l in p1.screen_text()]
    for _ in range(slot):
        v.tap("down", 6, 40)
    v.tick(30)
    v.shot("m4_pc_deposit_list")
    v.tap("a", 4, 30)
    need(wait_screen("要做什麼"), f"{tag}: deposit submenu")
    need(s2.screen_has("存放") and s2.screen_has("能力") and s2.screen_has("放生"), f"{tag}: 存放/能力/放生")
    v.tick(30)
    v.shot("m4_pc_deposit_menu")
    for _ in range(4):
        v.tap("a", 6, 20)
        if wait_screen("存放了", 120):
            break
    need(s2.screen_has("存放了"), f"{tag}: stored message")
    v.shot("m4_pc_stored")
    v.tick(80)
    need(M(A("wPartyCount")) == n0 - 1, f"{tag}: party {n0} -> {M(A('wPartyCount'))}")
    for _ in range(6):
        v.tap("b", 6, 30)
        if wait_screen("再見", 150):
            break
    need(s2.screen_has("再見"), f"{tag}: back in Bill's PC menu")
    wait_screen("移動寶可夢", 600); v.tick(30)
    v.shot("m4_pc_bill_menu_back")
    need(s2.screen_has("領取寶可夢") and s2.screen_has("存放寶可夢"), f"{tag}: Bill's PC menu redrawn in Chinese")
    for _ in range(4):
        v.tap("down", 6, 30)
    v.tap("a", 6, 40)                                  # 再見！
    need(wait_screen("關機", 600), f"{tag}: whose PC menu again")
    v.tick(30)
    for _ in range(4):
        v.tap("down", 6, 30)
    v.tap("a", 6, 40)                                  # 關機
    for _ in range(20):
        v.tick(20)
        if p1.script_idle() and not s2.screen_has("關機"):
            break
        v.tap("b", 4, 20)
    log(f"{tag}: deposited slot {slot}; party {m2.team_str()}")


def seg30_egg():
    """Violet Pokecenter: party of 6 -> deposit one at the PC; Elm's aide gives the Togepi egg."""
    load("s82_m4_violet")
    enter_door(31, 25, "VIOLET_POKECENTER_1F")
    if M(A("wPartyCount")) == 6:
        bul = R.party_species().index(1)          # Bulbasaur: no field move needed later
        need(v.walk_to(9, 2, timeout_repath=8), f"PC, at {where()}")
        v.hold("up", 3); v.tick(8)
        pc_deposit(bul)
    need(v.walk_to(4, 4, timeout_repath=8), f"aide, at {where()}")
    v.hold("up", 3); v.tick(8); v.tap("a", 4, 20)
    scene("elm's aide egg", answer=lambda t: "yes",
          until=lambda: p1.event_set("EVENT_GOT_TOGEPI_EGG_FROM_ELMS_AIDE") and p1.script_idle())
    need(p1.event_set("EVENT_GOT_TOGEPI_EGG_FROM_ELMS_AIDE"), "got the Togepi egg")
    need(M(A("wPartySpecies") + M(A("wPartyCount")) - 1) == 0xFD, "the egg is in the party (EGG)")
    need(any("蛋" in d for d in s2.DIALOGUE), "egg dialogue in Chinese")
    v.shot("m4_aide_egg")
    v.tick(120)
    m2.leave_building("VIOLET_CITY", xs=(3, 4))
    follower_present("violet (egg)")
    save("s83_m4_egg")


def seg31_route32():
    """Violet -> Route 32 (the Cooltrainer lets you pass now; trainers; the Slowpoke tail
    salesman: no) -> Route 32 Pokecenter (heal) -> Union Cave entrance."""
    load("s83_m4_egg")
    n0 = len(STATS.get("trainer_log", []))
    go_edge("S", "ROUTE_32")
    follower_present("route 32")
    v.shot("m4_route32_north")
    need(M(v.addr("wRoute32SceneID")) != 0 or p1.event_set("EVENT_GOT_TOGEPI_EGG_FROM_ELMS_AIDE"), "route 32 scene")
    safe_walk(18, 10, "route32 past the cooltrainer", tries=12)
    need(where()[0] == key("ROUTE_32") and where()[2] >= 10, f"past the Cooltrainer, at {where()}")
    for _ in range(4):
        safe_walk(6, 68, "route32 south", tries=12)
        if where()[2] >= 60:
            break
    for _ in range(3):
        if M(v.addr("wRoute32SceneID")) == 0:
            break
        v.walk_to(7, 71, timeout_repath=8)
        scene("slowpoke tail salesman", answer=lambda t: "no", until=lambda: p1.script_idle())
    need(any("尾巴" in d for d in s2.DIALOGUE), "the Slowpoke tail salesman talked (Chinese)")
    v.shot("m4_route32_salesman")
    enter_door(11, 73, "ROUTE_32_POKECENTER_1F")
    s2.heal_at_center("ROUTE_32_POKECENTER_1F", "ROUTE_32")
    m2.leave_building("ROUTE_32", xs=(3, 4))
    check_johto_battles(n0, "route 32")
    follower_present("route 32 (south)")
    save("s84_m4_route32")


def seg31_union_cave():
    """Route 32 -> Union Cave 1F (trainers) -> B1F: the Ruins of Alph exits are blocked (M4
    boundary) -> 1F -> Route 33 -> Azalea Town."""
    load("s84_m4_route32")
    n0 = len(STATS.get("trainer_log", []))
    # the cave mouth (6, 79) is entered from (6, 80), a ledge tile the path finder avoids
    safe_walk(7, 81, "route32 cave approach", tries=8)
    for d in ("up", "left", "up"):
        v.hold(d, 16); v.tick(20)
    need(v.wait_map(*key("UNION_CAVE_1F"), timeout=300), f"into Union Cave 1F, at {where()}")
    v.tick(40)
    v.shot("m4_union_cave_1f")
    follower_present("union cave 1f")
    take_warp(5, 19, "UNION_CAVE_B1F")
    v.shot("m4_union_cave_b1f")
    # the Ruins side of B1F is only reached by Surf: the two exits up to the Ruins are blocked
    safe_walk(10, 20, "b1f pool", tries=8)
    r1.start_surf((10, 20), "up", "m4_surf_union_b1f")
    r1.surf_to(16, 14, tag="union b1f pool")
    land(0, -1, "union b1f north shore")
    for hx, hy in ((3, 3),):          # (3, 11) sits on the other, Strength-boulder side
        interact(hx, hy, tag="ruins block hiker")
        mash_text(tag="ruins block hiker")
        need(where()[0] == key("UNION_CAVE_B1F"), f"still in Union Cave B1F, at {where()}")
        v.shot(f"m4_ruins_blocked_{hy}")
    need(any("阿露福遺跡" in d for d in s2.DIALOGUE), "the hikers say the Ruins are closed (Chinese)")
    safe_walk(16, 13, "b1f north shore back", tries=8)
    r1.start_surf((16, 13), "down", "m4_surf_union_b1f_back")
    r1.surf_to(10, 19, tag="union b1f pool back")
    land(0, 1, "union b1f south shore")
    take_warp(7, 19, "UNION_CAVE_1F")
    safe_walk(17, 30, "union cave 1f south", tries=12)
    take_warp(17, 31, "ROUTE_33", approach=((0, -1, "down"),))
    follower_present("route 33")
    v.shot("m4_route33")
    go_edge("W", "AZALEA_TOWN")
    follower_present("azalea town")
    v.shot("m4_azalea")
    check_johto_battles(n0, "union cave / route 33")
    enter_door(15, 9, "AZALEA_POKECENTER_1F")
    s2.heal_at_center("AZALEA_POKECENTER_1F", "AZALEA_TOWN")
    m2.leave_building("AZALEA_TOWN", xs=(3, 4))
    save("s85_m4_azalea")


def seg32_azalea():
    """Azalea: Kurt's house (Kurt hears about the Slowpoke tails and runs to the well)."""
    load("s85_m4_azalea")
    enter_door(9, 5, "KURTS_HOUSE")
    v.shot("m4_kurts_house")
    interact(3, 2, tag="kurt")
    scene("kurt", answer=lambda t: "yes", until=lambda: p1.script_idle())
    need(any("鋼鐵" in d or "呆呆獸" in d for d in s2.DIALOGUE), "Kurt talks (Chinese)")
    v.shot("m4_kurt_after")
    v.walk_to(3, 6, timeout_repath=8)
    need(push_until_map("down", "AZALEA_TOWN", tries=4), f"out of Kurt's house, at {where()}")
    v.tick(40)
    need(p1.event_set("EVENT_AZALEA_TOWN_SLOWPOKETAIL_ROCKET"), "the Rocket left the well entrance")
    follower_present("azalea (after kurt)")
    save("s86_m4_kurt")


def seg32_slowpoke_well():
    """Slowpoke Well B1F: three grunts and the boss grunt -> EVENT_CLEARED_SLOWPOKE_WELL."""
    load("s86_m4_kurt")
    n0 = len(STATS.get("trainer_log", []))
    take_warp(31, 7, "SLOWPOKE_WELL_B1F", approach=((0, 1, "up"),))
    v.shot("m4_slowpoke_well_b1f")
    follower_present("slowpoke well b1f")
    for _ in range(3):
        if not p1.script_idle():
            scene("well kurt", until=lambda: p1.script_idle())
    for tx, ty, flag in ((15, 7, "EVENT_BEAT_ROCKET_GRUNTM_29"), (10, 4, "EVENT_BEAT_ROCKET_GRUNTF_1"),
                         (5, 6, "EVENT_BEAT_ROCKET_GRUNTM_2"), (5, 2, "EVENT_BEAT_ROCKET_GRUNTM_1")):
        for _ in range(3):
            if p1.event_set(flag):
                break
            m2.heal_team(0.6, tag="well")
            interact(tx, ty, tag=f"grunt {tx},{ty}")
            scene(f"grunt {tx},{ty}", until=lambda: p1.script_idle())
        need(p1.event_set(flag), f"beat {flag}")
        v.shot(f"m4_well_{flag.lower()}")
    scene("well cleared", until=lambda: p1.script_idle())
    need(p1.event_set("EVENT_CLEARED_SLOWPOKE_WELL"), "Slowpoke Well cleared")
    need(any("火箭隊" in d for d in s2.DIALOGUE), "Team Rocket dialogue (Chinese)")
    check_johto_battles(n0, "slowpoke well")
    v.shot("m4_well_cleared")
    # Crystal sends the player straight to Kurt's house after the well is cleared
    need(v.wait_map(*key("KURTS_HOUSE"), timeout=600), f"back at Kurt's house, at {where()}")
    scene("kurt back home", answer=lambda t: "yes", until=lambda: p1.script_idle())
    v.shot("m4_kurt_home")
    interact(3, 2, tag="kurt (lure ball)")
    scene("kurt (lure ball)", answer=lambda t: "no", until=lambda: p1.script_idle())
    v.walk_to(3, 6, timeout_repath=8)
    need(push_until_map("down", "AZALEA_TOWN", tries=4), f"out of Kurt's house, at {where()}")
    v.tick(40)
    follower_present("azalea (after the well)")
    save("s87_m4_well")


def seg33_bugsy():
    """Azalea Gym: bug catchers, the twins, Bugsy (x1.5) -> Hive Badge + TM49 Fury Cutter."""
    load("s87_m4_well")
    need(p1.event_set("EVENT_SLOWPOKE_WELL_ROCKETS"), "the gym-door Rocket is gone")
    enter_door(15, 9, "AZALEA_POKECENTER_1F")
    s2.heal_at_center("AZALEA_POKECENTER_1F", "AZALEA_TOWN")
    m2.leave_building("AZALEA_TOWN", xs=(3, 4))
    n0 = len(STATS.get("trainer_log", []))
    enter_door(10, 15, "AZALEA_GYM")
    v.shot("m4_azalea_gym")
    for _ in range(4):
        if p1.event_set("EVENT_BEAT_BUGSY"):
            break
        m2.heal_team(0.6, tag="gym")
        interact(5, 7, tag="bugsy")
        scene("bugsy", until=lambda: p1.script_idle())
    scene("bugsy badge", until=lambda: p1.event_set("EVENT_GOT_TM49_FURY_CUTTER") and p1.script_idle())
    need(p1.event_set("EVENT_BEAT_BUGSY"), "Bugsy beaten")
    need(M(A("wJohtoBadges")) & 2, "Hive Badge")
    need(p1.event_set("EVENT_GOT_TM49_FURY_CUTTER"), "TM49 Fury Cutter")
    need(any("昆蟲徽章" in d for d in s2.DIALOGUE), "Hive Badge dialogue (Chinese)")
    check_johto_battles(n0, "azalea gym")
    bg = [t for t in STATS.get("trainer_log", [])[n0:] if t[0] == 3]   # BUGSY = 3
    need(bg, "battled Bugsy (class BUGSY)")
    log(f"bugsy party: {bg[-1]}")
    v.shot("m4_bugsy_badge")
    v.walk_to(4, 14, timeout_repath=8)
    need(push_until_map("down", "AZALEA_TOWN", tries=4), f"out of the gym, at {where()}")
    v.tick(40)
    follower_present("azalea (after bugsy)")
    t = trainer_card("m4_card_hive", pages=3)
    need("★冠軍" in t[0], "card: champion star")
    save("s88_m4_bugsy")


def seg33_rival():
    """Azalea west exit: 阿銀 (x1.5 party) -> Ilex Forest gate."""
    load("s88_m4_bugsy")
    enter_door(15, 9, "AZALEA_POKECENTER_1F")
    s2.heal_at_center("AZALEA_POKECENTER_1F", "AZALEA_TOWN")
    m2.leave_building("AZALEA_TOWN", xs=(3, 4))
    n0 = len(STATS.get("trainer_log", []))
    sc = lambda: M(v.addr("wAzaleaTownSceneID"))
    log(f"azalea scene {sc()}")
    for _ in range(4):
        if sc() != 1:
            break
        import io
        snap = io.BytesIO(); pb.save_state(snap)
        s2.ALLOW_LOSS = True
        try:
            safe_walk(5, 10, "azalea rival", tries=4)
            scene("azalea rival", until=lambda: p1.script_idle())
        except s2.Fainted:
            snap.seek(0); pb.load_state(snap); v.tick(37)
        finally:
            s2.ALLOW_LOSS = False
    need(sc() != 1, "the Azalea rival battle happened")
    need(STATS.get("trainer_log", [])[n0:], "a trainer battle with the rival")
    log("rival lines: " + " / ".join(d for d in s2.DIALOGUE if "弱" in d or "阿銀" in d)[:400])
    need(any("弱" in d for d in s2.DIALOGUE), "the rival's Azalea speech (Chinese)")
    need(any("阿銀" in d for d in s2.DIALOGUE), "the rival is named 阿銀 in the battle text")
    need([t for t in STATS.get("trainer_log", [])[n0:] if t[0] == 9], "battled class RIVAL1")
    check_johto_battles(n0, "azalea rival")
    v.shot("m4_azalea_rival_after")
    follower_present("azalea (after the rival)")
    save("s89_m4_rival")


def seg34_ilex():
    """Azalea -> Ilex Forest gate -> Ilex Forest: cut the tree (Cut is a Kanto-badge field move in
    round 2) -> north exit -> Route 34 gate."""
    load("s89_m4_rival")
    take_warp(2, 10, "ILEX_FOREST_AZALEA_GATE", approach=((1, 0, "left"),))
    v.shot("m4_ilex_azalea_gate")
    take_warp(0, 4, "ILEX_FOREST", approach=((1, 0, "left"),))
    follower_present("ilex forest")
    v.shot("m4_ilex_forest")
    safe_walk(8, 26, "ilex cut tree", tries=12)
    v.hold("up", 3); v.tick(8); v.tap("a", 4, 20)
    r = mash_text(tag="cut tree")
    if r == "yesno":
        v.tap("a", 4, 30); mash_text(tag="cut tree")
    v.tick(60)
    need(any("居合斬" in d for d in s2.DIALOGUE), "Cut dialogue (Chinese)")
    v.shot("m4_ilex_cut")
    for _ in range(10):                     # the path finder reads the map before the cut
        if where()[2] <= 24:
            break
        if not v.in_battle():
            mash_text(tag="ilex step")
        v.hold("up", 16); v.tick(20)
        if v.in_battle():
            fight_battle(); mash_text(tag="ilex")
    need(where()[2] <= 24, f"past the cut tree, at {where()}")
    safe_walk(1, 6, "ilex north exit", tries=16)
    need(push_until_map("up", "ROUTE_34_ILEX_FOREST_GATE", tries=4), f"into the Route 34 gate, at {where()}")
    v.tick(40)
    follower_present("route 34 gate")
    save("s90_m4_ilex")


def seg34_boundary():
    """Route 34 gate: the officers keep the way to Route 34 / Goldenrod closed (M4 boundary);
    Kanto (via the League gate) is still the Gen 1 era."""
    load("s90_m4_ilex")
    v.shot("m4_route34_gate")
    interact(4, 1, tag="gate officer")
    mash_text(tag="gate officer")
    need(any("滿金市" in d for d in s2.DIALOGUE), "the officer says Goldenrod is closed (Chinese)")
    v.shot("m4_route34_gate_officer")
    for x in (4, 5):
        v.walk_to(x, 2, timeout_repath=8)
        for _ in range(3):
            v.hold("up", 16); v.tick(20)
        mash_text(tag="gate north")
        need(where()[0] == key("ROUTE_34_ILEX_FOREST_GATE"), f"Route 34 stays closed, at {where()}")
    era = M(v.addr("wEventFlags") + (p1.event_index("EVENT_HIDE_OAKS_ASSISTANTS") + 1) // 8)  # wKantoEra
    need(era < 3, f"Kanto still in the Gen 1 era after the Hive Badge (wKantoEra {era})")
    log(f"M4 boundary reached; wKantoEra {era}; Johto badges {M(A('wJohtoBadges')):02x}; team {m2.team_str()}")
    save("s91_m4_boundary")


def seg35_save():
    os.environ["KTW_SAVE_FROM"] = os.environ.get("KTW_M4_SAVE_FROM", "s91_m4_boundary")
    s2.seg2_save()


def seg35_continue():
    s2.seg2_continue()
    need(where()[0] == key("ROUTE_34_ILEX_FOREST_GATE"), f"continued in the Route 34 gate, at {where()}")
    need(M(A("wJohtoBadges")) & 3 == 3 and M(A("wKantoBadges")) == 0xff, "Zephyr + Hive + 8 Kanto badges after continue")
    for e in ("EVENT_ENTERED_JOHTO_TW", "EVENT_KANTO_HALL_OF_FAME_G1", "EVENT_GOT_TOGEPI_EGG_FROM_ELMS_AIDE",
              "EVENT_CLEARED_SLOWPOKE_WELL", "EVENT_BEAT_BUGSY"):
        need(p1.event_set(e), f"{e} kept")
    need(0xFD in R.party_species(), "the egg is still in the party")
    follower_present("route 34 gate (continue)")
    v.shot("m4_continue_gate")
    t = trainer_card("m4_card_continue", pages=3)
    need("★冠軍" in t[0], "card after continue: champion star")
    log("round 2 (M4) save/continue OK")


def seg34_fish():
    """Ilex Forest pond: fish with the Old Rod (from Kanto round 1) through the bag; the hooked
    wild mon's level must be the x1.5 Johto level (engine/events/fish.asm).  Loads s90, saves nothing."""
    load("s90_m4_ilex")
    take_warp(4, 7, "ILEX_FOREST", approach=((0, -1, "down"),))
    safe_walk(8, 13, "ilex pond bank", tries=12)
    keys = []
    n = M(A("wNumKeyItems"))
    keys = [M(A("wKeyItems") + i) for i in range(n)]
    need(0x3A in keys, f"Old Rod in the key items {keys}")
    idx = keys.index(0x3A)
    levels = []
    bite = False
    for attempt in range(12):
        for _ in range(8):  # an extra A facing the water opens 「水面很平靜。要衝浪嗎？」 (slow print)
            v.tick(30)
            if s2.screen_has("衝浪嗎") or s2.screen_has("平靜"):
                v.tap("b", 4, 30)
                v.tick(30)
                v.tap("b", 4, 30)
            elif p1.script_idle():
                break
        if v.in_battle():   # a grass step encounter on the way to the bank
            fight_battle()
            mash_text(tag="pre fish")
            safe_walk(8, 13, "ilex pond bank", tries=12)
            continue
        v.hold("left", 3); v.tick(8)
        v.tap("start", 6, 30)
        need(s2.wait_text("背包"), "start menu")
        p1.settle(20)
        need(p1.menu_select("背包"), "bag")
        v.tick(60)
        for _ in range(6):
            if M(A("wCurPocket")) == 2:
                break
            v.tap("right", 4, 30); v.tick(30)
        need(M(A("wCurPocket")) == 2, f"key items pocket ({M(A('wCurPocket'))})")
        for _ in range(n + 2):
            v.tap("up", 4, 12)
        for _ in range(idx):
            v.tap("down", 4, 16)
        v.tick(30)
        need(s2.screen_has("釣寶可夢"), "bag cursor on the Old Rod (description)")
        if attempt == 0:
            v.shot("m4_bag_old_rod")
        v.tap("a", 4, 30); v.tick(20)
        need(p1.menu_select("使用"), "use the rod")
        for _ in range(60):
            v.tick(20)
            if v.in_battle():
                break
            bite = bite or s2.screen_has("上鉤")
            if s2.screen_has("衝浪嗎"):   # an extra A after the miss text, facing the water
                v.tap("b", 4, 30)
                mash_text(tag="no surf")
                break
            if s2.screen_has("動靜"):
                # the player is still in the fishing pose here: close the text without the
                # dialogue sprite audit (the rod frames are not the player's walking tiles)
                for _ in range(20):
                    v.tap("b", 4, 20)
                    if p1.script_idle():
                        break
                break
            v.tap("a", 4, 10)
        if v.in_battle():
            for _ in range(60):
                v.tick(10)
                if M(A("wEnemyMonLevel")):
                    break
            lv, sp = M(A("wEnemyMonLevel")), M(A("wEnemyMonSpecies"))
            levels.append((sp, lv))
            for _ in range(40):            # past the battle intro: the hooked mon and its level on screen
                v.tick(10)
                if s2.screen_has("出現了") or s2.screen_has("上鉤的"):
                    break
            v.tick(30)
            v.shot("m4_fish_battle")
            log(f"fished species {sp} L{lv}")
            fight_battle()
            mash_text(tag="after fish")
            break
        for _ in range(20):
            if p1.script_idle():
                break
            v.tap("b", 4, 20)
    need(levels, "hooked something with the Old Rod")
    need(bite, "fishing text (Chinese) 有魚上鉤了！")
    # Crystal Old Rod (all groups) gives L10 -> 15 in Johto
    need(all(lv == 15 for _, lv in levels), f"Old Rod catches are L15 (x1.5 of L10): {levels}")


if __name__ == "__main__":
    globals()[sys.argv[1]]()
    print("  STATS", STATS)
    for line, tag in s2.DIALOGUE.items():
        print(f"  [dialogue {tag}] {line}")
    if p1.COLOUR_FAIL:
        v.fail(f"pokemon pics drawn black and white (wrong CGB palette): {p1.COLOUR_FAIL}")
    if s2.ORPHANS:
        v.fail(f"stray tiles: {s2.ORPHANS}")
