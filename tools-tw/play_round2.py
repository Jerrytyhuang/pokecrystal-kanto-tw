#!/usr/bin/env python3
"""Round 2 (milestone 3): Kanto Hall of Fame save -> Oak's HM07 -> Crystal's League gate ->
Route 26/27 -> Tohjo Falls -> New Bark (welcome, Johto card) -> Elm -> Cherrygrove -> Mr. Pokemon ->
rival -> Route 30/31 -> Violet -> Sprout Tower -> Falkner.  Joypad input only, per-segment
checkpoints (same helpers as play_round1_m2.py).  `--list` prints the segments."""
from __future__ import annotations
import sys
SEGMENTS = ["seg24_start", "seg24_oak_waterfall", "seg24_to_gate", "seg25_route26", "seg25_route27_tohjo",
            "seg25_newbark_welcome", "seg26_elm", "seg26_mr_pokemon", "seg26_rival_officer",
            "seg27_violet", "seg27_sprout_tower", "seg28_falkner", "seg29_kanto_return", "seg28_save",
            "seg28_continue"]
if __name__ == "__main__" and len(sys.argv) > 1 and sys.argv[1] == "--list":
    print(" ".join(SEGMENTS)); sys.exit(0)

import os
import play_round1 as r1
import play_round1_m2 as m2
import play_slice2 as s2
from play_slice2 import (v, pb, p1, save, load, need, log, STATS, interact, enter_door, push_until_map,
                         where, key, mash_text, fight_battle)
from play_round1 import take_warp, go_edge, follower_present, teach_hm, surf_to, surf_off

M, A = s2.M, s2.A


def event_set(name):
    return p1.event_set(name)


def trainer_card(tag, pages=3):
    """Start menu -> trainer card; shots of page 1..pages (RIGHT turns the page)."""
    for _ in range(4):
        mash_text(max_frames=300, tag="before card")
        v.tap("start", 6, 30); p1.settle(20)
        rows = p1.screen_text()
        if any("背包" in r for r in rows):
            break
        v.shot("r2_card_no_menu")
        v.tap("b", 4, 30); v.tick(30)
    label = v.decode_name("wPlayerName")             # the player's name: the trainer card
    need(any(label in r for r in rows), f"start menu lists the trainer card ({label!r})")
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
    for _ in range(30):        # down the west falls
        if v.in_battle():
            fight_battle()
        mash_text(max_frames=200, tag="west falls")
        v.hold("down", 16); v.tick(30)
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


def mash_b(max_frames=600, tag="t"):
    """mash_text with B: pages text like A but never talks to the NPC in front again."""
    i = 0
    while i < max_frames:
        if v.in_battle():
            fight_battle(); i = 0; continue
        if v.yes_no_visible():
            return "yesno"
        if p1.script_idle() and i > 60:
            v.tick(30)
            if p1.script_idle():
                return "idle"
        s2.note_dialogue(tag)
        v.tap("b", 3, 12)
        i += 15
    return "timeout"


def scene(tag, answer=lambda t: "no", until=None, rounds=60):
    """Run a scripted scene: mash text; yes/no prompts answered by answer(screen text)."""
    for _ in range(rounds):
        if until is not None and p1.script_idle():
            v.tick(20)
            if p1.script_idle() and until():   # done: no more A presses (A would talk again)
                return
        r = mash_b(max_frames=600, tag=tag)
        if r == "yesno":
            v.tick(16)
            txt = "".join(p1.screen_text())
            a = answer(txt)
            log(f"{tag}: yes/no {a}: {txt[-40:]}")
            v.tap("a" if a == "yes" else "b", 4, 30)
            continue
        if r == "idle" and (until is None or until()):
            return
        v.tick(20)
    need(until is None or until(), f"{tag}: scene finished")


def party_species():
    return [M(A("wPartySpecies") + i) for i in range(M(A("wPartyCount")))]


