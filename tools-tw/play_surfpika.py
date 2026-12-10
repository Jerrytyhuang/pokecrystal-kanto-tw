#!/usr/bin/env python3
"""Surfing-Pikachu sprite check (task 13:45). Joypad input only; checkpoints from the M3 chains.
usage: play_surfpika.py SEGMENT"""
from __future__ import annotations
import sys, os
import play_round1 as r1
import play_round1_m2 as m2
import play_slice2 as s2
from play_slice2 import (v, pb, p1, save, load, need, log, STATS, interact, enter_door, push_until_map,
                         where, key, mash_text, fight_battle)
from play_round1 import take_warp, go_edge, follower_present, teach_hm, surf_to, surf_off, start_surf, party_moves, species_id
from play_round2 import party_species

M, A = s2.M, s2.A
SURF = 57


def player_state():
    return M(v.addr("wPlayerState"))


def follower_obj():
    """True if a follower Pikachu map object is visible (struct present and not masked)."""
    return r1.follower_present_quiet() if hasattr(r1, "follower_present_quiet") else None


def report(tag, want):
    st = player_state()
    f = follower_obj()
    log(f"SURFCHECK {tag}: wPlayerState={st} (want {want}) follower_visible={f} at {where()}")
    v.shot(f"sp_{tag}")
    need(st == want, f"{tag}: player state {st}, expected {want}")


def bag_hm03():
    teach_hm("衝浪", SURF, party_species().index(species_id("PIKACHU")), "surf_pika")


def seg_r1_teach():
    load("s50_pallet")
    log(f"party {party_species()} moves {[party_moves(i) for i in range(M(A('wPartyCount')))]}")
    v.tap("start", 4, 30); p1.settle(10)
    need(p1.pack_from_start(), "pack")
    p1.settle(30)
    for _ in range(4):
        v.shot("sp_pack_probe")
        log("pack rows: " + " | ".join(r.strip() for r in p1.screen_text() if r.strip()))
        v.tap("right", 4, 30); p1.settle(10)


def seg_r1_hmlist():
    load("s50_pallet")
    for _ in range(3):
        v.tap("b", 4, 20)
    v.tap("start", 4, 30); p1.settle(10)
    need(p1.pack_from_start(), "pack")
    p1.settle(30)
    for _ in range(3):
        v.tap("right", 4, 30); p1.settle(10)
    seen = []
    for _ in range(60):
        for r in p1.screen_text()[:12]:
            r = r.strip()
            if r and r not in seen:
                seen.append(r)
        v.tap("down", 3, 10); p1.settle(4)
    log("tmhm rows: " + " | ".join(seen))



def seg_r1_teach_pika():
    load("s50_pallet")
    pk = party_species().index(species_id("PIKACHU"))
    s2.FORCE_YESNO[0] = "yes"
    teach_hm("衝浪", SURF, pk, "surf_pika")
    log(f"pikachu slot {pk} moves {party_moves(pk)}")
    save("sp_r1_pika_surf")


def open_tmhm(move_zh):
    for _ in range(3):
        v.tap("b", 4, 20)
    v.tap("start", 4, 30); p1.settle(10)
    need(p1.pack_from_start(), "pack")
    p1.settle(30)
    for _ in range(6):
        ty = next((y for y, r in enumerate(p1.screen_text()[:12]) if move_zh in r), None)
        if ty is not None:
            return ty
        v.tap("right", 4, 30); p1.settle(10)
        for _ in range(80):
            ty = next((y for y, r in enumerate(p1.screen_text()[:12]) if move_zh in r), None)
            if ty is not None:
                return ty
            v.tap("down", 3, 10); p1.settle(4)
    need(False, f"{move_zh} in the TM/HM pocket")


