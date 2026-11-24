#!/usr/bin/env python3
"""Headless verification: title -> Pallet -> Pikachu -> Route 1 -> parcel -> Oak."""
from __future__ import annotations

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ROM = ROOT / "pokecrystal.gbc"
SYM = ROOT / "pokecrystal.sym"
OUT = ROOT / "poc"
OUT.mkdir(exist_ok=True)

GROUP_PALLET = 13
GROUP_VIRIDIAN = 23
MAP_ROUTE_1 = 1
MAP_PALLET_TOWN = 2
MAP_REDS_HOUSE_1F = 3
MAP_REDS_HOUSE_2F = 4
MAP_OAKS_LAB = 6
MAP_VIRIDIAN_CITY = 3
MAP_VIRIDIAN_MART = 8

from pyboy import PyBoy

pb = PyBoy(str(ROM), window="null", symbols=str(SYM) if SYM.exists() else None)
pb.set_emulation_speed(0)

shots = []


def shot(name: str) -> Path:
    path = OUT / f"milestone1_{name}.png"
    img = pb.screen.image
    img.save(path)
    img4 = img.resize((img.width * 4, img.height * 4))
    path4 = OUT / f"milestone1_{name}_4x.png"
    img4.save(path4)
    shots.append(path)
    print(f"  saved {path.name} frame={pb.frame_count}", flush=True)
    return path


def mem(name: str, default=None):
    try:
        bank, addr = pb.symbol_lookup(name)
        # symbol_lookup may return (bank, addr) or just addr
        if isinstance(bank, tuple):
            bank, addr = bank
        return pb.memory[addr]
    except Exception:
        # fallback hardcoded
        hard = {
            "wMapGroup": 0xDCB5,
            "wMapNumber": 0xDCB6,
            "wYCoord": 0xDCB7,
            "wXCoord": 0xDCB8,
            "wPartyCount": 0xDCD7,
            "wMenuCursorY": 0xCFA9,
        }
        if name in hard:
            return pb.memory[hard[name]]
        return default


def loc():
    return mem("wMapGroup"), mem("wMapNumber"), mem("wXCoord"), mem("wYCoord"), mem("wPartyCount")


def tick(n=1, render=True):
    pb.tick(n, render=render)


def press(btn: str, hold=4, idle=8):
    pb.button(btn, hold)
    tick(hold + idle)


def mash_a(frames: int, period=12):
    for i in range(0, frames, period):
        pb.button("a", 3)
        tick(min(period, frames - i))


def wait_map(group, number, timeout=3600, also_a=False, also_start=False):
    for i in range(timeout):
        if also_a and i % 20 == 0:
            pb.button("a", 2)
        if also_start and i % 40 == 0:
            pb.button("start", 2)
        tick(1)
        g, n, *_ = loc()
        if g == group and n == number:
            return True
    return False


def hold(btn: str, frames=16):
    """Hold a button for a full walking tile (GSC step is 16 frames)."""
    pb.button(btn, frames)
    tick(frames)


def no_wilds():
    for name in ("wMornEncounterRate", "wDayEncounterRate", "wNiteEncounterRate", "wWaterEncounterRate"):
        try:
            _bank, addr = pb.symbol_lookup(name)
            if isinstance(_bank, tuple):
                _bank, addr = _bank
            pb.memory[addr] = 0
        except Exception:
            pass


def walk_to(tx, ty, timeout=2400):
    """Walk on the current map toward tile (tx, ty)."""
    stuck = 0
    last = None
    for i in range(timeout):
        no_wilds()
        g0, n0, x, y, _ = loc()
        if x == tx and y == ty:
            return True
        if x is None:
            tick(8)
            continue
        if last == (x, y, g0, n0):
            stuck += 1
        else:
            stuck = 0
        last = (x, y, g0, n0)
        if stuck and stuck % 3 == 0:
            # text box or NPC in the way
            hold("a", 4)
            hold("b", 4)
            # sidestep, then retry
            if i % 2:
                hold("left" if x >= tx else "right", 16)
            else:
                hold("up" if y >= ty else "down", 16)
        if x < tx:
            hold("right", 16)
        elif x > tx:
            hold("left", 16)
        elif y < ty:
            hold("down", 16)
        elif y > ty:
            hold("up", 16)
        else:
            tick(8)
        # settle mid-step
        tick(4)
        g, n, *_ = loc()
        if (g, n) != (g0, n0):
            return True  # warped
        if i % 80 == 79:
            print(f"    walk_to({tx},{ty}) at {loc()} stuck={stuck}", flush=True)
    return False


