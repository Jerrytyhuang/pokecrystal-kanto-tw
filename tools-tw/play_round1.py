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
SEGMENTS = ["seg3_mtmoon", "seg3_route4", "seg4_cerulean", "seg4_nugget_bridge", "seg4_route25_bill", "seg4_misty",
            "seg5_route5_6", "seg5_vermilion", "seg5_ss_anne", "seg5_surge",
            "seg6_to_route9", "seg6_route9", "seg6_rock_tunnel", "seg6_lavender",
            "seg7_route8", "seg7_celadon", "seg8_hideout", "seg8_giovanni", "seg9_erika", "seg10_to_lavender", "seg10_tower",
            "seg11_celadon_drink", "seg11_cycling_road", "seg12_safari", "seg12_koga",
            "seg13_route15", "seg13_route14", "seg13_routes15_12", "seg13_saffron_gate",
            "seg14_silph_card_key", "seg14_silph_giovanni", "seg15_dojo_sabrina",
            "seg16_to_pallet", "seg16_route21", "seg17_mansion", "seg17_blaine"]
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
SPEC.setdefault("ERIKA_GEN1", ("ErikaData", 1))   # hand-written party (parties.asm), not generated
FIX = {"MR_MIME": "MR__MIME", "FARFETCHD": "FARFETCH_D"}


def expect(const):
    """(party size, first species id, first level) for an era1_trainers.txt const."""
    mons = YELLOW[SPEC[const]]
    return (len(mons), species_id(FIX.get(mons[0][1], mons[0][1])), mons[0][0])


def battles_since(n):
    return [(sz, sp, lv) for _, sz, sp, lv in STATS.get("trainer_log", [])[n:]]


BYSTANDERS = []  # (const, flag) of the other trainers on the current map


def fight_trainer(x, y, const, flag, tag):
    """Talk to / get spotted by a trainer; assert its party is Yellow's.  A lone Pikachu can
    lose to Rock/Ground parties after wild battles on the way, so a loss rewinds to the
    snapshot taken before the approach and retries with other RNG (still joypad-only)."""
    import io
    for attempt in range(6):
        s2.use_healing_items(0.75)
        snap = io.BytesIO()
        pb.save_state(snap)
        n = len(STATS.get("trainer_log", []))
        s2.ALLOW_LOSS = True
        try:
            interact(x, y, tag=tag)
        except s2.Fainted:
            log(f"{tag}: fainted (try {attempt}); rewinding to before the approach")
            snap.seek(0)
            pb.load_state(snap)
            v.tick(23 * (attempt + 1))
            continue
        finally:
            s2.ALLOW_LOSS = False
        got = battles_since(n)
        if got:
            pool = list(BYSTANDERS)
            try:   # any trainer of the current map may spot the player on the way
                pool += [(c, f) for _, _, c, f in r1_mapinfo.trainers(v.MAPS[where()[0]]["name"])]
            except Exception:
                pass
            other = [c for c, f in pool if c != const and p1.event_set(f) and expect(c) == got[0]]
            if got[0] != expect(const) and other:
                log(f"{tag}: {other[0]} spotted the player on the way: Yellow party ok {got[0]}")
                if not p1.event_set(flag):
                    continue
            else:
                need(got[0] == expect(const), f"{tag}: party {got[0]} is Yellow's {SPEC[const]} {expect(const)}")
                log(f"{tag}: Yellow party ok {got[0]}")
        if p1.event_set(flag):
            return
        log(f"{tag}: not beaten yet (try {attempt}), at {where()}")
    need(p1.event_set(flag), f"{tag} beaten ({flag})")


def bag_intact(tag):
    """Key items / items lists end with exactly one -1 after their counts (putting Pikachu in its
    ball once wrote -1 into the key items through a clobbered object index)."""
    for num, lst, stride in (("wNumKeyItems", "wKeyItems", 1), ("wNumItems", "wItems", 2)):
        n = s2.M(v.addr(num))
        a = v.addr(lst)
        ids = [s2.M(a + stride * i) for i in range(n)]
        need(0xff not in ids and s2.M(a + stride * n) == 0xff, f"bag list {lst} intact after {tag}: {n} {ids}")


def follower_present(tag):
    """The Pikachu follower must have an object struct and be linked to the player after
    every map change (a missing follower once corrupted the player's own sprite)."""
    v.tick(20)
    bag_intact(tag)
    ff = v.rd(v.addr("wObjectFollow_Follower"))
    st = s2.M(v.addr("wPlayerState"))
    if st not in (0, 2):   # on the bike (Crystal lets you ride through gates) or surfing:
        need(ff in (0, 0xff), f"Pikachu in its ball while riding/surfing after {tag} (state {st}, follow {ff})")
        STATS["follower_in_ball"] = STATS.get("follower_in_ball", 0) + 1
        return
    need(ff not in (0, 0xff), f"follower Pikachu present after {tag} (follow index {ff}) at {where()}")
    STATS["follower_present"] = STATS.get("follower_present", 0) + 1


def take_warp(x, y, dest, approach=None):
    """Step onto warp tile (x, y) from a free neighbour and wait for dest map
    (a wild battle on the way is fought and the side retried)."""
    sides = approach or ((0, 1, "up"), (0, -1, "down"), (-1, 0, "right"), (1, 0, "left"))
    sides = [sd for sd in sides for _ in range(2)]
    for dx, dy, face in sides:
        if v.in_battle():
            fight_battle(); mash_text(tag="warp")
        src_map = where()[0]
        ok = v.walk_to(x + dx, y + dy, timeout_repath=8)
        log(f"  take_warp {dest}: walk_to {(x + dx, y + dy)} -> {ok} at {where()}")
        if where()[0] == key(dest) and where()[0] != src_map:
            # the approach path itself crossed the warp (e.g. a dock mouth next to the gangway)
            v.tick(40)
            log(f"  take_warp {dest}: arrived on the way at {where()}")
            if not v.in_battle():
                follower_present(f"warp to {dest}")
            return True
        if not ok or where()[1:] != (x + dx, y + dy):
            continue
        if key(dest) == src_map:
            # a warp inside the same map (e.g. Diglett's Cave ladders): success = we moved far
            for _ in range(3):
                v.hold(face, 12); v.tick(60)
                if v.in_battle():
                    fight_battle(); mash_text(tag="warp")
                _, px, py = where()
                if abs(px - x) + abs(py - y) > 3:
                    log(f"  take_warp {dest} (same map): arrived at {where()}")
                    v.tick(40)
                    if not v.in_battle():
                        follower_present(f"warp to {dest}")
                    return True
            continue
        if push_until_map(face, dest, tries=3):
            log(f"  take_warp {dest}: arrived at {where()}")
            v.tick(40)
            if not v.in_battle():
                follower_present(f"warp to {dest}")
            return True
    v.fail(f"warp {x},{y} -> {dest}, at {where()}")


def answer_yes_at(x, y, tag, _retry=3, sides=None):
    """Interact with (x, y) and answer YES to its question (retries after a wild battle)."""
    for dx, dy, face in (sides or ((0, 1, "up"), (0, -1, "down"), (-1, 0, "right"), (1, 0, "left"))):
        if not v.walk_to(x + dx, y + dy, timeout_repath=6) or where()[1:] != (x + dx, y + dy):
            continue
        v.hold(face, 3); v.tick(8)
        v.tap("a", 4, 20)
        r = mash_text(tag=tag)
        if r == "yesno":
            v.shot(f"r1_{tag}_ask")
            for _ in range(5):              # the menu may not take input on its first frames
                v.tick(16)
                v.tap("a", 4, 30)
                if not v.yes_no_visible():
                    break
            for _ in range(4):             # follow-ups (nickname: no) are answered by handle_yes_no
                if mash_text(tag=tag) != "yesno":
                    break
                s2.handle_yes_no(tag)
            return True
        for _ in range(240):                # a wild battle can start on the step before
            if v.in_battle():
                break
            v.tick(1)
        if v.in_battle() and _retry:
            log(f"{tag}: wild battle interrupted, fighting and retrying")
            fight_battle()
            mash_text(tag=tag)
            return answer_yes_at(x, y, tag, _retry - 1, sides)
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


MTMOON_MIN_LV = 26


def seg3_mtmoon():
    """Gen 1 Mt. Moon: 1F trainers, B1F, B2F (Rockets, Super Nerd, fossil, Jessie & James), exit to Route 4."""
    load("s20_route3_done")
    enter_door(52, 1, "MOUNT_MOON", below=True)
    follower_present("entering Mt. Moon")
    v.tick(90)
    need(not v.in_battle(), "no ambush on entering Mt. Moon")
    v.shot("r1_mtmoon_1f")
    # A lone Pikachu below ~L26 cannot beat the 1F Hiker's Geodude/Onix (RNG of the Route 2
    # grind decides the level here): train on the cave floor, healing in Pewter when low.
    entry = where()[1:]
    if party()[0] < MTMOON_MIN_LV:
        def mtmoon_heal():
            log(f"mt. moon grind: heal in Pewter (L{party()[0]}, HP {party()[1]}/{party()[2]})")
            v.walk_to(*entry, timeout_repath=8)
            need(push_until_map("down", "ROUTE_3", tries=4), f"out of Mt. Moon, at {where()}")
            v.tick(40)
            for _ in range(4):   # Route 3 meets Pewter on row 9 only
                if where()[0] == key("PEWTER_CITY"):
                    break
                v.walk_to(0, 9, timeout_repath=10)
                push_until_map("left", "PEWTER_CITY", tries=4)
                v.tick(40)
            need(where()[0] == key("PEWTER_CITY"), f"back in Pewter, at {where()}")
            enter_door(13, 25, "PEWTER_POKECENTER_1F")
            heal_at_center("PEWTER_POKECENTER_1F", "PEWTER_CITY")
            v.walk_to(34, 17)
            push_until_map("right", "ROUTE_3", tries=10)
            need(v.wait_map(*key("ROUTE_3"), timeout=600), f"route 3, at {v.loc()}")
            v.tick(40)
            enter_door(52, 1, "MOUNT_MOON", below=True)
            v.tick(60)
        ex, ey = entry
        spots = [(ex, ey - 2), (ex - 2, ey - 2), (ex, ey - 4), (ex + 2, ey - 2)]
        s2.grind(MTMOON_MIN_LV, spots, mtmoon_heal)
        if s2.need_heal(0.9):
            mtmoon_heal()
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
    s2.use_healing_items(0.7)
    fight_trainer(12, 8, "SUPER_NERD_MTMOON2", "EVENT_BEAT_MTMOONB2F_SUPER_NERD", "mtmoon super nerd")
    answer_yes_at(12, 6, "dome fossil")
    need(p1.event_set("EVENT_GOT_DOME_FOSSIL_G1"), "got the Dome Fossil")
    need(p1.event_set("EVENT_HIDE_MTMOON_FOSSILS"), "both fossils gone")
    v.shot("r1_mtmoon_fossil")
    # Jessie & James: stepping on (3, 5)
    s2.use_healing_items(0.8)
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
    """Route 4 (Crystal layout). Yellow's L31 lass stands on the optional upper ledge
    (as on Yellow's cliff top), so she is fought here but a loss is allowed."""
    load("s20b_route4")
    # Mt. Moon's Koffing may leave the lead poisoned and low: Gen 2 poison can faint it
    # on the walk to Cerulean, so top up with Potions before the lass and the walk
    s2.use_healing_items(0.9, max_uses=8)
    log(f"route 4 start: party {party()[:3]}")
    save("s20c_route4_topped")
    want = (3, species_id("PARAS"), 31)
    seen = None
    beaten = False
    play_slice2.ALLOW_LOSS = True
    try:
        for attempt in range(5):
            if attempt:
                load("s20c_route4_topped")
                v.tick(attempt * 37)
            nlog = len(STATS.get("trainer_log", []))
            try:
                interact(30, 2, tag="route4 lass")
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
        load("s20c_route4_topped")
    v.shot("r1_route4_after")
    save("s21_route4")


# --- segment 1b: Cerulean, Nugget Bridge, Bill, Misty ------------------------------

def scripted_battle(trigger, flag, const=None, want=None, tag="scripted", allow_loss=False):
    """Run `trigger()` (input that starts a scripted encounter), then mash text/fight until
    `flag` is set. Asserts the first battle's party is Yellow's."""
    import io
    s2.use_healing_items(0.6)
    n = len(STATS.get("trainer_log", []))
    for attempt in range(6):       # a lost fight is rewound to before the trigger (real input again)
        snap = io.BytesIO(); pb.save_state(snap)
        s2.ALLOW_LOSS = not allow_loss
        try:
            trigger()
            for _ in range(300):
                if v.in_battle():
                    fight_battle(allow_loss=allow_loss)
                r = mash_text(max_frames=300, tag=tag)
                if r == "yesno":
                    s2.handle_yes_no(tag)
                if p1.event_set(flag) and p1.script_idle() and not v.in_battle():
                    break
            break
        except s2.Fainted:
            log(f"{tag}: fainted (try {attempt}); rewinding to before the trigger")
            snap.seek(0); pb.load_state(snap); v.tick(23 * (attempt + 1))
            del STATS.get("trainer_log", [])[n:]
        finally:
            s2.ALLOW_LOSS = False
    mash_text(tag=tag)
    got = battles_since(n)
    exp = want or expect(const)
    need(got and got[0] == exp, f"{tag}: party {got[:1]} is Yellow's {exp}")
    need(p1.event_set(flag), f"{tag}: {flag}")
    log(f"{tag}: Yellow party ok {got[0]}")


def heal_cerulean(back_to=None):
    """Walk to the Cerulean Pokecenter, heal, and (optionally) walk back onto `back_to`."""
    log(f"heal in Cerulean (HP {party()[1]}/{party()[2]}), from {where()}")
    for _ in range(6):
        m = where()[0]
        if m == key("CERULEAN_CITY"):
            break
        if m == key("ROUTE_25"):
            p1.walk_off_robust("W", tries=6)
        elif m == key("ROUTE_24"):
            p1.walk_off_robust("S", tries=6)
        elif m == key("CERULEAN_GYM"):
            take_warp(4, 13, "CERULEAN_CITY", approach=((0, -1, "down"),))
        else:
            v.fail(f"heal_cerulean from {where()}")
        v.tick(40)
    enter_door(19, 17, "CERULEAN_POKECENTER_1F")
    heal_at_center("CERULEAN_POKECENTER_1F", "CERULEAN_CITY")
    route = {"ROUTE_24": ["N"], "ROUTE_25": ["N", "E"]}.get(back_to, [])
    for d in route:
        p1.walk_off_robust(d, prefer_x=20 if d == "N" else None, tries=8)
        v.tick(40)
    if back_to:
        need(where()[0] == key(back_to), f"back on {back_to}, at {where()}")


def maybe_heal(back_to, frac=0.5):
    if play_slice2.need_heal(frac):
        heal_cerulean(back_to)


def seg4_cerulean():
    """Route 4 -> Cerulean (Gen 1 map): heal, the Yellow rival at the bridge, the Dig thief."""
    load("s21_route4")
    for _ in range(4):
        if where()[0] == key("CERULEAN_CITY"):
            break
        p1.walk_off_robust("E", tries=6)
    need(v.wait_map(*key("CERULEAN_CITY"), timeout=300), f"cerulean, at {v.loc()}")
    v.tick(60)
    v.shot("r1_cerulean_arrive")
    enter_door(19, 17, "CERULEAN_POKECENTER_1F")
    v.shot("r1_cerulean_center")
    talk_all = [(8, 4), (1, 5)]
    for x, y in talk_all:
        interact(x, y, tag=f"cerulean center {x},{y}")
    heal_at_center("CERULEAN_POKECENTER_1F", "CERULEAN_CITY")
    for x, y, tag in ((23, 19, "cerulean sign"), (27, 21, "cerulean gym sign"), (11, 25, "bike shop sign")):
        interact(x, y, tag=tag)
    v.shot("r1_cerulean_sign")

    def rival():
        for _ in range(5):           # a wandering NPC can block the street north: wait and retry
            if v.walk_to(20, 7, timeout_repath=8) and where()[1:] == (20, 7):
                break
            if v.in_battle() or not p1.script_idle():
                return
            v.tick(90)
        v.hold("up", 6)
    scripted_battle(rival, "EVENT_BEAT_CERULEAN_RIVAL_G1", "RIVAL1_CERULEAN_G1", tag="cerulean rival", allow_loss=True)
    v.shot("r1_cerulean_rival_after")
    maybe_heal(None)
    # the trashed house and the Rocket who stole TM28 (Dig)
    enter_door(27, 11, "CERULEAN_POLICE_STATION")
    v.shot("r1_cerulean_trashed_house")
    interact(2, 1, tag="trashed house guru")
    take_warp(3, 0, "CERULEAN_CITY", approach=((0, 1, "up"),))
    def thief():
        v.walk_to(29, 9, timeout_repath=8)
        v.hold("right", 6)
    scripted_battle(thief, "EVENT_BEAT_CERULEAN_ROCKET_G1", "GRUNTM_CERULEAN_G1", tag="cerulean rocket")
    mash_text(tag="cerulean rocket")
    need(p1.event_set("EVENT_GOT_TM28_CERULEAN_G1"), "TM28 (Dig) returned")
    v.shot("r1_cerulean_tm28")
    save("s22_cerulean")