def seg_r1_pika_compat():
    load("s50_pallet")
    ty = open_tmhm("衝浪")
    need(s2._cursor_to_row(ty), "cursor on 衝浪")
    v.tap("a", 4, 30)
    for _ in range(60):
        if v.yes_no_visible():
            break
        v.tap("a", 3, 12)
    v.shot("sp_teach_q")
    for _ in range(5):
        v.tap("a", 4, 40); p1.settle(40)
        if not v.yes_no_visible():
            break
    v.shot("sp_teach_party")
    log("party rows: " + " | ".join(r.strip() for r in p1.screen_text() if r.strip()))
    v.tap("a", 4, 40)
    for i in range(12):
        v.tick(20)
        v.shot(f"sp_teach_after_{i}")
        log(f"after {i}: " + " | ".join(r.strip() for r in p1.screen_text()[-4:] if r.strip()))
        if v.yes_no_visible():
            break
        v.tap("a", 3, 12)

def seg_r1_teach_pika2():
    load("s50_pallet")
    pk = party_species().index(species_id("PIKACHU"))
    s2.FORCE_YESNO[0] = "yes"
    teach_hm("衝浪", SURF, pk, "surf_pika")
    log(f"pikachu slot {pk} moves {party_moves(pk)}")
    save("sp_r1_pika_surf")

def surf_report(tag, want):
    st = player_state()
    v.tick(30)
    v.shot(f"sp_{tag}")
    log(f"SURFCHECK {tag}: wPlayerState={st} (want {want}) at {where()}")
    need(st == want, f"{tag}: player state {st}, expected {want}")


def seg_r1_pika_surf():
    """Round 1 (Pallet -> Route 21): A-press surf with Pikachu (slot 0 knows Surf) -> state 8."""
    load("sp_r1_pika_surf")
    log(f"party {party_species()} moves {[party_moves(i) for i in range(M(A('wPartyCount')))]}")
    start_surf((5, 13), "down", "r1_pika_surf")
    surf_report("r1_pika_surf", 8)
    surf_to(5, 17, tag="pallet water")
    surf_report("r1_pika_surf_moved", 8)
    surf_off("S", 5, "ROUTE_21", tag="pallet water")
    surf_report("r1_pika_surf_route21", 8)
    save("sp_r1_pika_route21")

def seg_r1_nonpika_surf():
    """Round 1: A-press surf when the first Surf user is not Pikachu (Pikachu has no Surf) -> state 4."""
    load("s50_pallet")
    log(f"party {party_species()} moves {[party_moves(i) for i in range(M(A('wPartyCount')))]}")
    start_surf((5, 13), "down", "r1_nonpika_surf")
    surf_report("r1_nonpika_surf", 4)
    surf_off("S", 5, "ROUTE_21", tag="pallet water")
    surf_report("r1_nonpika_surf_route21", 4)

def ingame_save(out):
    for _ in range(3):
        v.tap("start", 6, 30); p1.settle(20)
        if s2.screen_has("紀錄"):
            break
        v.tap("b", 4, 20)
    need(p1.menu_select("紀錄"), "save item")
    for _ in range(300):
        if v.yes_no_visible():
            break
        v.tick(10)
    v.tap("a", 4, 40)
    for _ in range(200):
        if v.yes_no_visible():
            v.tap("a", 4, 40)
        if s2.screen_has("紀錄了"):
            break
        v.tick(10)
    need(s2.screen_has("紀錄了"), "saved text")
    mash_text(tag="save")
    v.tick(60)
    with open(out, "wb") as f:
        pb.stop(ram_file=f)
    log(f"wrote {out}")


def seg_r1_pika_save():
    load("sp_r1_pika_route21")
    surf_report("r1_pika_before_save", 8)
    ingame_save("/workspace/ktw-sp/r1_pika_surf.sav")


def seg_r1_nonpika_save():
    load("s50_pallet")
    start_surf((5, 13), "down", "r1_nonpika_surf2")
    surf_off("S", 5, "ROUTE_21", tag="pallet water")
    surf_report("r1_nonpika_before_save", 4)
    ingame_save("/workspace/ktw-sp/r1_nonpika_surf.sav")


def continue_game():
    for i in range(200):
        pb.button("start", 4); v.tick(20)
        if s2.screen_has("繼續"):
            break
    need(s2.screen_has("繼續"), "continue option")
    v.tap("a", 4, 60)
    for i in range(300):
        v.tick(20)
        if v.loc()[0] and M(A("wPartyCount")) and not s2.screen_has("時間") and p1.script_idle():
            break
        v.tap("a", 4, 20)
    v.tick(120)