def seg26_elm():
    """Elm's lab: intro (Oak sent word), pick Cyndaquil, the Pok\u00e9gear + Elm's number, aide's Potion."""
    load("s75_r2_newbark")
    enter_door(6, 3, "ELMS_LAB")
    scene("elm intro", answer=lambda t: "yes", until=lambda: p1.script_idle())
    v.shot("r2_elm_intro_done")
    need(v.walk_to(6, 4, timeout_repath=8) and where()[1:] == (6, 4), f"in front of the balls, at {where()}")
    v.hold("up", 3); v.tick(8); v.tap("a", 4, 20)
    scene("starter", answer=lambda t: "no" if ("綽號" in t or "名字" in t) else "yes",
          until=lambda: p1.event_set("EVENT_GOT_A_POKEMON_FROM_ELM") and p1.script_idle())
    need(p1.event_set("EVENT_GOT_CYNDAQUIL_FROM_ELM"), "got Cyndaquil")
    in_party = 155 in party_species()
    log(f"starter Cyndaquil: {'party' if in_party else 'sent to the PC box'}; party {party_species()}")
    need(any("寶可夢裝置" in d for d in s2.DIALOGUE), "Elm gave the Pokégear")
    v.shot("r2_elm_starter")
    # leaving: the aide's Potion (coord event at (4|5, 8))
    need(v.walk_to(4, 9, timeout_repath=8), f"lab exit, at {where()}")
    scene("aide potion", until=lambda: p1.script_idle())
    need(v.walk_to(4, 10, timeout_repath=8), f"lab exit, at {where()}")
    need(push_until_map("down", "NEW_BARK_TOWN", tries=4), f"out of the lab, at {where()}")
    v.tick(40)
    follower_present("new bark (after the lab)")
    save("s76_r2_elm")


def seg26_mr_pokemon():
    """New Bark -> Route 29 -> Cherrygrove -> Route 30 -> Mr. Pokemon (Mystery Egg) + Oak (Pokedex
    upgrade) -> Elm's robbed call on Route 30."""
    load("s76_r2_elm")
    n0 = len(STATS.get("trainer_log", []))
    go_edge("W", "ROUTE_29")
    v.shot("r2_route29")
    go_edge("W", "CHERRYGROVE_CITY")
    follower_present("cherrygrove")
    v.shot("r2_cherrygrove")
    go_edge("N", "ROUTE_30")
    safe_walk(17, 6, "route30 to mr pokemon")
    enter_door(17, 5, "MR_POKEMONS_HOUSE")
    scene("mr pokemon", answer=lambda t: "no",
          until=lambda: p1.event_set("EVENT_GOT_MYSTERY_EGG_FROM_MR_POKEMON") and p1.script_idle()
          and not p1.event_set("EVENT_ELM_CALLED_ABOUT_STOLEN_POKEMON") and M(A("wSpecialPhoneCallID")) != 0)
    need(any("升級" in d for d in s2.DIALOGUE), "Oak upgraded the Pokedex")
    v.shot("r2_mr_pokemon")
    need(v.walk_to(2, 6, timeout_repath=8), f"Mr. Pokemon's door, at {where()}")
    need(push_until_map("down", "ROUTE_30", tries=4), f"out to Route 30, at {where()}")
    v.tick(30)
    # Elm's call rings after a few steps
    seen = []
    for _ in range(40):
        if p1.event_set("EVENT_ELM_CALLED_ABOUT_STOLEN_POKEMON") and p1.script_idle():
            break
        if not p1.script_idle():
            for _ in range(40):      # the call: read every text box (A pages it)
                t = "".join(p1.screen_text())
                if t not in seen:
                    seen.append(t)
                    if len(seen) <= 3:
                        v.shot(f"r2_elm_call_{len(seen)}")
                if p1.script_idle():
                    break
                v.tap("a", 3, 40)
            continue
        v.step_dir(0, 1 if where()[2] < 10 else -1)
    need(p1.event_set("EVENT_ELM_CALLED_ABOUT_STOLEN_POKEMON"), "Elm's robbed call")
    log(f"elm call screens: {[x[-30:] for x in seen]}")
    need(any("出大事了" in t for t in seen), "the zh-TW disaster call text")
    check_johto_battles(n0, "route 29/30")
    save("s77_r2_mr_pokemon")