R24_BRIDGE = [  # (x, y, const, flag), south to north
    (11, 31, "BUG_CATCHER_R24_G1", "EVENT_BEAT_R24_TRAINER_5"),
    (10, 28, "LASS_R24_G1B", "EVENT_BEAT_R24_TRAINER_4"),
    (11, 25, "YOUNGSTER_R24_G1", "EVENT_BEAT_R24_TRAINER_3"),
    (10, 22, "LASS_R24_G1A", "EVENT_BEAT_R24_TRAINER_2"),
    (11, 19, "CAMPER_R24_G1B", "EVENT_BEAT_R24_TRAINER_1"),
]


def seg4_nugget_bridge():
    """Route 24: five bridge trainers, the Rocket recruiter, Damian's Charmander, TM45."""
    load("s22_cerulean")
    maybe_heal(None, 0.8)
    v.walk_to(20, 1, timeout_repath=8)
    p1.walk_off_robust("N", prefer_x=20, tries=8)
    need(v.wait_map(*key("ROUTE_24"), timeout=300), f"route 24, at {v.loc()}")
    v.tick(40)
    v.shot("r1_route24_arrive")
    for x, y, const, flag in R24_BRIDGE:
        maybe_heal("ROUTE_24")
        fight_trainer(x, y, const, flag, f"route24 {const}")
    maybe_heal("ROUTE_24")
    def recruiter():
        v.walk_to(10, 16, timeout_repath=8)
        v.hold("up", 6)
    scripted_battle(recruiter, "EVENT_BEAT_NUGGET_ROCKET_G1", "GRUNTM_NUGGET_G1", tag="nugget rocket")
    v.shot("r1_nugget_rocket_after")
    maybe_heal("ROUTE_24")
    fight_trainer(5, 20, "CAMPER_R24_G1A", "EVENT_BEAT_R24_TRAINER_0", "route24 grass camper")
    n0 = s2.M(v.addr("wPartyCount"))
    answer_yes_at(6, 5, "damian charmander")
    need(p1.event_set("EVENT_GOT_CHARMANDER_G1"), "Damian gave Charmander")
    need(s2.M(v.addr("wPartyCount")) == n0 + 1, "Charmander joined the party")
    v.shot("r1_route24_charmander")
    interact(10, 5, tag="route24 tm45")
    need(p1.event_set("EVENT_R24_TM45"), "TM45 picked up")
    save("s23_nugget_bridge")


R25_TRAINERS = [
    (8, 4, "HIKER_R25_G1A", "EVENT_BEAT_R25_TRAINER_6"),
    (13, 7, "HIKER_R25_G1C", "EVENT_BEAT_R25_TRAINER_8"),
    (14, 2, "YOUNGSTER_R25_G1A", "EVENT_BEAT_R25_TRAINER_0"),
    (18, 5, "YOUNGSTER_R25_G1B", "EVENT_BEAT_R25_TRAINER_1"),
    (18, 8, "LASS_R25_G1A", "EVENT_BEAT_R25_TRAINER_3"),
    (23, 9, "HIKER_R25_G1B", "EVENT_BEAT_R25_TRAINER_7"),
    (24, 4, "CAMPER_R25_G1", "EVENT_BEAT_R25_TRAINER_2"),
    (32, 3, "YOUNGSTER_R25_G1C", "EVENT_BEAT_R25_TRAINER_4"),
    (37, 4, "LASS_R25_G1B", "EVENT_BEAT_R25_TRAINER_5"),
]


def seg4_route25_bill():
    """Route 25 (nine Yellow trainers), Bill's Clefairy accident, the S.S. Ticket."""
    load("s23_nugget_bridge")
    p1.walk_off_robust("E", tries=8)
    need(v.wait_map(*key("ROUTE_25"), timeout=300), f"route 25, at {v.loc()}")
    v.tick(40)
    v.shot("r1_route25_arrive")
    for x, y, const, flag in R25_TRAINERS:
        maybe_heal("ROUTE_25")
        if p1.event_set(flag):
            continue
        fight_trainer(x, y, const, flag, f"route25 {const}")
    interact(22, 2, tag="route25 tm19")
    interact(43, 3, tag="bill sign")
    take_warp(45, 3, "BILLS_HOUSE", approach=((0, 1, "up"),))
    v.shot("r1_bill_clefairy")
    answer_yes_at(6, 5, "bill clefairy")
    need(p1.event_set("EVENT_HELPED_BILL_G1"), "agreed to help Bill")
    interact(2, 1, tag="cell separator")
    need(p1.event_set("EVENT_HIDE_BILL_CLEFAIRY_G1"), "cell separation ran")
    v.shot("r1_bill_human")
    interact(6, 5, tag="bill ticket")
    need(p1.event_set("EVENT_GOT_SS_TICKET_G1"), "S.S. Ticket from Bill")
    v.shot("r1_bill_ticket")
    exit_bottom("ROUTE_25")
    save("s24_bill")


def seg4_misty():
    """Back to Cerulean: Melanie, the Badge House, the Mart, the Bike Shop; Misty (Cascade Badge, TM11)."""
    load("s24_bill")
    heal_cerulean(None)
    enter_door(13, 15, "CERULEAN_TRADE_SPEECH_HOUSE")
    interact(2, 4, tag="melanie")
    log(f"melanie: bulbasaur given={p1.event_set('EVENT_GOT_BULBASAUR_G1')} (needs happiness >= 147)")
    v.shot("r1_melanie")
    exit_bottom("CERULEAN_CITY")
    enter_door(9, 11, "CERULEAN_GYM_BADGE_SPEECH_HOUSE")
    interact(2, 3, tag="badge house")
    exit_bottom("CERULEAN_CITY")
    enter_door(25, 25, "CERULEAN_MART")
    interact(1, 6, tag="cerulean mart cooltrainer")
    v.shot("r1_cerulean_mart")
    exit_bottom("CERULEAN_CITY")
    enter_door(13, 25, "CERULEAN_BIKE_SHOP_G1")
    interact(7, 2, tag="bike shop clerk")
    v.shot("r1_bike_shop")
    exit_bottom("CERULEAN_CITY")
    enter_door(30, 19, "CERULEAN_GYM")
    v.shot("r1_cerulean_gym")
    fight_trainer(8, 7, "SWIMMERM_CERULEAN_GYM_G1", "EVENT_BEAT_CERULEAN_GYM_TRAINER_1", "cerulean gym swimmer")
    fight_trainer(2, 3, "PICNICKER_CERULEAN_GYM_G1", "EVENT_BEAT_CERULEAN_GYM_TRAINER_0", "cerulean gym picnicker")
    n = len(STATS.get("trainer_log", []))
    interact(4, 2, tag="misty")
    got = battles_since(n)
    need(got and got[0] == (2, species_id("STARYU"), 18), f"Misty is Yellow's (L18 Staryu, L21 Starmie): {got}")
    need(p1.event_set("EVENT_BEAT_MISTY_G1"), "Misty beaten")
    need(p1.event_set("EVENT_GOT_TM11_MISTY"), "TM11 from Misty")
    v.shot("r1_misty_after")
    interact(7, 10, tag="cerulean gym guide")
    save("s25_misty")


# --- segment 2: Routes 5/6 -> Vermilion -> S.S. Anne -> Lt. Surge ------------------

R6_TRAINERS = [  # (x, y, const, flag), in walking order from the Underground Path exit
    (19, 26, "BUG_CATCHER_R6_G1B", "EVENT_BEAT_R6_TRAINER_5"),
    (11, 30, "PICNICKER_R6_G1B", "EVENT_BEAT_R6_TRAINER_4"),
    (11, 31, "CAMPER_R6_G1B", "EVENT_BEAT_R6_TRAINER_3"),
    (11, 21, "PICNICKER_R6_G1A", "EVENT_BEAT_R6_TRAINER_1"),
    (10, 21, "CAMPER_R6_G1A", "EVENT_BEAT_R6_TRAINER_0"),
    (0, 15, "BUG_CATCHER_R6_G1A", "EVENT_BEAT_R6_TRAINER_2"),
]


def seg5_route5_6():
    """Cerulean -> Route 5 -> Underground Path -> Route 6 (six Yellow trainers) -> Vermilion."""
    load("s25_misty")
    heal_cerulean(None)
    # Gen 1 Cerulean: the south exit is walled off from the town (ledges, the Cut tree);
    # the way to Route 5 is through the trashed house and out of its back wall
    enter_door(27, 11, "CERULEAN_POLICE_STATION")
    take_warp(3, 0, "CERULEAN_CITY", approach=((0, 1, "up"),))
    # skirt the ledge row (a long hold on a ledge tile jumps it back into the town)
    for wp in ((36, 18), (36, 22), (20, 30)):
        need(v.walk_to(*wp, timeout_repath=8), f"Cerulean south {wp}, at {where()}")
    p1.walk_off_robust("S", prefer_x=20, tries=8)
    need(v.wait_map(*key("ROUTE_5"), timeout=300), f"route 5, at {v.loc()}")
    v.tick(40)
    v.shot("r1_route5_arrive")
    interact(17, 29, tag="route5 underground sign")
    enter_door(17, 27, "ROUTE_5_UNDERGROUND_PATH_ENTRANCE")
    follower_present("route 5 underground entrance")
    take_warp(4, 3, "UNDERGROUND_PATH")
    v.shot("r1_underground_path")
    take_warp(3, 24, "ROUTE_6_UNDERGROUND_PATH_ENTRANCE", approach=((0, -1, "down"),))
    exit_bottom("ROUTE_6", xs=(3, 4))
    follower_present("route 6")
    v.shot("r1_route6_arrive")
    interact(19, 15, tag="route6 underground sign")
    for x, y, const, flag in R6_TRAINERS:
        if p1.event_set(flag):
            continue
        fight_trainer(x, y, const, flag, f"route6 {const}")
    s2.use_healing_items(0.5)
    p1.walk_off_robust("S", prefer_x=10, tries=8)
    need(v.wait_map(*key("VERMILION_CITY"), timeout=300), f"vermilion, at {v.loc()}")
    v.tick(60)
    follower_present("vermilion")
    v.shot("r1_vermilion_arrive")
    save("s26_route6")


def seg5_vermilion():
    """Vermilion: Pokecenter, Mart, Fan Club (Bike Voucher), Old Rod, Officer Jenny, the ticket check."""
    load("s26_route6")
    enter_door(11, 3, "VERMILION_POKECENTER_1F")
    v.shot("r1_vermilion_center")
    interact(7, 2, tag="vermilion center guru")
    heal_at_center("VERMILION_POKECENTER_1F", "VERMILION_CITY")
    for x, y, tag in ((27, 3, "vermilion sign"), (37, 13, "vermilion notice"), (7, 19, "vermilion gym sign"),
                      (29, 15, "vermilion harbor sign")):
        interact(x, y, tag=tag)
    interact(19, 15, tag="officer jenny (no badge)")
    need(not p1.event_set("EVENT_GOT_SQUIRTLE_G1"), "no Squirtle before the Thunder Badge")
    enter_door(9, 13, "POKEMON_FAN_CLUB")
    v.shot("r1_fan_club")
    answer_yes_at(3, 1, "fan club chairman")
    need(p1.event_set("EVENT_GOT_BIKE_VOUCHER_G1"), "Bike Voucher from the chairman")
    exit_bottom("VERMILION_CITY")
    enter_door(7, 3, "VERMILION_FISHING_SPEECH_HOUSE")
    answer_yes_at(2, 4, "fishing guru")
    need(p1.event_set("EVENT_GOT_OLD_ROD_G1"), "Old Rod from the Fishing Guru")
    exit_bottom("VERMILION_CITY")
    enter_door(23, 13, "VERMILION_MART")
    v.shot("r1_vermilion_mart")
    interact(5, 2, tag="vermilion mart cooltrainer")
    exit_bottom("VERMILION_CITY")
    enter_door(23, 19, "VERMILION_DIGLETTS_CAVE_SPEECH_HOUSE")
    interact(5, 3, tag="pidgey house youngster")
    exit_bottom("VERMILION_CITY")
    enter_door(15, 13, "VERMILION_MAGNET_TRAIN_SPEECH_HOUSE")
    interact(3, 5, tag="hm house gentleman")
    exit_bottom("VERMILION_CITY")
    # the sailor checks the S.S. Ticket at (18, 30); then the dock
    v.walk_to(18, 29, timeout_repath=8)
    v.hold("down", 6)
    mash_text(tag="ss anne ticket")
    v.shot("r1_ss_ticket")
    need(where()[1:] == (18, 30), f"ticket check let the player through, at {where()}")
    need(push_until_map("down", "VERMILION_DOCK_G1", tries=4), "onto the dock")
    v.tick(40)
    v.shot("r1_vermilion_dock")
    save("s27_vermilion")


def seg5_ss_anne():
    """S.S. Anne: the Yellow rival on 2F, the seasick captain (HM01), back to Vermilion."""
    load("s27_vermilion")
    take_warp(14, 2, "SS_ANNE_1F_G1")
    v.shot("r1_ss_anne_1f")
    take_warp(2, 6, "SS_ANNE_2F_G1")
    v.shot("r1_ss_anne_2f")
    def rival():
        v.walk_to(36, 9, timeout_repath=8)
        v.hold("up", 6)
    scripted_battle(rival, "EVENT_BEAT_SS_ANNE_RIVAL_G1", "RIVAL1_SS_ANNE_G1", tag="ss anne rival", allow_loss=False)
    v.shot("r1_ss_anne_rival_after")
    take_warp(36, 4, "SS_ANNE_CAPTAINS_ROOM_G1", approach=((0, 1, "up"),))
    v.shot("r1_captain")
    interact(4, 2, tag="captain")
    mash_text(tag="captain")
    need(p1.event_set("EVENT_GOT_HM01_G1"), "HM01 from the captain")
    v.shot("r1_captain_hm01")
    take_warp(0, 7, "SS_ANNE_2F_G1", approach=((0, -1, "down"), (1, 0, "left")))
    take_warp(2, 4, "SS_ANNE_1F_G1")
    take_warp(27, 0, "VERMILION_DOCK_G1", approach=((0, 1, "up"),))
    take_warp(14, 0, "VERMILION_CITY", approach=((0, 1, "up"),))
    v.tick(40)
    need(p1.event_set("EVENT_SS_ANNE_LEFT_G1"), "the S.S. Anne has sailed")
    v.shot("r1_ss_anne_left")
    save("s28_ss_anne")


def party_species():
    n = s2.M(v.addr("wPartyCount"))
    return [s2.M(v.addr("wPartySpecies") + i) for i in range(n)]


def party_moves(slot):
    base = v.addr("wPartyMon1") + 0x30 * slot
    return [s2.M(base + 2 + i) for i in range(4)]