def seg_continue_check():
    """KTW_RAM = a save made while surfing; SP_WANT = expected player state."""
    continue_game()
    surf_report(os.environ.get("SP_TAG", "continue"), int(os.environ.get("SP_WANT", "8")))

def party_surf(slot, tag):
    """Stand facing water; Start -> POKeMON -> slot -> 衝浪."""
    p1.settle(20)
    v.tap("start", 4, 30); p1.settle(10)
    need(p1.menu_select("寶可夢"), "start menu: party")
    p1.settle(40)
    need(s2.menu_cursor_to(slot + 1), f"{tag}: cursor on slot {slot + 1}")
    v.tap("a", 4, 30); p1.settle(20)
    v.shot(f"sp_{tag}_submenu")
    log(f"{tag} moves: {[party_moves(i) for i in range(M(A('wPartyCount')))]} cursor {M(v.addr('wPartyMenuCursor'))}")
    log(f"{tag} submenu: " + " | ".join(r.strip() for r in p1.screen_text() if r.strip()))
    need(p1.menu_select("衝浪"), f"{tag}: 衝浪 in the submenu")
    for _ in range(20):
        mash_text(max_frames=200, tag=tag)
        if p1.script_idle():
            break
    v.tick(60)


def seg_r1_party_menu():
    """Round 1: Pikachu (slot 0) and Squirtle (slot 3) both know Surf. Party-menu Surf on
    Squirtle -> normal surf (4); on Pikachu -> surfing Pikachu (8)."""
    load("sp_r1_pika_surf")
    log(f"party {party_species()} moves {[party_moves(i) for i in range(M(A('wPartyCount')))]}")
    need(v.walk_to(5, 13, timeout_repath=8), f"to the shore {where()}")
    v.hold("down", 3); v.tick(8)
    party_surf(3, "r1_menu_squirtle")
    surf_report("r1_menu_squirtle_surf", 4)
    save("sp_r1_menu_squirtle")


def seg_r1_party_menu_pika():
    load("sp_r1_pika_surf")
    need(v.walk_to(5, 13, timeout_repath=8), f"to the shore {where()}")
    v.hold("down", 3); v.tick(8)
    party_surf(0, "r1_menu_pika")
    surf_report("r1_menu_pika_surf", 8)

from play_round2 import safe_walk, land


def seg_r2_teach_pika():
    load(os.environ.get("SP_R2_FROM", "s73_r2_route27"))
    log(f"party {party_species()} moves {[party_moves(i) for i in range(M(A('wPartyCount')))]}")
    pk = party_species().index(species_id("PIKACHU"))
    s2.FORCE_YESNO[0] = "yes"
    teach_hm("衝浪", SURF, pk, "r2_surf_pika")
    log(f"pikachu slot {pk} moves {party_moves(pk)}")
    for _ in range(12):
        v.tap("b", 4, 20); p1.settle(10)
        if p1.script_idle() and not v.yes_no_visible():
            break
    save(os.environ.get("SP_R2_OUT", "sp_r2_pika_surf"))


def seg_r2_pika_surf():
    """Round 2 Route 27: surf with Pikachu -> Tohjo Falls (warp while surfing) -> back."""
    load(os.environ.get("SP_R2_FROM", "sp_r2_pika_surf"))
    safe_walk(46, 4, "route27 east")
    r1.start_surf((46, 4), "left", "r2_pika_surf_route27")
    surf_report("r2_pika_surf_route27", 8)
    surf_to(40, 6, tag="route27 pond")
    land(-1, 0, "route27 tohjo shore")
    v.tick(30)
    surf_report("r2_pika_landed", 0)
    follower_present("route 27 landed")
    take_warp(36, 5, "TOHJO_FALLS", approach=((0, 1, "up"),))
    safe_walk(22, 14, "tohjo east bank")
    r1.start_surf((22, 14), "left", "r2_pika_surf_tohjo")
    surf_report("r2_pika_surf_tohjo", 8)
    save(os.environ.get("SP_R2_OUT", "sp_r2_pika_tohjo"))


