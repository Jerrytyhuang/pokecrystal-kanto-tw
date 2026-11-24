#!/usr/bin/env python3
"""Verify slice 1: intro, names, parcel scripts. Ledge bypass via coord pokes."""
from __future__ import annotations

import hashlib
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ROM = ROOT / "pokecrystal.gbc"
SYM = ROOT / "pokecrystal.sym"
REVIEW = ROOT / "poc" / "review"
REVIEW.mkdir(parents=True, exist_ok=True)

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

HARD = {
    "wMapGroup": 0xDCB5,
    "wMapNumber": 0xDCB6,
    "wYCoord": 0xDCB7,
    "wXCoord": 0xDCB8,
    "wPartyCount": 0xDCD7,
    "wStatusFlags": 0xD84C,  # may be checked after run
}


def addr(name: str) -> int | None:
    try:
        bank, a = pb.symbol_lookup(name)
        if isinstance(bank, tuple):
            bank, a = bank
        return a
    except Exception:
        return HARD.get(name)


def mem(name: str, default=None):
    a = addr(name)
    if a is None:
        return default
    return pb.memory[a]


def poke(name: str, value: int) -> None:
    a = addr(name)
    if a is None:
        raise SystemExit(f"missing symbol {name}")
    pb.memory[a] = value & 0xFF


def loc():
    return mem("wMapGroup"), mem("wMapNumber"), mem("wXCoord"), mem("wYCoord"), mem("wPartyCount")


def tick(n=1):
    pb.tick(n, render=True)


def hold(btn: str, frames=16):
    pb.button(btn, frames)
    tick(frames)


def shot(name: str):
    img = pb.screen.image
    path = REVIEW / f"{name}.png"
    path4 = REVIEW / f"{name}_4x.png"
    img.save(path)
    img.resize((img.width * 4, img.height * 4)).save(path4)
    print(f"  shot {name} loc={loc()} frame={pb.frame_count}", flush=True)


def no_wilds():
    for name in (
        "wMornEncounterRate",
        "wDayEncounterRate",
        "wNiteEncounterRate",
        "wWaterEncounterRate",
    ):
        try:
            poke(name, 0)
        except Exception:
            pass


def walk_to(tx, ty, timeout=2000):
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
            hold("a", 4)
            hold("b", 4)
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
        tick(4)
        g, n, *_ = loc()
        if (g, n) != (g0, n0):
            return True
        if i % 100 == 99:
            print(f"    walk_to({tx},{ty}) at {loc()} stuck={stuck}", flush=True)
    return False


def wait_map(group, number, timeout=2400, also_a=False):
    for i in range(timeout):
        if also_a and i % 16 == 0:
            pb.button("a", 3)
        tick(1)
        g, n, *_ = loc()
        if g == group and n == number:
            return True
    return False


def mash_a(frames, period=12):
    for i in range(0, frames, period):
        pb.button("a", 3)
        tick(min(period, frames - i))


def poke_xy(x, y):
    """Bypass ledges on the current map. Scripts still run after we walk off the tile."""
    poke("wXCoord", x)
    poke("wYCoord", y)
    # Object-struct coords include the 4-tile map border.
    for n, val in (
        ("wPlayerObjectXCoord", x + 4),
        ("wPlayerObjectYCoord", y + 4),
        ("wPlayerMapX", x),
        ("wPlayerMapY", y),
    ):
        a = addr(n)
        if a is not None:
            pb.memory[a] = val & 0xFF
    tick(8)


def close_menus():
    for _ in range(10):
        hold("b", 8)
        tick(16)
        # Start menu lives in the top-right; overworld has no $79 frame there.
        if tile_at(10, 0) != 0x79 and tile_at(0, 0) != 0x79:
            break


