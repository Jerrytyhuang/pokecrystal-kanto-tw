#!/usr/bin/env python3
"""Generate round-1 grass tables from pokeyellow data/wild/maps/*.asm into the
`; gen1-wild begin/end` section of data/wild/kanto_gen1_grass.asm.

Yellow has 10 slots (51,51,39,25,25,25,13,11,3,3 /256); Crystal has 7 (30,30,20,10,5,4,1 %).
Slots 1,2,3,4,5,7,9 are used; when slot 10's species appears nowhere else (Mt. Moon's
Clefairy) slot 10 replaces slot 9 so every Yellow species stays catchable.
Encounter rate: Yellow r/256 per step -> round(r*100/256) percent (min 1).
"""
import re
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
Y = Path("/workspace/pokeyellow-zh/data/wild/maps")
B, E = "; gen1-wild begin", "; gen1-wild end"
FIX = {"MR_MIME": "MR__MIME", "FARFETCHD": "FARFETCH_D"}
TABLES = [  # (yellow file, crystal map const)
    ("MtMoon1F", "MOUNT_MOON"),
    ("MtMoonB1F", "MOUNT_MOON_B1F_GEN1"),
    ("MtMoonB2F", "MOUNT_MOON_B2F_GEN1"),
    ("Route24", "ROUTE_24"),
    ("Route25", "ROUTE_25"),
    ("Route5", "ROUTE_5"),
    ("Route6", "ROUTE_6"),
    ("Route9", "ROUTE_9"),
    ("Route10", "ROUTE_10_NORTH"),
    ("RockTunnel1F", "ROCK_TUNNEL_1F"),
    ("RockTunnelB1F", "ROCK_TUNNEL_B1F"),
    ("Route7", "ROUTE_7"),
    ("Route8", "ROUTE_8"),
    ("PokemonTower3F", "POKEMON_TOWER_3F_G1"),
    ("PokemonTower4F", "POKEMON_TOWER_4F_G1"),
    ("PokemonTower5F", "POKEMON_TOWER_5F_G1"),
    ("PokemonTower6F", "POKEMON_TOWER_6F_G1"),
    ("PokemonTower7F", "POKEMON_TOWER_7F_G1"),
    ("Route11", "ROUTE_11"),
    ("Route12", "ROUTE_12"),
    ("Route13", "ROUTE_13"),
    ("Route14", "ROUTE_14"),
    ("Route15", "ROUTE_15"),
    ("Route16", "ROUTE_16"),
    ("Route17", "ROUTE_17"),
    ("Route18", "ROUTE_18"),
    ("SafariZoneCenter", "SAFARI_ZONE_CENTER_G1"),
    ("SafariZoneEast", "SAFARI_ZONE_EAST_G1"),
    ("SafariZoneNorth", "SAFARI_ZONE_NORTH_G1"),
    ("SafariZoneWest", "SAFARI_ZONE_WEST_G1"),
    ("Route21", "ROUTE_21"),
    ("PokemonMansion1F", "POKEMON_MANSION_1F_G1"),
    ("PokemonMansion2F", "POKEMON_MANSION_2F_G1"),
    ("PokemonMansion3F", "POKEMON_MANSION_3F_G1"),
    ("PokemonMansionB1F", "POKEMON_MANSION_B1F_G1"),
    ("SeafoamIslands1F", "SEAFOAM_ISLANDS_1F_G1"),
    ("SeafoamIslandsB1F", "SEAFOAM_ISLANDS_B1F_G1"),
    ("SeafoamIslandsB2F", "SEAFOAM_ISLANDS_B2F_G1"),
    ("SeafoamIslandsB3F", "SEAFOAM_ISLANDS_B3F_G1"),
    ("SeafoamIslandsB4F", "SEAFOAM_ISLANDS_B4F_G1"),
    ("Route23", "ROUTE_23_G1"),
    ("VictoryRoad1F", "VICTORY_ROAD_1F_G1"),
    ("VictoryRoad2F", "VICTORY_ROAD_2F_G1"),
    ("VictoryRoad3F", "VICTORY_ROAD_3F_G1"),
]


def table(yname, const):
    src = (Y / f"{yname}.asm").read_text()
    g = src.split("def_grass_wildmons")[1].split("end_grass_wildmons")[0]
    rate = int(re.match(r"\s*(\d+)", g).group(1))
    mons = [(int(a), FIX.get(b, b)) for a, b in re.findall(r"db\s+(\d+),\s*(\w+)", g)]
    assert len(mons) == 10, yname
    idx = [0, 1, 2, 3, 4, 6, 8]
    if mons[9][1] not in {m[1] for i, m in enumerate(mons) if i != 9}:
        idx[-1] = 9
    pct = max(1, round(rate * 100 / 256))
    out = [f"\tdef_grass_wildmons {const} ; yellow {yname}", f"\tdb {pct} percent, {pct} percent, {pct} percent ; encounter rates: morn/day/nite"]
    for t in ("morn", "day", "nite"):
        out.append(f"\t; {t}")
        out += [f"\tdb {mons[i][0]:2}, {mons[i][1]}" for i in idx]
    out.append("\tend_grass_wildmons\n")
    return "\n".join(out)


def main():
    p = ROOT / "data/wild/kanto_gen1_grass.asm"
    s = p.read_text()
    s = re.sub(rf"{re.escape(B)}.*?{re.escape(E)}\n\n?", "", s, flags=re.S)
    consts = {c for _, c in TABLES}
    # drop hand-written entries now generated
    s = re.sub(r"\tdef_grass_wildmons (\w+)\n.*?end_grass_wildmons\n\n",
               lambda m: "" if m.group(1) in consts else m.group(0), s, flags=re.S)
    gen = B + "\n" + "\n".join(table(y, c) for y, c in TABLES) + E + "\n\n"
    s = s.replace("\tdb -1 ; end", gen + "\tdb -1 ; end")
    p.write_text(s)
    print("gen_gen1_wild:", len(TABLES), "tables")


if __name__ == "__main__":
    main()
