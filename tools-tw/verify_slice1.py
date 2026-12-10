#!/usr/bin/env python3
"""Joypad-only slice 1 verification. No RAM teleports."""
from __future__ import annotations

import heapq
import re
import sys
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
import os
ROM = Path(os.environ.get("KTW_ROM", ROOT / "pokecrystal.gbc"))
SYM = ROM.with_suffix(".sym")
REVIEW = Path(os.environ.get("KTW_SHOTS", ROOT / "poc" / "review"))
DEBUG = REVIEW / "_debug"
REVIEW.mkdir(parents=True, exist_ok=True)
DEBUG.mkdir(parents=True, exist_ok=True)

GROUP_PALLET = 13
GROUP_VIRIDIAN = 23
MAP_ROUTE_1 = 1
MAP_PALLET_TOWN = 2
MAP_REDS_HOUSE_1F = 3
MAP_REDS_HOUSE_2F = 4
MAP_OAKS_LAB = 6
MAP_ROUTE_2 = 1
MAP_VIRIDIAN_CITY = 3
MAP_VIRIDIAN_MART = 8

WALKABLE = {
    "FLOOR",
    "TALL_GRASS",
    "WARP_CARPET_DOWN",
    "WARP_CARPET_UP",
    "WARP_CARPET_LEFT",
    "WARP_CARPET_RIGHT",
    "STAIRCASE",
    "LADDER",
    "DOOR",
    "CAVE",
}
# side wall: (blocked entering moves, blocked leaving moves)
SIDE_WALL_BLOCKS = {
    "UP_WALL": ({(0, 1)}, {(0, -1)}),
    "DOWN_WALL": ({(0, -1)}, {(0, 1)}),
    "LEFT_WALL": ({(1, 0)}, {(-1, 0)}),
    "RIGHT_WALL": ({(-1, 0)}, {(1, 0)}),
}
HOP_FROM = {
    "HOP_DOWN": {(0, -1)},
    "HOP_DOWN_LEFT": {(0, -1), (1, 0)},
    "HOP_DOWN_RIGHT": {(0, -1), (-1, 0)},
    "HOP_LEFT": {(1, 0)},
    "HOP_RIGHT": {(-1, 0)},
}

# (group, number) -> map meta
MAPS = {
    (GROUP_PALLET, MAP_PALLET_TOWN): {
        "name": "PalletTown",
        "blk": "maps/PalletTown.blk",
        "bw": 10,
        "tileset": "kanto",
        "north": (GROUP_PALLET, MAP_ROUTE_1),
    },
    (GROUP_PALLET, MAP_ROUTE_1): {
        "name": "Route1",
        "blk": "maps/Route1.blk",
        "bw": 10,
        "tileset": "kanto",
        "block": [(5, 24), (15, 13), (15, 14), (15, 15)],
        "north": (GROUP_VIRIDIAN, MAP_VIRIDIAN_CITY),
        "south": (GROUP_PALLET, MAP_PALLET_TOWN),
    },
    (GROUP_VIRIDIAN, MAP_VIRIDIAN_CITY): {
        "name": "ViridianCity",
        "blk": "maps/ViridianCity.blk",
        "bw": 20,
        "tileset": "kanto",
        "north": (GROUP_VIRIDIAN, MAP_ROUTE_2),
        "south": (GROUP_PALLET, MAP_ROUTE_1),
    },
    (GROUP_VIRIDIAN, MAP_ROUTE_2): {
        "name": "Route2",
        "blk": "maps/Route2.blk",
        "bw": 10,
        "tileset": "kanto",
        "south": (GROUP_VIRIDIAN, MAP_VIRIDIAN_CITY),
    },
    (GROUP_PALLET, MAP_REDS_HOUSE_2F): {
        "name": "RedsHouse2F",
        "blk": "maps/RedsHouse2F.blk",
        "bw": 4,
        "tileset": "players_house",
    },
    (GROUP_PALLET, MAP_REDS_HOUSE_1F): {
        "name": "RedsHouse1F",
        "blk": "maps/RedsHouse1F.blk",
        "bw": 4,
        "tileset": "players_house",
    },
    (GROUP_PALLET, MAP_OAKS_LAB): {
        "name": "OaksLab",
        "blk": "maps/OaksLab.blk",
        "bw": 5,
        "tileset": "lab",
    },
    (GROUP_VIRIDIAN, MAP_VIRIDIAN_MART): {
        "name": "ViridianMart",
        "blk": "maps/Mart.blk",
        "bw": 6,
        "tileset": "mart",
    },
}

# Every other map (and the round-1 Gen 1 era variants) from the source tree.
sys.path.insert(0, str(Path(__file__).resolve().parent))
import mapdb as _mapdb
for _k, _m in _mapdb.build(int(os.environ.get("KTW_ERA", "1"))).items():
    if not _m["blk"] or not _m["tileset"] or not _m["bw"]:
        continue
    if _k in MAPS:
        MAPS[_k].update(name=_m["name"], blk=_m["blk"], bw=_m["bw"], tileset=_m["tileset"])
    else:
        MAPS[_k] = {"name": _m["name"], "blk": _m["blk"], "bw": _m["bw"], "tileset": _m["tileset"]}
CONSTS = _mapdb.map_constants()

COLL_CACHE: dict[str, list[tuple[str, str, str, str]]] = {}
GRID_CACHE: dict[tuple[int, int], list[list[str]]] = {}


def parse_tilecoll(name: str) -> list[tuple[str, str, str, str]]:
    if name in COLL_CACHE:
        return COLL_CACHE[name]
    text = (ROOT / f"data/tilesets/{name}_collision.asm").read_text()
    rows: list[tuple[str, str, str, str]] = []
    for line in text.splitlines():
        line = line.split(";")[0]
        if "tilecoll" not in line:
            continue
        parts = [p.strip() for p in line.split("tilecoll", 1)[1].split(",")]
        if len(parts) < 4:
            continue
        rows.append((parts[0], parts[1], parts[2], parts[3]))
    COLL_CACHE[name] = rows
    return rows


class Grid(list):
    crystal_ledges = False


