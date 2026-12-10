#!/usr/bin/env python3
"""Round 2 (milestone 3): Kanto Hall of Fame save -> Oak's HM07 -> Crystal's League gate ->
Route 26/27 -> Tohjo Falls -> New Bark (welcome, Johto card) -> Elm -> Cherrygrove -> Mr. Pokemon ->
rival -> Route 30/31 -> Violet -> Sprout Tower -> Falkner.  Joypad input only, per-segment
checkpoints (same helpers as play_round1_m2.py).  `--list` prints the segments."""
from __future__ import annotations
import sys
SEGMENTS = ["seg24_start", "seg24_oak_waterfall", "seg24_to_gate", "seg25_route26", "seg25_route27_tohjo",
            "seg25_newbark_welcome"]
if __name__ == "__main__" and len(sys.argv) > 1 and sys.argv[1] == "--list":
    print(" ".join(SEGMENTS)); sys.exit(0)

import os
import play_round1 as r1
import play_round1_m2 as m2
import play_slice2 as s2
from play_slice2 import (v, pb, p1, save, load, need, log, STATS, interact, enter_door, push_until_map,
                         where, key, mash_text, fight_battle)
from play_round1 import take_warp, go_edge, follower_present, teach_hm, surf_to

M, A = s2.M, s2.A


def event_set(name):
    return p1.event_set(name)


def trainer_card(tag, pages=3):
    """Start menu -> trainer card; shots of page 1..pages (RIGHT turns the page)."""
    v.tap("start", 6, 30); p1.settle(20)
    rows = p1.screen_text()
    bi = next(i for i, r in enumerate(rows) if "背包" in r)
    label = rows[bi + 2].replace("▶", "").strip()     # the player's name: the trainer card
    need(label and p1.menu_select(label), f"start menu: trainer card ({label!r})")
    p1.settle(60)
    texts = []
    for pg in range(1, pages + 1):
        if pg > 1:
            v.tap("right", 4, 60); p1.settle(30)     # A on page 2/3 closes the card
        v.shot(f"{tag}_p{pg}")
        texts.append("".join(p1.screen_text()))
    for _ in range(10):
        v.tap("b", 4, 20)
        if p1.script_idle() and "關閉" not in "".join(p1.screen_text()):
            break
    p1.settle(30)
    return texts


# --- round-2 (Johto) trainer parties: the built data/trainers/parties.asm ------------------
import re
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]


def _johto_parties():
    """{class index (1-based, TrainerGroups order): [(size, species, first level, max level)]}"""
    s = (ROOT / "data/trainers/parties.asm").read_text(encoding="utf-8")
    groups = re.findall(r"^(\w+)Group:\n(.*?)(?=^\w+Group:|\Z)", s, re.M | re.S)
    out = {}
    for ci, (_, body) in enumerate(groups, 1):
        parties = []
        for chunk in re.split(r"\n\s*db -1[^\n]*", body):
            mons = re.findall(r"^\s*db\s+(\d+),\s*(\w+)", chunk, re.M)
            if mons:
                parties.append((len(mons), mons[0][1], int(mons[0][0]), max(int(l) for l, _ in mons)))
        out[ci] = parties
    return out


JOHTO = None


def check_johto_battles(n0, tag):
    """Every trainer battle since log index n0 used a party of the built (x1.5, capped) data."""
    global JOHTO
    JOHTO = JOHTO or _johto_parties()
    got = STATS.get("trainer_log", [])[n0:]
    for cls, size, sp, lv in got:
        ok = [p for p in JOHTO.get(cls, []) if p[0] == size and s2.species_id(p[1]) == sp and p[2] == lv]
        need(ok, f"{tag}: trainer class {cls} party ({size}, species {sp}, L{lv}) is in the built round-2 data")
        need(ok[0][3] <= 65, f"{tag}: party max level {ok[0][3]} <= 65")
        log(f"{tag}: round-2 party ok class {cls} {ok[0]}")
    STATS.setdefault("johto_battles", 0)
    STATS["johto_battles"] += len(got)
    return len(got)


def safe_walk(x, y, tag, tries=10):
    """walk_robust with a rewind (other RNG) if the team faints in a battle on the way."""
    import io
    for attempt in range(5):
        snap = io.BytesIO(); pb.save_state(snap)
        s2.ALLOW_LOSS = True
        try:
            m2.heal_team(0.5, tag=tag)
            return m2.walk_robust(x, y, tag, tries=tries)
        except s2.Fainted:
            log(f"{tag}: fainted (try {attempt}); rewinding")
            snap.seek(0); pb.load_state(snap); v.tick(31 * (attempt + 1))
        finally:
            s2.ALLOW_LOSS = False
    need(False, f"{tag}: kept fainting")


def land(dx, dy, tag):
    for _ in range(6):
        if M(v.addr("wPlayerState")) == 0:
            break
        v.step_dir(dx, dy)
        mash_text(max_frames=200, tag=tag)
    need(M(v.addr("wPlayerState")) == 0, f"{tag}: on land, at {where()}")
    v.tick(20)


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