def seg_r2_nonpika_surf():
    load(os.environ.get("SP_R2_FROM", "s73_r2_route27"))
    log(f"party {party_species()} moves {[party_moves(i) for i in range(M(A('wPartyCount')))]}")
    safe_walk(46, 4, "route27 east")
    r1.start_surf((46, 4), "left", "r2_nonpika_surf_route27")
    surf_report("r2_nonpika_surf_route27", 4)
    save(os.environ.get("SP_R2_OUT", "sp_r2_nonpika_route27"))

def seg_r2_menu_pika_surf():
    """Round 2 Route 27 -> Tohjo: party-menu Surf on Pikachu (slot 4; Lapras slot 0 also knows Surf)."""
    load(os.environ.get("SP_R2_FROM", "sp_r2_pika_surf"))
    safe_walk(46, 4, "route27 east")
    v.hold("left", 3); v.tick(8)
    party_surf(party_species().index(species_id("PIKACHU")), "r2_menu_pika")
    surf_report("r2_menu_pika_surf_route27", 8)
    surf_to(40, 6, tag="route27 pond")
    land(-1, 0, "route27 tohjo shore")
    v.tick(30)
    surf_report("r2_menu_pika_landed", 0)
    follower_present("route 27 landed")
    take_warp(36, 5, "TOHJO_FALLS", approach=((0, 1, "up"),))
    safe_walk(22, 14, "tohjo east bank")
    v.hold("left", 3); v.tick(8)
    party_surf(party_species().index(species_id("PIKACHU")), "r2_menu_pika_tohjo")
    surf_report("r2_menu_pika_surf_tohjo", 8)
    save(os.environ.get("SP_R2_OUT", "sp_r2_pika_tohjo"))


def seg_r2_menu_lapras_surf():
    """Round 2 Route 27: party-menu Surf on Lapras (slot 0) while Pikachu also knows Surf -> 4."""
    load(os.environ.get("SP_R2_FROM", "sp_r2_pika_surf"))
    safe_walk(46, 4, "route27 east")
    v.hold("left", 3); v.tick(8)
    party_surf(0, "r2_menu_lapras")
    surf_report("r2_menu_lapras_surf_route27", 4)

def seg_r2_probe_menu():
    load(os.environ.get("SP_R2_FROM", "sp_r2_pika_surf"))
    log(f"party {party_species()} moves {[party_moves(i) for i in range(M(A('wPartyCount')))]}")
    v.tap("start", 4, 30); p1.settle(10)
    need(p1.menu_select("寶可夢"), "start menu: party")
    p1.settle(40)
    for i in range(1, 7):
        s2.menu_cursor_to(i); p1.settle(10)
        v.tap("a", 4, 30); p1.settle(30)
        v.shot(f"sp_r2_submenu_{i}")
        log(f"slot {i} (wPartyMenuCursor {M(v.addr('wPartyMenuCursor'))}): " + " | ".join(r.strip() for r in p1.screen_text() if r.strip()))
        v.tap("b", 4, 30); p1.settle(30)

def seg_r2_probe_menu2():
    load(os.environ.get("SP_R2_FROM", "sp_r2_pika_surf"))
    safe_walk(46, 4, "route27 east")
    log(f"party {party_species()} moves {[party_moves(i) for i in range(M(A('wPartyCount')))]} at {where()}")
    v.tap("start", 4, 30); p1.settle(10)
    need(p1.menu_select("寶可夢"), "start menu: party")
    p1.settle(40)
    for i in (1, 5, 4):
        s2.menu_cursor_to(i); p1.settle(10)
        v.tap("a", 4, 30); p1.settle(30)
        v.shot(f"sp_r2b_submenu_{i}")
        log(f"slot {i}: wPartyMenuCursor={M(v.addr('wPartyMenuCursor'))} wCurPartyMon={M(v.addr('wCurPartyMon'))} wCurPartySpecies={M(v.addr('wCurPartySpecies'))}")
        v.tap("b", 4, 30); p1.settle(30)