def seg26_rival_officer():
    """Route 30 -> Cherrygrove: 阿銀 battle -> Route 29 -> Elm's lab (officer, egg to Elm, Poke Balls) ->
    Route 29 catching tutorial."""
    load("s77_r2_mr_pokemon")
    n0 = len(STATS.get("trainer_log", []))
    go_edge("S", "CHERRYGROVE_CITY")
    sc = lambda: M(v.addr("wCherrygroveCitySceneID"))
    need(sc() == 1, f"Cherrygrove scene MEET_RIVAL ({sc()})")
    for _ in range(4):
        if sc() != 1:
            break
        safe_walk(33, 7, "cherrygrove rival", tries=4)
        scene("cherrygrove rival", until=lambda: p1.script_idle())
    need(sc() != 1, "the Cherrygrove rival battle happened")
    need(STATS.get("trainer_log", [])[n0:], "a trainer battle with the rival")
    v.shot("r2_cherrygrove_rival_after")
    check_johto_battles(n0, "cherrygrove rival")
    go_edge("E", "ROUTE_29")
    go_edge("E", "NEW_BARK_TOWN")
    enter_door(6, 3, "ELMS_LAB")
    scene("officer", until=lambda: p1.script_idle())
    need(any("阿銀" in d for d in s2.DIALOGUE), "the officer learns the name 阿銀")
    interact(5, 2, tag="elm after theft")
    scene("elm after theft", until=lambda: p1.event_set("EVENT_GAVE_MYSTERY_EGG_TO_ELM") and p1.script_idle())
    need(p1.event_set("EVENT_GAVE_MYSTERY_EGG_TO_ELM"), "the egg went to Elm")
    v.shot("r2_elm_after_theft")
    need(v.walk_to(4, 9, timeout_repath=8), f"lab exit, at {where()}")
    scene("aide balls", until=lambda: p1.script_idle())
    need(v.walk_to(4, 10, timeout_repath=8), f"lab exit, at {where()}")
    need(push_until_map("down", "NEW_BARK_TOWN", tries=4), f"out of the lab, at {where()}")
    v.tick(40)
    go_edge("W", "ROUTE_29")
    for _ in range(4):        # the catching tutorial (coord events at (53, 8|9))
        if M(v.addr("wRoute29SceneID")) != 1:      # SCENE_ROUTE29_CATCH_TUTORIAL done
            break
        safe_walk(53, 9, "route29 tutorial", tries=4)
        scene("catch tutorial", until=lambda: p1.script_idle())
    need(M(v.addr("wRoute29SceneID")) != 1, "the catching tutorial ran")
    v.shot("r2_catch_tutorial_done")
    follower_present("route 29 (after the tutorial)")
    save("s78_r2_after_theft")


def seg27_violet():
    """Route 29 -> Cherrygrove -> Route 30 (Joey) -> Route 31 (Wade) -> gate -> Violet City (Pokecenter)."""
    load("s78_r2_after_theft")
    n0 = len(STATS.get("trainer_log", []))
    go_edge("W", "CHERRYGROVE_CITY")
    go_edge("N", "ROUTE_30")
    go_edge("N", "ROUTE_31")
    follower_present("route 31")
    v.shot("r2_route31")
    take_warp(4, 6, "ROUTE_31_VIOLET_GATE", approach=((1, 0, "left"),))
    v.walk_to(1, 4, timeout_repath=8)
    need(push_until_map("left", "VIOLET_CITY", tries=4), f"into Violet City, at {where()}")
    v.tick(40)
    follower_present("violet city")
    v.shot("r2_violet")
    check_johto_battles(n0, "route 30/31")
    enter_door(31, 25, "VIOLET_POKECENTER_1F")
    s2.heal_at_center("VIOLET_POKECENTER_1F", "VIOLET_CITY")
    m2.leave_building("VIOLET_CITY", xs=(3, 4))
    save("s79_r2_violet")