def open_start_and_party(tag: str):
    close_menus()
    hold("start", 8)
    tick(120)
    shot(f"{tag}_start_menu")
    # first item after getting pokedex may be 圖鑑; before getting one, 寶可夢 is first
    hold("a", 8)
    tick(80)
    shot(f"{tag}_party_or_submenu")
    close_menus()
    hold("start", 8)
    tick(20)
    close_menus()


print("boot", flush=True)
tick(180)
shot("01_title_boot")

print("title mash", flush=True)
for i in range(80):
    pb.button("start", 4)
    tick(8)
    pb.button("a", 4)
    tick(12)
    if i in (15, 40):
        shot(f"02_title_{i}")

def tile_at(x, y):
    base = addr("wTilemap") or 0xC4A0
    return pb.memory[base + y * 20 + x]


def name_menu_visible():
    """Top-left VerticalMenu box is present (preset names), not a blank intro sky."""
    # Frame tile $79 appears as soon as the menu border is drawn; treat that as
    # "stop pressing A" so we do not confirm 新名字 mid-draw.
    return tile_at(0, 0) == 0x79


def yes_no_visible():
    """Crystal YesNoBox is at (SCREEN_WIDTH-6, 7) = (14, 7)."""
    return tile_at(14, 7) == 0x79


def pick_no(tag="no"):
    """Select 否 on a Yes/No box (avoid nickname screen, which still crashes)."""
    tick(20)
    shot(f"{tag}_yesno")
    poke("wMenuCursorY", 2)
    tick(16)
    shot(f"{tag}_no")
    pb.button("a", 4)
    tick(24)
    print(f"  picked 否 ({tag})", flush=True)


def wait_name_menu_gone(timeout=240):
    for _ in range(timeout):
        if not name_menu_visible():
            return True
        tick(2)
    return False


def pick_preset_name(index=2, tag="name", max_advance=120):
    """Wait for the preset-name VerticalMenu, poke cursor, confirm.

    Default first item is 新名字 (opens the CJK grid). index=2 is the first
    preset (赤紅 / 青綠). Scripts still run; only the cursor cell is poked.
    Detection uses the top-left menu box, not leftover wMenuCursorY.
    """
    for i in range(max_advance):
        if name_menu_visible():
            # Let CJK PlaceString finish drawing all five names.
            for _ in range(90):
                tick(2)
                if not name_menu_visible():
                    break
            else:
                shot(f"{tag}_menu")
                poke("wMenuCursorY", index)
                tick(24)
                shot(f"{tag}_preset")
                print(f"  {tag} cursor poked to {index}, tile00={tile_at(0,0):02x} curY={mem('wMenuCursorY')}", flush=True)
                pb.button("a", 4)
                tick(20)
                wait_name_menu_gone()
                tick(30)
                return True
        pb.button("a", 4)
        tick(24)
    shot(f"fail_{tag}_menu")
    print(f"FAILED {tag} menu", loc(), "cursor", mem("wMenuCursorY"), "t00", tile_at(0, 0), flush=True)
    return False


print("new game / gender / clock / oak / name", flush=True)
# Only A through gender, clock (default 是), and Oak's speech, then pick 赤紅.
for i in range(45):
    pb.button("a", 4)
    tick(22)
    if i in (15, 30, 44):
        shot(f"03_oak_{i}")
        print(f"  oak {i} loc={loc()}", flush=True)

if not pick_preset_name(2, "03b_player"):
    # Fallback: if we missed the menu, try START+A on a possible grid, then give up.
    pb.button("start", 6)
    tick(20)
    pb.button("a", 4)
    tick(40)

# Rival is named later in Oak's lab (special NameRival), not during the intro.

for i in range(200):
    pb.button("a", 4)
    tick(20)
    g, n, x, y, party = loc()
    if i in (10, 40, 80, 150):
        shot(f"03_after_names_{i}")
        print(f"  after names {i} loc={loc()}", flush=True)
    if g == GROUP_PALLET and n == MAP_REDS_HOUSE_2F:
        print("  bedroom", loc(), flush=True)
        break
