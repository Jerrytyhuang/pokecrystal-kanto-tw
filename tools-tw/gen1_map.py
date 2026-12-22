#!/usr/bin/env python3
"""Convert Gen 1 (pret/pokeyellow) maps to Crystal block data + event skeletons.

  python3 tools-tw/gen1_map.py          # all maps in MAPS

Writes maps/gen1/<Label>.blk (block ids, with per-map collision clones),
re-runs the tileset import with the clones, and writes a reference skeleton
tools-tw/gen1_skeletons/<Label>.txt (events + the English source text) that
the hand-written maps/gen1/<Label>.asm (TW Chinese) is based on.
"""
import re, sys
from collections import defaultdict
from pathlib import Path
sys.path.insert(0, str(Path(__file__).parent))
import gen1_tileset as T

ROOT = Path(__file__).resolve().parents[1]
Y = Path("/workspace/pokeyellow-zh")

# gen1 name: (crystal label, tileset, kind)
MAPS = {
    "ViridianCity": ("ViridianCityGen1", "overworld", "outdoor"),
    "Route1": ("Route1Gen1", "overworld", "outdoor"),
    "Route2": ("Route2Gen1", "overworld", "outdoor"),
    "PewterCity": ("PewterCityGen1", "overworld", "outdoor"),
    "ViridianForest": ("ViridianForest", "forest", "edges"),
    "ViridianForestSouthGate": ("ViridianForestSouthGate", "gate", "edges"),
    "ViridianForestNorthGate": ("ViridianForestNorthGate", "gate", "edges"),
    "PewterGym": ("PewterGymGen1", "gym", "edges"),
    "Museum1F": ("PewterMuseum1F", "gate", "edges"),
    "Museum2F": ("PewterMuseum2F", "gate", "edges"),
    "MtMoon1F": ("MountMoonEra1", "cavern", "edges"),
    "MtMoonB1F": ("MountMoonB1FGen1", "cavern", "edges"),
    "MtMoonB2F": ("MountMoonB2FGen1", "cavern", "edges"),
    "CeruleanCity": ("CeruleanCityGen1", "overworld", "outdoor"),
    "Route24": ("Route24Gen1", "overworld", "outdoor"),
    "Route25": ("Route25Gen1", "overworld", "outdoor"),
    "CeruleanGym": ("CeruleanGymGen1", "gym", "edges"),
    "CeruleanTrashedHouse": ("CeruleanTrashedHouseGen1", "house", "edges"),
    # segment 2: Vermilion
    "Route5": ("Route5Gen1", "overworld", "outdoor"),
    "Route6": ("Route6Gen1", "overworld", "outdoor"),
    "VermilionCity": ("VermilionCityGen1", "overworld", "outdoor"),
    "VermilionGym": ("VermilionGymGen1", "gym", "edges"),
    "VermilionDock": ("VermilionDockGen1", "ship_port", "edges"),
    "SSAnne1F": ("SSAnne1FGen1", "ship", "edges"),
    "SSAnne2F": ("SSAnne2FGen1", "ship", "edges"),
    "SSAnne3F": ("SSAnne3FGen1", "ship", "edges"),
    "SSAnneB1F": ("SSAnneB1FGen1", "ship", "edges"),
    "SSAnneBow": ("SSAnneBowGen1", "ship", "edges"),
    "SSAnneKitchen": ("SSAnneKitchenGen1", "ship", "edges"),
    "SSAnneCaptainsRoom": ("SSAnneCaptainsRoomGen1", "ship", "edges"),
    "SSAnne1FRooms": ("SSAnne1FRoomsGen1", "ship", "edges"),
    "SSAnne2FRooms": ("SSAnne2FRoomsGen1", "ship", "edges"),
    "SSAnneB1FRooms": ("SSAnneB1FRoomsGen1", "ship", "edges"),
    "PokemonFanClub": ("VermilionFanClubGen1", "interior", "edges"),
    # segment 3: Routes 9/10, Rock Tunnel, Lavender
    "Route9": ("Route9Gen1", "overworld", "outdoor"),
    "Route10": ("Route10Gen1", "overworld", "outdoor"),
    "RockTunnel1F": ("RockTunnel1FGen1", "cavern", "edges"),
    "RockTunnelB1F": ("RockTunnelB1FGen1", "cavern", "edges"),
    "LavenderTown": ("LavenderTownGen1", "overworld", "outdoor"),
    # segment 4: Routes 7/8, Celadon, Rocket Hideout, Erika
    "Route7": ("Route7Gen1", "overworld", "outdoor"),
    "Route8": ("Route8Gen1", "overworld", "outdoor"),
    "UndergroundPathRoute7": ("UndergroundPathRoute7Gen1", "gate", "edges"),
    "UndergroundPathRoute8": ("UndergroundPathRoute8Gen1", "gate", "edges"),
    "UndergroundPathWestEast": ("UndergroundPathWestEastGen1", "underground", "edges"),
    "CeladonCity": ("CeladonCityGen1", "overworld", "outdoor"),
    "CeladonGym": ("CeladonGymGen1", "gym", "edges"),
    "GameCorner": ("GameCornerGen1", "lobby", "edges"),
    "RocketHideoutB1F": ("RocketHideoutB1FGen1", "facility", "edges"),
    "RocketHideoutB2F": ("RocketHideoutB2FGen1", "facility", "edges"),
    "RocketHideoutB3F": ("RocketHideoutB3FGen1", "facility", "edges"),
    "RocketHideoutB4F": ("RocketHideoutB4FGen1", "facility", "edges"),
    "RocketHideoutElevator": ("RocketHideoutElevatorGen1", "lobby", "edges"),
    # segment 5: Pokemon Tower
    "PokemonTower1F": ("PokemonTower1FGen1", "cemetery", "edges"),
    "PokemonTower2F": ("PokemonTower2FGen1", "cemetery", "edges"),
    "PokemonTower3F": ("PokemonTower3FGen1", "cemetery", "edges"),
    "PokemonTower4F": ("PokemonTower4FGen1", "cemetery", "edges"),
    "PokemonTower5F": ("PokemonTower5FGen1", "cemetery", "edges"),
    "PokemonTower6F": ("PokemonTower6FGen1", "cemetery", "edges"),
    "PokemonTower7F": ("PokemonTower7FGen1", "cemetery", "edges"),
    # segment 5: Routes 11-15, Fuchsia, Safari Zone
    "Route11": ("Route11Gen1", "overworld", "outdoor"),
    "Route11Gate1F": ("Route11Gate1FGen1", "gate", "edges"),
    "Route11Gate2F": ("Route11Gate2FGen1", "gate", "edges"),
    "Route12": ("Route12Gen1", "overworld", "outdoor"),
    "Route12Gate1F": ("Route12Gate1FGen1", "gate", "edges"),
    "Route12Gate2F": ("Route12Gate2FGen1", "gate", "edges"),
    "Route13": ("Route13Gen1", "overworld", "outdoor"),
    "Route14": ("Route14Gen1", "overworld", "outdoor"),
    "Route15": ("Route15Gen1", "overworld", "outdoor"),
    "Route15Gate1F": ("Route15Gate1FGen1", "gate", "edges"),
    "Route15Gate2F": ("Route15Gate2FGen1", "gate", "edges"),
    "FuchsiaCity": ("FuchsiaCityGen1", "overworld", "outdoor"),
    "FuchsiaGym": ("FuchsiaGymGen1", "gym", "edges"),
    "SafariZoneGate": ("SafariZoneGateGen1", "gate", "edges"),
    "SafariZoneCenter": ("SafariZoneCenterGen1", "forest", "edges"),
    "SafariZoneEast": ("SafariZoneEastGen1", "forest", "edges"),
    "SafariZoneNorth": ("SafariZoneNorthGen1", "forest", "edges"),
    "SafariZoneWest": ("SafariZoneWestGen1", "forest", "edges"),
    "SafariZoneCenterRestHouse": ("SafariZoneCenterRestHouseGen1", "gate", "edges"),
    "SafariZoneEastRestHouse": ("SafariZoneEastRestHouseGen1", "gate", "edges"),
    "SafariZoneNorthRestHouse": ("SafariZoneNorthRestHouseGen1", "gate", "edges"),
    "SafariZoneWestRestHouse": ("SafariZoneWestRestHouseGen1", "gate", "edges"),
    "SaffronCity": ("SaffronCityGen1", "overworld", "outdoor"),
    "SaffronGym": ("SaffronGymGen1", "facility", "edges"),
    "SilphCo1F": ("SilphCo1FGen1", "facility", "edges"),
    "SilphCo2F": ("SilphCo2FGen1", "facility", "edges"),
    "SilphCo3F": ("SilphCo3FGen1", "facility", "edges"),
    "SilphCo4F": ("SilphCo4FGen1", "facility", "edges"),
    "SilphCo5F": ("SilphCo5FGen1", "facility", "edges"),
    "SilphCo6F": ("SilphCo6FGen1", "facility", "edges"),
    "SilphCo7F": ("SilphCo7FGen1", "facility", "edges"),
    "SilphCo8F": ("SilphCo8FGen1", "facility", "edges"),
    "SilphCo9F": ("SilphCo9FGen1", "facility", "edges"),
    "SilphCo10F": ("SilphCo10FGen1", "facility", "edges"),
    "SilphCo11F": ("SilphCo11FGen1", "interior", "edges"),
    "SilphCoElevator": ("SilphCoElevatorGen1", "lobby", "edges"),
    "Route21": ("Route21Gen1", "overworld", "outdoor"),
    "CinnabarIsland": ("CinnabarIslandGen1", "overworld", "outdoor"),
    "PokemonMansion1F": ("PokemonMansion1FGen1", "facility", "edges"),
    "PokemonMansion2F": ("PokemonMansion2FGen1", "facility", "edges"),
    "PokemonMansion3F": ("PokemonMansion3FGen1", "facility", "edges"),
    "PokemonMansionB1F": ("PokemonMansionB1FGen1", "facility", "edges"),
    "CinnabarGym": ("CinnabarGymGen1", "facility", "edges"),
    "CinnabarLab": ("CinnabarLabGen1", "lab", "edges"),
    "CinnabarLabFossilRoom": ("CinnabarLabFossilRoomGen1", "lab", "edges"),
    "Route19": ("Route19Gen1", "overworld", "outdoor"),
    "Route20": ("Route20Gen1", "overworld", "outdoor"),
    "SeafoamIslands1F": ("SeafoamIslands1FGen1", "cavern", "edges"),
    "SeafoamIslandsB1F": ("SeafoamIslandsB1FGen1", "cavern", "edges"),
    "SeafoamIslandsB2F": ("SeafoamIslandsB2FGen1", "cavern", "edges"),
    "SeafoamIslandsB3F": ("SeafoamIslandsB3FGen1", "cavern", "edges"),
    "SeafoamIslandsB4F": ("SeafoamIslandsB4FGen1", "cavern", "edges"),
    "Route16": ("Route16Gen1", "overworld", "outdoor"),
    "Route17": ("Route17Gen1", "overworld", "outdoor"),
    "Route18": ("Route18Gen1", "overworld", "outdoor"),
    "Route16Gate1F": ("Route16Gate1FGen1", "gate", "edges"),
    "Route16Gate2F": ("Route16Gate2FGen1", "gate", "edges"),
    "Route18Gate1F": ("Route18Gate1FGen1", "gate", "edges"),
    "Route18Gate2F": ("Route18Gate2FGen1", "gate", "edges"),
    "FightingDojo": ("FightingDojoGen1", "gym", "edges"),
    "Route16FlyHouse": ("Route16FlyHouseGen1", "house", "edges"),
    # milestone 2: Viridian Gym -> Indigo Plateau -> Hall of Fame
    "ViridianGym": ("ViridianGymGen1", "gym", "edges"),
    "Route22Gate": ("Route22GateGen1", "gate", "edges"),
    "Route23": ("Route23Gen1", "plateau", "outdoor"),
    "VictoryRoad1F": ("VictoryRoad1FGen1", "cavern", "edges"),
    "VictoryRoad2F": ("VictoryRoad2FGen1", "cavern", "edges"),
    "VictoryRoad3F": ("VictoryRoad3FGen1", "cavern", "edges"),
    "IndigoPlateau": ("IndigoPlateauGen1", "plateau", "outdoor"),
    "LoreleisRoom": ("LoreleisRoomGen1", "gym", "edges"),
    "BrunosRoom": ("BrunosRoomGen1", "gym", "edges"),
    "AgathasRoom": ("AgathasRoomGen1", "cemetery", "edges"),
    "LancesRoom": ("LancesRoomGen1", "gym", "edges"),
    "ChampionsRoom": ("ChampionsRoomGen1", "gym", "edges"),
    "HallOfFame": ("HallOfFameGen1", "gym", "edges"),
}
STAIRS = {"gate": {0x1a, 0x1c}}