print("boot...", flush=True)
tick(180)
shot("boot")

# Skip intro / title: mash Start+A
print("intro/title mash...", flush=True)
for i in range(90):  # ~90*20 frames + a = plenty
    pb.button("start", 4)
    tick(8)
    pb.button("a", 4)
    tick(12)
    if i in (10, 30, 50, 70):
        shot(f"intro_{i}")
        print("  loc", loc(), flush=True)

shot("after_intro_mash")
print("after mash loc", loc(), "title?", flush=True)

# If still not in a map (group 0), keep going through menus
# New Game is usually the second item if no save (first is NEW GAME)
# On a fresh ROM: CONTINUE may be hidden, so NEW GAME is first.
print("new game / gender / clock / oak / name...", flush=True)
# lots of A to confirm everything with defaults
for i in range(400):
    pb.button("a", 4)
    tick(20)
    g, n, x, y, party = loc()
    if i in (20, 60, 120, 200, 300):
        shot(f"setup_{i}")
        print(f"  setup {i} loc={loc()}", flush=True)
    if g == GROUP_PALLET and n == MAP_REDS_HOUSE_2F:
        print("  arrived in Red's bedroom", loc(), flush=True)
        break
else:
    shot("stuck_before_bedroom")
    print("FAILED to reach bedroom", loc(), file=sys.stderr)
    pb.stop()
    sys.exit(1)

tick(120)
shot("bedroom")

# Walk to stairs (7, 0)
print("leave bedroom...", flush=True)
walk_to(7, 3)
walk_to(7, 0)
wait_map(GROUP_PALLET, MAP_REDS_HOUSE_1F, timeout=600, also_a=False)
tick(60)
shot("house_1f")

# Door is at (2,7) / (3,7). (3,6) can be blocked by a hidden follower slot.
print("leave house...", flush=True)
print("  1f start", loc(), flush=True)
walk_to(2, 6)
print("  at (2,6)?", loc(), flush=True)
if not walk_to(2, 7):
    walk_to(3, 7)
# Step into the warp if we are standing on/above it
for _ in range(8):
    g, n, *_ = loc()
    if g == GROUP_PALLET and n == MAP_PALLET_TOWN:
        break
    hold("down", 16)
    tick(8)
if not wait_map(GROUP_PALLET, MAP_PALLET_TOWN, timeout=200):
    shot("stuck_leaving_house")
    print("FAILED leaving house", loc(), flush=True)
    pb.stop()
    raise SystemExit(1)
tick(60)
shot("pallet")
print("  pallet", loc(), flush=True)

# Walk north out of Pallet onto Route 1 grass, where Oak stops you.
print("walk north for Oak...", flush=True)
print("  pallet start", loc(), flush=True)
# house exit lands at (5,6); avoid walking back into the house at (5,5)
walk_to(9, 5)
print("  mid pallet", loc(), flush=True)
walk_to(9, 2)
print("  near grass", loc(), flush=True)
# Enter Route 1 (or the lab if the scene already warped us)
for _ in range(12):
    g, n, *_ = loc()
    if n == MAP_OAKS_LAB or (g == GROUP_PALLET and n == MAP_ROUTE_1):
        break
    hold("up", 16)
    tick(8)
print("  after north", loc(), flush=True)
shot("route1_entry")
# Oak cutscene + warp to lab: mash A
print("oak cutscene...", flush=True)
for i in range(200):
    pb.button("a", 4)
    tick(20)
    g, n, *_ = loc()
    if i in (20, 60, 120):
        shot(f"oak_scene_{i}")
        print("  oak", loc(), flush=True)
    if g == GROUP_PALLET and n == MAP_OAKS_LAB:
        print("  entered lab", loc(), flush=True)
        break