def teach_hm(move_zh, move_id, slot, tag):
    """Start -> Pack -> TM/HM pocket -> the HM teaching `move_zh` -> party slot `slot`."""
    p1.settle(20)
    v.tap("start", 4, 30); p1.settle(10)
    need(p1.pack_from_start(), "start menu: pack")
    p1.settle(30)
    def visible():
        return s2._row_with_item(move_zh) is not None or any(move_zh in r for r in p1.screen_text()[:12])
    for _ in range(6):
        if visible():
            break
        # HMs sit after every TM in the TM/HM pocket: scroll down until the list stops moving
        last, same = None, 0
        for _ in range(90):
            scr = p1.screen_text()
            if visible():
                break
            same = same + 1 if scr == last else 0
            if same >= 3:            # a tap can be dropped while the list redraws
                break
            last = scr
            v.tap("down", 3, 10); p1.settle(4)
        if visible():
            break
        v.tap("right", 4, 30); p1.settle(10)
    ty = next((y for y, r in enumerate(p1.screen_text()) if move_zh in r and y < 12), None)
    need(ty is not None, f"{tag}: {move_zh} in the TM/HM pocket")
    need(s2._cursor_to_row(ty), f"{tag}: cursor on {move_zh}")
    v.shot(f"r1_{tag}_pocket")
    v.tap("a", 4, 30)
    for _ in range(60):
        if v.yes_no_visible():
            break
        v.tap("a", 3, 12)
    need(v.yes_no_visible(), f"{tag}: teach question")
    for _ in range(5):      # a YES pressed too early is dropped; the party list must be up
        v.tap("a", 4, 40); p1.settle(40)
        if not v.yes_no_visible():
            break
    # the party list remembers the last cursor: move it by wMenuCursorY, not by counting taps
    need(s2.menu_cursor_to(slot + 1), f"{tag}: party cursor on slot {slot + 1}")
    v.shot(f"r1_{tag}_party")
    v.tap("a", 4, 40)
    for _ in range(80):
        if move_id in party_moves(slot):
            break
        if v.yes_no_visible():
            s2.handle_yes_no(tag)
        v.tap("a", 3, 12)
    need(move_id in party_moves(slot), f"{tag}: slot {slot} learned {move_zh} ({party_moves(slot)})")
    for _ in range(16):
        v.tap("b", 4, 16)
        if p1.script_idle():
            break
    p1.settle(20)
    log(f"{tag}: party slot {slot} knows {move_zh}")


VG_TRAINERS = [
    (0, 10, "SAILOR_VERMILION_GYM_G1", "EVENT_BEAT_VERMILION_GYM_TRAINER_2"),
    (3, 8, "GUITARIST_VERMILION_GYM_G1", "EVENT_BEAT_VERMILION_GYM_TRAINER_1"),
    (9, 6, "GENTLEMAN_VERMILION_GYM_G1", "EVENT_BEAT_VERMILION_GYM_TRAINER_0"),
]