def map_grid(key: tuple[int, int]) -> list[list[str]]:
    if key in GRID_CACHE:
        return GRID_CACHE[key]
    meta = MAPS[key]
    blk = (ROOT / meta["blk"]).read_bytes()
    bw = meta["bw"]
    bh = len(blk) // bw
    coll = parse_tilecoll(meta["tileset"])
    tw, th = bw * 2, bh * 2
    g = Grid(["WALL"] * tw for _ in range(th))
    g.crystal_ledges = not str(meta["tileset"]).startswith("gen1")
    for by in range(bh):
        for bx in range(bw):
            bid = blk[by * bw + bx]
            tiles = coll[bid] if bid < len(coll) else ("WALL",) * 4
            g[by * 2][bx * 2] = tiles[0]
            g[by * 2][bx * 2 + 1] = tiles[1]
            g[by * 2 + 1][bx * 2] = tiles[2]
            g[by * 2 + 1][bx * 2 + 1] = tiles[3]
    for bx, by in meta.get("block", []):
        g[by][bx] = "WALL"
    if g.crystal_ledges:
        # Crystal tilesets draw some plain ground with warp collision (Route 27's wooden
        # steps are COLL_LADDER): only tiles with a warp_event are warps
        try:
            src = (ROOT / "maps" / f"{meta['name']}.asm").read_text(encoding="utf-8")
            wl = {(int(m[1]), int(m[2])) for m in re.finditer(r"^\s*warp_event\s+(\d+),\s*(\d+)", src, re.M)}
            for yy in range(th):
                for xx in range(tw):
                    if g[yy][xx] in ("LADDER",) and (xx, yy) not in wl:
                        g[yy][xx] = "FLOOR"
        except FileNotFoundError:
            pass
    GRID_CACHE[key] = g
    return g


def can_step(g: list[list[str]], x: int, y: int, nx: int, ny: int) -> bool:
    th, tw = len(g), len(g[0])
    if not (0 <= nx < tw and 0 <= ny < th):
        return False
    dest = g[ny][nx]
    # Crystal side walls: COLL_UP_WALL has its wall on the top edge (no entering
    # it moving down, no leaving it moving up); LEFT/RIGHT walls likewise.
    src = g[y][x] if 0 <= y < th and 0 <= x < tw else "FLOOR"
    dx, dy = nx - x, ny - y
    if src in SIDE_WALL_BLOCKS and (dx, dy) in SIDE_WALL_BLOCKS[src][1]:
        return False
    if dest in SIDE_WALL_BLOCKS:
        return (dx, dy) not in SIDE_WALL_BLOCKS[dest][0]
    if dest in WALKABLE:
        return True
    hops = HOP_FROM.get(dest)
    if hops is not None:
        if getattr(g, "crystal_ledges", False):
            # Crystal: the ledge tile is the one you stand on (land); you jump
            # from it (see hop_target), and never walk back up against it.
            return (dx, dy) not in hops
        # Gen 1 maps: the ledge is jumped over from the approach side only.
        return (x - nx, y - ny) in hops
    return False


def hop_target(g, x, y, dx, dy):
    """Crystal ledges: standing on a hop tile and moving its way lands 2 tiles on."""
    if not getattr(g, "crystal_ledges", False):
        return None
    hops = HOP_FROM.get(g[y][x])
    if not hops or (-dx, -dy) not in hops:
        return None
    nx, ny = x + 2 * dx, y + 2 * dy
    if 0 <= ny < len(g) and 0 <= nx < len(g[0]) and (g[ny][nx] in WALKABLE or g[ny][nx] in HOP_FROM):
        return nx, ny
    return None


WARPISH = ("STAIRCASE", "DOOR", "LADDER", "CAVE", "PIT", "WARP_PANEL", "WARP_CARPET")


def is_warpish(t) -> bool:
    return bool(t) and t.startswith(WARPISH)


def astar(g: list[list[str]], start: tuple[int, int], goal: tuple[int, int]):
    if start == goal:
        return [start]
    sx, sy = start
    gx, gy = goal
    if not (0 <= gx < len(g[0]) and 0 <= gy < len(g)):
        return None
    # If the goal itself is a wall (warp tile sometimes is DOOR which is walkable)
    h = lambda x, y: abs(x - gx) + abs(y - gy)
    openh = [(h(sx, sy), 0, sx, sy)]
    came: dict[tuple[int, int], tuple[int, int] | None] = {start: None}
    cost = {start: 0}
    while openh:
        _, c, x, y = heapq.heappop(openh)
        if (x, y) == goal:
            path = [(x, y)]
            while came[path[-1]] is not None:
                path.append(came[path[-1]])  # type: ignore
            path.reverse()
            return path
        if c != cost[(x, y)]:
            continue
        for dx, dy in ((0, -1), (0, 1), (-1, 0), (1, 0)):
            nx, ny = x + dx, y + dy
            ht = hop_target(g, x, y, dx, dy)
            if ht is not None:
                nx, ny = ht
            elif not can_step(g, x, y, nx, ny):
                continue
            if (nx, ny) != goal and is_warpish(g[ny][nx]):
                continue  # never path across a warp tile (it would leave the map)
            nc = c + 1
            if nc < cost.get((nx, ny), 1_000_000):
                cost[(nx, ny)] = nc
                came[(nx, ny)] = (x, y)
                heapq.heappush(openh, (nc + h(nx, ny), nc, nx, ny))
    return None


def nearest_walkable(g, x, y):
    th, tw = len(g), len(g[0])
    if 0 <= x < tw and 0 <= y < th and g[y][x] in WALKABLE:
        return x, y
    for r in range(1, 8):
        for dy in range(-r, r + 1):
            for dx in range(-r, r + 1):
                nx, ny = x + dx, y + dy
                if 0 <= nx < tw and 0 <= ny < th and g[ny][nx] in WALKABLE:
                    return nx, ny
    return x, y