else:
    shot("stuck_pallet_oak")
    print("FAILED oak scene", loc(), file=sys.stderr)
    pb.stop()
    sys.exit(1)

tick(60)
shot("lab_arrive")

# Lab intro: give Pikachu, name rival, texts
print("lab intro / get Pikachu...", flush=True)
for i in range(500):
    pb.button("a", 4)
    tick(20)
    party = mem("wPartyCount")
    if i in (20, 80, 160, 240, 320):
        shot(f"lab_{i}")
        print("  lab", loc(), "party", party, flush=True)
    if party and party >= 1 and i > 80:
        # wait a bit more for naming/text to finish, then try to be able to move
        pass
    # consider done when party>=1 and we've mashed plenty after that
    if party and party >= 1 and i > 200:
        shot("got_pikachu")
        print("  got pikachu", loc(), "party", party, flush=True)
        break
else:
    shot("stuck_lab")
    print("FAILED lab intro", loc(), "party", mem("wPartyCount"), file=sys.stderr)
    pb.stop()
    sys.exit(1)

# Extra A to close leftover text
mash_a(240)
tick(60)
shot("lab_after_starter")

# Leave lab: door at (4,11)/(5,11)
print("leave lab with follower...", flush=True)
# player was walked up two steps from (4,11) so around (4,9)
walk_to(4, 11)
wait_map(GROUP_PALLET, MAP_PALLET_TOWN, timeout=800)
tick(90)
shot("pallet_follower")

# Route 1 is north of Pallet
print("Route 1...", flush=True)
walk_to(9, 2)
for _ in range(12):
    g, n, *_ = loc()
    if g == GROUP_PALLET and n == MAP_ROUTE_1:
        break
    hold("up", 16)
    tick(8)
if not wait_map(GROUP_PALLET, MAP_ROUTE_1, timeout=200):
    hold("up", 20)
    tick(40)
    wait_map(GROUP_PALLET, MAP_ROUTE_1, timeout=400)
tick(60)
shot("route1")

# Walk north through Route 1 (18 blocks tall = 36 tiles). South connection at bottom.
# Path is around x=8-11. Walk to y=0 (north).
print("walk Route 1 to Viridian...", flush=True)
# Crystal Route 1 is not a straight line (ledges / a sign). Waypoints stay on the path
# and sidestep around the Cooltrainer at (9, 25).
for i, (wx, wy) in enumerate(((9, 29), (6, 28), (1, 24), (1, 14), (1, 6), (9, 0))):
    print(f"  waypoint {i} {wx},{wy} from", loc(), flush=True)
    no_wilds()
    if not walk_to(wx, wy, timeout=1200):
        print("  waypoint failed", loc(), flush=True)
        shot(f"r1_wp{i}")
    else:
        print("  reached", loc(), flush=True)
        if i in (1, 3):
            shot(f"r1_wp{i}")
# Step north into Viridian
for _ in range(10):
    no_wilds()
    g, n, *_ = loc()
    if g == GROUP_VIRIDIAN:
        break
    hold("up", 16)
    tick(8)
ok = mem("wMapGroup") == GROUP_VIRIDIAN
if not ok:
    shot("stuck_route1")
    print("FAILED route 1", loc(), flush=True)
    pb.stop()
    raise SystemExit(1)
tick(60)
shot("viridian")
print("viridian", loc(), flush=True)

# Mart is at (29, 19)
print("to mart...", flush=True)
# walk with battle mash just in case
def walk_city(tx, ty, timeout=4000):
    for i in range(timeout):
        no_wilds()
        g, n, x, y, _ = loc()
        if (x, y) == (tx, ty):
            return True
        if g != GROUP_VIRIDIAN:
            pb.button("a", 3)
            tick(16)
            continue
        if n != MAP_VIRIDIAN_CITY:
            return True
        if i % 40 == 0:
            pb.button("a", 2)
            tick(4)
        if x < tx:
            hold("right", 16)
        elif x > tx:
            hold("left", 16)
        elif y < ty:
            hold("down", 16)
        elif y > ty:
            hold("up", 16)
        tick(16)
    return False