def gen1_dims():
    dims = {}
    for line in (Y / "constants/map_constants.asm").read_text().splitlines():
        m = re.match(r"\s*map_const (\w+),\s*(\d+),\s*(\d+)", line)
        if m:
            dims[m.group(1)] = (int(m.group(2)), int(m.group(3)))
    return dims


def const_of(name):
    return re.sub(r"(?<=[a-z0-9])(?=[A-Z])|(?<=[A-Z])(?=[A-Z][a-z])", "_", name).upper().replace("ROUTE", "ROUTE_").replace("ROUTE__", "ROUTE_").replace("MUSEUM1_F", "MUSEUM_1F").replace("MUSEUM2_F", "MUSEUM_2F").replace("MT_MOON1_F", "MT_MOON_1F").replace("MT_MOON_B1_F", "MT_MOON_B1F").replace("MT_MOON_B2_F", "MT_MOON_B2F")


def parse_objects(name):
    src = (Y / "data/maps/objects" / f"{name}.asm").read_text()
    warps = [tuple(x.strip() for x in m.group(1).split(",")) for m in re.finditer(r"warp_event\s+(.*)", src)]
    bgs = [tuple(x.strip() for x in m.group(1).split(",")) for m in re.finditer(r"bg_event\s+(.*)", src)]
    objs = [tuple(x.strip() for x in m.group(1).split(",")) for m in re.finditer(r"object_event\s+(.*)", src)]
    return warps, bgs, objs


