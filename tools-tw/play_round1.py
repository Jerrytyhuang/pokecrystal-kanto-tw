#!/usr/bin/env python3
"""Round 1 (Yellow) joypad-only playthrough after Route 3: Mt. Moon -> ... -> Cinnabar.
Builds on play_slice2.py (same helpers, same checkpoint dir). Segments run in SEGMENTS order;
`play_round1.py --list` prints them for run_slice2_full.sh.
"""
from __future__ import annotations
import os, sys
if len(sys.argv) > 1 and sys.argv[1] == "--list":
    SEG_ONLY = True
else:
    SEG_ONLY = False
SEGMENTS = ["seg3_mtmoon", "seg3_route4"]
if SEG_ONLY:
    print(" ".join(SEGMENTS)); sys.exit(0)

import play_slice2 as s2
from play_slice2 import (v, pb, p1, save, load, need, log, STATS, party, interact, enter_door, push_until_map,
                         where, key, species_id, mash_text, fight_battle, follower_check, heal_at_center, exit_bottom)
import play_slice2
import re
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]

# --- Yellow reference ----------------------------------------------------------
YELLOW = {}
for line in (ROOT / "tools-tw/yellow_trainers.txt").read_text().splitlines():
    if line.startswith("#") or not line.strip():
        continue
    t = line.split()
    YELLOW[(t[0], int(t[1]))] = [(int(t[i]), t[i + 1]) for i in range(2, len(t), 2)]


def era1_spec():
    out = {}
    for line in (ROOT / "tools-tw/era1_trainers.txt").read_text(encoding="utf-8").splitlines():
        line = line.split("#")[0].split(";")[0].strip()
        if line:
            cls, const, yc, n, name = line.split()
            out[const] = (yc, int(n))
    return out


SPEC = era1_spec()
FIX = {"MR_MIME": "MR__MIME"}


def expect(const):
    """(party size, first species id, first level) for an era1_trainers.txt const."""
    mons = YELLOW[SPEC[const]]
    return (len(mons), species_id(FIX.get(mons[0][1], mons[0][1])), mons[0][0])


def battles_since(n):
    return [(sz, sp, lv) for _, sz, sp, lv in STATS.get("trainer_log", [])[n:]]


def fight_trainer(x, y, const, flag, tag):
    """Talk to / get spotted by a trainer; assert its party is Yellow's."""
    for attempt in range(3):
        n = len(STATS.get("trainer_log", []))
        interact(x, y, tag=tag)
        got = battles_since(n)
        if got:
            need(got[0] == expect(const), f"{tag}: party {got[0]} is Yellow's {SPEC[const]} {expect(const)}")
            log(f"{tag}: Yellow party ok {got[0]}")
        if p1.event_set(flag):
            return
        log(f"{tag}: not beaten yet (try {attempt}), at {where()}")
    need(p1.event_set(flag), f"{tag} beaten ({flag})")


def take_warp(x, y, dest, approach=None):
    """Step onto warp tile (x, y) from a free neighbour and wait for dest map."""
    sides = approach or ((0, 1, "up"), (0, -1, "down"), (-1, 0, "right"), (1, 0, "left"))
    for dx, dy, face in sides:
        if not v.walk_to(x + dx, y + dy, timeout_repath=8):
            continue
        if where()[1:] != (x + dx, y + dy):
            continue
        if push_until_map(face, dest, tries=3):
            v.tick(40)
            return True
    v.fail(f"warp {x},{y} -> {dest}, at {where()}")


def answer_yes_at(x, y, tag):
    """Interact with (x, y) and answer YES to its question."""
    for dx, dy, face in ((0, 1, "up"), (0, -1, "down"), (-1, 0, "right"), (1, 0, "left")):
        if not v.walk_to(x + dx, y + dy, timeout_repath=6) or where()[1:] != (x + dx, y + dy):
            continue
        v.hold(face, 3); v.tick(8)
        v.tap("a", 4, 20)
        r = mash_text(tag=tag)
        if r == "yesno":
            v.shot(f"r1_{tag}_ask")
            v.tap("a", 4, 30)
            mash_text(tag=tag)
            return True
        log(f"{tag}: no yes/no ({r})")
        return False
    v.fail(f"{tag}: no side reachable")


# --- segment 1: Mt. Moon -> Cerulean -------------------------------------------

MT1F_TRAINERS = [  # (x, y, const, flag)
    (12, 16, "YOUNGSTER_MTMOON", "EVENT_BEAT_MTMOON1F_YOUNGSTER"),
    (16, 23, "LASS_MTMOON2", "EVENT_BEAT_MTMOON1F_LASS2"),
    (7, 22, "BUG_CATCHER_MTMOON1", "EVENT_BEAT_MTMOON1F_BUG_CATCHER1"),
    (5, 6, "HIKER_MTMOON", "EVENT_BEAT_MTMOON1F_HIKER"),
]