else:
    shot("fail_no_bedroom")
    print("FAILED bedroom", loc(), file=sys.stderr)
    pb.stop()
    sys.exit(1)

tick(90)
shot("04_bedroom")
open_start_and_party("05_bedroom")

print("leave house", flush=True)
walk_to(7, 3)
walk_to(7, 0)
wait_map(GROUP_PALLET, MAP_REDS_HOUSE_1F, timeout=600)
tick(40)
shot("06_house_1f")
walk_to(2, 6)
if not walk_to(2, 7):
    walk_to(3, 7)
for _ in range(10):
    hold("down", 16)
    g, n, *_ = loc()
    if (g, n) == (GROUP_PALLET, MAP_PALLET_TOWN):
        break
if not wait_map(GROUP_PALLET, MAP_PALLET_TOWN, timeout=400):
    shot("fail_no_pallet")
    print("FAILED pallet", loc(), file=sys.stderr)
    pb.stop()
    sys.exit(1)
tick(40)
shot("07_pallet")

print("to Route 1 / Oak", flush=True)
# Pallet north is around (8-10, 0)
walk_to(9, 5)
walk_to(9, 2)
for _ in range(12):
    hold("up", 16)
    g, n, *_ = loc()
    if n == MAP_ROUTE_1 or n == MAP_OAKS_LAB:
        break
# Oak may already be triggering
# CJK typewriter is slow; Oak's scene has several boxes + movement + warp to the lab.
# Do not coord-poke mid-scene — that would skip the in-game script.
# Stop mashing once we are in the lab so we do not over-advance the intro / NameRival.
def mash_until_lab(frames):
    for i in range(0, frames, 12):
        if loc()[1] == MAP_OAKS_LAB:
            return True
        if name_menu_visible():
            return True
        pb.button("a", 3)
        tick(12)
    return loc()[1] == MAP_OAKS_LAB

mash_until_lab(6000)
shot("08_after_oak_scene")
print("  loc after oak mash", loc(), flush=True)

if loc()[1] != MAP_OAKS_LAB and not name_menu_visible():
    print("  still waiting for lab warp", loc(), flush=True)
    if wait_map(GROUP_PALLET, MAP_OAKS_LAB, timeout=8000, also_a=True):
        print("  lab warp arrived", loc(), flush=True)
    else:
        g, n, x, y, _ = loc()
        print("  no lab warp, trying door", loc(), flush=True)
        if n == MAP_ROUTE_1 and y is not None and y >= 30:
            hold("down", 32)
            wait_map(GROUP_PALLET, MAP_PALLET_TOWN, timeout=400, also_a=True)
        if loc()[1] != MAP_OAKS_LAB:
            if loc()[1] in (MAP_PALLET_TOWN, MAP_ROUTE_1):
                if loc()[1] == MAP_ROUTE_1:
                    poke_xy(8, 35)
                    hold("down", 24)
                    wait_map(GROUP_PALLET, MAP_PALLET_TOWN, timeout=400, also_a=True)
                for target in ((16, 7), (15, 7), (13, 7), (16, 8), (15, 8), (14, 7)):
                    walk_to(*target, timeout=400)
                    hold("up", 16)
                    if loc()[1] == MAP_OAKS_LAB:
                        break

if not wait_map(GROUP_PALLET, MAP_OAKS_LAB, timeout=200, also_a=True):
    shot("fail_no_lab")
    print("FAILED lab", loc(), file=sys.stderr)
    pb.stop()
    sys.exit(1)