def english_texts(name):
    txt = Y / "text" / f"{name}.asm"
    return txt.read_text() if txt.exists() else ""


def fix_changeblocks(label, ts, w, need, clones, clone_idx):
    """A script changeblock onto a block that holds warp carpets (Pokemon Mansion 1F's
    switch gate over the east exit) must keep the carpets: use a clone of the new block.
    The line keeps its base block in a '; base $NN' comment so reruns are stable."""
    import re as _re
    src = ROOT / "maps/gen1/src" / f"{label}.src"
    if not src.exists():
        return
    text = src.read_text()
    def sub(m):
        x, y = int(m[1]), int(m[2])
        base = int(m[4] or m[3], 16)
        b = (y // 2) * w + x // 2
        if b not in need or base >= 0x80 or not any(c and c.startswith("WARP_CARPET") for c in need[b]):
            return m[0]  # only map-exit carpets; stairs under a wall stay walled
        key = (ts, base, tuple(need[b]))
        if key not in clone_idx:
            clone_idx[key] = 0x80 + len(clones[ts])
            clones[ts].append((base, list(need[b])))
        return f"changeblock {x}, {y}, ${clone_idx[key]:02x} ; base ${base:02x}"
    new = _re.sub(r"changeblock (\d+), (\d+), \$([0-9a-f]+)(?: ; base \$([0-9a-f]+))?", sub, text)
    if new != text:
        src.write_text(new)


def main():
    dims = gen1_dims()
    clones = defaultdict(list)  # tileset -> [(base, overrides)]
    clone_idx = {}
    plans = {}
    for g1, (label, ts, kind) in MAPS.items():
        norm = {c.replace('_', ''): c for c in dims}
        w, h = dims[norm[g1.upper()]]
        blk = bytearray((Y / "maps" / f"{g1}.blk").read_bytes())
        assert len(blk) == w * h, (g1, len(blk), w, h)
        warps, bgs, objs = parse_objects(g1)
        if kind == "outdoor":
            # Gen 1 warps on plain ground (gate mouths, the dock, back doors) fire when the
            # player bumps a wall while standing on them; Crystal only knows warp carpets for
            # that, so such a tile becomes a carpet facing the blocked side it is entered
            # against (the walkable side is the approach).
            bst = (Y / "gfx/blocksets" / f"{T.TILESETS[ts]['png']}.bst").read_bytes()
            tsd = T.TILESETS[ts]
            def kind_at(x, y):
                if not (0 <= x < w * 2 and 0 <= y < h * 2):
                    return None
                b = (y // 2) * w + x // 2
                return T.classify(tsd, bst[blk[b] * 16 + ((y % 2) * 2 + 1) * 4 + (x % 2) * 2])
            need = defaultdict(lambda: [None] * 4)
            for wp in warps:
                x, y = int(wp[0]), int(wp[1])
                if kind_at(x, y) not in ("FLOOR", "TALL_GRASS"):
                    continue
                dirs = [(0, 1, "WARP_CARPET_DOWN"), (0, -1, "WARP_CARPET_UP"),
                        (-1, 0, "WARP_CARPET_LEFT"), (1, 0, "WARP_CARPET_RIGHT")]
                # a gate's other mouth (same destination map, further than 2 tiles) tells
                # which way the building lies: walk into it from this side
                far = [(int(o[0]), int(o[1])) for o in warps if o[2] == wp[2]
                       and abs(int(o[0]) - x) + abs(int(o[1]) - y) > 2]
                if far:
                    cx = sum(a for a, _ in far) / len(far) - x
                    cy = sum(b for _, b in far) / len(far) - y
                    if abs(cx) >= abs(cy):
                        pref = (1, 0) if cx > 0 else (-1, 0)
                    else:
                        pref = (0, 1) if cy > 0 else (0, -1)
                    dirs.sort(key=lambda d: (d[0], d[1]) != pref)
                for dx, dy, c in dirs:
                    if kind_at(x + dx, y + dy) == "WALL" and kind_at(x - dx, y - dy) in ("FLOOR", "TALL_GRASS"):
                        b = (y // 2) * w + x // 2
                        need[b][(y % 2) * 2 + x % 2] = c
                        break
            for b, ov in need.items():
                key = (ts, blk[b], tuple(ov))
                if key not in clone_idx:
                    clone_idx[key] = 0x80 + len(clones[ts])
                    clones[ts].append((blk[b], list(ov)))
                blk[b] = clone_idx[key]
        if kind == "edges":
            bst = (Y / "gfx/blocksets" / f"{T.TILESETS[ts]['png']}.bst").read_bytes()
            need = defaultdict(lambda: [None] * 4)
            for wp in warps:
                x, y = int(wp[0]), int(wp[1])
                b = (y // 2) * w + x // 2
                q = (y % 2) * 2 + x % 2
                foot = bst[blk[b] * 16 + ((q // 2) * 2 + 1) * 4 + (q % 2) * 2]
                # Edge warps become carpets even on stairs: Crystal lets the player
                # walk off a map edge with no connection (and crashes).
                if y == 0:
                    c = "WARP_CARPET_UP"
                elif y == h * 2 - 1:
                    c = "WARP_CARPET_DOWN"
                elif x == 0:
                    c = "WARP_CARPET_LEFT"
                elif x == w * 2 - 1:
                    c = "WARP_CARPET_RIGHT"
                else:
                    # Crystal walks the player DOWN off a STAIRCASE it arrives on (even into a
                    # wall); a ladder/stair with no floor below becomes a LADDER (no auto step).
                    bx, by = x, y + 1
                    bb = blk[(by // 2) * w + bx // 2] if by < h * 2 else None
                    below = None if bb is None else bst[bb * 16 + ((by % 2) * 2 + 1) * 4 + (bx % 2) * 2]
                    c = "STAIRCASE" if below in T.TILESETS[ts]["coll"] else "LADDER"
                need[b][q] = c
            for b, ov in need.items():
                key = (ts, blk[b], tuple(ov))
                if key not in clone_idx:
                    clone_idx[key] = 0x80 + len(clones[ts])
                    clones[ts].append((blk[b], list(ov)))
                blk[b] = clone_idx[key]
            fix_changeblocks(label, ts, w, need, clones, clone_idx)
        # Crystal treats block $00 as "border" (LoadMetatiles, GetCoordTileCollision),
        # so a real Gen 1 block 0 is moved to a clone.
        if 0 in blk:
            key = (ts, 0, (None, None, None, None))
            if key not in clone_idx:
                clone_idx[key] = 0x80 + len(clones[ts])
                clones[ts].append((0, [None] * 4))
            blk = bytearray(clone_idx[key] if b == 0 else b for b in blk)
        if label == "SaffronGymGen1":
            # Kanto TW: every warp pad is a teleporter that must work from any
            # direction. STAIRCASE/LADDER clones and directional carpets made some
            # pads fail (or auto-step on arrival), so use one WARP_PANEL clone $94
            # (facility clone appended after $93) for pads; the exit keeps $83.
            blk = bytearray(0x94 if x in (0x84, 0x85, 0x86, 0x87) else x for x in blk)
        (ROOT / "maps/gen1" / f"{label}.blk").write_bytes(bytes(blk))
        plans[g1] = (label, w, h, warps, bgs, objs)
    fac = clones.get("facility", [])
    while len(fac) < 0x94 - 0x80:
        fac.append((0, [None] * 4))
    if len(fac) == 0x94 - 0x80:
        fac.append((0x2f, [None, None, None, "WARP_PANEL"]))
    clones["facility"] = fac
    for ts in T.TILESETS:
        T.build(ts, clones.get(ts, []))
    sk = ROOT / "tools-tw/gen1_skeletons"
    sk.mkdir(exist_ok=True)
    for g1, (label, w, h, warps, bgs, objs) in plans.items():
        with open(sk / f"{label}.txt", "w") as f:
            f.write(f"; {g1} -> {label}  {w}x{h} blocks\n")
            for wp in warps: f.write(f"warp {wp}\n")
            for b in bgs: f.write(f"bg {b}\n")
            for o in objs: f.write(f"obj {o}\n")
            f.write("\n" + english_texts(g1))
        print(label, w, h, len(warps), len(bgs), len(objs))
    for ts, c in clones.items():
        print("clones", ts, len(c))


if __name__ == "__main__":
    main()