# From south entrance. Route 1 arrives at south of Viridian, around x=28-29? 
# connection offset 10, route width 10, viridian width 20.
# Pallet/Route1 path x=8-11 aligns with Viridian x=8-11+10=18-21? 
# Route 1 width 10, offset -10 for north connection of route to viridian:
# Viridian connection south, Route1, 10 — so Route1 is shifted 10 blocks (20 tiles) right?
# Viridian is 20 blocks wide, Route1 10. offset 10 means Route1[0] aligns with Viridian[10].
# Path on route x=8-11 tiles = block 4-5, aligns to viridian block 14-15, tiles 28-31.
# Arrive around (28-30, 35) bottom. Mart at (29, 19).

walk_city(29, 19)
hold("up", 16)
tick(30)
if not wait_map(GROUP_VIRIDIAN, MAP_VIRIDIAN_MART, timeout=400):
    # try adjacent doors
    for dx in (0, -1, 1, -2, 2):
        g, n, x, y, _ = loc()
        if n == MAP_VIRIDIAN_MART:
            break
        walk_city(29 + dx, 19)
        hold("up", 20)
        tick(40)
        if wait_map(GROUP_VIRIDIAN, MAP_VIRIDIAN_MART, timeout=200):
            break

tick(60)
shot("mart_enter")
print("mart?", loc(), flush=True)

# Parcel auto-script: mash A
print("get parcel...", flush=True)
for i in range(200):
    pb.button("a", 4)
    tick(20)
    if i in (20, 60, 120):
        shot(f"mart_{i}")
        print("  mart", loc(), flush=True)
    # leave after some mash if still in mart near the end
# try to exit
mash_a(80)
walk_to(2, 7)
wait_map(GROUP_VIRIDIAN, MAP_VIRIDIAN_CITY, timeout=800)
tick(40)
shot("viridian_with_parcel")

# Back to Pallet: south from Viridian to Route 1 to Pallet
print("return to Pallet / Oak...", flush=True)
# South path around x=28-30, y=35
walk_city(29, 35)
hold("down", 30)
tick(40)
# now maybe route 1 - walk south with wild mash
for i in range(6000):
    g, n, x, y, _ = loc()
    if g == GROUP_PALLET and n == MAP_PALLET_TOWN:
        break
    if g == GROUP_PALLET and n == MAP_ROUTE_1:
        if y is not None and y < 35:
            hold("down", 16)
            tick(16)
        if i % 30 == 0:
            pb.button("a", 3)
            tick(6)
            pb.button("b", 3)
            tick(6)
        continue
    if g == GROUP_VIRIDIAN:
        hold("down", 16)
        tick(16)
        continue
    # battle/text
    pb.button("a", 3)
    tick(10)
    pb.button("b", 3)
    tick(8)
    if i % 400 == 0:
        print("  return walk", loc(), flush=True)
else:
    shot("stuck_return")
    print("FAILED return walk", loc(), file=sys.stderr)
    pb.stop()
    sys.exit(1)

tick(40)
shot("pallet_return")
print("back in pallet", loc(), flush=True)

# Lab is at (12, 11)
walk_to(12, 11)
hold("up", 16)
wait_map(GROUP_PALLET, MAP_OAKS_LAB, timeout=600)
tick(40)
shot("lab_return")

# Deliver parcel / get dex
print("deliver parcel...", flush=True)
# walk up to oak at (4,2)
walk_to(4, 3)
pb.button("a", 8)
tick(20)
for i in range(300):
    pb.button("a", 4)
    tick(20)
    if i in (30, 90, 180):
        shot(f"deliver_{i}")
        print("  deliver", loc(), flush=True)
shot("after_oak_parcel")
print("DONE loc", loc(), "party", mem("wPartyCount"), flush=True)

pb.stop()
print("shots:", ", ".join(p.name for p in shots))