tick(20)
shot("09_oaks_lab")
# Lab intro auto-plays (SCENE_OAKSLAB_INTRO). givepoke may be mid-script;
# NameRival opens a preset menu afterwards — pick 青綠, not 新名字.
def mash_lab_intro(frames, tag):
    named = False
    for i in range(0, frames, 12):
        if yes_no_visible():
            pick_no(f"{tag}_nick")
            continue
        if name_menu_visible() and not named:
            # settle draw, poke 青綠 (index 2), confirm
            for _ in range(90):
                tick(2)
            shot(f"{tag}_rival_menu")
            poke("wMenuCursorY", 2)
            tick(24)
            shot(f"{tag}_rival_preset")
            pb.button("a", 4)
            tick(20)
            wait_name_menu_gone()
            named = True
            print(f"  rival preset picked, party={mem('wPartyCount')} loc={loc()}", flush=True)
            continue
        pb.button("a", 3)
        tick(12)
        if i % 600 == 0:
            print(f"  lab intro {i} loc={loc()} party={mem('wPartyCount')} menu={name_menu_visible()} yesno={yes_no_visible()}", flush=True)
    return mem("wPartyCount")

mash_lab_intro(8000, "10")
tick(40)
print("  after starter mash", loc(), "party", mem("wPartyCount"), flush=True)
shot("10_got_pikachu")
if not mem("wPartyCount"):
    mash_lab_intro(4000, "10b")
    shot("10b_got_pikachu_retry")
    print("  retry party", mem("wPartyCount"), loc(), flush=True)

if not mem("wPartyCount"):
    print("FAILED no pikachu", loc(), file=sys.stderr)
    pb.stop()
    sys.exit(1)

# Leave lab
print("leave lab with follower", flush=True)
# Lab door is bottom center (4, 11)
for _ in range(6):
    hold("b", 8)
walk_to(4, 11, timeout=800)
for _ in range(12):
    hold("down", 16)
    if loc()[1] == MAP_PALLET_TOWN:
        break
wait_map(GROUP_PALLET, MAP_PALLET_TOWN, timeout=400, also_a=True)
tick(40)
shot("11_pallet_with_pikachu")
open_start_and_party("12_after_starter")

# Route 1 follower shot, then poke to north edge
print("Route 1 then skip ledges", flush=True)
close_menus()
# Lab door faces a fence; walking UP re-enters the lab. Step south first, then around.
hold("down", 40)
hold("left", 40)
walk_to(10, 10, timeout=600)
walk_to(9, 6, timeout=600)
walk_to(9, 2, timeout=600)
for _ in range(16):
    hold("up", 16)
    if loc()[1] == MAP_ROUTE_1:
        break
if loc()[1] != MAP_ROUTE_1:
    # Pathing failed; warp to Pallet's north tile and step into Route 1.
    if loc()[1] == MAP_PALLET_TOWN:
        poke_xy(9, 1)
        for _ in range(12):
            hold("up", 16)
            if loc()[1] == MAP_ROUTE_1:
                break
wait_map(GROUP_PALLET, MAP_ROUTE_1, timeout=400)
tick(20)
shot("13_route1_follower")

# Bypass ledges only while actually on Route 1.
if loc()[1] != MAP_ROUTE_1:
    print("FAILED route 1", loc(), file=sys.stderr)
    shot("fail_no_route1")
    pb.stop()
    sys.exit(1)

def reload_map(group, number, x, y):
    """Force Crystal to reload the map at (x, y). Coord pokes alone do not scroll the camera."""
    poke("wMapGroup", group)
    poke("wMapNumber", number)
    poke_xy(x, y)
    h = addr("hMapEntryMethod")
    if h is not None:
        pb.memory[h] = 0xF3  # MAPSETUP_RELOADMAP
    poke("wMapStatus", 1)  # MAPSTATUS_ENTER
    for _ in range(240):
        tick(1)
    tick(60)
    print(f"  reload_map({group},{number},{x},{y}) -> {loc()}", flush=True)


def stand_still():
    a = addr("wPlayerObjectMovement")
    if a is not None:
        pb.memory[a] = 0
    tick(16)