def seg27_sprout_tower():
    """Sprout Tower 1F -> 2F -> 1F -> 2F -> 3F (sages, 阿銀 cameo), Sage Li -> HM05 Flash."""
    load("s79_r2_violet")
    n0 = len(STATS.get("trainer_log", []))
    enter_door(23, 5, "SPROUT_TOWER_1F")
    v.shot("r2_sprout_1f")
    take_warp(6, 4, "SPROUT_TOWER_2F")
    take_warp(17, 3, "SPROUT_TOWER_1F")
    take_warp(2, 6, "SPROUT_TOWER_2F")
    if not p1.event_set("EVENT_BEAT_SAGE_EDMOND"):
        interact(9, 14, tag="sage edmond")       # he stands next to the stairs
        mash_text(tag="sage edmond")
    take_warp(10, 14, "SPROUT_TOWER_3F")
    v.shot("r2_sprout_3f")
    safe_walk(11, 9, "sprout 3f rival")
    scene("sprout rival", until=lambda: p1.script_idle())
    safe_walk(10, 3, "sprout 3f elder")
    v.hold("up", 3); v.tick(8); v.tap("a", 4, 20)
    scene("elder li", answer=lambda t: "no" if ("名字" in t or "綽號" in t) else "yes",
          until=lambda: p1.event_set("EVENT_GOT_HM05_FLASH") and p1.script_idle())
    need(p1.event_set("EVENT_GOT_HM05_FLASH"), "Sage Li gave HM05 Flash")
    v.shot("r2_sprout_elder_li")
    check_johto_battles(n0, "sprout tower")
    take_warp(10, 14, "SPROUT_TOWER_2F")
    take_warp(2, 6, "SPROUT_TOWER_1F")
    take_warp(17, 3, "SPROUT_TOWER_2F")
    take_warp(6, 4, "SPROUT_TOWER_1F")
    v.walk_to(9, 14, timeout_repath=8)
    need(push_until_map("down", "VIOLET_CITY", tries=4), f"out of Sprout Tower, at {where()}")
    v.tick(40)
    follower_present("violet (after sprout tower)")
    save("s80_r2_sprout")


def seg28_falkner():
    """Violet Gym: Bird Keepers, Falkner (x1.5) -> Zephyr Badge + TM31; Johto card page shows it."""
    load("s80_r2_sprout")
    enter_door(31, 25, "VIOLET_POKECENTER_1F")
    s2.heal_at_center("VIOLET_POKECENTER_1F", "VIOLET_CITY")
    m2.leave_building("VIOLET_CITY", xs=(3, 4))
    n0 = len(STATS.get("trainer_log", []))
    enter_door(18, 17, "VIOLET_GYM")
    v.shot("r2_violet_gym")
    safe_walk(5, 2, "falkner")
    v.hold("up", 3); v.tick(8); v.tap("a", 4, 20)
    import io
    snap = io.BytesIO(); pb.save_state(snap)
    scene("falkner", until=lambda: p1.event_set("EVENT_BEAT_FALKNER") and p1.script_idle()
          and p1.event_set("EVENT_GOT_TM31_MUD_SLAP"))
    need(p1.event_set("EVENT_BEAT_FALKNER"), "Falkner beaten")
    need(M(A("wJohtoBadges")) & 1, "Zephyr Badge")
    check_johto_battles(n0, "violet gym")
    fl = [t for t in STATS.get("trainer_log", [])[n0:] if t[0] == 1]
    need(fl, "battled Falkner (class FALKNER)")
    log(f"falkner party: {fl[-1]}")
    v.shot("r2_falkner_badge")
    v.walk_to(4, 14, timeout_repath=8)
    need(push_until_map("down", "VIOLET_CITY", tries=4), f"out of the gym, at {where()}")
    v.tick(40)
    follower_present("violet (after falkner)")
    t = trainer_card("r2_card_zephyr", pages=3)
    need("★冠軍" in t[0], "card: champion star")
    save("s81_r2_falkner")


