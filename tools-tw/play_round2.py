#!/usr/bin/env python3
"""Round 2 (milestone 3): Kanto Hall of Fame save -> Oak's HM07 -> Crystal's League gate ->
Route 26/27 -> Tohjo Falls -> New Bark (welcome, Johto card) -> Elm -> Cherrygrove -> Mr. Pokemon ->
rival -> Route 30/31 -> Violet -> Sprout Tower -> Falkner.  Joypad input only, per-segment
checkpoints (same helpers as play_round1_m2.py).  `--list` prints the segments."""
from __future__ import annotations
import sys
SEGMENTS = ["seg24_start", "seg24_oak_waterfall", "seg24_to_gate"]
if __name__ == "__main__" and len(sys.argv) > 1 and sys.argv[1] == "--list":
    print(" ".join(SEGMENTS)); sys.exit(0)

import os
import play_round1 as r1
import play_round1_m2 as m2
import play_slice2 as s2
from play_slice2 import (v, pb, p1, save, load, need, log, STATS, interact, enter_door, push_until_map,
                         where, key, mash_text, fight_battle)
from play_round1 import take_warp, go_edge, follower_present, teach_hm

M, A = s2.M, s2.A


def event_set(name):
    return p1.event_set(name)


def trainer_card(tag, pages=3):
    """Start menu -> trainer card; shots of page 1..pages (A turns the page)."""
    v.tap("start", 6, 30); p1.settle(20)
    rows = p1.screen_text()
    bi = next(i for i, r in enumerate(rows) if "背包" in r)
    label = rows[bi + 2].replace("▶", "").strip()     # the player's name: the trainer card
    need(label and p1.menu_select(label), f"start menu: trainer card ({label!r})")
    p1.settle(60)
    texts = []
    for pg in range(1, pages + 1):
        if pg > 1:
            v.tap("a", 4, 60); p1.settle(30)
        v.shot(f"{tag}_p{pg}")
        texts.append("".join(p1.screen_text()))
    for _ in range(10):
        v.tap("b", 4, 20)
        if p1.script_idle() and "關閉" not in "".join(p1.screen_text()):
            break
    p1.settle(30)
    return texts


def seg24_start():
    """Boot with KTW_RAM=<round-1 Hall of Fame save>, Continue -> Pallet Town."""
    for i in range(80):
        pb.button("start", 4); v.tick(20)
        if s2.screen_has("繼續"):
            break
    need(s2.screen_has("繼續"), "continue option")
    v.tap("a", 4, 60)
    # the save info box (主角/徽章/圖鑑/時間) waits for A; then the overworld
    for i in range(300):
        v.tick(20)
        if v.loc()[0] and M(A("wPartyCount")) and not s2.screen_has("時間") and p1.script_idle():
            break
        v.tap("a", 4, 20)
    v.tick(120)
    need(not s2.screen_has("時間"), "save info box closed")
    need(where()[0] == key("PALLET_TOWN"), f"continued in Pallet Town, at {where()}")
    need(p1.event_set("EVENT_KANTO_HALL_OF_FAME_G1"), "round 1 cleared")
    log(f"continued at {where()} team {m2.team_str()}")
    v.shot("r2_pallet_start")
    t = trainer_card("r2_card_kanto_star", pages=2)
    need("★冠軍" in t[0], "trainer card page 1: the round-1 champion star")
    save("s70_r2_pallet")


def seg24_oak_waterfall():
    load("s70_r2_pallet")
    enter_door(12, 11, "OAKS_LAB")
    for _ in range(60):
        mash_text(max_frames=300, tag="oak waterfall")
        if p1.event_set("EVENT_GOT_HM07_FROM_OAK_TW"):
            break
    need(p1.event_set("EVENT_GOT_HM07_FROM_OAK_TW"), "Oak gave HM07")
    mash_text(max_frames=400, tag="oak waterfall")
    v.shot("r2_oak_hm07")
    need(M(v.addr("wTMsHMs") + 50 + 6) > 0, "HM07 in the TM/HM pocket")
    sq = m2.slot_of(m2.SQUIRTLE)          # Lapras cannot learn Waterfall in Gen 2
    need(sq is not None, "Squirtle in the party")
    teach_hm("攀瀑", 127, sq, "waterfall")
    save("s71_r2_hm07")


def seg24_to_gate():
    """Pallet -> Route 1 -> Viridian (heal) -> Route 22 -> Crystal's League gate -> Route 26."""
    load("s71_r2_hm07")
    take_warp(4, 11, "PALLET_TOWN", approach=((0, -1, "down"),))
    go_edge("N", "ROUTE_1")
    go_edge("N", "VIRIDIAN_CITY")
    enter_door(23, 25, "VIRIDIAN_POKECENTER_1F")
    s2.heal_at_center("VIRIDIAN_POKECENTER_1F", "VIRIDIAN_CITY")
    go_edge("W", "ROUTE_22")
    take_warp(13, 5, "VICTORY_ROAD_GATE")
    v.shot("r2_crystal_gate")
    follower_present("crystal gate")
    # north door -> the round-1 Route 23 (Gen 1), and its gate door back into Crystal's gate
    take_warp(9, 0, "ROUTE_23_G1", approach=((0, 1, "up"),))
    v.shot("r2_route23_from_gate")
    m2.walk_robust(7, 138, "route23 to gate")
    need(push_until_map("down", "VICTORY_ROAD_GATE", tries=4), f"back into Crystal's gate, at {where()}")
    v.tick(30)
    need(v.walk_to(10, 16, timeout_repath=8), f"gate south side, at {where()}")
    need(push_until_map("down", "ROUTE_26", tries=4), f"onto Route 26, at {where()}")
    v.tick(40)
    follower_present("route 26")
    v.shot("r2_route26")
    save("s72_r2_route26")


if __name__ == "__main__":
    globals()[sys.argv[1]]()
    print("  STATS", STATS)
    for line, tag in s2.DIALOGUE.items():
        print(f"  [dialogue {tag}] {line}")
    if p1.COLOUR_FAIL:
        v.fail(f"pokemon pics drawn black and white (wrong CGB palette): {p1.COLOUR_FAIL}")
    if s2.ORPHANS:
        v.fail(f"stray tiles: {s2.ORPHANS}")