def can_xy(i):
    return 1 + 2 * (i // 3), 7 + 2 * (i % 3)


def seg5_surge():
    """HM01 (Cut) to Charmander, the Cut tree, the gym trainers, the trash-can locks, Lt. Surge
    (Thunder Badge, TM24), then Officer Jenny's Squirtle."""
    load("s28_ss_anne")
    sp = party_species()
    char = species_id("CHARMANDER")
    need(char in sp, f"Charmander in the party {sp}")
    teach_hm("居合斬", 15, sp.index(char), "teach_cut")       # CUT = $0f
    enter_door(11, 3, "VERMILION_POKECENTER_1F")
    heal_at_center("VERMILION_POKECENTER_1F", "VERMILION_CITY")
    cut_tree(15, 18, "vermilion cut tree")
    v.tick(60)
    v.shot("r1_vermilion_cut")
    enter_door(12, 19, "VERMILION_GYM")
    v.shot("r1_vermilion_gym")
    follower_present("vermilion gym")
    for x, y, const, flag in VG_TRAINERS:
        if p1.event_set(flag):
            continue
        fight_trainer(x, y, const, flag, f"vermilion gym {const}")
    s2.use_healing_items(0.6)
    # the locks: the first is in an even can, the second next to it (read, not written)
    for attempt in range(8):
        if p1.event_set("EVENT_VERMILION_GYM_LOCK2_G1"):
            break
        first = s2.M(v.addr("wMobileTradeRoomSceneID"))
        if first > 14:
            interact(*can_xy(0), tag="trash can probe")
            continue
        for _ in range(4):   # the turn toward the can is sometimes eaten: read it again
            cx, cy = can_xy(first)
            if v.walk_to(cx, cy + 1, timeout_repath=8) and where()[1:] == (cx, cy + 1):
                v.tick(16); v.hold("up", 8); v.tick(16)
                v.tap("a", 4, 20); mash_text(tag=f"trash can {first}")
            else:
                interact(cx, cy, tag=f"trash can {first}")
            if p1.event_set("EVENT_VERMILION_GYM_LOCK1_G1"):
                break
        need(p1.event_set("EVENT_VERMILION_GYM_LOCK1_G1"), f"first lock in can {first}")
        v.shot("r1_gym_lock1")
        second = s2.M(v.addr("wMobileBattleRoomSceneID")) & 0xf
        interact(*can_xy(second), tag=f"trash can {second}")
        log(f"trash cans: first {first}, second {second}, lock2={p1.event_set('EVENT_VERMILION_GYM_LOCK2_G1')}")
    need(p1.event_set("EVENT_VERMILION_GYM_LOCK2_G1"), "both trash-can locks opened")
    v.shot("r1_gym_door_open")
    s2.use_healing_items(0.8)
    n = len(STATS.get("trainer_log", []))
    interact(5, 1, tag="surge")
    mash_text(tag="surge")
    got = battles_since(n)
    need(got and got[0] == (1, species_id("RAICHU"), 28), f"Surge is Yellow's (L28 Raichu): {got[:1]}")
    need(p1.event_set("EVENT_BEAT_SURGE_G1"), "Surge beaten")
    need(p1.event_set("EVENT_GOT_TM24_SURGE"), "TM24 from Surge")
    v.shot("r1_surge_after")
    interact(4, 14, tag="vermilion gym guide")
    v.walk_to(4, 16, timeout_repath=8)
    need(push_until_map("down", "VERMILION_CITY", tries=4), "out of the gym")
    v.tick(40)
    # the Cut tree grows back when the map reloads: cut it again on the way out
    cut_tree(15, 18, "vermilion cut tree again")
    n0 = s2.M(v.addr("wPartyCount"))
    answer_yes_at(19, 15, "officer jenny squirtle")
    need(p1.event_set("EVENT_GOT_SQUIRTLE_G1"), "Officer Jenny gave Squirtle")
    need(s2.M(v.addr("wPartyCount")) == n0 + 1, "Squirtle joined the party")
    v.shot("r1_jenny_squirtle")
    save("s29_surge")


# --- segment 3: Routes 9/10 -> Rock Tunnel -> Lavender ---------------------------

def seg6_to_route9():
    """Vermilion -> Route 6 -> Underground Path -> Route 5 -> Cerulean; Cut the tree to Route 9."""
    load("s29_surge")
    # Super Potions for Route 9 / Rock Tunnel (long trainer runs, no Pokecenter inside the tunnel)
    qty = min(16, s2.money() // 700)
    if qty > 0:
        enter_door(23, 13, "VERMILION_MART")
        s2.buy_items((1, 3), "好傷藥", qty)
        exit_bottom("VERMILION_CITY")
    p1.walk_off_robust("N", tries=8)
    need(v.wait_map(*key("ROUTE_6"), timeout=300), f"route 6, at {v.loc()}")
    v.tick(40)
    enter_door(17, 13, "ROUTE_6_UNDERGROUND_PATH_ENTRANCE")
    take_warp(4, 3, "UNDERGROUND_PATH")
    take_warp(3, 2, "ROUTE_5_UNDERGROUND_PATH_ENTRANCE", approach=((0, 1, "up"),))
    exit_bottom("ROUTE_5", xs=(3, 4))
    follower_present("route 5")
    p1.walk_off_robust("N", tries=8)
    need(v.wait_map(*key("CERULEAN_CITY"), timeout=300), f"cerulean, at {v.loc()}")
    v.tick(40)
    heal_cerulean(None)
    # the Bike Voucher (S.S. Anne) -> Bicycle at the Cerulean bike shop
    enter_door(13, 25, "CERULEAN_BIKE_SHOP_G1")
    interact(7, 2, tag="bike shop clerk")
    mash_text(tag="bike shop")
    need(p1.event_set("EVENT_GOT_BICYCLE_G1"), "exchanged the Bike Voucher for a Bicycle")
    v.shot("r1_bicycle")
    exit_bottom("CERULEAN_CITY", xs=(2, 3))
    cut_tree(19, 28, "cerulean cut tree")
    v.tick(60)
    v.shot("r1_cerulean_cut")
    p1.walk_off_robust("E", tries=8)
    need(v.wait_map(*key("ROUTE_9"), timeout=300), f"route 9, at {v.loc()}")
    v.tick(40)
    follower_present("route 9")
    v.shot("r1_route9_arrive")
    save("s30_route9")


R9_TRAINERS = [  # west to east
    (13, 10, "PICNICKER_R9_G1A", "EVENT_BEAT_R9_TRAINER_0"),
    (16, 15, "HIKER_R9_G1A", "EVENT_BEAT_R9_TRAINER_4"),
    (22, 2, "BUG_CATCHER_R9_G1A", "EVENT_BEAT_R9_TRAINER_6"),
    (24, 7, "YOUNGSTER_R9_G1", "EVENT_BEAT_R9_TRAINER_1"),
    (31, 7, "CAMPER_R9_G1", "EVENT_BEAT_R9_TRAINER_2"),
    (40, 8, "BUG_CATCHER_R9_G1B", "EVENT_BEAT_R9_TRAINER_8"),
    (43, 3, "HIKER_R9_G1B", "EVENT_BEAT_R9_TRAINER_5"),
    (45, 15, "HIKER_R9_G1C", "EVENT_BEAT_R9_TRAINER_7"),
    (48, 8, "PICNICKER_R9_G1B", "EVENT_BEAT_R9_TRAINER_3"),
]


def seg6_route9():
    """Route 9: nine Yellow trainers, TM30; Route 10 north: picnicker, Pokecenter."""
    load("s30_route9")
    s2.TYPE_HELPER[0] = True   # Water/Grass party member takes Rock/Ground foes
    if ram_refresh()[8][5] == "CUT_TREE":   # Yellow's Route 9 mouth has its own Cut tree
        cut_tree(5, 8, "route9 cut tree")
    interact(25, 7, tag="route9 sign")
    for x, y, const, flag in R9_TRAINERS:
        if p1.event_set(flag):
            continue
        s2.use_healing_items(0.5)
        fight_trainer(x, y, const, flag, f"route9 {const}")
    interact(10, 15, tag="route9 tm30")
    log(f"route9 TM30 picked: {p1.event_set('EVENT_R9_ITEM_0')}")
    p1.walk_off_robust("E", tries=8)
    need(v.wait_map(*key("ROUTE_10_NORTH"), timeout=300), f"route 10, at {v.loc()}")
    v.tick(40)
    follower_present("route 10")
    v.shot("r1_route10_arrive")
    if not p1.event_set("EVENT_BEAT_R10_TRAINER_3"):
        s2.use_healing_items(0.5)
        fight_trainer(7, 25, "PICNICKER_R10_G1A", "EVENT_BEAT_R10_TRAINER_3", "route10 picnicker north")
    interact(12, 19, tag="route10 pokecenter sign")
    enter_door(11, 19, "ROUTE_10_POKECENTER_1F")
    v.shot("r1_route10_center")
    heal_at_center("ROUTE_10_POKECENTER_1F", "ROUTE_10_NORTH")
    save("s31_route10")


RT_PATH = [  # (map const, trainers to fight on the way, warp to take, destination)
    ("ROCK_TUNNEL_1F", [(23, 8, "POKEMANIAC_RT1F_G1", "EVENT_BEAT_RT1F_TRAINER_3")], (37, 3), "ROCK_TUNNEL_B1F"),
    ("ROCK_TUNNEL_B1F", [(33, 5, "HIKER_RTB1F_G1C", "EVENT_BEAT_RTB1F_TRAINER_6"),
                         (30, 10, "HIKER_RTB1F_G1B", "EVENT_BEAT_RTB1F_TRAINER_4"),
                         (11, 13, "PICNICKER_RTB1F_G1A", "EVENT_BEAT_RTB1F_TRAINER_0"),
                         (6, 10, "HIKER_RTB1F_G1A", "EVENT_BEAT_RTB1F_TRAINER_1"),
                         (3, 5, "POKEMANIAC_RTB1F_G1A", "EVENT_BEAT_RTB1F_TRAINER_2")], (3, 3), "ROCK_TUNNEL_1F"),
    ("ROCK_TUNNEL_1F", [(37, 21, "PICNICKER_RT1F_G1A", "EVENT_BEAT_RT1F_TRAINER_4"),
                        (32, 24, "PICNICKER_RT1F_G1C", "EVENT_BEAT_RT1F_TRAINER_6"),
                        (22, 24, "PICNICKER_RT1F_G1B", "EVENT_BEAT_RT1F_TRAINER_5")], (15, 33), "ROUTE_10_NORTH"),
]


def seg6_rock_tunnel():
    """Rock Tunnel (lit; no Flash needed in round 1): 1F -> B1F -> 1F, Yellow trainers, out to Route 10 south."""
    load("s31_route10")
    s2.TYPE_HELPER[0] = True   # Water/Grass party member takes Rock/Ground foes
    interact(7, 19, tag="rock tunnel sign")
    take_warp(8, 17, "ROCK_TUNNEL_1F", approach=((0, 1, "up"),))
    v.shot("r1_rock_tunnel_1f")
    for mconst, trainers, (wx, wy), dest in RT_PATH:
        need(where()[0] == key(mconst), f"in {mconst}, at {where()}")
        for x, y, const, flag in trainers:
            if p1.event_set(flag):
                continue
            s2.use_healing_items(0.5)
            fight_trainer(x, y, const, flag, f"rock tunnel {const}")
        s2.use_healing_items(0.4)
        take_warp(wx, wy, dest)
        v.shot(f"r1_rock_tunnel_to_{dest.lower()}")
    need(where()[0] == key("ROUTE_10_NORTH") and where()[2] > 40, f"out of Rock Tunnel south, at {where()}")
    save("s32_rock_tunnel")


R10S_TRAINERS = [   # POKEMANIAC_R10_G1A (10, 44) is fenced off from the tunnel exit side: skipped
    (7, 54, "PICNICKER_R10_G1B", "EVENT_BEAT_R10_TRAINER_5"),
    (3, 57, "HIKER_R10_G1A", "EVENT_BEAT_R10_TRAINER_1"),
    (3, 61, "HIKER_R10_G1B", "EVENT_BEAT_R10_TRAINER_4"),
    (14, 64, "POKEMANIAC_R10_G1B", "EVENT_BEAT_R10_TRAINER_2"),
]


def seg6_lavender():
    """Route 10 south trainers, Lavender Town and its interiors."""
    load("s32_rock_tunnel")
    s2.TYPE_HELPER[0] = True   # Water/Grass party member takes Rock/Ground foes
    for x, y, const, flag in R10S_TRAINERS:
        if p1.event_set(flag):
            continue
        s2.use_healing_items(0.5)
        fight_trainer(x, y, const, flag, f"route10 {const}")
    p1.walk_off_robust("S", tries=8)
    need(v.wait_map(*key("LAVENDER_TOWN"), timeout=300), f"lavender, at {v.loc()}")
    v.tick(60)
    follower_present("lavender")
    v.shot("r1_lavender_arrive")
    for x, y, tag in ((11, 9, "lavender sign"), (9, 3, "silph scope sign"), (17, 7, "tower sign")):
        interact(x, y, tag=tag)
    interact(9, 10, tag="lavender cooltrainer")
    enter_door(3, 5, "LAVENDER_POKECENTER_1F")
    v.shot("r1_lavender_center")
    heal_at_center("LAVENDER_POKECENTER_1F", "LAVENDER_TOWN")
    enter_door(15, 13, "LAVENDER_MART")
    v.shot("r1_lavender_mart")
    exit_bottom("LAVENDER_TOWN")
    enter_door(3, 13, "LAVENDER_SPEECH_HOUSE")
    v.shot("r1_lavender_cubone_house")
    exit_bottom("LAVENDER_TOWN")
    enter_door(7, 13, "LAVENDER_NAME_RATER")
    v.shot("r1_name_rater")
    exit_bottom("LAVENDER_TOWN")
    v.shot("r1_lavender_done")
    save("s33_lavender")


# --- segment 4: Route 8 -> Celadon -> Rocket Hideout -> Erika ----------------------------

import spinner_path


def spinner_setup():
    """Hideout floors: spinner tiles are walls for walk_to (they would slide the player away)."""
    k = where()[0]
    name = v.MAPS[k]["name"]
    spin = spinner_path.spinners(name)
    if spin and v.MAPS[k].get("block") != list(spin):
        v.MAPS[k]["block"] = list(spin)
        v.GRID_CACHE.pop(k, None)
    return spin


def spin_walk(tx, ty, tag, tries=6):
    """Walk to (tx, ty) on a spinner floor, riding spinners where the path needs them."""
    for attempt in range(tries):
        spin = spinner_setup()
        k, x, y = where()
        if (x, y) == (tx, ty):
            return True
        g = v.map_grid(k)
        ok = lambda a, b: (a, b) in spin or (0 <= b < len(g) and 0 <= a < len(g[0]) and g[b][a] in v.WALKABLE
                                             and (not v.is_warpish(g[b][a]) or (a, b) == (tx, ty)))
        steps = spinner_path.solve(ok, spin, (x, y), (tx, ty))
        need(steps, f"{tag}: spinner path {(x, y)} -> {(tx, ty)}")
        for d, land in steps:
            if v.in_battle():
                fight_battle(); mash_text(tag=tag)
                break
            r = v.step_dir(*spinner_path.D[d])
            if r == "map":
                return where()[1:] == (tx, ty)
            for _ in range(60):            # a spinner slides the player for a while
                v.tick(8)
                if v.in_battle() or where()[1:] == land:
                    break
            if v.in_battle():
                fight_battle(); mash_text(tag=tag)
                break
            mash_text(tag=tag)
            if where()[1:] != land:
                log(f"  {tag}: expected {land}, at {where()} (replanning)")
                # a menu left open (e.g. the start menu after a heal) eats the steps: close it
                for _ in range(6):
                    if not any(w in "".join(p1.screen_text()) for w in ("背包", "圖鑑", "關閉")):
                        break
                    v.tap("b", 4, 20)
                break
        else:
            return where()[1:] == (tx, ty)
    v.fail(f"{tag}: spin_walk to {(tx, ty)}, at {where()}")


def spin_warp(x, y, dest, from_xy, face, tag):
    """Reach a warp on a spinner floor via spin_walk to a neighbour, then push into it."""
    spin_walk(*from_xy, tag)
    need(push_until_map(face, dest, tries=3), f"{tag}: warp to {dest} at {where()}")
    v.tick(40)
    follower_present(tag)


R8_TRAINERS = [  # east to west
    (51, 12, "LASS_R8_G1D", "EVENT_BEAT_R8_TRAINER_8"),
    (46, 13, "GAMBLER_R8_G1B", "EVENT_BEAT_R8_TRAINER_7"),
    (42, 6, "SUPER_NERD_R8_G1B", "EVENT_BEAT_R8_TRAINER_2"),
    (26, 6, "LASS_R8_G1C", "EVENT_BEAT_R8_TRAINER_6"),
    (26, 5, "LASS_R8_G1B", "EVENT_BEAT_R8_TRAINER_5"),
    (26, 4, "SUPER_NERD_R8_G1C", "EVENT_BEAT_R8_TRAINER_4"),
    (26, 3, "LASS_R8_G1A", "EVENT_BEAT_R8_TRAINER_3"),
    (13, 9, "GAMBLER_R8_G1A", "EVENT_BEAT_R8_TRAINER_1"),
    (8, 5, "SUPER_NERD_R8_G1A", "EVENT_BEAT_R8_TRAINER_0"),
]


def seg7_route8():
    """Lavender -> Route 8 (nine Yellow trainers) -> Underground Path -> Route 7 -> Celadon."""
    load("s33_lavender")
    v.walk_to(0, 8)          # Route 8 meets Lavender only on row 8 (the rest of its east edge is rock)
    push_until_map("left", "ROUTE_8", tries=6)
    need(v.wait_map(*key("ROUTE_8"), timeout=300), f"route 8, at {v.loc()}")
    v.tick(40)
    follower_present("route 8")
    v.shot("r1_route8_arrive")
    for x, y, const, flag in R8_TRAINERS:
        if p1.event_set(flag):
            continue
        s2.use_healing_items(0.5)
        fight_trainer(x, y, const, flag, f"route8 {const}")
    interact(17, 3, tag="route8 underground sign")
    take_warp(13, 3, "UNDERGROUND_PATH_ROUTE_8_G1", approach=((0, 1, "up"),))
    v.shot("r1_ug_route8")
    take_warp(4, 4, "UNDERGROUND_PATH_WEST_EAST_G1")
    v.shot("r1_ug_west_east")
    take_warp(2, 5, "UNDERGROUND_PATH_ROUTE_7_G1")
    exit_bottom("ROUTE_7", xs=(3, 4))
    follower_present("route 7")
    v.shot("r1_route7")
    interact(3, 13, tag="route7 underground sign")
    p1.walk_off_robust("W", tries=8)
    need(v.wait_map(*key("CELADON_CITY"), timeout=300), f"celadon, at {v.loc()}")
    v.tick(40)
    follower_present("celadon")
    v.shot("r1_celadon_arrive")
    save("s34_celadon")


def seg7_celadon():
    """Celadon: Pokecenter, TM41 gift, hotel/chief house, Diner Coin Case, Game Corner Rocket and
    the poster switch to the hideout."""
    load("s34_celadon")
    enter_door(41, 9, "CELADON_POKECENTER_1F")
    heal_at_center("CELADON_POKECENTER_1F", "CELADON_CITY")
    answer_or_talk = interact
    # KNOWN GAP: the TM41 gramps (22, 16) stands in the pond garden; no walkable side was found
    # from the street, so the gift is optional here (logged, not required)
    try:
        answer_or_talk(22, 16, tag="celadon tm41 gramps")
        mash_text(tag="tm41")
    except SystemExit:
        raise
    except Exception as e:
        log(f"tm41 gramps: {e}")
    log(f"TM41 gift: {p1.event_set('EVENT_GOT_TM41_CELADON_G1')} (optional, known gap if False)")
    enter_door(43, 27, "CELADON_HOTEL_G1")
    v.shot("r1_celadon_hotel")
    interact(3, 1, tag="hotel granny")
    exit_bottom("CELADON_CITY", xs=(3, 4))
    enter_door(35, 27, "CELADON_CHIEF_HOUSE_G1")
    interact(5, 6, tag="chief house sailor")
    exit_bottom("CELADON_CITY", xs=(2, 3))
    enter_door(31, 27, "CELADON_CAFE")
    v.shot("r1_celadon_diner")
    interact(1, 2, tag="diner coin case")
    mash_text(tag="coin case")
    need(p1.event_set("EVENT_GOT_COIN_CASE_G1"), "got the Coin Case in the Diner")
    exit_bottom("CELADON_CITY", xs=(6, 7))
    enter_door(28, 19, "CELADON_GAME_CORNER")
    v.shot("r1_game_corner")
    interact(15, 12, tag="game corner slot machine")   # Crystal slots (coin case, no coins -> refuses)
    for _ in range(6):
        mash_text(tag="slots")
        v.tap("b", 4, 20)
    n = len(STATS.get("trainer_log", []))
    interact(9, 5, tag="game corner rocket")
    if v.in_battle():
        fight_battle()
    mash_text(tag="game corner rocket")
    v.tick(120)
    got = battles_since(n)
    need(got and got[0] == expect("GRUNTM_GAME_CORNER_G1"), f"game corner rocket party {got}")
    need(p1.event_set("EVENT_BEAT_GAME_CORNER_ROCKET_G1"), "game corner rocket beaten")
    v.walk_to(9, 5, timeout_repath=8)
    v.hold("up", 3); v.tick(8); v.tap("a", 4, 20)
    mash_text(tag="poster switch")
    v.tick(60)
    need(p1.event_set("EVENT_FOUND_ROCKET_HIDEOUT_G1"), "poster switch opened the hideout stairs")
    v.shot("r1_game_corner_stairs")
    take_warp(17, 4, "ROCKET_HIDEOUT_B1F_G1", approach=((0, 1, "up"), (-1, 0, "right")))
    v.shot("r1_hideout_b1f")
    save("s35_hideout")


HIDEOUT_B1F = [
    (26, 8, "GRUNTM_HIDEOUT_G1A", "EVENT_BEAT_HIDEOUT_B1F_ROCKET1_G1"),
    (12, 6, "GRUNTM_HIDEOUT_G1B", "EVENT_BEAT_HIDEOUT_B1F_ROCKET2_G1"),
    # G1E (28, 18) guards the elevator side of the door: fought on the way out (seg9_erika).
    # G1C (18, 17) and G1D (15, 25) stand in the south-west room, reached only from B2F's
    # stairs; the route goes down by the other stairs, so they are not fought (optional)
]


def seg8_hideout():
    """Rocket Hideout: B1F trainers (door), B2F/B3F spinners, B4F Lift Key, elevator, Jessie &
    James, Giovanni, Silph Scope."""
    load("s35_hideout")
    for x, y, const, flag in HIDEOUT_B1F:
        if p1.event_set(flag):
            continue
        s2.use_healing_items(0.5)
        fight_trainer(x, y, const, flag, f"hideout b1f {const}")
    v.shot("r1_hideout_b1f_door")
    take_warp(23, 2, "ROCKET_HIDEOUT_B2F_G1")   # the north stairs (the south-west ones need B2F first)
    spinner_setup()
    v.shot("r1_hideout_b2f")
    if not p1.event_set("EVENT_BEAT_HIDEOUT_B2F_ROCKET_G1"):
        s2.use_healing_items(0.5)
        fight_trainer(20, 12, "GRUNTM_HIDEOUT_G1F", "EVENT_BEAT_HIDEOUT_B2F_ROCKET_G1", "hideout b2f rocket")
    spin_warp(21, 8, "ROCKET_HIDEOUT_B3F_G1", (21, 9), "up", "hideout b2f -> b3f")
    spinner_setup()
    v.shot("r1_hideout_b3f")
    # G1G (10, 22) sits past spinners that plain walking cannot cross: optional, not fought
    for x, y, const, flag in ((26, 12, "GRUNTM_HIDEOUT_G1H", "EVENT_BEAT_HIDEOUT_B3F_ROCKET2_G1"),):
        if p1.event_set(flag):
            continue
        s2.use_healing_items(0.5)
        fight_trainer(x, y, const, flag, f"hideout b3f {const}")
    spin_warp(19, 18, "ROCKET_HIDEOUT_B4F_G1", (19, 19), "up", "hideout b3f -> b4f")
    v.shot("r1_hideout_b4f")
    s2.use_healing_items(0.5)
    fight_trainer(11, 2, "GRUNTM_HIDEOUT_G1I", "EVENT_BEAT_HIDEOUT_B4F_ROCKET_G1", "hideout b4f rocket")
    interact(10, 2, tag="lift key")
    mash_text(tag="lift key")
    need(p1.event_set("EVENT_GOT_LIFT_KEY_G1"), "got the Lift Key")
    save("s36_lift_key")


def seg8_giovanni():
    load("s36_lift_key")
    # back up to B3F and B2F, then the elevator down to B4F
    take_warp(19, 10, "ROCKET_HIDEOUT_B3F_G1")
    spin_warp(25, 6, "ROCKET_HIDEOUT_B2F_G1", (25, 7), "up", "hideout b3f -> b2f")
    spin_warp(24, 19, "ROCKET_HIDEOUT_ELEVATOR_G1", (24, 18), "down", "hideout b2f -> elevator")
    v.shot("r1_hideout_elevator")
    ride_elevator(2, "ROCKET_HIDEOUT_B4F_G1", tag="hideout b4f elevator")

    n = len(STATS.get("trainer_log", []))
    v.walk_to(24, 14, timeout_repath=6)
    for _ in range(200):
        if v.in_battle():
            break
        mash_text(max_frames=200, tag="hideout jessie james")
        if p1.event_set("EVENT_BEAT_HIDEOUT_JESSIE_JAMES_G1"):
            break
    if v.in_battle():
        fight_battle()
    mash_text(tag="hideout jessie james")
    got = battles_since(n)
    need(got and got[0] == expect("JESSIE_JAMES_HIDEOUT"), f"hideout Jessie & James party {got}")
    need(p1.event_set("EVENT_BEAT_HIDEOUT_JESSIE_JAMES_G1"), "hideout Jessie & James beaten")
    v.shot("r1_hideout_jj_after")
    s2.use_healing_items(0.75)
    n = len(STATS.get("trainer_log", []))
    scripted_battle(lambda: interact(25, 3, tag="giovanni"), "EVENT_BEAT_HIDEOUT_GIOVANNI_G1",
                    "GIOVANNI_HIDEOUT", tag="giovanni")
    v.tick(120)
    v.shot("r1_giovanni_after")
    interact(25, 2, tag="silph scope")
    mash_text(tag="silph scope")
    need(p1.event_set("EVENT_GOT_SILPH_SCOPE_G1"), "got the Silph Scope")
    v.shot("r1_silph_scope")
    save("s37_silph_scope")



def _to_panel():
    """Stand on (1, 2) under the elevator panel; the follower can block the first path."""
    for d in (None, "left", "up", "right", "down"):
        if d:
            v.hold(d, 16); v.tick(30)
        v.walk_to(1, 2, timeout_repath=6)
        if where()[1:] == (1, 2):
            return True
    return False


def ride_elevator(presses_down, dest, tag=None):
    """Inside the hideout elevator: read the panel, pick a floor, step out (retried)."""
    for attempt in range(3):
        need(_to_panel(), f"elevator panel, at {where()}")
        v.hold("up", 3); v.tick(8); v.tap("a", 4, 20)
        for _ in range(100):                    # wait for the floor list (B1F, B2F, B4F)
            if p1.cursor_row()[0] is not None:
                break
            v.tick(4)
        v.tick(20)
        s2.menu_cursor_to(presses_down + 1)     # rows from the top; the cursor starts on this floor
        log(f"elevator: cursor row {s2.M(v.addr('wMenuCursorY'))} for {dest}")
        v.tap("a", 4, 30)
        mash_text(tag="elevator")
        v.tick(200)
        v.shot(f"r1_elevator_{dest.lower()}")
        for d in (None, "right", "down"):
            if d:
                v.hold(d, 16); v.tick(30)
            v.walk_to(2, 2, timeout_repath=6)
            if where()[1:] == (2, 2):
                break
        if push_until_map("up", dest, tries=3):
            break
        log(f"elevator attempt {attempt}: still at {where()}")
        if where()[0] != key("ROCKET_HIDEOUT_ELEVATOR_G1"):   # stepped out on the wrong floor
            break
    need(where()[0] == key(dest), f"elevator to {dest}, at {where()}")
    v.tick(40)
    follower_present(tag or f"elevator {dest}")


CELADON_GYM_TRAINERS = [
    (2, 11, "LASS_CELADON_GYM_G1A", "EVENT_BEAT_CELADON_GYM_TRAINER_0_G1"),
    (7, 10, "BEAUTY_CELADON_GYM_G1A", "EVENT_BEAT_CELADON_GYM_TRAINER_1_G1"),
    (9, 5, "PICNICKER_CELADON_GYM_G1", "EVENT_BEAT_CELADON_GYM_TRAINER_2_G1"),
    (1, 5, "BEAUTY_CELADON_GYM_G1B", "EVENT_BEAT_CELADON_GYM_TRAINER_3_G1"),
]
CELADON_GYM_INNER = [
    (6, 3, "LASS_CELADON_GYM_G1B", "EVENT_BEAT_CELADON_GYM_TRAINER_4_G1"),
    (3, 3, "BEAUTY_CELADON_GYM_G1C", "EVENT_BEAT_CELADON_GYM_TRAINER_5_G1"),
    (5, 3, "COOLTRAINERF_CELADON_GYM_G1", "EVENT_BEAT_CELADON_GYM_TRAINER_6_G1"),
]


def seg9_erika():
    """Leave the hideout by the elevator, then the Celadon Gym: Cut a tree, Yellow trainers, Erika."""
    load("s37_silph_scope")
    v.walk_to(24, 14, timeout_repath=6)
    take_warp(24, 15, "ROCKET_HIDEOUT_ELEVATOR_G1", approach=((0, -1, "down"),))
    ride_elevator(0, "ROCKET_HIDEOUT_B1F_G1")
    if not p1.event_set("EVENT_BEAT_HIDEOUT_B1F_ROCKET5_G1"):   # opens the door (24, 16)
        fight_trainer(28, 18, "GRUNTM_HIDEOUT_G1E", "EVENT_BEAT_HIDEOUT_B1F_ROCKET5_G1", "hideout b1f door grunt")
    take_warp(21, 2, "CELADON_GAME_CORNER", approach=((0, 1, "up"),))
    v.walk_to(15, 16, timeout_repath=8)
    need(push_until_map("down", "CELADON_CITY", tries=4), f"leave game corner, at {where()}")
    v.tick(40)
    enter_door(41, 9, "CELADON_POKECENTER_1F")
    heal_at_center("CELADON_POKECENTER_1F", "CELADON_CITY")
    cut_tree(35, 32, "celadon city cut tree")   # the gym's street is behind it (Gen 1 Celadon)
    v.tick(60)
    enter_door(12, 27, "CELADON_GYM")
    v.shot("r1_celadon_gym")
    for x, y, const, flag in CELADON_GYM_TRAINERS:
        if p1.event_set(flag):
            continue
        s2.use_healing_items(0.6)
        fight_trainer(x, y, const, flag, f"celadon gym {const}")
    cut_tree(5, 7, "celadon gym cut tree")
    v.tick(60)
    v.shot("r1_celadon_gym_cut")
    for x, y, const, flag in CELADON_GYM_INNER:
        if p1.event_set(flag):
            continue
        s2.use_healing_items(0.6)
        fight_trainer(x, y, const, flag, f"celadon gym {const}")
    s2.use_healing_items(0.9)
    n = len(STATS.get("trainer_log", []))
    for attempt in range(4):
        interact(4, 3, tag="erika")
        if v.in_battle():
            fight_battle()
        mash_text(tag="erika")
        if p1.event_set("EVENT_BEAT_ERIKA_G1"):
            break
    got = battles_since(n)
    need(got and got[-1] == expect("ERIKA_GEN1"), f"Erika party {got}")
    need(p1.event_set("EVENT_BEAT_ERIKA_G1"), "Erika beaten")
    need(p1.event_set("EVENT_GOT_TM21_ERIKA_G1"), "TM21 from Erika")
    v.shot("r1_erika_badge")
    save("s38_erika")



TOWER_TRAINERS = {
    "POKEMON_TOWER_3F_G1": [(12, 3, "MEDIUM_TOWER3_G1A", "EVENT_BEAT_TOWER3_TRAINER_0_G1"),
                            (9, 8, "MEDIUM_TOWER3_G1B", "EVENT_BEAT_TOWER3_TRAINER_1_G1"),
                            (10, 13, "MEDIUM_TOWER3_G1C", "EVENT_BEAT_TOWER3_TRAINER_2_G1")],
    "POKEMON_TOWER_4F_G1": [(5, 10, "MEDIUM_TOWER4_G1A", "EVENT_BEAT_TOWER4_TRAINER_0_G1"),
                            (15, 7, "MEDIUM_TOWER4_G1B", "EVENT_BEAT_TOWER4_TRAINER_1_G1"),
                            (14, 12, "MEDIUM_TOWER4_G1C", "EVENT_BEAT_TOWER4_TRAINER_2_G1")],
    "POKEMON_TOWER_5F_G1": [(17, 7, "MEDIUM_TOWER5_G1A", "EVENT_BEAT_TOWER5_TRAINER_0_G1"),
                            (14, 3, "MEDIUM_TOWER5_G1B", "EVENT_BEAT_TOWER5_TRAINER_1_G1"),
                            (6, 10, "MEDIUM_TOWER5_G1C", "EVENT_BEAT_TOWER5_TRAINER_2_G1"),
                            (9, 16, "MEDIUM_TOWER5_G1D", "EVENT_BEAT_TOWER5_TRAINER_3_G1")],
    "POKEMON_TOWER_6F_G1": [(12, 10, "MEDIUM_TOWER6_G1A", "EVENT_BEAT_TOWER6_TRAINER_0_G1"),
                            (9, 5, "MEDIUM_TOWER6_G1B", "EVENT_BEAT_TOWER6_TRAINER_1_G1"),
                            (16, 5, "MEDIUM_TOWER6_G1C", "EVENT_BEAT_TOWER6_TRAINER_2_G1")],
}


def tower_floor(const):
    for x, y, tconst, flag in TOWER_TRAINERS.get(const, []):
        if p1.event_set(flag):
            continue
        s2.use_healing_items(0.6)
        fight_trainer(x, y, tconst, flag, f"tower {tconst}")


def seg10_to_lavender():
    """Celadon -> Route 7 -> Underground Path -> Route 8 -> Lavender."""
    load("s38_erika")
    for _ in range(20):           # Erika's rematch question may still be open: decline it
        if v.yes_no_visible():
            v.tap("b", 4, 30)
        elif p1.script_idle():
            break
        else:
            v.tap("b", 3, 12)
    for _ in range(10):           # B only: A would talk to Erika again (she faces the player)
        if p1.script_idle():
            break
        v.tap("b", 3, 20)
    v.tick(30)
    log(f"erika rematch declined, idle={p1.script_idle()} at {where()}")
    if ram_refresh()[7][5] == "CUT_TREE":     # the gym's inner tree regrows on a map reload
        cut_tree(5, 7, "celadon gym cut tree (way out)")
        v.tick(60)
    v.walk_to(4, 16, timeout_repath=8)
    need(push_until_map("down", "CELADON_CITY", tries=4), f"leave celadon gym, at {where()}")
    v.tick(40)
    if ram_refresh()[32][35] == "CUT_TREE":   # regrown on the map reload
        cut_tree(35, 32, "celadon city cut tree again")
        v.tick(60)
    p1.walk_off_robust("E", tries=8)
    need(v.wait_map(*key("ROUTE_7"), timeout=300), f"route 7, at {v.loc()}")
    v.tick(40)
    take_warp(5, 13, "UNDERGROUND_PATH_ROUTE_7_G1", approach=((0, 1, "up"),))
    take_warp(4, 4, "UNDERGROUND_PATH_WEST_EAST_G1")
    take_warp(47, 2, "UNDERGROUND_PATH_ROUTE_8_G1")
    exit_bottom("ROUTE_8", xs=(3, 4))
    p1.walk_off_robust("E", tries=8)
    need(v.wait_map(*key("LAVENDER_TOWN"), timeout=300), f"lavender, at {v.loc()}")
    v.tick(40)
    follower_present("lavender")
    enter_door(3, 5, "LAVENDER_POKECENTER_1F")
    heal_at_center("LAVENDER_POKECENTER_1F", "LAVENDER_TOWN")
    save("s39_lavender2")


def seg10_tower():
    """Pokemon Tower: rival on 2F, channelers 3F-6F, purified zone, Marowak (Silph Scope),
    Jessie & James on 7F, Mr. Fuji -> Poke Flute."""
    load("s39_lavender2")
    # Super Potions for the Tower (five floors of channelers; the purified zone is on 5F)
    qty = min(12, s2.money() // 700)
    if qty > 0:
        enter_door(15, 13, "LAVENDER_MART")
        s2.buy_items((1, 3), "好傷藥", qty)
        exit_bottom("LAVENDER_TOWN")
    enter_door(14, 5, "POKEMON_TOWER_1F_G1")
    v.shot("r1_tower_1f")
    pikachu_talk("SCARED", "tower")
    take_warp(18, 9, "POKEMON_TOWER_2F_G1", approach=((-1, 0, "right"),))
    n = len(STATS.get("trainer_log", []))
    v.walk_to(14, 6, timeout_repath=6)
    for _ in range(100):
        if v.in_battle() or p1.event_set("EVENT_BEAT_TOWER_RIVAL_G1"):
            break
        mash_text(max_frames=200, tag="tower rival")
    if v.in_battle():
        fight_battle()
    mash_text(tag="tower rival")
    v.tick(200)
    got = battles_since(n)
    need(got and got[0] == expect("RIVAL1_TOWER_G1"), f"tower rival party {got}")
    v.shot("r1_tower_rival_after")
    take_warp(3, 9, "POKEMON_TOWER_3F_G1", approach=((1, 0, "left"),))
    tower_floor("POKEMON_TOWER_3F_G1")
    take_warp(18, 9, "POKEMON_TOWER_4F_G1", approach=((-1, 0, "right"),))
    tower_floor("POKEMON_TOWER_4F_G1")
    take_warp(3, 9, "POKEMON_TOWER_5F_G1", approach=((0, -1, "down"), (1, 0, "left")))   # a grave east of the 4F stairs
    tower_floor("POKEMON_TOWER_5F_G1")
    v.walk_to(10, 8, timeout_repath=6)
    mash_text(tag="purified zone")
    v.tick(120)
    lv, hp, mhp, _, pp = party()
    need(hp == mhp, f"purified zone heal {hp}/{mhp}")
    v.shot("r1_tower_purified")
    take_warp(18, 9, "POKEMON_TOWER_6F_G1", approach=((-1, 0, "right"),))
    tower_floor("POKEMON_TOWER_6F_G1")
    if (6, 8) in s2.live_npcs():     # the item ball (6, 8) plugs the only way south: pick it up
        interact(6, 8, tag="tower 6f item ball")
        mash_text(tag="tower 6f item ball")
    s2.use_healing_items(0.9)
    lv, hp, mhp, _, _ = party()
    if hp * 2 < mhp:                 # no items left: back to the 5F purified zone, then up again
        take_warp(18, 9, "POKEMON_TOWER_5F_G1", approach=((-1, 0, "right"),))
        v.walk_to(10, 8, timeout_repath=6)
        mash_text(tag="purified zone again")
        v.tick(120)
        log(f"purified zone again: HP {party()[1]}/{party()[2]}")
        take_warp(18, 9, "POKEMON_TOWER_6F_G1", approach=((-1, 0, "right"),))
    v.walk_to(10, 15, timeout_repath=6)
    v.hold("down", 4); v.tick(30)
    for _ in range(100):
        if v.in_battle():
            break
        mash_text(max_frames=200, tag="marowak")
    if v.in_battle():
        v.shot("r1_tower_marowak")
        fight_battle()
    mash_text(tag="marowak")
    need(p1.event_set("EVENT_BEAT_GHOST_MAROWAK_G1"), "Marowak's soul calmed")
    take_warp(9, 16, "POKEMON_TOWER_7F_G1", approach=((1, 0, "left"),))
    n = len(STATS.get("trainer_log", []))
    v.walk_to(10, 13, timeout_repath=6)
    v.hold("up", 4)
    for _ in range(100):
        if v.in_battle() or p1.event_set("EVENT_BEAT_TOWER_JESSIE_JAMES_G1"):
            break
        mash_text(max_frames=200, tag="tower jj")
    if v.in_battle():
        fight_battle()
    mash_text(tag="tower jj")
    got = battles_since(n)
    need(got and got[0] == expect("JESSIE_JAMES_TOWER"), f"tower Jessie & James party {got}")
    v.shot("r1_tower_jj_after")
    interact(10, 3, tag="mr fuji")
    mash_text(tag="mr fuji")
    need(v.wait_map(*key("MR_FUJIS_HOUSE"), timeout=600), f"warped to Fuji's house, at {v.loc()}")
    v.tick(60)
    interact(3, 1, tag="fuji flute")
    mash_text(tag="fuji flute")
    need(p1.event_set("EVENT_GOT_POKE_FLUTE_G1"), "got the Poke Flute")
    v.shot("r1_poke_flute")
    save("s40_poke_flute")



# --- segment 11+: Celadon drink, Route 16 Snorlax, Fly, Cycling Road -> Fuchsia ---------

import r1_mapinfo
_ITEM_IDS = {}


def item_id(name):
    if not _ITEM_IDS:
        for line in (ROOT / "constants/item_constants.asm").read_text().splitlines():
            m = re.match(r"\s*const (\w+)\s*;\s*([0-9a-f]{2})", line)
            if m:
                _ITEM_IDS[m[1]] = int(m[2], 16)
    return _ITEM_IDS[name]


def item_qty(name):
    """Quantity of an item in the bag (items pocket, or 1/0 for key items)."""
    iid = item_id(name)
    n = s2.M(v.addr("wNumItems"))
    for i in range(min(n, 20)):
        if s2.M(v.addr("wItems") + 2 * i) == iid:
            return s2.M(v.addr("wItems") + 2 * i + 1)
    n = s2.M(v.addr("wNumKeyItems"))
    return int(any(s2.M(v.addr("wKeyItems") + i) == iid for i in range(min(n, 25))))


def map_trainers(label, skip=(), only=None, order=None, downhill=False):
    """Fight a map's Yellow trainers (those reachable from here unless `only` lists them)."""
    BYSTANDERS[:] = [(c, f) for _, _, c, f in r1_mapinfo.trainers(label)]
    k, x0, y0 = where()
    if downhill:
        # Cycling Road slopes down: chasing a trainer can slide the player past the next one,
        # so the road is ridden straight down and only the trainers that spot the player fight
        log(f"{label}: downhill, trainers fought only when they spot the player")
        return
    ts = only if only is not None else r1_mapinfo.reachable_trainers(label, x0, y0)
    if order:
        ts = sorted(ts, key=order)
    for x, y, const, flag in ts:
        if const in skip or p1.event_set(flag):
            continue
        s2.use_healing_items(0.5)
        fight_trainer(x, y, const, flag, f"{label} {const}")


def go_edge(edge, dest, **kw):
    if dest == "ROUTE_8" and where()[0] == key("LAVENDER_TOWN"):
        v.walk_to(0, 8)          # Route 8 meets Lavender only on row 8
        push_until_map("left", "ROUTE_8", tries=6)
    else:
        for attempt in range(3):
            # a wild battle (or its last texts) at the edge eats the steps: finish it first
            if v.in_battle():
                fight_battle()
            mash_text(max_frames=300, tag=f"edge {edge}")
            p1.walk_off_robust(edge, tries=8, **kw)
            if where()[0] == key(dest):
                break
    need(v.wait_map(*key(dest), timeout=300), f"{dest}, at {v.loc()}")
    v.tick(40)


def wild_script_battle(x, y, flag, tag):
    """Talk to a sleeping Snorlax, answer YES to the Poke Flute, fight; rewinds on a loss."""
    import io
    for attempt in range(6):
        snap = io.BytesIO(); pb.save_state(snap)
        s2.ALLOW_LOSS = True
        try:
            s2.use_healing_items(0.8)
            need(answer_yes_at(x, y, tag), f"{tag}: Poke Flute question")
            for _ in range(60):
                if v.in_battle():
                    v.shot(f"r1_{tag}_battle")
                    fight_battle()
                mash_text(max_frames=300, tag=tag)
                if p1.event_set(flag) and p1.script_idle() and not v.in_battle():
                    break
        except s2.Fainted:
            log(f"{tag}: fainted (try {attempt}); rewinding")
            snap.seek(0); pb.load_state(snap); v.tick(31 * (attempt + 1))
            continue
        finally:
            s2.ALLOW_LOSS = False
        break
    need(p1.event_set(flag), f"{tag}: {flag}")
    log(f"{tag}: woke up and battled")


def dept_store_elevator(downs, dest):
    """Celadon Dept. Store elevator: read the panel, pick a floor (menu starts at 1F), step out."""
    v.walk_to(3, 1, timeout_repath=6)
    v.hold("up", 3); v.tick(8); v.tap("a", 4, 20)
    for _ in range(100):                     # wait for the floor list
        if p1.cursor_row()[0] is not None:
            break
        v.tick(4)
    v.tick(20)

    def idx():   # scrolling list: row in view + scroll offset (0 = 1F)
        return s2.M(v.addr("wMenuScrollPosition")) + s2.M(v.addr("wMenuCursorY")) - 1
    for _ in range(16):
        if idx() == downs:
            break
        v.tap("down" if idx() < downs else "up", 3, 14)
    log(f"dept elevator: floor index {idx()} for {dest}")
    v.shot(f"r1_dept_elevator_{dest.lower()}")
    v.tap("a", 4, 30)
    mash_text(tag="dept elevator")
    v.tick(200)
    v.walk_to(2, 2, timeout_repath=6)
    need(push_until_map("down", dest, tries=3), f"dept elevator to {dest}, at {where()}")
    v.tick(40)


def seg11_celadon_drink():
    """Lavender -> Route 8 -> Underground Path -> Route 7 -> Celadon Dept. Store 6F: a Fresh Water
    from the vending machine (for the thirsty Saffron gate guards)."""
    load("s40_poke_flute")
    exit_bottom("LAVENDER_TOWN", xs=(2, 3))
    go_edge("W", "ROUTE_8")
    take_warp(13, 3, "UNDERGROUND_PATH_ROUTE_8_G1", approach=((0, 1, "up"),))
    take_warp(4, 4, "UNDERGROUND_PATH_WEST_EAST_G1")
    take_warp(2, 5, "UNDERGROUND_PATH_ROUTE_7_G1")
    exit_bottom("ROUTE_7", xs=(3, 4))
    go_edge("W", "CELADON_CITY")
    enter_door(10, 13, "CELADON_DEPT_STORE_1F")
    v.shot("r1_dept_store_1f")
    take_warp(2, 0, "CELADON_DEPT_STORE_ELEVATOR", approach=((0, 1, "up"),))
    dept_store_elevator(5, "CELADON_DEPT_STORE_6F")
    before = item_qty("FRESH_WATER")
    v.walk_to(10, 2, timeout_repath=6)
    v.hold("up", 3); v.tick(8); v.tap("a", 4, 20)
    for _ in range(40):
        if item_qty("FRESH_WATER") > before:
            break
        v.tick(30)
        v.tap("a", 4, 20)
    v.shot("r1_vending_fresh_water")
    for _ in range(12):
        v.tap("b", 4, 20)
        if p1.script_idle():
            break
    mash_text(tag="vending")
    need(item_qty("FRESH_WATER") > before, f"bought a Fresh Water ({item_qty('FRESH_WATER')})")
    take_warp(2, 0, "CELADON_DEPT_STORE_ELEVATOR", approach=((0, 1, "up"),))
    dept_store_elevator(0, "CELADON_DEPT_STORE_1F")
    v.walk_to(7, 6, timeout_repath=6)
    need(push_until_map("down", "CELADON_CITY", tries=4), f"leave dept store, at {where()}")
    v.tick(40)
    enter_door(41, 9, "CELADON_POKECENTER_1F")
    heal_at_center("CELADON_POKECENTER_1F", "CELADON_CITY")
    save("s41_drink")


def seg11_cycling_road():
    """Route 16: Snorlax (Poke Flute), Cut to the Fly house (HM02), the bike-check gate, Cycling
    Road (forced bike, downhill), Route 18 gate -> Fuchsia."""
    load("s41_drink")
    go_edge("W", "ROUTE_16")
    follower_present("route 16")
    v.shot("r1_route16_arrive")
    wild_script_battle(26, 10, "EVENT_BEAT_ROUTE16_SNORLAX_G1", "route16_snorlax")
    v.shot("r1_route16_snorlax_gone")
    cut_tree(34, 9, "route16 cut tree")
    v.tick(60)
    take_warp(24, 4, "ROUTE_16_GATE_1F_G1", approach=((1, 0, "left"),))
    take_warp(0, 2, "ROUTE_16", approach=((1, 0, "left"),))
    enter_door(7, 5, "ROUTE_16_FLY_HOUSE_G1")
    interact(2, 3, tag="fly house girl")
    mash_text(tag="fly house")
    need(p1.event_set("EVENT_GOT_HM02_G1"), "got HM02 (Fly)")
    v.shot("r1_hm02_fly")
    exit_bottom("ROUTE_16", xs=(2, 3))
    take_warp(17, 4, "ROUTE_16_GATE_1F_G1", approach=((-1, 0, "right"),))
    take_warp(7, 2, "ROUTE_16", approach=((-1, 0, "right"),))
    if ram_refresh()[9][34] == "CUT_TREE":    # regrown after the gate trips
        cut_tree(34, 9, "route16 cut tree again")
        v.tick(60)
    take_warp(24, 10, "ROUTE_16_GATE_1F_G1", approach=((1, 0, "left"),))
    v.shot("r1_route16_gate")
    take_warp(0, 8, "ROUTE_16", approach=((1, 0, "left"),))
    need(where()[1] <= 17, f"through the bike-check gate (have a Bicycle), at {where()}")
    map_trainers("Route16Gen1", order=lambda t: -t[0])
    go_edge("S", "ROUTE_17", prefer_x=10)
    state = s2.M(v.addr("wPlayerState"))
    need(state == 1, f"Cycling Road puts the player on the bike (state {state})")
    v.tick(30)
    v.shot("r1_cycling_road")
    need(not follower_present_quiet(), "Pikachu is in its ball while biking")
    map_trainers("Route17Gen1", order=lambda t: t[1], downhill=True)
    cycling_ride("ROUTE_18")
    take_warp(33, 8, "ROUTE_18_GATE_1F_G1", approach=((-1, 0, "right"),))
    follower_present("route 18 gate (walking again)")
    take_warp(7, 4, "ROUTE_18", approach=((-1, 0, "right"),))
    map_trainers("Route18Gen1")
    go_edge("E", "FUCHSIA_CITY")
    follower_present("fuchsia")
    v.shot("r1_fuchsia_arrive")
    enter_door(19, 27, "FUCHSIA_POKECENTER_1F")
    heal_at_center("FUCHSIA_POKECENTER_1F", "FUCHSIA_CITY")
    save("s42_fuchsia")


def gym_leader(x, y, const, flag, tag):
    """A gym leader is a script object; fight_trainer's rewind-on-loss and Yellow party check fit."""
    s2.use_healing_items(0.9)
    fight_trainer(x, y, const, flag, tag)
    mash_text(tag=tag)
    v.tick(60)
    mash_text(tag=tag)
    # leaders offer a rematch right away: decline with B only (A would talk to them again)
    for _ in range(30):
        if v.yes_no_visible():
            v.tap("b", 4, 30)
        elif p1.script_idle():
            v.tick(20)
            if p1.script_idle() and not v.yes_no_visible():
                break
        else:
            v.tap("b", 3, 16)
    need(p1.script_idle() and not v.yes_no_visible(), f"{tag}: back in control after the badge")


def seg12_safari():
    """Safari Zone (¥500): Center -> East -> North -> West: Gold Teeth, the secret house (HM03 Surf);
    back to Fuchsia: the Warden (HM04 Strength); teach Surf to Squirtle."""
    load("s42_fuchsia")
    enter_door(18, 3, "SAFARI_ZONE_GATE_G1")
    v.shot("r1_safari_gate")
    # the worker stands behind the counter at x=5: talk across it from (4, 2); row 1 is the
    # unpaid block trigger, so stay off it
    need(answer_yes_at(6, 2, "safari entry", sides=((-2, 0, "right"),)), "safari: pay question")
    mash_text(tag="safari entry")
    need(p1.event_set("EVENT_SAFARI_PAID_G1"), "paid the Safari Zone entry")
    take_warp(3, 0, "SAFARI_ZONE_CENTER_G1", approach=((0, 1, "up"),))
    v.shot("r1_safari_center")
    take_warp(29, 10, "SAFARI_ZONE_EAST_G1", approach=((-1, 0, "right"),))
    take_warp(0, 4, "SAFARI_ZONE_NORTH_G1", approach=((1, 0, "left"),))
    take_warp(2, 35, "SAFARI_ZONE_WEST_G1", approach=((0, -1, "down"),))
    v.shot("r1_safari_west")
    interact(19, 7, tag="gold teeth")
    mash_text(tag="gold teeth")
    need(p1.event_set("EVENT_GOT_GOLD_TEETH_G1"), "found the Gold Teeth")
    enter_door(3, 3, "SAFARI_ZONE_SECRET_HOUSE_G1")
    interact(3, 3, tag="secret house")
    mash_text(tag="secret house")
    need(p1.event_set("EVENT_GOT_HM03_G1"), "got HM03 (Surf)")
    v.shot("r1_hm03_surf")
    exit_bottom("SAFARI_ZONE_WEST_G1", xs=(2, 3))
    # the Center's west entrance is a closed pocket: go back the way we came (North, East)
    take_warp(20, 0, "SAFARI_ZONE_NORTH_G1", approach=((0, 1, "up"),))
    take_warp(39, 30, "SAFARI_ZONE_EAST_G1", approach=((-1, 0, "right"),))
    take_warp(0, 22, "SAFARI_ZONE_CENTER_G1", approach=((1, 0, "left"),))
    take_warp(14, 25, "SAFARI_ZONE_GATE_G1", approach=((0, -1, "down"),))
    exit_bottom("FUCHSIA_CITY", xs=(3, 4))
    need(not p1.event_set("EVENT_SAFARI_PAID_G1"), "leaving the gate ends the Safari Game")
    enter_door(27, 27, "SAFARI_ZONE_WARDENS_HOME")
    interact(2, 4, tag="warden")
    mash_text(tag="warden")
    need(p1.event_set("EVENT_GOT_HM04_G1"), "the Warden gave HM04 (Strength)")
    v.shot("r1_hm04_strength")
    exit_bottom("FUCHSIA_CITY", xs=(2, 3))
    sp = party_species()
    sq = next((sp.index(species_id(n)) for n in ("BLASTOISE", "WARTORTLE", "SQUIRTLE") if species_id(n) in sp), None)
    need(sq is not None, f"a Squirtle line in the party for Surf {sp}")
    teach_hm("衝浪", 57, sq, "teach_surf")      # SURF = $39
    enter_door(19, 27, "FUCHSIA_POKECENTER_1F")
    heal_at_center("FUCHSIA_POKECENTER_1F", "FUCHSIA_CITY")
    save("s43_safari")


def seg12_koga():
    """Fuchsia Gym (invisible walls): Yellow trainers, Koga -> Soul Badge, TM06."""
    load("s43_safari")
    enter_door(5, 27, "FUCHSIA_GYM")
    v.shot("r1_fuchsia_gym")
    follower_present("fuchsia gym")
    map_trainers("FuchsiaGymGen1")
    gym_leader(4, 10, "KOGA_GEN1", "EVENT_BEAT_KOGA_G1", "koga")
    need(p1.event_set("EVENT_GOT_TM06_KOGA_G1"), "TM06 from Koga")
    v.shot("r1_koga_badge")
    for _ in range(10):           # Koga's rematch question is declined (B) by handle_yes_no
        if p1.script_idle():
            break
        v.tap("b", 3, 20)
    take_warp(4, 17, "FUCHSIA_CITY", approach=((0, -1, "down"),))    # the gym is 18 rows tall
    enter_door(19, 27, "FUCHSIA_POKECENTER_1F")
    heal_at_center("FUCHSIA_POKECENTER_1F", "FUCHSIA_CITY")
    save("s44_koga")


def _route15_east():
    """Fuchsia -> Route 15 -> through the gate to its east part."""
    go_edge("E", "ROUTE_15")
    follower_present("route 15")
    take_warp(7, 8, "ROUTE_15_GATE_1F_G1", approach=((-1, 0, "right"),))
    take_warp(7, 4, "ROUTE_15", approach=((-1, 0, "right"),))


def _route15_back_to_fuchsia_heal():
    """Route 15 (east part) -> the gate -> Fuchsia Pokemon Center: Pikachu's PP doesn't last
    four routes of trainers (there are no Ethers in the marts)."""
    take_warp(14, 8, "ROUTE_15_GATE_1F_G1", approach=((1, 0, "left"),))
    take_warp(0, 4, "ROUTE_15", approach=((1, 0, "left"),))
    go_edge("W", "FUCHSIA_CITY")
    follower_present("fuchsia (back from route 15)")
    enter_door(19, 27, "FUCHSIA_POKECENTER_1F")
    heal_at_center("FUCHSIA_POKECENTER_1F", "FUCHSIA_CITY")


def seg13_route15():
    """Fuchsia Mart (Hyper Potions) -> Route 15 trainers -> back to the Fuchsia Pokemon Center."""
    load("s44_koga")
    # Hyper Potions (3rd in Yellow's Fuchsia stock): four routes of trainers (15, 14, 13, 12)
    # and no Pokemon Center until Lavender
    qty = min(14, s2.money() // 1200)
    log(f"fuchsia mart: money {s2.money()}, buying {qty} hyper potions")
    hp0 = dict(p1.bag_pocket(v.addr("wNumItems"))).get(0x10, 0)
    if qty > 0:
        enter_door(5, 13, "FUCHSIA_MART")
        s2.buy_items((1, 3), "厲害傷藥", qty, index=2)
        got = dict(p1.bag_pocket(v.addr("wNumItems"))).get(0x10, 0) - hp0
        need(got > 0, f"fuchsia mart: hyper potions bought ({got})")
        exit_bottom("FUCHSIA_CITY")
    _route15_east()
    map_trainers("Route15Gen1", order=lambda t: t[0])
    v.shot("r1_route15")
    _route15_back_to_fuchsia_heal()
    save("s44b_route15")


def seg13_route14():
    """Fuchsia -> Route 15 -> Route 14 trainers -> back to the Fuchsia Pokemon Center."""
    load("s44b_route15")
    _route15_east()
    go_edge("E", "ROUTE_14")
    map_trainers("Route14Gen1", order=lambda t: -t[1])
    v.shot("r1_route14")
    go_edge("W", "ROUTE_15")
    _route15_back_to_fuchsia_heal()
    save("s44c_route14")


def seg13_routes15_12():
    """Fuchsia -> Route 15 -> Route 14 -> Route 13 -> Route 12 (Snorlax from the south,
    the gate) -> Lavender."""
    load("s44c_route14")
    _route15_east()
    go_edge("E", "ROUTE_14")
    s2.use_healing_items(0.75)
    # Route 13's fence maze: row 4 at its west end is a dead-end corridor (a Cooltrainer stands
    # in it), row 12 is fenced; row 10 leads into the maze
    need(v.walk_to(19, 10, timeout_repath=8) and where()[1:] == (19, 10), f"route 14 east exit, at {where()}")
    need(push_until_map("right", "ROUTE_13", tries=6), f"route 14 -> 13, at {where()}")
    # the Biker (10, 7) stands in half a gap; the Bird Keeper (7, 13) is reached past him
    r13_first = {(10, 7): 0, (7, 13): 1}
    map_trainers("Route13Gen1", order=lambda t: (r13_first.get((t[0], t[1]), 3), t[0]))
    v.shot("r1_route13")
    go_edge("N", "ROUTE_12", prefer_x=50)
    s2.use_healing_items(0.6)
    map_trainers("Route12Gen1", order=lambda t: -t[1],
                 only=[t for t in r1_mapinfo.trainers("Route12Gen1") if t[1] > 88])
    if ram_refresh()[88][7] == "CUT_TREE":    # the Fisher's pond corner is behind a Cut tree
        cut_tree(7, 88, "route12 cut tree")
    map_trainers("Route12Gen1", order=lambda t: -t[1],
                 only=[t for t in r1_mapinfo.trainers("Route12Gen1") if 62 < t[1] <= 88])
    v.shot("r1_route12_snorlax")
    wild_script_battle(10, 62, "EVENT_BEAT_ROUTE12_SNORLAX_G1", "route12_snorlax")
    map_trainers("Route12Gen1", order=lambda t: -t[1],
                 only=[t for t in r1_mapinfo.trainers("Route12Gen1") if 21 < t[1] < 62])
    take_warp(10, 21, "ROUTE_12_GATE_1F_G1", approach=((0, 1, "up"),))
    v.shot("r1_route12_gate")
    take_warp(4, 0, "ROUTE_12", approach=((0, 1, "up"),))
    go_edge("N", "LAVENDER_TOWN", prefer_x=9)
    follower_present("lavender (from route 12)")
    enter_door(3, 5, "LAVENDER_POKECENTER_1F")
    heal_at_center("LAVENDER_POKECENTER_1F", "LAVENDER_TOWN")
    save("s45_route12")


def seg13_saffron_gate():
    """Lavender -> Route 8 -> the Saffron gate: the guard takes the Fresh Water -> Saffron City."""
    load("s45_route12")
    go_edge("W", "ROUTE_8")
    take_warp(8, 9, "ROUTE_8_SAFFRON_GATE", approach=((1, 0, "left"),))
    v.walk_to(6, 4, timeout_repath=6)
    for _ in range(12):
        if where()[1] <= 4:
            break
        v.hold("left", 6)
        mash_text(tag="saffron gate guard")
    need(p1.event_set("EVENT_GAVE_GUARD_DRINK_G1"), "gave the guard a drink")
    v.shot("r1_saffron_gate_drink")
    take_warp(0, 4, "ROUTE_8", approach=((1, 0, "left"),))
    go_edge("W", "SAFFRON_CITY")
    follower_present("saffron")
    v.shot("r1_saffron_arrive")
    enter_door(9, 29, "SAFFRON_POKECENTER_1F")
    heal_at_center("SAFFRON_POKECENTER_1F", "SAFFRON_CITY")
    save("s46_saffron")


# --- Silph Co / Saffron Gym: planned with silph_plan (stairs, pads, card-key doors) -------

import silph_plan


def cur_label():
    return v.MAPS[where()[0]]["name"]


def opened_doors():
    out = set()
    for lab in silph_plan.CONST2LAB.values():
        if lab.startswith("SilphCo"):
            for d, f in silph_plan.door_flags(lab).items():
                if p1.event_set(f):
                    out.add((lab, d))
    return frozenset(out)


def door_block():
    """Closed card-key doors are walls for walk_to (the .blk has them open)."""
    k = where()[0]
    lab = cur_label()
    closed = [t for d, ts in silph_plan.doors(lab).items() if (lab, d) not in opened_doors() for t in ts] \
        if lab.startswith("SilphCo") else []
    closed = closed + sorted(silph_plan.AVOID.get(lab, ()))
    if v.MAPS[k].get("block") != closed:
        v.MAPS[k]["block"] = closed
        v.GRID_CACHE.pop(k, None)


def floor_trainers():
    """Fight the Yellow trainers reachable on this floor (doors as they are now)."""
    lab = cur_label()
    door_block()
    seen, _ = silph_plan.floor_reach(lab, where()[1:], opened_doors())
    ts = [t for t in r1_mapinfo.trainers(lab) if (lab, t[0], t[1]) not in silph_plan.SKIP_TRAINERS
          and any((t[0] + dx, t[1] + dy) in seen for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)))]
    if ts:
        map_trainers(lab, only=ts)
        door_block()


def open_door(lab, script, stand, face):
    flag = silph_plan.door_flags(lab)[script]
    if p1.event_set(flag):
        return
    tiles = silph_plan.doors(lab)[script]
    dirs = {(0, -1): "up", (0, 1): "down", (-1, 0): "left", (1, 0): "right"}
    # the planned side first; then from on the door block itself (its near half can be walkable
    # floor while closed, so the planned turn becomes a step onto it)
    cands = [(stand, face)] + [(t, f) for t in tiles for (dx, dy), f in dirs.items()
                               if (t[0] + dx, t[1] + dy) in tiles]
    for st, fc in cands:
        door_block()
        k = where()[0]
        if st in tiles:      # let the walker try the door's own tiles
            v.MAPS[k]["block"] = [b for b in v.MAPS[k]["block"] if b not in tiles]
            v.GRID_CACHE.pop(k, None)
        if not (v.walk_to(*st, timeout_repath=4) and where()[1:] == st):
            continue
        v.hold(fc, 3); v.tick(20)
        if where()[1:] != st:
            continue
        v.tap("a", 4, 20)
        mash_text(tag=f"{lab} door")
        if p1.event_set(flag):
            break
    need(p1.event_set(flag), f"{lab}: Card Key opened {script}, at {where()}")
    door_block()
    v.shot(f"r1_{lab}_{script}_open")


def same_map_pad(to, pre, face):
    """A warp pad onto the same map: step on, then wait for the teleport to land elsewhere."""
    for attempt in range(4):
        need(v.walk_to(*pre, timeout_repath=8) and where()[1:] == pre, f"pad {to}: to {pre}, at {where()}")
        v.hold(face, 10)
        for i in range(60):
            v.tick(5)
            if i % 12 == 11 and where()[1:] == to:
                # an edge carpet needs a push its own way (a corner carpet may face down)
                t = v.map_grid(where()[0])[to[1]][to[0]]
                push = {"WARP_CARPET_DOWN": "down", "WARP_CARPET_UP": "up", "WARP_CARPET_LEFT": "left",
                        "WARP_CARPET_RIGHT": "right"}.get(t, face)
                v.hold(push, 10)
            if where()[1:] not in (to, pre):
                log(f"  pad {to}: landed at {where()}")
                v.tick(20)
                return
        log(f"  pad {to}: no teleport yet (try {attempt}), at {where()}")
    v.fail(f"pad {to} did not teleport, at {where()}")


def planned_walk(goal_label, goal_xy, prefix="SilphCo", fight=True, card=False):
    """Follow silph_plan.route from here to a tile next to goal_xy on goal_label."""
    opened = silph_plan.all_doors() if card else opened_doors()
    legs = silph_plan.route(cur_label(), where()[1:], goal_label, goal_xy, opened, prefix=prefix)
    need(legs, f"route {cur_label()} {where()[1:]} -> {goal_label} {goal_xy}")
    for lab, frm, to, drs, dest in legs:
        need(cur_label() == lab, f"planned floor {lab}, at {cur_label()} {where()}")
        door_block()
        if fight:
            floor_trainers()
        for script, stand, face in drs or []:
            open_door(lab, script, stand, face)
        if dest is None and where()[1:] == to:
            return                  # a pad dropped us right next to the goal
        path = silph_plan.leg_path(lab, where()[1:], to, silph_plan.all_doors() if card else opened_doors())
        need(path and len(path) >= 2, f"{lab}: path {where()[1:]} -> {to}")
        if dest is None:
            # the planner ignores item balls (the Card Key ball plugs 5F's bottom corridor):
            # any free side of the goal will do
            sides = [to] + [(goal_xy[0] + dx, goal_xy[1] + dy) for dx, dy in ((-1, 0), (1, 0), (0, 1), (0, -1))]
            for st in dict.fromkeys(sides):
                if v.walk_to(*st, timeout_repath=8) and where()[1:] == st:
                    return
            need(False, f"{lab}: walk next to {goal_xy}, at {where()}")
        pre = path[-2]
        dx, dy = pre[0] - to[0], pre[1] - to[1]
        face = {(0, 1): "up", (0, -1): "down", (1, 0): "left", (-1, 0): "right"}[(dx, dy)]
        wconst = next(w[2] for w in r1_mapinfo.warps(lab) if (w[0], w[1]) == to)
        if key(wconst) == where()[0]:
            same_map_pad(to, pre, face)
        else:
            take_warp(to[0], to[1], wconst, approach=((dx, dy, face),))
        v.shot(f"r1_{dest.lower()}")


def seg14_silph_card_key():
    """Silph Co: 1F -> 2F -> 3F -> (pad) 5F: the Card Key."""
    load("s46_saffron")
    enter_door(18, 21, "SILPH_CO_1F")
    v.shot("r1_silph_1f")
    planned_walk("SilphCo5FGen1", (21, 16))
    interact(21, 16, tag="card key")
    mash_text(tag="card key")
    need(item_qty("CARD_KEY"), "got the Card Key")
    v.shot("r1_card_key")
    save("s47_card_key")


def seg14_silph_giovanni():
    """5F -> 3F (Card Key door, pad) -> 7F: the rival, Lapras; pad -> 11F: Jessie & James, Giovanni;
    back down and out."""
    load("s47_card_key")
    # the 9F nurse heals the party (Pikachu's PP runs dry over the floors; the rival is next)
    planned_walk("SilphCo9FGen1", (3, 14), card=True, fight=False)
    interact(3, 14, tag="silph nurse")
    mash_text(max_frames=1500, tag="silph nurse")
    lv, hp, mhp, _, pp = party()
    need(hp == mhp, f"silph 9F nurse healed ({hp}/{mhp})")
    log(f"silph 9F nurse: HP {hp}/{mhp} PP {pp}")
    planned_walk("SilphCo7FGen1", (5, 4), card=True, fight=False)
    s2.use_healing_items(0.9)
    def rival():
        v.walk_to(4, 3, timeout_repath=6)
        v.hold("left", 6)
    scripted_battle(rival, "EVENT_BEAT_SILPH_RIVAL_G1", "RIVAL1_SILPH_G1", tag="silph rival")
    v.shot("r1_silph_rival_after")
    n0 = s2.M(v.addr("wPartyCount"))
    interact(1, 5, tag="lapras worker")
    mash_text(tag="lapras")
    need(p1.event_set("EVENT_GOT_LAPRAS_SILPH_G1"), "got Lapras")
    v.shot("r1_lapras")
    planned_walk("SilphCo11FGen1", (6, 13), card=True, fight=False)
    floor_trainers()
    open_door("SilphCo11FGen1", "SilphCo11FG1Door1Script", (6, 14), "up")
    s2.use_healing_items(0.9)
    n = len(STATS.get("trainer_log", []))
    def boss():
        v.hold("up", 6)
    scripted_battle(boss, "EVENT_BEAT_SILPH_GIOVANNI_G1", "JESSIE_JAMES_SILPH", tag="silph boss")
    got = battles_since(n)
    need(len(got) >= 2 and got[1] == expect("GIOVANNI_SILPH"), f"Silph Giovanni party {got}")
    v.shot("r1_silph_giovanni_after")
    planned_walk("SilphCo1FGen1", (10, 17), card=True, fight=False)
    need(push_until_map("down", "SAFFRON_CITY", tries=4), f"leave Silph Co, at {where()}")
    v.tick(60)
    need(p1.event_set("EVENT_SAFFRON_ROCKETS_HIDDEN_G1"), "the Rockets left Saffron")
    v.shot("r1_saffron_liberated")
    enter_door(9, 29, "SAFFRON_POKECENTER_1F")
    heal_at_center("SAFFRON_POKECENTER_1F", "SAFFRON_CITY")
    save("s48_silph")


def seg15_dojo_sabrina():
    """Fighting Dojo (four Blackbelts, the Karate Master, Hitmonlee), Saffron Gym (pads), Sabrina."""
    load("s48_silph")
    enter_door(26, 3, "FIGHTING_DOJO")
    v.shot("r1_dojo")
    map_trainers("FightingDojoGen1", order=lambda t: -t[1])
    gym_leader(5, 3, "BLACKBELT_T_DOJO_G1A", "EVENT_BEAT_DOJO_TRAINER_0_G1", "karate master")
    v.shot("r1_dojo_master_after")
    n0 = s2.M(v.addr("wPartyCount"))
    need(answer_yes_at(4, 1, "hitmonlee ball"), "Hitmonlee ball question")
    mash_text(tag="hitmonlee")
    need(p1.event_set("EVENT_GOT_DOJO_POKEMON_G1"), "got Hitmonlee")
    v.shot("r1_hitmonlee")
    exit_bottom("SAFFRON_CITY", xs=(4, 5))
    enter_door(9, 29, "SAFFRON_POKECENTER_1F")
    heal_at_center("SAFFRON_POKECENTER_1F", "SAFFRON_CITY")
    enter_door(34, 3, "SAFFRON_GYM")
    v.shot("r1_saffron_gym")
    planned_walk("SaffronGymGen1", (9, 8), prefix="SaffronGym")
    gym_leader(9, 8, "SABRINA_GEN1", "EVENT_BEAT_SABRINA_G1", "sabrina")
    v.shot("r1_sabrina_badge")
    save("s49_sabrina")


# --- shared helpers for the Cinnabar leg ---------------------------------------------

def ram_refresh():
    """Rebuild this map's walk grid from the live block buffer (cut trees, switch doors,
    quiz gates: runtime changeblocks the .blk files do not show)."""
    k = where()[0]
    meta = v.MAPS[k]
    w, h = s2.M(v.addr("wMapWidth")), s2.M(v.addr("wMapHeight"))
    coll = v.parse_tilecoll(meta["tileset"])
    base = v.addr("wOverworldMapBlocks")
    g = v.Grid(["WALL"] * (w * 2) for _ in range(h * 2))
    g.crystal_ledges = not str(meta["tileset"]).startswith("gen1")
    for by in range(h):
        for bx in range(w):
            bid = s2.M(base + (by + 3) * (w + 6) + bx + 3)
            t = coll[bid] if bid < len(coll) else ("WALL",) * 4
            for q in range(4):
                g[by * 2 + q // 2][bx * 2 + q % 2] = t[q]
    for bx, by in meta.get("block", []):
        g[by][bx] = "WALL"
    v.GRID_CACHE[k] = g
    return g


def cut_tree(x, y, tag):
    interact(x, y, tag=tag)
    for _ in range(4):
        v.tick(40)
        if not v.yes_no_visible():
            break
        s2.handle_yes_no(tag); mash_text(tag=tag)
    g = ram_refresh()
    need(g[y][x] != "CUT_TREE", f"{tag}: tree at {(x, y)} cut (tile {g[y][x]})")
    v.shot(f"r1_{tag.replace(' ', '_')}")


_PIKA = {}


def _pika_hooks():
    if _PIKA or not hasattr(pb, "hook_register"):
        return bool(_PIKA)
    syms = {}
    for line in open(v.SYM):
        q = line.split()
        if len(q) == 2 and ":" in q[0] and not line.startswith(";"):
            b, a = q[0].split(":"); syms[q[1]] = (int(b, 16), int(a, 16))
    _PIKA["rec"] = {}
    def on_pic(ctx): _PIKA["rec"]["pic"] = pb.register_file.A
    def on_clip(ctx): _PIKA["rec"]["clips"] = _PIKA["rec"].get("clips", 0) + 1
    def on_tick(ctx): _PIKA["rec"]["ticks"] = _PIKA["rec"].get("ticks", 0) + 1
    pb.hook_register(*syms["RunPikachuPic"], on_pic, None)
    pb.hook_register(*syms["PlayPikachuPCMClip"], on_clip, None)
    pb.hook_register(*syms["PikaPicTick"], on_tick, None)
    return True


def _pikapic(name):
    n = 0
    for line in (ROOT / "constants/pikachu_tw_constants.asm").read_text().splitlines():
        m = re.match(r"\s*const (PIKAPIC_\w+)", line)
        if m:
            if m[1] == "PIKAPIC_" + name:
                return n
            n += 1
    raise KeyError(name)


def pikachu_talk(expect, tag):
    """Turn to the follower Pikachu, press A and check the emotion picture (and, on PyBoy, the
    voice clip) through ROM hooks; screenshots the picture box."""
    hooked = _pika_hooks()
    ws = v.addr("wObjectStructs")
    for step in ("up", "left", "right", "down", None):
        fol = None
        for i in range(1, 13):
            b = ws + 0x28 * i
            if s2.M(b) and s2.M(b + 1) == 0x8e or s2.M(b) == 0x8e:
                fol = (s2.M(b + 0x10), s2.M(b + 0x11))
        px, py = s2.M(ws + 0x10), s2.M(ws + 0x11)
        need(fol is not None, f"{tag}: follower Pikachu object")
        d = {(1, 0): "right", (-1, 0): "left", (0, 1): "down", (0, -1): "up"}.get((fol[0] - px, fol[1] - py))
        if d or step is None:
            break
        # just through a door the follower shares the player's tile: take one step first
        v.hold(step, 16); v.tick(40)
    need(d, f"{tag}: Pikachu next to the player (player {(px, py)}, Pikachu {fol})")
    v.hold(d, 3); v.tick(8)
    if hooked:
        _PIKA["rec"].clear()
    v.hold("a", 10)
    shot = False
    for f in range(900):
        v.tick(1)
        if not shot and ((hooked and _PIKA["rec"].get("ticks", 0) >= 9) or (not hooked and f == 120)):
            v.shot(f"r1_pikachu_{tag}"); shot = True
        if f > 30 and s2.M(v.addr("wScriptRunning")) == 0 and (not hooked or "pic" in _PIKA["rec"]):
            break
    mash_text(max_frames=300, tag="pikachu talk")
    want = _pikapic(expect)
    if hooked:
        rec = _PIKA["rec"]
        need(rec.get("pic") == want, f"{tag}: Pikachu picture {rec.get('pic')} (want {expect} = {want})")
        need(rec.get("clips", 0) >= 1, f"{tag}: Pikachu voice clip played ({rec.get('clips', 0)})")
        log(f"pikachu talk {tag}: pic {expect}, voice clips {rec['clips']}")
    else:
        sv = s2.M(v.addr("wScriptVar"))
        need(sv == want, f"{tag}: Pikachu picture id {sv} (want {expect} = {want})")
        log(f"pikachu talk {tag}: pic {expect} (voice not hookable on this emulator)")
    fi = v.rd(v.addr("wObjectFollow_Follower"))
    need(fi not in (0, 0xff) and s2.M(ws + 0x28 * fi + 3) == 0x13,
         f"{tag}: Pikachu follows again after the talk (struct {fi}, movement {s2.M(ws + 0x28 * fi + 3) if fi not in (0, 0xff) else None})")
    STATS.setdefault("pikachu_talk", []).append((tag, expect))


def _water_grid(goal):
    g = v.map_grid(where()[0])
    wg = v.Grid([("FLOOR" if t == "WATER" else "WALL") for t in row] for row in g)
    wg[goal[1]][goal[0]] = "FLOOR"
    return wg


def surf_to(tx, ty, tag="surf"):
    """Move on water only (never step ashore by accident)."""
    for _ in range(12):
        k, x, y = where()
        if (x, y) == (tx, ty):
            return True
        path = v.astar(_water_grid((tx, ty)), (x, y), (tx, ty))
        need(path, f"{tag}: water path {(x, y)} -> {(tx, ty)} on {cur_label()}")
        v.walk_path(path)
        if v.in_battle():
            fight_battle()
        mash_text(max_frames=200, tag=tag)
    return where()[1:] == (tx, ty)


def surf_off(edge, x_or_y, dest, tag="surf"):
    k, x, y = where()
    g = v.map_grid(k)
    H, W = len(g), len(g[0])
    goal = {"S": (x_or_y, H - 1), "N": (x_or_y, 0), "W": (0, x_or_y), "E": (W - 1, x_or_y)}[edge]
    need(surf_to(*goal, tag=tag), f"{tag}: to the {edge} edge {goal}, at {where()}")
    btn = {"S": "down", "N": "up", "W": "left", "E": "right"}[edge]
    need(push_until_map(btn, dest, tries=4), f"{tag}: onto {dest}, at {where()}")
    v.tick(30)


def start_surf(stand, face, tag):
    need(v.walk_to(*stand, timeout_repath=8) and where()[1:] == stand, f"{tag}: to {stand}, at {where()}")
    v.hold(face, 3); v.tick(8); v.tap("a", 4, 20)
    r = mash_text(tag=tag)
    if r == "yesno":
        s2.handle_yes_no(tag); mash_text(tag=tag)
    v.tick(60)
    st = s2.M(v.addr("wPlayerState"))
    need(st in (4, 8), f"{tag}: surfing (player state {st}; 8 = surfing Pikachu)")
    STATS["surf_state"] = st
    need(not follower_present_quiet(), f"{tag}: Pikachu is in its ball while surfing")
    v.shot(f"r1_{tag}")


def reachable_now():
    k, x, y = where()
    g = v.map_grid(k)
    seen = {(x, y)}
    q = [(x, y)]
    while q:
        cx, cy = q.pop()
        for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)):
            n = (cx + dx, cy + dy)
            if n not in seen and v.can_step(g, cx, cy, *n) and not v.is_warpish(g[n[1]][n[0]]):
                seen.add(n); q.append(n)
    return seen


def trainers_now(label):
    seen = reachable_now()
    ts = [t for t in r1_mapinfo.trainers(label) if not p1.event_set(t[3])
          and any((t[0] + dx, t[1] + dy) in seen for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)))]
    if ts:
        map_trainers(label, only=ts)


