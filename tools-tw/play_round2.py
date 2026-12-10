#!/usr/bin/env python3
"""Round 2 (milestone 3): Kanto Hall of Fame save -> Oak's HM07 -> Crystal's League gate ->
Route 26/27 -> Tohjo Falls -> New Bark (welcome, Johto card) -> Elm -> Cherrygrove -> Mr. Pokemon ->
rival -> Route 30/31 -> Violet -> Sprout Tower -> Falkner.  Joypad input only, per-segment
checkpoints (same helpers as play_round1_m2.py).  `--list` prints the segments."""
from __future__ import annotations
import sys
SEGMENTS = ["seg24_start", "seg24_oak_waterfall"]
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


if __name__ == "__main__":
    globals()[sys.argv[1]]()
    print("  STATS", STATS)
    for line, tag in s2.DIALOGUE.items():
        print(f"  [dialogue {tag}] {line}")
    if p1.COLOUR_FAIL:
        v.fail(f"pokemon pics drawn black and white (wrong CGB palette): {p1.COLOUR_FAIL}")
    if s2.ORPHANS:
        v.fail(f"stray tiles: {s2.ORPHANS}")