def seg25_route26():
    """Route 26 south (its trainers on the way) -> Route 27."""
    load("s72_r2_route26")
    n0 = len(STATS.get("trainer_log", []))
    safe_walk(2, 94, "route26 south")
    v.shot("r2_route26_south")
    go_edge("W", "ROUTE_27", prefer_y=94)
    follower_present("route 27 east")
    check_johto_battles(n0, "route 26")
    v.shot("r2_route27_east")
    save("s73_r2_route27")


def seg25_route27_tohjo():
    """Route 27 east -> Surf -> Tohjo Falls (Surf, Waterfall up, the current down) -> Route 27 west."""
    load("s73_r2_route27")
    n0 = len(STATS.get("trainer_log", []))
    safe_walk(46, 4, "route27 east")
    r1.start_surf((46, 4), "left", "r2_surf_route27")
    surf_to(40, 6, tag="route27 pond")
    land(-1, 0, "route27 tohjo shore")
    follower_present("route 27 (tohjo shore)")
    take_warp(36, 5, "TOHJO_FALLS", approach=((0, 1, "up"),))
    v.shot("r2_tohjo_east")
    check_johto_battles(n0, "route 27 east")
    safe_walk(22, 14, "tohjo east bank")
    r1.start_surf((22, 14), "left", "r2_surf_tohjo")
    surf_to(21, 10, tag="tohjo to the falls")
    v.hold("up", 3); v.tick(8); v.tap("a", 4, 20)
    r = mash_text(tag="waterfall")
    if r == "yesno":
        s2.handle_yes_no("waterfall"); mash_text(tag="waterfall")
    for _ in range(120):
        v.tick(10)
        if where()[2] <= 5 and p1.script_idle():
            break
    need(where()[2] <= 5, f"climbed the waterfall (Waterfall), at {where()}")
    log(f"waterfall climbed to {where()}")
    v.shot("r2_tohjo_waterfall_top")
    surf_to(10, 7, tag="tohjo upper pool")
    for _ in range(10):        # onto the west falls: the current carries the player down
        v.hold("down", 8); v.tick(30)
        if where()[2] >= 12 and p1.script_idle():
            break
    need(where()[2] >= 12, f"down the west falls, at {where()}")
    surf_to(9, 14, tag="tohjo west pool")
    land(1, 0, "tohjo west bank")
    follower_present("tohjo west")
    safe_walk(13, 14, "tohjo west exit")
    need(push_until_map("down", "ROUTE_27", tries=4), f"out of Tohjo Falls, at {where()}")
    v.tick(40)
    follower_present("route 27 west")
    v.shot("r2_route27_west")
    save("s74_r2_route27_west")


def seg25_newbark_welcome():
    """Kanto-style card (before) -> Surf to New Bark -> the welcome NPC -> Johto-style card (after)."""
    load("s74_r2_route27_west")
    need(not p1.event_set("EVENT_ENTERED_JOHTO_TW"), "not welcomed yet")
    t = trainer_card("r2_card_before_welcome", pages=2)
    need("★冠軍" in t[0], "card before the welcome: champion star")
    safe_walk(18, 10, "route27 west shore")
    r1.start_surf((18, 10), "up", "r2_surf_newbark")
    surf_to(0, 8, tag="route27 to new bark")
    need(push_until_map("left", "NEW_BARK_TOWN", tries=4), f"into New Bark Town, at {where()}")
    v.tick(20)
    surf_to(18, 8, tag="new bark shore")
    p1.FACING_CHECK = True
    v.step_dir(-1, 0)        # ashore on (17, 8): the welcome scene starts
    for _ in range(40):
        mash_text(max_frames=400, tag="new bark welcome")
        if p1.event_set("EVENT_ENTERED_JOHTO_TW") and p1.script_idle():
            break
        v.tick(20)
    p1.FACING_CHECK = False
    need(p1.event_set("EVENT_ENTERED_JOHTO_TW"), "New Bark welcome seen (EVENT_ENTERED_JOHTO_TW)")
    need(any("地區的第一步了" in d for d in s2.DIALOGUE), "the welcome line was shown")
    v.tick(30)
    follower_present("new bark")
    v.shot("r2_newbark_after_welcome")
    t = trainer_card("r2_card_after_welcome", pages=3)
    need("★冠軍" in t[0], "card after the welcome: champion star")
    log(f"card pages after welcome: {[x[:40] for x in t]}")
    save("s75_r2_newbark")


if __name__ == "__main__":
    globals()[sys.argv[1]]()
    print("  STATS", STATS)
    for line, tag in s2.DIALOGUE.items():
        print(f"  [dialogue {tag}] {line}")
    if p1.COLOUR_FAIL:
        v.fail(f"pokemon pics drawn black and white (wrong CGB palette): {p1.COLOUR_FAIL}")
    if s2.ORPHANS:
        v.fail(f"stray tiles: {s2.ORPHANS}")