def seg29_kanto_return():
    """After Falkner: walk back south-east to Kanto (Route 29 -> New Bark -> Route 27 -> Tohjo Falls
    upstream -> Route 26 -> the League gate -> Route 22 -> Viridian).  Kanto must still be the Gen 1
    era (round 2 keeps the Gen 1 maps until the Johto Champion)."""
    load("s81_r2_falkner")
    n0 = len(STATS.get("trainer_log", []))
    take_warp(39, 24, "ROUTE_31_VIOLET_GATE", approach=((-1, 0, "right"),))
    v.walk_to(8, 4, timeout_repath=8)
    need(push_until_map("right", "ROUTE_31", tries=4), f"out of the Violet gate, at {where()}")
    v.tick(30)
    go_edge("S", "ROUTE_30")
    go_edge("S", "CHERRYGROVE_CITY")
    go_edge("E", "ROUTE_29")
    go_edge("E", "NEW_BARK_TOWN")
    r1.start_surf((17, 8), "right", "r2_surf_back_east")
    surf_off("E", 8, "ROUTE_27", tag="new bark to route 27")
    surf_to(18, 9, tag="route27 west pond")
    land(0, 1, "route27 west shore")
    take_warp(26, 5, "TOHJO_FALLS", approach=((0, 1, "up"),))
    safe_walk(10, 14, "tohjo west bank")
    r1.start_surf((10, 14), "left", "r2_surf_tohjo_back")
    surf_to(10, 12, tag="tohjo west pool")
    v.hold("up", 3); v.tick(8); v.tap("a", 4, 20)
    r = mash_text(tag="waterfall west")
    if r == "yesno":
        v.tap("a", 4, 30); mash_text(tag="waterfall west")
    for _ in range(120):
        v.tick(10)
        if where()[2] <= 7 and p1.script_idle():
            break
    need(where()[2] <= 7, f"climbed the west falls, at {where()}")
    surf_to(21, 5, tag="tohjo upper pool east")
    for _ in range(30):
        if v.in_battle():
            fight_battle()
        mash_text(max_frames=200, tag="east falls")
        v.hold("down", 16); v.tick(30)
        if where()[2] >= 10 and p1.script_idle():
            break
    need(where()[2] >= 10, f"down the east falls, at {where()}")
    surf_to(21, 14, tag="tohjo east pool")
    land(1, 0, "tohjo east bank")
    safe_walk(25, 14, "tohjo east exit")
    need(push_until_map("down", "ROUTE_27", tries=4), f"out of Tohjo Falls (east), at {where()}")
    v.tick(40)
    r1.start_surf((39, 6), "right", "r2_surf_route27_back")
    surf_to(45, 4, tag="route27 pond east")
    land(1, 0, "route27 east shore")
    go_edge("E", "ROUTE_26")
    safe_walk(7, 6, "route26 north")
    take_warp(7, 5, "VICTORY_ROAD_GATE", approach=((0, 1, "up"),))
    take_warp(17, 7, "ROUTE_22", approach=((0, -1, "down"),))
    v.tick(40)
    go_edge("E", "VIRIDIAN_CITY")
    era = M(v.addr("wEventFlags") + (p1.event_index("EVENT_HIDE_OAKS_ASSISTANTS") + 1) // 8)  # wKantoEra
    need(era < 3, f"Kanto still in the Gen 1 era after entering Johto (wKantoEra {era})")
    need(where()[0] == key("VIRIDIAN_CITY"), f"Viridian City, at {where()}")
    follower_present("viridian (back from johto)")
    v.shot("r2_kanto_return_viridian")
    check_johto_battles(n0, "kanto return")
    log(f"back in Kanto: Viridian, era {era} (Gen 1 maps)")


def seg28_save():
    # run_slice2_full.sh exports KTW_SAVE_FROM for round 1: round 2 saves its own checkpoint
    os.environ["KTW_SAVE_FROM"] = os.environ.get("KTW_R2_SAVE_FROM", "s81_r2_falkner")
    s2.seg2_save()


def seg28_continue():
    s2.seg2_continue()
    need(where()[0] == key("VIOLET_CITY"), f"continued in Violet City, at {where()}")
    need(M(A("wJohtoBadges")) & 1 and M(A("wKantoBadges")) == 0xff, "Zephyr + 8 Kanto badges after continue")
    need(p1.event_set("EVENT_ENTERED_JOHTO_TW") and p1.event_set("EVENT_KANTO_HALL_OF_FAME_G1"), "round-2 flags kept")
    follower_present("violet (continue)")
    v.shot("r2_continue_violet")
    t = trainer_card("r2_card_continue", pages=3)
    need("★冠軍" in t[0], "card after continue: champion star")
    log("round 2 (M3) save/continue OK")


if __name__ == "__main__":
    globals()[sys.argv[1]]()
    print("  STATS", STATS)
    for line, tag in s2.DIALOGUE.items():
        print(f"  [dialogue {tag}] {line}")
    if p1.COLOUR_FAIL:
        v.fail(f"pokemon pics drawn black and white (wrong CGB palette): {p1.COLOUR_FAIL}")
    if s2.ORPHANS:
        v.fail(f"stray tiles: {s2.ORPHANS}")