# --- segment 16: Saffron -> Diglett's Cave -> Pallet; Route 21 by Surf -> Cinnabar ----------

def seg16_to_pallet():
    """Nobody in the party flies: Saffron Gym -> Route 6 gate -> Vermilion (heal) -> Route 11 ->
    Diglett's Cave -> Route 2 (two Cut trees, the gate) -> Viridian -> Route 1 -> Pallet."""
    load("s49_sabrina")
    planned_walk("SaffronGymGen1", (9, 17), prefix="SaffronGym", fight=False)
    need(push_until_map("down", "SAFFRON_CITY", tries=4), f"leave Saffron Gym, at {where()}")
    v.tick(40)
    go_edge("S", "ROUTE_6", prefer_x=20)
    take_warp(10, 1, "ROUTE_6_SAFFRON_GATE", approach=((0, -1, "down"),))
    v.walk_to(4, 6, timeout_repath=8)
    need(push_until_map("down", "ROUTE_6", tries=4), f"through the Route 6 gate, at {where()}")
    v.tick(40)
    go_edge("S", "VERMILION_CITY")
    enter_door(11, 3, "VERMILION_POKECENTER_1F")
    heal_at_center("VERMILION_POKECENTER_1F", "VERMILION_CITY")
    go_edge("E", "ROUTE_11")
    enter_door(4, 5, "DIGLETTS_CAVE")
    v.shot("r1_digletts_cave")
    take_warp(5, 31, "DIGLETTS_CAVE")   # -> (17, 33), the cave proper
    take_warp(3, 3, "DIGLETTS_CAVE")    # -> (17, 3), the Route 2 end room
    take_warp(15, 5, "ROUTE_2")
    v.tick(40)
    cut_tree(15, 22, "route2 cut tree north")
    take_warp(16, 35, "ROUTE_2_GATE", approach=((0, -1, "down"),))
    v.walk_to(4, 6, timeout_repath=8)
    need(push_until_map("down", "ROUTE_2", tries=4), f"through the Route 2 gate, at {where()}")
    v.tick(40)
    cut_tree(12, 68, "route2 cut tree south")
    go_edge("S", "VIRIDIAN_CITY")
    follower_present("viridian (from the north)")
    go_edge("S", "ROUTE_1")
    go_edge("S", "PALLET_TOWN")
    v.shot("r1_pallet_return")
    save("s50_pallet")