def path_to_edge(g, start, edge: str, prefer_x=None, prefer_y=None):
    th, tw = len(g), len(g[0])
    goals = []
    if edge == "N":
        for x in range(tw):
            if g[0][x] in WALKABLE or any(can_step(g, x, 1, x, 0) for _ in [0] if th > 1):
                if g[0][x] in WALKABLE or can_step(g, x, 1, x, 0):
                    goals.append((x, 0))
    elif edge == "S":
        y = th - 1
        for x in range(tw):
            if g[y][x] in WALKABLE:
                goals.append((x, y))
    elif edge in ("E", "W"):
        x = tw - 1 if edge == "E" else 0
        for y in range(th):
            if g[y][x] in WALKABLE:
                goals.append((x, y))
    if not goals:
        return None, None
    if prefer_x is not None:
        goals.sort(key=lambda p: abs(p[0] - prefer_x))
    elif prefer_y is not None:
        goals.sort(key=lambda p: abs(p[1] - prefer_y))
    best = None
    for goal in goals:
        path = astar(g, start, goal)
        if path and (best is None or len(path) < len(best[0])):
            best = (path, goal)
            if prefer_x is not None and goal[0] == prefer_x:
                break
    return best if best else (None, None)


def dump_paths():
    r1 = map_grid((GROUP_PALLET, MAP_ROUTE_1))
    start = nearest_walkable(r1, 9, 35)
    path, goal = path_to_edge(r1, start, "N", prefer_x=9)
    print("Route1 south start", start, "north goal", goal, "len", None if path is None else len(path))
    if path:
        print("  waypoints", path[::8], "end", path[-5:])
    pal = map_grid((GROUP_PALLET, MAP_PALLET_TOWN))
    start = nearest_walkable(pal, 5, 6)
    path, goal = path_to_edge(pal, start, "N", prefer_x=9)
    print("Pallet house-ish", start, "north", goal, "len", None if path is None else len(path))
    start = nearest_walkable(pal, 12, 12)
    path, goal = path_to_edge(pal, start, "N", prefer_x=9)
    print("Pallet lab-south", start, "north", goal, "len", None if path is None else len(path))
    vir = map_grid((GROUP_VIRIDIAN, MAP_VIRIDIAN_CITY))
    start = nearest_walkable(vir, 28, 35)
    path = astar(vir, start, (29, 19))
    print("Viridian south->mart", start, "len", None if path is None else len(path))
    if path is None:
        # mart door may be the tile (29,19) itself (DOOR)
        print("  tile at 29,19", vir[19][29] if 29 < len(vir[0]) else "oob")
        for y in range(16, 23):
            row = []
            for x in range(26, 32):
                if 0 <= x < len(vir[0]) and 0 <= y < len(vir):
                    row.append(f"{x},{y}:{vir[y][x][:4]}")
            print(" ", row)
        for cand in [(29, 20), (28, 19), (30, 19), (29, 21), (28, 20)]:
            p = astar(vir, start, cand)
            print("  try", cand, "tile", vir[cand[1]][cand[0]], "len", None if p is None else len(p))
    start = nearest_walkable(vir, 29, 20)
    path, goal = path_to_edge(vir, start, "N", prefer_x=17)
    print("Viridian near-mart -> north", start, goal, "len", None if path is None else len(path))
    start = nearest_walkable(vir, 28, 0)
    path, goal = path_to_edge(vir, start, "S", prefer_x=28)
    print("Viridian northish -> south", start, goal, "len", None if path is None else len(path))
    lab = map_grid((GROUP_PALLET, MAP_OAKS_LAB))
    print("lab size", len(lab[0]), len(lab), "door tiles", [(x, 11, lab[11][x]) for x in range(len(lab[0]))] if len(lab) > 11 else "short")
    p = astar(lab, nearest_walkable(lab, 4, 5), (4, 11))
    print("lab to door", None if p is None else len(p), "tile 4,11", lab[11][4] if len(lab) > 11 else None)
    p = astar(lab, nearest_walkable(lab, 4, 6), (4, 3))
    print("lab to oak front", None if p is None else len(p))


if __name__ == "__main__" and "--paths-only" in sys.argv:
    dump_paths()
    sys.exit(0)

from pyboy import PyBoy

import io as _io
# Cartridge RAM: empty unless KTW_RAM names a .sav (so a stray <rom>.ram never
# turns "new game" into "continue").
_ram = open(os.environ["KTW_RAM"], "rb") if os.environ.get("KTW_RAM") else _io.BytesIO(bytes(0x8000))
if os.environ.get("KTW_EMU") == "mgba":
    # Headless libmgba behind a PyBoy-compatible shim (tools-tw/mgba).
    sys.path.insert(0, str(Path(__file__).resolve().parent / "mgba"))
    from mgba_pyboy import MGBA as PyBoy  # noqa: F811
pb = PyBoy(str(ROM), window="null", symbols=str(SYM) if SYM.exists() else None, ram_file=_ram)
pb.set_emulation_speed(0)

HARD = {
    "wMapGroup": 0xDCB5,
    "wMapNumber": 0xDCB6,
    "wYCoord": 0xDCB7,
    "wXCoord": 0xDCB8,
    "wPartyCount": 0xDCD7,
    "wBattleMode": 0xD22D,
    "wTilemap": 0xC4A0,
    "wMenuCursorY": 0xCFA9,
    "wPlayerName": 0xD47D,
    "wRivalName": 0xD493,
    "wPartyMonNicknames": 0xDE41,
    "wNamingScreenLetterCase": 0xCF64,
    "wNamingScreenCursorObjectPointer": 0xC6D5,
}


def addr(name: str) -> int | None:
    try:
        bank, a = pb.symbol_lookup(name)
        if isinstance(bank, tuple):
            bank, a = bank
        return a
    except Exception:
        return HARD.get(name)


def rd(a: int) -> int:
    # WRAMX vars live in bank 1; battle/menu code may switch rWBK, so read
    # the bank explicitly instead of whatever bank is mapped right now.
    if 0xD000 <= a < 0xE000:
        return pb.memory[1, a]
    return pb.memory[a]


def mem(name: str, default=None):
    a = addr(name)
    if a is None:
        return default
    return rd(a)


def mem16(name: str) -> int:
    a = addr(name)
    return rd(a) | (rd(a + 1) << 8)


