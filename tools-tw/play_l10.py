#!/usr/bin/env python3
"""Pikachu learns Surf at L10 (owner 16:07). Joypad only, checkpoints from the M3 chains."""
from __future__ import annotations
import sys, os
import play_round1 as r1
import play_round1_m2 as m2
import play_slice2 as s2
from play_slice2 import (v, pb, p1, save, load, need, log, STATS, grind, mash_text, where, key)
from play_round1 import party_moves, species_id

M, A = s2.M, s2.A
SURF = 57


def snap(tag):
    n = M(A("wPartyCount"))
    out = []
    for i in range(n):
        b = A("wPartyMon1") + 0x30 * i
        out.append((M(b), M(b + 0x1f), [M(b + 2 + k) for k in range(4)]))
    log(f"PARTY {tag}: (species, level, moves) {out}")
    return out


def route1_to_viridian_center():
    from play_slice2 import where, key, need, enter_door, push_until_map, log
    if not p1.walk_off_robust("N", prefer_x=11, tries=8):
        v.fail("route 1 -> viridian")
    need(v.loc()[0:2] == key("VIRIDIAN_CITY"), f"viridian, got {v.loc()}")
    enter_door(23, 25, "VIRIDIAN_POKECENTER_1F")
    s2.heal_at_center("VIRIDIAN_POKECENTER_1F", "VIRIDIAN_CITY")
    if not p1.walk_off_robust("S", prefer_x=20, tries=10):
        v.fail("viridian -> route 1")
    need(v.loc()[0:2] == key("ROUTE_1"), f"route 1, got {v.loc()}")


def seg_grind_l10():
    load(os.environ.get("L10_FROM", "s5_route1_south"))
    snap("start")
    grind(10, [(6, 28), (7, 28), (6, 29), (7, 29)], route1_to_viridian_center)
    for _ in range(10):
        mash_text(max_frames=200, tag="after grind")
        if p1.script_idle():
            break
    out = snap("after grind")
    v.shot("l10_after_grind")
    save(os.environ.get("L10_OUT", "l10_pikachu"))


def seg_l10_to_viridian():
    load(os.environ.get("L10_FROM", "l10_pikachu"))
    snap("start")
    if not p1.walk_off_robust("N", prefer_x=11, tries=8):
        v.fail("route 1 -> viridian")
    need(where()[0] == key("VIRIDIAN_CITY"), f"viridian, got {where()}")
    snap("viridian")
    save("s6_viridian")




def seg_l10_surf():
    """At Pallet (after Sabrina), the starter Pikachu that learned Surf at L10 is slot 0:
    A-press on the Pallet water -> PLAYER_SURF_PIKA (8) and the surfboard sprite."""
    import play_surfpika as sp
    load(os.environ.get("L10_FROM", "s50_pallet"))
    snap("pallet")
    pk = sp.party_species().index(species_id("PIKACHU"))
    need(SURF in party_moves(pk), f"Pikachu knows Surf: {party_moves(pk)}")
    sp.start_surf((5, 13), "down", "l10_pika_surf")
    sp.surf_report("l10_pika_surf", 8)
    sp.surf_to(5, 17, tag="pallet water")
    sp.surf_report("l10_pika_surf_moved", 8)
    sp.surf_off("S", 5, "ROUTE_21", tag="pallet water")
    sp.surf_report("l10_pika_surf_route21", 8)
    save(os.environ.get("L10_OUT", "l10_pika_route21"))

if __name__ == "__main__":
    globals()[sys.argv[1]]()