def seg3_mtmoon():
    """Gen 1 Mt. Moon: 1F trainers, B1F, B2F (Rockets, Super Nerd, fossil, Jessie & James), exit to Route 4."""
    load("s20_route3_done")
    enter_door(52, 1, "MOUNT_MOON", below=True)
    v.tick(90)
    need(not v.in_battle(), "no ambush on entering Mt. Moon")
    v.shot("r1_mtmoon_1f")
    for x, y, const, flag in MT1F_TRAINERS:
        fight_trainer(x, y, const, flag, f"mtmoon1f {const}")
    interact(15, 23, tag="mtmoon zubat sign")
    v.shot("r1_mtmoon_sign")
    interact(2, 2, tag="mtmoon moon stone")
    need(p1.event_set("EVENT_MTMOON1F_MOON_STONE"), "moon stone picked up")
    take_warp(5, 5, "MOUNT_MOON_B1F_GEN1")
    v.shot("r1_mtmoon_b1f")
    take_warp(21, 17, "MOUNT_MOON_B2F_GEN1")
    v.shot("r1_mtmoon_b2f")
    fight_trainer(29, 17, "GRUNTM_MTMOON3", "EVENT_BEAT_MTMOONB2F_ROCKET3", "mtmoon rocket 29,17")
    fight_trainer(29, 11, "GRUNTM_MTMOON2", "EVENT_BEAT_MTMOONB2F_ROCKET2", "mtmoon rocket 29,11")
    save("s20c_mtmoon_b2f")
    fight_trainer(12, 8, "SUPER_NERD_MTMOON2", "EVENT_BEAT_MTMOONB2F_SUPER_NERD", "mtmoon super nerd")
    answer_yes_at(12, 6, "dome fossil")
    need(p1.event_set("EVENT_GOT_DOME_FOSSIL_G1"), "got the Dome Fossil")
    need(p1.event_set("EVENT_HIDE_MTMOON_FOSSILS"), "both fossils gone")
    v.shot("r1_mtmoon_fossil")
    # Jessie & James: stepping on (3, 5)
    n = len(STATS.get("trainer_log", []))
    v.walk_to(3, 6, timeout_repath=8)
    v.walk_to(3, 5, timeout_repath=8)
    for _ in range(200):
        if v.in_battle():
            break
        mash_text(max_frames=200, tag="jessie james")
        if p1.event_set("EVENT_BEAT_MTMOON_JESSIE_JAMES"):
            break
    if v.in_battle():
        fight_battle()
    mash_text(tag="jessie james")
    got = battles_since(n)
    need(got and got[0] == expect("JESSIE_JAMES_MTMOON"), f"Jessie & James party {got}")
    need(p1.event_set("EVENT_BEAT_MTMOON_JESSIE_JAMES"), "Jessie & James beaten")
    v.shot("r1_mtmoon_jj_after")
    take_warp(5, 7, "MOUNT_MOON_B1F_GEN1")
    take_warp(27, 3, "ROUTE_4", approach=((-1, 0, "right"),))
    v.tick(60)
    v.shot("r1_route4_arrive")
    save("s20b_route4")


def seg3_route4():
    """Route 4 (Crystal layout, Yellow lass) -- unchanged checks from the slice-2 harness."""
    load("s20b_route4")
    want = (3, species_id("PARAS"), 31)
    seen = None
    beaten = False
    play_slice2.ALLOW_LOSS = True
    try:
        for attempt in range(5):
            if attempt:
                load("s20b_route4")
                v.tick(attempt * 37)
            nlog = len(STATS.get("trainer_log", []))
            try:
                interact(14, 11, tag="route4 lass")
            except s2.Fainted:
                log(f"route 4 lass attempt {attempt + 1}: fainted (L31 party)")
            if STATS.get("trainer_log", [])[nlog:]:
                seen = STATS["trainer_log"][-1]
            if p1.event_set("EVENT_BEAT_R4_LASS"):
                beaten = True
                break
    finally:
        play_slice2.ALLOW_LOSS = False
    need(seen is not None, "Route 4 lass battle started")
    cls, sz, sp, lv = seen
    need((sz, sp, lv) == want, f"Route 4 lass is Yellow's (L31 Paras x3): {(sz, sp, lv)}")
    log(f"route 4 lass: party ok {seen} beaten={beaten}")
    if not beaten:
        load("s20b_route4")
    v.shot("r1_route4_after")
    save("s21_route4")


if __name__ == "__main__":
    globals()[sys.argv[1]]()
    print("  STATS", STATS)
    for line, tag in s2.DIALOGUE.items():
        print(f"  [dialogue {tag}] {line}")
    if p1.COLOUR_FAIL:
        v.fail(f"pokemon pics drawn black and white (wrong CGB palette): {p1.COLOUR_FAIL}")
    if s2.ORPHANS:
        v.fail(f"stray tiles: {s2.ORPHANS}")