def loc():
    return mem("wMapGroup"), mem("wMapNumber"), mem("wXCoord"), mem("wYCoord"), mem("wPartyCount")


def real_map(g=None, n=None):
    if g is None:
        g, n, *_ = loc()
    return g not in (0, None) and n not in (None,)


def settled_loc(timeout=80):
    last = None
    stable = 0
    for _ in range(timeout):
        cur = loc()
        if real_map(cur[0], cur[1]):
            if cur[:2] == last:
                stable += 1
                if stable >= 3:
                    return cur
            else:
                stable = 0
            last = cur[:2]
        else:
            stable = 0
            last = None
        tick(4)
    return loc()



def tick(n=1):
    pb.tick(n, render=n <= 8 or n % 4 == 0)


def hold(btn: str, frames=16):
    pb.button(btn, frames)
    tick(frames)


def tap(btn: str, frames=4, gap=12):
    pb.button(btn, frames)
    tick(frames + gap)


def tile_at(x, y):
    base = addr("wTilemap") or 0xC4A0
    return pb.memory[base + y * 20 + x]


def shot(name: str):
    pb.tick(1, True)  # make sure the captured frame is actually rendered
    img = pb.screen.image
    path = REVIEW / f"{name}.png"
    path4 = REVIEW / f"{name}_4x.png"
    img.save(path)
    img.resize((img.width * 4, img.height * 4)).save(path4)
    print(f"  shot {name} loc={loc()} frame={pb.frame_count}", flush=True)


def save_dbg(name: str):
    p = DEBUG / f"{name}.state"
    with p.open("wb") as f:
        pb.save_state(f)


def in_battle() -> bool:
    v = mem("wBattleMode")
    return bool(v)


def name_menu_visible():
    return tile_at(0, 0) == 0x79


def yes_no_visible():
    # 5-wide yes/no box: right-aligned at (15, 7), or explicit (14, 7) / (0, 7)
    return any(tile_at(x, 7) == 0x79 and tile_at(x + 4, 7) == 0x7b for x in (15, 14, 0))


def naming_screen_visible():
    # $60 is the naming border, but also appears mid-fade. Require the
    # CJK keyboard cells before treating this as the (currently hanging) grid.
    return tile_at(0, 0) == 0x60 and tile_at(2, 8) >= 0x80 and tile_at(2, 14) >= 0x80


def reset_to_title() -> bool:
    try:
        pc = pb.register_file.PC
    except Exception:
        return False
    return pc in (0x017D, 0x01A2, 0x0150, 0x016E)


def mash_a(frames, stop=None):
    for i in range(0, frames, 10):
        if stop and stop():
            return True
        if reset_to_title():
            return False
        pb.button("a", 3)
        tick(10)
    return True