def seg_r1_probe_menu():
    load("sp_r1_pika_surf")
    log(f"party {party_species()} moves {[party_moves(i) for i in range(M(A('wPartyCount')))]} at {where()}")
    v.tap("start", 4, 30); p1.settle(10)
    need(p1.menu_select("寶可夢"), "start menu: party")
    p1.settle(40)
    for i in range(1, 7):
        s2.menu_cursor_to(i); p1.settle(10)
        v.tap("a", 4, 30); p1.settle(30)
        v.shot(f"sp_r1_submenu_{i}")
        v.tap("b", 4, 30); p1.settle(30)

def seg_r1_aprobe():
    """Round 1 Pallet: A-press while facing the water (Pikachu slot 0 knows Surf)."""
    load("sp_r1_pika_surf")
    need(v.walk_to(5, 13, timeout_repath=8), f"to the shore {where()}")
    v.hold("down", 3); v.tick(20)
    v.tap("a", 4, 30); v.tick(40)
    for i in range(6):
        v.shot(f"sp_r1_a_{i}")
        log(f"a {i}: " + " | ".join(r.strip() for r in p1.screen_text()[-4:] if r.strip()) + f" state {player_state()}")
        if v.yes_no_visible():
            v.tap("a", 4, 30)
        else:
            v.tap("a", 3, 12)
        v.tick(30)
    v.tick(60)
    surf_report("r1_a_surf", 8)

def seg_r2_moves_dump():
    load(os.environ.get("SP_R2_FROM", "sp_r2_pika_surf"))
    for i in range(M(A("wPartyCount"))):
        b = A("wPartyMon1") + 0x30 * i
        print("  mon", i, "species", M(b), "item", M(b+1), "moves", [M(b+2+k) for k in range(4)], "pp", [M(b+0x17+k) for k in range(4)])

def seg_r2_swap_pika():
    """Round 2: swap Pikachu (slot 4) to the front, so the A-press finds Pikachu first."""
    load(os.environ.get("SP_R2_FROM", "sp_r2_pika_surf"))
    pk = party_species().index(species_id("PIKACHU"))
    for _ in range(6):
        mash_text(max_frames=200, tag="before swap")
        v.tap("b", 4, 20)
        if p1.script_idle():
            break
    p1.settle(30)
    m2.swap_party(0, pk, "r2 swap pika front")
    log(f"party {party_species()} moves {[party_moves(i) for i in range(M(A('wPartyCount')))]}")
    save(os.environ.get("SP_R2_OUT", "sp_r2_pika_front"))


def seg_r2_front_pika_surf():
    """Round 2 Route 27 -> Tohjo Falls: A-press surf with Pikachu in front; warp into Tohjo while
    surfing is not possible (cave), so: surf Route 27, land, enter Tohjo, surf there, save."""
    load(os.environ.get("SP_R2_FROM", "sp_r2_pika_front"))
    safe_walk(46, 4, "route27 east")
    r1.start_surf((46, 4), "left", "r2_front_pika_surf_route27")
    surf_report("r2_front_pika_surf_route27", 8)
    surf_to(40, 6, tag="route27 pond")
    surf_report("r2_front_pika_surf_route27_moved", 8)
    land(-1, 0, "route27 tohjo shore")
    v.tick(30)
    surf_report("r2_front_pika_landed", 0)
    follower_present("route 27 landed")
    take_warp(36, 5, "TOHJO_FALLS", approach=((0, 1, "up"),))
    safe_walk(22, 14, "tohjo east bank")
    r1.start_surf((22, 14), "left", "r2_front_pika_surf_tohjo")
    surf_report("r2_front_pika_surf_tohjo", 8)
    save(os.environ.get("SP_R2_OUT", "sp_r2_pika_tohjo"))

def seg_save_here():
    load(os.environ["SP_FROM"])
    surf_report(os.environ.get("SP_TAG", "before_save"), int(os.environ.get("SP_WANT", "8")))
    ingame_save(os.environ["SP_SAV_OUT"])
if __name__ == "__main__":
    globals()[sys.argv[1]]()