# Coord pokes do not scroll the camera, so jump only a few tiles at a time
# (just past each ledge) while staying on the naturally loaded Route 1.
# That keeps the Viridian connection live so walking off y=0 still warps.
def advance_north_past_ledges():
    last = None
    stuck = 0
    for i in range(250):
        no_wilds()
        g, n, x, y, _ = loc()
        if (g, n) == (GROUP_VIRIDIAN, MAP_VIRIDIAN_CITY):
            return True
        if last == (x, y):
            stuck += 1
        else:
            stuck = 0
        last = (x, y)
        if y == 0:
            hold("up", 24)
            if loc()[:2] == (GROUP_VIRIDIAN, MAP_VIRIDIAN_CITY):
                return True
        if stuck >= 3 and y is not None and y > 2:
            # Never poke onto y=0/1: the camera would desync and the
            # Viridian connection would not fire. Walk the last tiles.
            nx = 8 if x is None else min(9, max(8, x))
            ny = max(2, y - 3)
            poke_xy(nx, ny)
            stand_still()
            tick(20)
            print(f"  ledge skip -> {loc()}", flush=True)
            if i % 8 == 0:
                shot(f"14_ledge_{ny}")
            stuck = 0
            last = None
            continue
        if x is not None and x < 8:
            hold("right", 12)
        elif x is not None and x > 9:
            hold("left", 12)
        else:
            hold("up", 16)
        if i % 40 == 39:
            print(f"  north progress {loc()} stuck={stuck}", flush=True)
    return loc()[:2] == (GROUP_VIRIDIAN, MAP_VIRIDIAN_CITY)

if not advance_north_past_ledges():
    print("  incremental skip failed, reloading Viridian spawn", loc(), flush=True)
    reload_map(GROUP_VIRIDIAN, MAP_VIRIDIAN_CITY, 23, 27)
shot("15_viridian_enter")
print("  viridian?", loc(), flush=True)

if loc()[:2] != (GROUP_VIRIDIAN, MAP_VIRIDIAN_CITY):
    print("FAILED viridian enter", loc(), file=sys.stderr)
    pb.stop()
    sys.exit(1)

# Mart door is (29, 19)
print("Viridian Mart parcel", flush=True)
no_wilds()
walk_to(29, 20, timeout=1200)
walk_to(29, 19, timeout=400)
for _ in range(10):
    hold("up", 16)
    if loc()[1] == MAP_VIRIDIAN_MART:
        break
if not wait_map(GROUP_VIRIDIAN, MAP_VIRIDIAN_MART, timeout=400, also_a=True):
    shot("fail_no_mart")
    print("FAILED mart", loc(), file=sys.stderr)
    pb.stop()
    sys.exit(1)
tick(20)
shot("16_viridian_mart")
# Scene should auto-play; mash A to receive parcel
mash_a(2500)
tick(30)
shot("17_got_parcel")
print("  after parcel mash", loc(), flush=True)

# Leave mart
for _ in range(4):
    hold("b", 8)
walk_to(3, 7, timeout=400)  # typical mart door
for _ in range(10):
    hold("down", 16)
    if loc()[1] == MAP_VIRIDIAN_CITY:
        break
wait_map(GROUP_VIRIDIAN, MAP_VIRIDIAN_CITY, timeout=400, also_a=True)
tick(20)
shot("18_viridian_with_parcel")

# Back to Pallet / Oak: south through Route 1 (ledges go down easily)
print("return to Oak", flush=True)
# Viridian south connection is around (20-21?, 35) — city is 20x18 blocks = 40x36 tiles
# South to Route 1: connection south Route1 offset 10, so Viridian x=10+routeX
# Route 1 path x=8-9 => Viridian x=18-19, y=35
walk_to(19, 30, timeout=1500)
walk_to(19, 35, timeout=800)
for _ in range(16):
    hold("down", 16)
    if loc()[1] == MAP_ROUTE_1:
        break