def handle_battle(timeout=4000):
    if not in_battle():
        return False
    print(f"  battle at {loc()} — running", flush=True)
    shot("debug_battle")
    # Advance "appeared" / send-out text, then RUN (bottom-right of 2x2).
    for i in range(timeout // 10):
        if not in_battle():
            print("  fled", loc(), flush=True)
            tick(30)
            return True
        if i % 8 == 0:
            hold("right", 6)
            hold("down", 6)
            tap("a", 3, 10)
        else:
            tap("a", 3, 8)
            if i % 5 == 4:
                tap("b", 3, 8)
    print("  FAILED to leave battle", loc(), flush=True)
    shot("fail_battle")
    return False


# --- CJK name decode (for reports only) ---
_CHARMAP: dict[tuple[int, ...], str] | None = None


def load_charmap():
    global _CHARMAP
    if _CHARMAP is not None:
        return _CHARMAP
    m: dict[tuple[int, ...], str] = {}
    text = (ROOT / "data/kanto_tw/charmap_zh.asm").read_text()
    for line in text.splitlines():
        mo = re.match(r'\tcharmap "(.+)", (\$[0-9a-fA-F]+)(?:, (\$[0-9a-fA-F]+))?', line)
        if not mo:
            continue
        ch, hi, lo = mo.group(1), int(mo.group(2)[1:], 16), mo.group(3)
        if lo:
            m[(hi, int(lo[1:], 16))] = ch
        else:
            m[(hi,)] = ch
    m[(0x50,)] = "@"
    _CHARMAP = m
    return m


def decode_name(addr_name: str, nbytes=11) -> str:
    a = addr(addr_name)
    if a is None:
        return "?"
    data = [rd(a + i) for i in range(nbytes)]
    cmap = load_charmap()
    out = []
    i = 0
    while i < len(data):
        if data[i] == 0x50:
            break
        if i + 1 < len(data) and (data[i], data[i + 1]) in cmap:
            out.append(cmap[(data[i], data[i + 1])])
            i += 2
            continue
        if (data[i],) in cmap:
            out.append(cmap[(data[i],)])
            i += 1
            continue
        out.append(f"[{data[i]:02X}]")
        i += 1
    return "".join(out)


# --- walking ---
def wait_map(group, number, timeout=800, also_a=False):
    for _ in range(timeout):
        if in_battle():
            handle_battle()
        g, n, *_ = loc()
        if g == group and n == number:
            tick(20)
            return True
        if also_a:
            pb.button("a", 2)
        tick(8)
    return False


def step_dir(dx, dy, timeout=80):
    btn = {(0, -1): "up", (0, 1): "down", (-1, 0): "left", (1, 0): "right"}[(dx, dy)]
    g0, n0, x0, y0, _ = loc()
    for _ in range(timeout):
        if in_battle():
            handle_battle()
            g0, n0, x0, y0, _ = loc()
        hold(btn, 8)
        g, n, x, y, _ = loc()
        if (g, n) != (g0, n0) and g not in (0, None) and (g, n) != (0, 0):
            tick(20)
            g2, n2, *_ = loc()
            if (g2, n2) != (g0, n0) and g2 not in (0, None):
                return "map"
        if (x, y) != (x0, y0) and g == g0 and n == n0:
            return "ok"
    return "stuck"


def walk_path(path, allow_map_change=False):
    for (x, y) in path[1:]:
        if in_battle():
            handle_battle()
        g, n, cx, cy, _ = loc()
        if (cx, cy) == (x, y):
            continue
        if cx is None:
            tick(8)
            continue
        dx, dy = x - cx, y - cy
        if (abs(dx), abs(dy)) in ((2, 0), (0, 2)):  # Crystal ledge jump
            dx, dy = dx // 2, dy // 2
        elif abs(dx) + abs(dy) != 1:
            # drifted; abort to repath
            return False
        r = step_dir(dx, dy)
        if r == "map":
            return allow_map_change
        if r == "stuck":
            # bump / NPC / text
            tap("b", 3, 8)
            tap("a", 3, 8)
            for _ in range(8):  # an NPC may have answered: close its text box
                tap("b", 3, 20)
            r = step_dir(dx, dy)
            if r != "ok":
                return False
    return True


def walk_to(tx, ty, timeout_repath=12):
    for attempt in range(timeout_repath):
        if in_battle():
            handle_battle()
        g, n, x, y, _ = loc()
        if (x, y) == (tx, ty):
            return True
        key = (g, n)
        if key not in MAPS:
            print(f"  walk_to: unknown map {key} at {loc()}", flush=True)
            return False
        grid = map_grid(key)
        start = (x, y)
        if not (0 <= x < len(grid[0]) and 0 <= y < len(grid)):
            tick(16)
            continue
        path = astar(grid, start, (tx, ty))
        if not path:
            alt = nearest_walkable(grid, tx, ty)
            path = astar(grid, start, alt)
        if not path:
            print(f"  no path {start} -> {(tx, ty)} on {MAPS[key]['name']} tiles={grid[y][x] if 0<=y<len(grid) and 0<=x<len(grid[0]) else '?'}", flush=True)
            return False
        if walk_path(path):
            if loc()[2:4] == (tx, ty) or loc()[2:4] == path[-1]:
                return True
        # bump sideways (never onto a warp tile) and retry
        hold("b", 6)
        g2, n2, x2, y2, _ = loc()
        dirs = [("left", -1, 0), ("right", 1, 0), ("up", 0, -1), ("down", 0, 1)]
        if attempt % 2:
            dirs = dirs[1:2] + dirs[0:1] + dirs[2:]
        if (g2, n2) == key and x2 is not None:
            for btn, ddx, ddy in dirs:
                nx, ny = x2 + ddx, y2 + ddy
                if can_step(grid, x2, y2, nx, ny) and not is_warpish(grid[ny][nx]):
                    hold(btn, 12)
                    break
    print(f"  walk_to failed {loc()} -> {(tx, ty)}", flush=True)
    return loc()[2:4] == (tx, ty)


def walk_off(edge: str, prefer_x=None, prefer_y=None, timeout=400):
    """Walk to a map edge and hold the direction until the map changes."""
    g, n, x, y, _ = loc()
    key = (g, n)
    grid = map_grid(key)
    start = (x, y)
    path, goal = path_to_edge(grid, start, edge, prefer_x=prefer_x, prefer_y=prefer_y)
    if not path:
        print(f"  no edge path {MAPS[key]['name']} {start} {edge}", flush=True)
        shot(f"fail_edge_{MAPS[key]['name']}_{edge}")
        return False
    print(f"  {MAPS[key]['name']} {start} -> {goal} ({edge}) steps={len(path)-1}", flush=True)
    if not walk_path(path, allow_map_change=True):
        g, n, x, y, _ = loc()
        if (g, n) != key:
            tick(30)
            sl = settled_loc()
            if real_map(sl[0], sl[1]) and (sl[0], sl[1]) != key:
                print(f"  crossed {edge} mid-path -> {sl}", flush=True)
                return True
        path, goal = path_to_edge(grid, (x, y), edge, prefer_x=prefer_x, prefer_y=prefer_y)
        if not path or not walk_path(path, allow_map_change=True):
            g, n, *_ = loc()
            if (g, n) != key:
                tick(30)
                sl = settled_loc()
                if real_map(sl[0], sl[1]) and (sl[0], sl[1]) != key:
                    print(f"  crossed {edge} mid-repath -> {sl}", flush=True)
                    return True
            print(f"  failed walking to edge, loc={loc()} goal={goal}", flush=True)
            shot(f"fail_walk_edge_{MAPS[key]['name']}_{edge}")
            return False
    g, n, *_ = loc()
    if (g, n) != key and g not in (0, None):
        tick(30)
        g2, n2, *_ = loc()
        if (g2, n2) != key and g2 not in (0, None):
            print(f"  crossed {edge} -> {loc()}", flush=True)
            return True
    btn = {"N": "up", "S": "down", "W": "left", "E": "right"}[edge]
    g0, n0 = loc()[0], loc()[1]
    for _ in range(timeout):
        if in_battle():
            handle_battle()
        hold(btn, 8)
        g, n, *_ = loc()
        if (g, n) != (g0, n0):
            tick(30)
            print(f"  crossed {edge} -> {loc()}", flush=True)
            return True
    print(f"  failed to cross {edge} from {loc()}", flush=True)
    shot(f"fail_cross_{MAPS[key]['name']}_{edge}")
    return False


# --- menus / naming ---
def wait_tiles(pred, timeout=300, mash=False):
    for _ in range(timeout):
        if pred():
            return True
        if mash:
            pb.button("a", 3)
        tick(4)
    return pred()


def pick_new_name_and_type(chars: list[tuple[int, int, int]], tag: str) -> bool:
    """On the preset menu, press A on 新名字 (default), then type chars.

    Each char is (page, col, row) in the 5x3 grid.
    """
    if not wait_tiles(name_menu_visible, timeout=400, mash=True):
        shot(f"fail_{tag}_no_menu")
        print(f"FAILED {tag}: no preset menu", loc(), flush=True)
        return False
    # Let CJK finish drawing
    for _ in range(90):
        tick(2)
        if not name_menu_visible():
            break
    shot(f"{tag}_preset_menu")
    tap("a", 4, 20)
    # Naming screen should appear; must not reset
    ok = False
    for i in range(400):
        if reset_to_title():
            shot(f"fail_{tag}_reset")
            print(f"FAILED {tag}: reset to title after 新名字", flush=True)
            return False
        if naming_screen_visible():
            ok = True
            break
        tick(4)
    if not ok:
        shot(f"fail_{tag}_no_grid")
        print(f"FAILED {tag}: no naming grid t00={tile_at(0,0):02x} pc={getattr(pb.register_file,'PC',None)}", flush=True)
        return False
    tick(40)
    shot(f"{tag}_grid")
    if not type_on_grid(chars, tag):
        return False
    shot(f"{tag}_done")
    return True


def naming_cursor():
    """Read the naming-screen sprite cursor column/row (VAR1/VAR2)."""
    ptr = mem16("wNamingScreenCursorObjectPointer")
    if not ptr:
        return 0, 0
    return pb.memory[ptr + 12], pb.memory[ptr + 13]


def move_naming_cursor(col, row, tries=12):
    for _ in range(tries):
        cc, cr = naming_cursor()
        if cc == col and cr == row:
            return True
        if cr != row:
            tap("down" if cr < row else "up", 3, 12)
        elif cc != col:
            tap("right" if cc < col else "left", 3, 12)
    return naming_cursor() == (col, row)


def type_on_grid(chars: list[tuple[int, int, int]], tag: str) -> bool:
    """Type (page, col, row) characters, then START+A to confirm."""
    for idx, (page, col, row) in enumerate(chars):
        if not naming_screen_visible() and not wait_tiles(naming_screen_visible, 100):
            shot(f"fail_{tag}_lost_grid_{idx}")
            print(f"FAILED {tag}: lost grid before char {idx}", flush=True)
            return False
        if reset_to_title():
            shot(f"fail_{tag}_reset_mid")
            print(f"FAILED {tag}: reset while typing", flush=True)
            return False
        # SELECT advances page (wraps at 14)
        for _ in range(20):
            cur = mem("wNamingScreenLetterCase") or 0
            if cur == page:
                break
            tap("select", 3, 18)
        else:
            print(f"  warn: page {mem('wNamingScreenLetterCase')} wanted {page}", flush=True)
        if not move_naming_cursor(col, row):
            print(f"  warn: cursor at {naming_cursor()} wanted {(col, row)}", flush=True)
        tick(10)
        shot(f"{tag}_char{idx}")
        n0 = mem("wNamingScreenCurNameLength") or 0
        for _ in range(4):       # a press the busy screen did not take: press again
            tap("a", 4, 20)
            for _ in range(10):
                if (mem("wNamingScreenCurNameLength") or 0) != n0:
                    break
                tick(4)
            if (mem("wNamingScreenCurNameLength") or 0) != n0:
                break
            print(f"  {tag}: char {idx} not taken, pressing A again", flush=True)
    # Confirm
    tap("start", 4, 16)
    tap("a", 4, 24)
    # Wait for screen to leave
    for _ in range(200):
        if reset_to_title():
            shot(f"fail_{tag}_reset_confirm")
            print(f"FAILED {tag}: reset on confirm", flush=True)
            return False
        if not naming_screen_visible():
            tick(20)
            return True
        tick(4)
    shot(f"fail_{tag}_stuck_confirm")
    print(f"FAILED {tag}: stuck on naming screen", flush=True)
    return False


def pick_yes(tag="yes"):
    if not wait_tiles(yes_no_visible, 200):
        return False
    shot(f"{tag}_yesno")
    tap("a", 4, 20)
    return True


def pick_preset_down(tag="preset"):
    """DOWN then A to choose the first preset under 新名字 (赤紅 / 青綠)."""
    if not wait_tiles(name_menu_visible, 400, mash=True):
        shot(f"fail_{tag}_no_menu")
        return False
    for _ in range(90):
        tick(2)
    shot(f"{tag}_menu")
    tap("down", 4, 16)
    shot(f"{tag}_preset")
    tap("a", 4, 20)
    for _ in range(80):
        if not name_menu_visible():
            return True
        tick(4)
    return True


def open_start_and_shot(tag: str, item="party"):
    tap("start", 6, 30)
    # wait for menu draw
    for _ in range(80):
        tick(3)
    shot(f"{tag}_start_menu")
    # After the Pokédex is obtained the start menu is:
    # 圖鑑 / 寶可夢 / 背包 / name / 紀錄 / 設定 / 關閉
    if item == "party":
        tap("down", 4, 12)
        tap("a", 4, 40)
        for _ in range(80):
            tick(3)
        shot(f"{tag}_party")
        tap("b", 4, 20)
    elif item == "pack":
        tap("down", 4, 12)
        tap("down", 4, 12)
        tap("a", 4, 40)
        for _ in range(80):
            tick(3)
        shot(f"{tag}_pack")
        tap("b", 4, 20)
    elif item == "dex":
        tap("a", 4, 40)
        for _ in range(100):
            tick(3)
        shot(f"{tag}_dex")
        # open first entry if possible
        tap("a", 4, 40)
        for _ in range(80):
            tick(3)
        shot(f"{tag}_dex_entry")
        tap("b", 4, 16)
        tap("b", 4, 16)
    tap("b", 4, 16)
    tap("start", 4, 16)
    tick(20)


RESULTS = {}


def fail(msg):
    print("FAILED", msg, loc(), file=sys.stderr, flush=True)
    shot("fail_final")
    pb.stop()
    sys.exit(1)


def main():
    shot("slice1_01_title")
    print("title mash", flush=True)
    for i in range(80):
        pb.button("start", 4)
        tick(8)
        pb.button("a", 4)
        tick(12)
        if i in (15, 40):
            shot(f"slice1_02_title_{i}")

    print("new game / gender / clock / oak -> custom player name", flush=True)
    for i in range(45):
        if name_menu_visible():
            break
        pb.button("a", 4)
        tick(22)
        if i in (15, 30, 44):
            shot(f"slice1_03_oak_{i}")

    # Legacy preset-only pass (DOWN then A = 赤紅 / 青綠). The 新名字 grid
    # hang is fixed; play_slice1.py / run_slice1.sh type custom names on
    # the grid and are the authoritative slice-1 playthrough.
    if not pick_preset_down("slice1_03b_player"):
        fail("player preset")
    RESULTS["player_name"] = decode_name("wPlayerName")
    print("  player name:", RESULTS["player_name"], flush=True)

    # Advance to bedroom
    for i in range(250):
        if loc()[1] == MAP_REDS_HOUSE_2F and loc()[0] == GROUP_PALLET:
            print("  bedroom", loc(), flush=True)
            break
        if name_menu_visible() or naming_screen_visible():
            tick(10)
            continue
        pb.button("a", 4)
        tick(20)
        if i in (10, 40, 80, 150):
            shot(f"slice1_03c_after_name_{i}")
    else:
        fail("bedroom")

    tick(80)
    shot("slice1_04_bedroom")

    print("leave house", flush=True)
    if not walk_to(7, 0):
        # try standing anywhere then stairs
        walk_to(7, 3)
        walk_to(7, 0)
    hold("up", 24)
    if not wait_map(GROUP_PALLET, MAP_REDS_HOUSE_1F, timeout=400):
        fail("house 1F")
    tick(30)
    shot("slice1_05_house_1f")
    # door at 2,7 / 3,7 — avoid mom at 5,3
    if not walk_to(2, 7) and not walk_to(3, 7):
        fail("house door")
    hold("down", 24)
    if not wait_map(GROUP_PALLET, MAP_PALLET_TOWN, timeout=400):
        fail("pallet from house")
    tick(30)
    shot("slice1_06_pallet")

    print("Pallet -> Route 1 (Oak stop)", flush=True)
    if not walk_off("N", prefer_x=9):
        fail("pallet to route 1")
    shot("slice1_07_route1_oak")

    # Oak scene warps to lab; mash A but stop for menus
    print("Oak scene -> lab", flush=True)
    named_rival = False
    nicknamed = False
    for i in range(0, 9000, 8):
        if reset_to_title():
            fail("reset during oak/lab")
        if yes_no_visible() and not nicknamed:
            shot("slice1_08_nickname_prompt")
            # DOWN+A = 否. Give the menu time to settle so we do not pick 是
            # (this legacy pass keeps the default name).
            tick(30)
            tap("down", 8, 24)
            shot("slice1_08_nickname_no")
            tap("a", 4, 40)
            tick(20)
            if naming_screen_visible():
                fail("否 failed, nickname grid opened")
            nicknamed = True
            RESULTS["nickname"] = "skipped-grid"
            print("  skipped nickname grid (否)", flush=True)
            continue
        if name_menu_visible() and not named_rival:
            if not pick_preset_down("slice1_09_rival"):
                fail("rival preset")
            named_rival = True
            continue
        if naming_screen_visible():
            # legacy preset pass never opens the grid
            shot("fail_unexpected_naming_grid")
            fail("unexpected 新名字 grid (lab)")
        # After the nickname question, advance slowly so we do not confirm
        # 新名字 on the rival menu mid-draw.
        if mem("wPartyCount") and not named_rival:
            for _ in range(25):
                if name_menu_visible() or naming_screen_visible() or yes_no_visible():
                    break
                tick(2)
            if name_menu_visible() or naming_screen_visible() or yes_no_visible():
                continue
            pb.button("a", 1)
            tick(24)
            continue
        pb.button("a", 3)
        tick(8)
        if i % 800 == 0:
            print(f"  lab wait {i} loc={loc()} party={mem('wPartyCount')} yesno={yes_no_visible()} menu={name_menu_visible()} grid={naming_screen_visible()}", flush=True)
        if mem("wPartyCount") and loc()[1] == MAP_OAKS_LAB and named_rival and (nicknamed or i > 4000):
            # if nickname prompt already passed with 否 somehow, still proceed after a while
            tick(20)
            if not yes_no_visible() and not name_menu_visible() and not naming_screen_visible():
                if nicknamed or i > 5000:
                    break
    tick(40)
    shot("slice1_10_lab")
    print("  after lab intro", loc(), "party", mem("wPartyCount"), "nick", decode_name("wPartyMonNicknames"), "rival", decode_name("wRivalName"), flush=True)
    RESULTS["nickname"] = decode_name("wPartyMonNicknames")
    RESULTS["rival"] = decode_name("wRivalName")
    if not mem("wPartyCount"):
        fail("no pikachu")
    if not nicknamed:
        print("  WARN: nickname grid was not used (prompt missed?)", flush=True)

    print("leave lab", flush=True)
    for _ in range(6):
        hold("b", 8)
    # stand clear of auto-walk, go to door (4,11)/(5,11)
    if not walk_to(4, 11) and not walk_to(5, 11):
        fail("lab door")
    hold("down", 32)
    if not wait_map(GROUP_PALLET, MAP_PALLET_TOWN, timeout=400):
        fail("leave lab")
    tick(30)
    shot("slice1_11_pallet_follower")
    save_dbg("after_lab")

    print("Pallet -> Route 1 -> Viridian (joypad only)", flush=True)
    if not walk_off("N", prefer_x=9):
        fail("pallet to route1 (post-lab)")
    tick(20)
    shot("slice1_12_route1")
    if loc()[0:2] != (GROUP_PALLET, MAP_ROUTE_1):
        fail(f"expected Route 1, got {loc()}")
    if not walk_off("N", prefer_x=9):
        fail("route1 to viridian")
    tick(40)
    shot("slice1_13_viridian")
    g, n, x, y, _ = loc()
    if (g, n) != (GROUP_VIRIDIAN, MAP_VIRIDIAN_CITY):
        fail(f"expected Viridian, got {loc()}")
    print(f"  entered Viridian at ({x},{y})", flush=True)
    RESULTS["viridian_enter"] = (x, y)

    print("Viridian -> Route 1 -> Pallet (return trip)", flush=True)
    if not walk_off("S", prefer_x=28):
        fail("viridian back to route1")
    tick(20)
    shot("slice1_14_route1_southbound")
    if loc()[0:2] != (GROUP_PALLET, MAP_ROUTE_1):
        fail(f"expected Route 1 southbound, got {loc()}")
    if not walk_off("S", prefer_x=9):
        fail("route1 back to pallet")
    tick(30)
    shot("slice1_15_pallet_return")
    if loc()[0:2] != (GROUP_PALLET, MAP_PALLET_TOWN):
        fail(f"expected Pallet return, got {loc()}")
    print("  Pallet <-> Viridian round trip OK", loc(), flush=True)
    RESULTS["round_trip"] = True

    print("Pallet -> Viridian Mart (parcel)", flush=True)
    if not walk_off("N", prefer_x=9):
        fail("pallet to route1 for mart")
    if not walk_off("N", prefer_x=9):
        fail("route1 to viridian for mart")
    tick(30)
    shot("slice1_16_viridian_again")
    # Walk to mart door (29,19)
    vir = map_grid((GROUP_VIRIDIAN, MAP_VIRIDIAN_CITY))
    mart_targets = []
    for cand in [(29, 19), (29, 20), (28, 19), (30, 19), (28, 20), (30, 20)]:
        if 0 <= cand[0] < len(vir[0]) and 0 <= cand[1] < len(vir):
            mart_targets.append(cand)
    reached = False
    for cand in mart_targets:
        if walk_to(*cand, timeout_repath=6):
            reached = True
            break
    if not reached:
        fail("viridian mart door")
    hold("up", 32)
    if not wait_map(GROUP_VIRIDIAN, MAP_VIRIDIAN_MART, timeout=600, also_a=True):
        fail("enter mart")
    tick(20)
    shot("slice1_17_mart")
    # Auto parcel scene
    for i in range(0, 4000, 10):
        if loc()[1] != MAP_VIRIDIAN_MART:
            break
        pb.button("a", 3)
        tick(10)
        if i == 800:
            shot("slice1_17b_parcel_text")
    tick(20)
    shot("slice1_18_got_parcel")
    # Leave mart
    if loc()[1] == MAP_VIRIDIAN_MART:
        walk_to(3, 7)
        walk_to(2, 7)
        hold("down", 32)
    if not wait_map(GROUP_VIRIDIAN, MAP_VIRIDIAN_CITY, timeout=400):
        fail("leave mart")
    tick(20)
    print("  left mart with parcel", loc(), flush=True)

    print("Back to Oak with parcel", flush=True)
    if not walk_off("S", prefer_x=28):
        fail("viridian to route1 with parcel")
    if not walk_off("S", prefer_x=9):
        fail("route1 to pallet with parcel")
    tick(20)
    # Lab door (12, 11) — walk around fence, do not immediately up from spawn
    pal = map_grid((GROUP_PALLET, MAP_PALLET_TOWN))
    # go down/side first if we are standing on the lab door
    _, _, x, y, _ = loc()
    if (x, y) in ((12, 11), (13, 11), (12, 10)):
        hold("down", 24)
        hold("right", 16)
    lab_front = None
    for cand in [(12, 12), (13, 12), (12, 11), (13, 11), (11, 12)]:
        if 0 <= cand[0] < len(pal[0]) and 0 <= cand[1] < len(pal) and pal[cand[1]][cand[0]] in WALKABLE:
            if walk_to(*cand, timeout_repath=6):
                lab_front = cand
                break
    if lab_front is None:
        fail("lab entrance")
    if loc()[2:4] != (12, 11) and loc()[2:4] != (13, 11):
        # step onto door
        if not walk_to(12, 11) and not walk_to(13, 11):
            hold("up", 32)
    hold("up", 32)
    if not wait_map(GROUP_PALLET, MAP_OAKS_LAB, timeout=500):
        fail("reenter lab")
    tick(20)
    shot("slice1_19_lab_parcel")

    # Talk to Oak at (4,2) from (4,3)
    if not walk_to(4, 3) and not walk_to(5, 3) and not walk_to(3, 3):
        fail("approach oak")
    # Face Oak
    hold("up", 16)
    tap("a", 4, 20)
    for i in range(0, 6000, 10):
        if yes_no_visible():
            tap("a", 4, 16)  # confirm giving items if any
        pb.button("a", 3)
        tick(10)
        if i in (400, 1200, 2400):
            shot(f"slice1_20_oak_parcel_{i}")
        # After a long speech we should still be in the lab; stop when textbox is gone for a bit
        if i > 1500 and tile_at(0, 12) not in (0x79, 0x7A, 0x73, 0x74, 0x75, 0x76) and not yes_no_visible():
            # may still be mid-script; don't break too early
            pass
    tick(40)
    shot("slice1_21_got_dex")
    print("  after oak parcel talk", loc(), "party", mem("wPartyCount"), flush=True)

    # Menus: start / dex / party / pack
    print("open dex / party / pack", flush=True)
    open_start_and_shot("slice1_22", "dex")
    tick(20)
    open_start_and_shot("slice1_23", "party")
    tick(20)
    open_start_and_shot("slice1_24", "pack")
    tick(20)

    print("Leave lab, Viridian north gate", flush=True)
    for _ in range(4):
        hold("b", 8)
    if not walk_to(4, 11) and not walk_to(5, 11):
        fail("lab door after dex")
    hold("down", 32)
    if not wait_map(GROUP_PALLET, MAP_PALLET_TOWN, timeout=400):
        fail("leave lab after dex")
    if not walk_off("N", prefer_x=9):
        fail("to route1 for gate")
    if not walk_off("N", prefer_x=9):
        fail("to viridian for gate")
    tick(30)
    shot("slice1_25_viridian_gate_run")
    if not walk_off("N", prefer_x=17):
        fail("viridian north to route 2")
    tick(40)
    shot("slice1_26_route2")
    g, n, x, y, _ = loc()
    if (g, n) != (GROUP_VIRIDIAN, MAP_ROUTE_2):
        fail(f"expected Route 2 (north gate open), got {loc()}")
    RESULTS["north_gate"] = (x, y)
    print(f"  Route 2 entered at ({x},{y}) — north gate open", flush=True)

    # Save a couple more review shots under the official names
    shot("slice1_27_done")
    print("RESULTS", RESULTS, flush=True)
    print("OK slice 1 joypad verification complete", flush=True)
    pb.stop()


if __name__ == "__main__":
    main()