def seg16_route21():
    """Surf from Pallet down Route 21 to Cinnabar Island (Pikachu goes into its ball), heal."""
    load("s50_pallet")
    start_surf((5, 13), "down", "surf_pallet")
    surf_off("S", 5, "ROUTE_21", tag="pallet water")
    v.shot("r1_route21")
    surf_to(5, 13, tag="route21 channel")
    surf_to(2, 14, tag="route21 west")
    surf_off("S", 2, "CINNABAR_ISLAND", tag="route21 south")
    surf_to(3, 4, tag="cinnabar shore")
    need(push_until_map("right", "CINNABAR_ISLAND", tries=1) or where()[1:] == (4, 4) or True, "")
    for _ in range(6):
        if where()[1:] == (4, 4):
            break
        v.step_dir(1, 0)
        mash_text(max_frames=200, tag="landing")
    need(where()[1:] == (4, 4), f"landed on Cinnabar at (4, 4), at {where()}")
    v.tick(30)
    need(s2.M(v.addr("wPlayerState")) == 0, "walking again after landing")
    follower_present("cinnabar (after surfing)")
    v.shot("r1_cinnabar_arrive")
    enter_door(11, 11, "CINNABAR_POKECENTER_1F")
    heal_at_center("CINNABAR_POKECENTER_1F", "CINNABAR_ISLAND")
    save("s51_cinnabar")