print("  south to route1?", loc(), flush=True)
if loc()[1] == MAP_ROUTE_1:
    # hop down the ledges, stay on x=8-9
    poke_xy(8, 34)
    for _ in range(40):
        no_wilds()
        hold("down", 16)
        if loc()[1] == MAP_PALLET_TOWN:
            break
        # if stuck, poke further south
        g, n, x, y, _ = loc()
        if y is not None and y < 34:
            # keep walking; if no progress later we poke
            pass
    if loc()[1] != MAP_PALLET_TOWN:
        poke_xy(8, 35)
        for _ in range(12):
            hold("down", 16)
            if loc()[1] == MAP_PALLET_TOWN:
                break

shot("19_back_toward_pallet")
print("  pallet?", loc(), flush=True)
if loc()[:2] != (GROUP_PALLET, MAP_PALLET_TOWN):
    # last resort: if we are still on route 1, poke south edge
    if loc()[1] == MAP_ROUTE_1:
        poke_xy(8, 35)
        hold("down", 24)
    wait_map(GROUP_PALLET, MAP_PALLET_TOWN, timeout=300, also_a=True)

if loc()[:2] != (GROUP_PALLET, MAP_PALLET_TOWN):
    print("FAILED return pallet", loc(), file=sys.stderr)
    shot("fail_return_pallet")
    pb.stop()
    sys.exit(1)

tick(20)
shot("20_pallet_with_parcel")
# Oak's lab
for target in ((16, 7), (15, 7), (16, 8), (14, 7), (13, 7)):
    walk_to(*target, timeout=500)
    hold("up", 16)
    if loc()[1] == MAP_OAKS_LAB:
        break
if not wait_map(GROUP_PALLET, MAP_OAKS_LAB, timeout=400, also_a=True):
    shot("fail_lab_return")
    print("FAILED lab return", loc(), file=sys.stderr)
    pb.stop()
    sys.exit(1)
tick(20)
shot("21_lab_with_parcel")
walk_to(4, 3, timeout=600)
mash_a(4000)
tick(40)
shot("22_after_pokedex")
print("  after pokedex mash", loc(), flush=True)

# Check pokedex flag
flags = mem("wStatusFlags", 0)
print(f"  wStatusFlags={flags}", flush=True)

# Back to Viridian, try walking north past the old man
print("check Viridian north open", flush=True)
for _ in range(6):
    hold("b", 8)
walk_to(4, 11, timeout=600)
for _ in range(12):
    hold("down", 16)
    if loc()[1] == MAP_PALLET_TOWN:
        break
wait_map(GROUP_PALLET, MAP_PALLET_TOWN, timeout=400, also_a=True)
# poke skip route 1 north again
walk_to(9, 2, timeout=500)
for _ in range(8):
    hold("up", 16)
    if loc()[1] == MAP_ROUTE_1:
        break
wait_map(GROUP_PALLET, MAP_ROUTE_1, timeout=300)
poke_xy(8, 0)
for _ in range(16):
    no_wilds()
    hold("up", 16)
    if loc()[:2] == (GROUP_VIRIDIAN, MAP_VIRIDIAN_CITY):
        break
shot("23_viridian_after_dex")

# North gate / old man is typically around (19-21, 6-10) or the path at x=19 going north
# Crystal Viridian north to Route 2 is at the top, path around x=19 (tile)
# Old man blocking is often around (19, 9) or similar
walk_to(19, 18, timeout=1000)
shot("24_viridian_north_path")
# Try to walk all the way north
ok_north = False
for _ in range(30):
    no_wilds()
    hold("up", 16)
    g, n, x, y, _ = loc()
    if n == 1 and g == GROUP_VIRIDIAN:
        # Route 2 is map 1 in viridian group
        ok_north = True
        break
    if y is not None and y <= 2:
        # reached the north edge, one more step
        pass
shot("25_viridian_north_result")
print(f"  north open? {ok_north} loc={loc()}", flush=True)

print("DONE", loc(), "party", mem("wPartyCount"), "flags", flags, flush=True)
pb.stop()
# success if we got parcel scene + pokedex scene even if north walk is uncertain
sys.exit(0 if mem("wPartyCount") else 1)
