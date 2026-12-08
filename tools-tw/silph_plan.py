#!/usr/bin/env python3
"""Plan routes through Silph Co (stairs, teleport pads, card-key doors) for the round-1 harness.
  silph_plan.py  -> prints the floor/warp sequences used by play_round1.seg14_*"""
from __future__ import annotations
import re
from collections import deque
from pathlib import Path
import r1_mapinfo as mi
import gen1_reach, gen1_map
from mapdb import map_constants
ROOT = Path(__file__).resolve().parents[1]
MC = map_constants()
LINES = [l.split() for l in (ROOT / "tools-tw/round1_maps.txt").read_text().splitlines()
         if l.strip() and not l.startswith("#") and len(l.split()) > 3]
CONST2LAB = {}
for t in LINES:
    CONST2LAB[t[2]] = t[1]
    if t[0] == "variant":
        CONST2LAB.setdefault(t[3], t[1])
LAB2CONST = {t[1]: t[2] for t in LINES}


def grid(label):
    ts = next(v[1] for v in gen1_map.MAPS.values() if v[0] == label)
    return gen1_reach.grid(label, ts, MC[LAB2CONST[label]][2])


def doors(label):
    """{door script: [tiles]} from the bg_events named *DoorNScript."""
    out = {}
    for m in re.finditer(r"bg_event\s+(\d+),\s*(\d+),\s*BGEVENT_READ,\s*(\w*Door\d+Script)", mi._src(label)):
        out.setdefault(m[3], []).append((int(m[1]), int(m[2])))
    return out


# Tiles kept off every route: 5F's x=28 column is one tile wide and the Rocket at (28, 4) (faces
# up, sight 3) walks into it to battle and then plugs it for good; the Card Key is reached from
# the 9F pad instead and that Rocket is left alone (optional).
AVOID = {"SilphCo5FGen1": {(28, 1), (28, 2), (28, 3)}}
SKIP_TRAINERS = {("SilphCo5FGen1", 28, 4)}


def floor_reach(label, start, opened):
    g = grid(label)
    warps = {(x, y): (d, i) for x, y, d, i in mi.warps(label)}
    blocked = set(AVOID.get(label, ()))
    # people stand where they are (a beaten trainer still blocks); Pikachu and item balls don't
    blocked |= {(o["x"], o["y"]) for o in mi.objects(label)
                if o["sprite"] != "SPRITE_PIKACHU" and o["type"] != "OBJECTTYPE_ITEMBALL"}
    for name, tiles in doors(label).items():
        if (label, name) not in opened:
            blocked |= set(tiles)
    H, W = len(g), len(g[0])
    seen = {start: None}
    q = deque([start])
    while q:
        x, y = q.popleft()
        if (x, y) in warps and (x, y) != start:
            continue
        for dx, dy in ((0, -1), (0, 1), (-1, 0), (1, 0)):
            n = (x + dx, y + dy)
            if n in seen or n in blocked or not (0 <= n[0] < W and 0 <= n[1] < H):
                continue
            if g[n[1]][n[0]] in gen1_reach.WALK or n in warps:
                seen[n] = (x, y)
                q.append(n)
    return seen, warps


def plan(start_label, start_xy, goal, opened=frozenset(), avoid_floors=(), prefix="SilphCo"):
    """BFS over (floor, tile) via warps. goal(label, seen) -> target tile or None.
    Returns [(label, warp_xy, dest_label)] and the final (label, target)."""
    q = deque([(start_label, start_xy, [])])
    done = set()
    while q:
        lab, xy, path = q.popleft()
        if (lab, xy) in done:
            continue
        done.add((lab, xy))
        seen, warps = floor_reach(lab, xy, opened)
        t = goal(lab, seen)
        if t:
            return path, (lab, t)
        for wxy, (dconst, idx) in warps.items():
            if wxy not in seen or wxy == xy or int(idx) < 1:
                continue
            dlab = CONST2LAB.get(dconst)
            if not dlab or not dlab.startswith(prefix) or dlab in avoid_floors:
                continue
            dx, dy, _, _ = mi.warps(dlab)[int(idx) - 1]
            q.append((dlab, (dx, dy), path + [(lab, wxy, dlab)]))
    return None, None


def adj_goal(label, xy):
    def g(lab, seen):
        if lab != label:
            return None
        for dx, dy in ((0, 1), (0, -1), (1, 0), (-1, 0)):
            if (xy[0] + dx, xy[1] + dy) in seen:
                return (xy[0] + dx, xy[1] + dy)
    return g


def all_doors():
    return frozenset((lab, d) for lab in CONST2LAB.values() if lab.startswith("SilphCo") for d in doors(lab))


if __name__ == "__main__":
    p, end = plan("SilphCo1FGen1", (10, 16), adj_goal("SilphCo5FGen1", (21, 16)))
    print("card key:", p, end)
    p, end = plan(end[0], end[1], adj_goal("SilphCo7FGen1", (3, 7)), opened=all_doors())
    print("rival 7F:", p, end)
    p, end = plan("SilphCo7FGen1", (3, 4), adj_goal("SilphCo11FGen1", (6, 9)), opened=all_doors())
    print("giovanni:", p, end)


def leg_doors(label, start, target, opened=None):
    """Doors crossed (in order) on the shortest path from start to target with all doors open:
    [(script, stand_tile, face)] where stand_tile is the last tile before the door."""
    seen, _ = floor_reach(label, start, all_doors() if opened is None else opened)
    if target not in seen:
        return None
    path = [target]
    while seen[path[-1]] is not None:
        path.append(seen[path[-1]])
    path.reverse()
    dmap = {t: n for n, ts in doors(label).items() for t in ts}
    out = []
    for a, b in zip(path, path[1:]):
        if b in dmap and a not in dmap and dmap[b] not in [o[0] for o in out]:
            face = {(0, -1): "up", (0, 1): "down", (-1, 0): "left", (1, 0): "right"}[(b[0] - a[0], b[1] - a[1])]
            out.append((dmap[b], a, face))
    return out


def route(start_label, start_xy, goal_label, goal_xy, opened, prefix="SilphCo"):
    """Full route: [(label, from_xy, to_xy(warp or target), doors, dest_label)]."""
    p, end = plan(start_label, start_xy, adj_goal(goal_label, goal_xy), opened=opened, prefix=prefix)
    if p is None:
        return None
    legs = []
    lab, xy = start_label, start_xy
    for flab, wxy, dlab in p:
        legs.append((flab, xy, wxy, leg_doors(flab, xy, wxy, opened), dlab))
        i = next(k for k, w in enumerate(mi.warps(flab)) if (w[0], w[1]) == wxy)
        dconst, idx = mi.warps(flab)[i][2], int(mi.warps(flab)[i][3])
        xy = tuple(mi.warps(dlab)[idx - 1][:2])
        lab = dlab
    legs.append((end[0], xy, end[1], leg_doors(end[0], xy, end[1], opened), None))
    return legs


def door_flags(label):
    """{door script: event flag set when it is opened}"""
    s = mi._src(label)
    out = {}
    for name in doors(label):
        m = re.search(rf"^{name}:\s*\n(.*?)^\S", s, re.M | re.S)
        f = re.search(r"setevent (\w+)", m[1]) if m else None
        if f:
            out[name] = f[1]
    return out


def leg_path(label, start, target, opened):
    seen, _ = floor_reach(label, start, opened)
    if target not in seen:
        return None
    path = [target]
    while seen[path[-1]] is not None:
        path.append(seen[path[-1]])
    return path[::-1]