# --- segment 17: Pokemon Mansion (Secret Key), Cinnabar Gym quiz, Blaine ---------------

import mansion_plan

MANSION_HOLES = {}


def mansion_block():
    """Holes on 3F are coord-event warps on plain floor: keep walk_to off them."""
    lab = cur_label()
    k = where()[0]
    holes = list(mansion_plan.holes(lab)) if lab in mansion_plan.FLOORS else []
    v.MAPS[k]["block"] = holes
    ram_refresh()


def mansion_walk(goal_label, goal_xy, tag):
    """Re-plan after every action: walk / stairs / hole / switch (yes) until next to goal."""
    for step in range(40):
        lab = cur_label()
        mansion_block()
        on = p1.event_set("EVENT_MANSION_SWITCH_ON_G1")
        acts = mansion_plan.plan(lab, where()[1:], on, goal_label, goal_xy)
        need(acts, f"{tag}: mansion plan {lab} {where()[1:]} switch={on} -> {goal_label} {goal_xy}")
        a = acts[0]
        log(f"  mansion {tag}: {a[0]} {a[1]} {a[2]}")
        trainers_now(lab)
        mansion_block()
        if a[0] == "walk":
            need(v.walk_to(*a[2], timeout_repath=8) and where()[1:] == a[2], f"{tag}: walk to {a[2]}, at {where()}")
            return
        if a[0] == "switch":
            need(v.walk_to(*a[2], timeout_repath=8) and where()[1:] == a[2], f"{tag}: to switch {a[2]}, at {where()}")
            v.hold("up", 3); v.tick(8)
            s2.FORCE_YESNO[0] = "yes"   # only here: a stray A elsewhere must not flip it
            v.tap("a", 4, 20)
            r = mash_text(tag="mansion switch")
            if r == "yesno":
                s2.handle_yes_no("mansion switch"); mash_text(tag="mansion switch")
            s2.FORCE_YESNO[0] = None
            v.tick(30)
            need(p1.event_set("EVENT_MANSION_SWITCH_ON_G1") != on, f"{tag}: switch at {a[2]} flipped")
            v.shot(f"r1_mansion_switch_{step}")
            continue
        # warp: stairs or a hole
        wxy, path, dconst = a[2], a[3], a[4]
        pre = path[-2]
        v.MAPS[where()[0]]["block"] = [h for h in v.MAPS[where()[0]].get("block", []) if h != wxy]
        ram_refresh()
        dx, dy = pre[0] - wxy[0], pre[1] - wxy[1]
        face = {(0, 1): "up", (0, -1): "down", (1, 0): "left", (-1, 0): "right"}[(dx, dy)]
        take_warp(wxy[0], wxy[1], dconst, approach=((dx, dy, face),))
        v.tick(40)
    v.fail(f"{tag}: mansion walk did not finish")


def seg17_mansion():
    """Pokemon Mansion: stairs, the 3F switch and hole, B1F switches, the Secret Key; out."""
    load("s51_cinnabar")
    enter_door(6, 3, "POKEMON_MANSION_1F_G1")
    v.shot("r1_mansion_1f")
    mansion_walk("PokemonMansionB1FGen1", (5, 13), "secret key")
    _, x, y = where()
    face = {(0, 1): "up", (0, -1): "down", (1, 0): "left", (-1, 0): "right"}[(x - 5, y - 13)]
    v.hold(face, 3); v.tick(8); v.tap("a", 4, 20)
    mash_text(tag="secret key")
    need(p1.event_set("EVENT_GOT_SECRET_KEY_G1"), "got the Secret Key")
    v.shot("r1_secret_key")
    s2.use_healing_items(0.6)
    best = None
    for ex in ((5, 27), (26, 27)):
        on = p1.event_set("EVENT_MANSION_SWITCH_ON_G1")
        acts = mansion_plan.plan(cur_label(), where()[1:], on, "PokemonMansion1FGen1", ex)
        if acts and (best is None or len(acts) < len(best[1])):
            best = (ex, acts)
    need(best, "a way out of the mansion")
    ex = best[0]
    mansion_walk("PokemonMansion1FGen1", ex, "mansion exit")
    v.walk_to(ex[0], ex[1] - 1, timeout_repath=6)
    need(push_until_map("down", "CINNABAR_ISLAND", tries=4), f"leave the mansion, at {where()}")
    v.tick(40)
    enter_door(11, 11, "CINNABAR_POKECENTER_1F")
    heal_at_center("CINNABAR_POKECENTER_1F", "CINNABAR_ISLAND")
    save("s52_secret_key")


def gym_quizzes():
    src = r1_mapinfo._src("CinnabarGymGen1")
    out = []
    for x, y, scr in re.findall(r"bg_event\s+(\d+),\s*(\d+),\s*BGEVENT_UP,\s*(\w+Quiz\d)Script", src):
        body = re.search(rf"^{scr}Script:\s*\n(.*?)^\S", src, re.M | re.S)[1]
        ans = "no" if "iftrue .wrong" in body else "yes"
        flag = re.search(r"setevent (EVENT_\w+)", body)[1]
        out.append((int(x), int(y), ans, flag))
    return out


def seg17_blaine():
    """Cinnabar Gym: six quiz machines open the gates (correct answers), the trainers, Blaine."""
    load("s52_secret_key")
    enter_door(18, 3, "CINNABAR_GYM_G1")
    v.shot("r1_cinnabar_gym")
    for i, (x, y, ans, flag) in enumerate(gym_quizzes(), 1):
        ram_refresh()
        trainers_now("CinnabarGymGen1")
        ram_refresh()
        if p1.event_set(flag):
            continue
        need(v.walk_to(x, y + 1, timeout_repath=8) and where()[1:] == (x, y + 1), f"quiz {i} at {(x, y)}, at {where()}")
        v.hold("up", 3); v.tick(8)
        s2.FORCE_YESNO[0] = ans
        v.tap("a", 4, 20)
        r = mash_text(tag=f"quiz {i}")
        if r == "yesno":
            s2.handle_yes_no(f"quiz {i}")
            # close the reply with B only: an A after closetext reopens the machine
            for _ in range(200):
                if v.yes_no_visible():
                    v.tap("b", 4, 20)   # a re-opened quiz: decline (the gate flag is kept)
                elif p1.script_idle():
                    v.tick(30)
                    if p1.script_idle() and not v.yes_no_visible():
                        break
                else:
                    v.tap("b", 3, 12)
        s2.FORCE_YESNO[0] = None
        v.tick(30)
        need(p1.event_set(flag), f"quiz {i}: answered {ans}, gate open ({flag})")
        v.hold("down", 3); v.tick(8)  # face away: a stray A must not reopen the quiz
        if i == 1:
            v.shot("r1_cinnabar_quiz")
    ram_refresh()
    trainers_now("CinnabarGymGen1")
    s2.use_healing_items(0.9)
    gym_leader(3, 3, "BLAINE_GEN1", "EVENT_BEAT_BLAINE_G1", "blaine")
    need(p1.event_set("EVENT_GOT_TM38_BLAINE_G1"), "TM38 from Blaine")
    v.shot("r1_blaine_badge")
    save("s53_blaine")


def cycling_ride(dest, max_steps=600):
    """Ride Cycling Road down with plain joypad steps: straight down where the tile below is
    open, else sideways along the row to the nearest open column (the slope forbids going up)."""
    ok = lambda t: t in ("FLOOR", "TALL_GRASS") or t.startswith("LEDGE") or t.startswith("HOP")
    stuck = 0
    last = None
    for _ in range(max_steps):
        if where()[0] == key(dest):
            break
        if v.in_battle():
            fight_battle()
        if not p1.script_idle():
            mash_text(max_frames=300, tag="cycling road")
            continue
        g = [list(r) for r in ram_refresh()]
        for nx, ny in s2.live_npcs():          # trainers standing on the road block it
            if 0 <= ny < len(g) and 0 <= nx < len(g[ny]):
                g[ny][nx] = "WALL"
        k, x, y = where()
        h = len(g)
        # good[yy][xx]: from here the bottom is reachable by going down / sideways only
        # (no dead-end pockets above the water near the south end)
        good = [[False] * len(r) for r in g]
        good[h - 1] = [ok(t) for t in g[h - 1]]
        for yy in range(h - 2, -1, -1):
            r = g[yy]
            xx = 0
            while xx < len(r):
                if not ok(r[xx]):
                    xx += 1
                    continue
                x0 = xx
                while xx < len(r) and ok(r[xx]):
                    xx += 1
                if any(c < len(g[yy + 1]) and good[yy + 1][c] for c in range(x0, xx)):
                    for c in range(x0, xx):
                        good[yy][c] = True
        if y + 1 >= h or (ok(g[y + 1][x]) and good[y + 1][x]):
            v.hold("down", 8); v.tick(4)
        else:
            row = g[y]
            cands = [x2 for x2 in range(len(row)) if ok(row[x2]) and y + 1 < h and good[y + 1][x2]
                     and all(ok(row[t]) for t in range(min(x, x2), max(x, x2) + 1))]
            if not cands:
                v.fail(f"cycling road: no way down from {(x, y)}")
            x2 = min(cands, key=lambda c: abs(c - x))
            # a short hold only turns the bike on some emulators (mGBA): hold longer when stuck
            v.hold("left" if x2 < x else "right", 8 if stuck < 3 else 18); v.tick(4)
        stuck = stuck + 1 if where() == last else 0
        last = where()
        if stuck > 12:
            v.hold("down", 16); v.tick(30); stuck = 0
    need(v.wait_map(*key(dest), timeout=300), f"{dest}, at {v.loc()}")
    v.tick(40)


def follower_present_quiet():
    return _follower_struct()


def _follower_struct():
    lead = s2.M(v.addr("wObjectFollow_Follower"))
    return lead not in (0xff, 0)

if __name__ == "__main__":
    globals()[sys.argv[1]]()
    print("  STATS", STATS)
    for line, tag in s2.DIALOGUE.items():
        print(f"  [dialogue {tag}] {line}")
    if p1.COLOUR_FAIL:
        v.fail(f"pokemon pics drawn black and white (wrong CGB palette): {p1.COLOUR_FAIL}")
    if s2.ORPHANS:
        v.fail(f"stray tiles: {s2.ORPHANS}")
