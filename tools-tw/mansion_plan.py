#!/usr/bin/env python3
"""Plan a route through the Pokemon Mansion (one global switch flips doors on every floor)."""
from __future__ import annotations
import re
from collections import deque
import r1_mapinfo as mi
import silph_plan as sp
import gen1_reach

FLOORS = ["PokemonMansion1FGen1", "PokemonMansion2FGen1", "PokemonMansion3FGen1", "PokemonMansionB1FGen1"]


def _coll(label):
    import gen1_map
    ts = next(v[1] for v in gen1_map.MAPS.values() if v[0] == label)
    _, coll = gen1_reach.load(label, ts)
    return coll


def overrides(label, on):
    s = mi._src(label)
    m = re.search(r"SwitchCallback:\s*\n(.*?)endcallback\s*\n\.on\s*\n(.*?)endcallback", s, re.S)
    part = m[2] if on else m[1]
    return [(int(a), int(b), int(c, 16)) for a, b, c in re.findall(r"changeblock (\d+), (\d+), \$([0-9a-f]+)", part)]


def grid(label, on):
    g = [row[:] for row in sp.grid(label)]
    coll = _coll(label)
    for x, y, blk in overrides(label, on):
        c = coll[blk]
        bx, by = (x // 2) * 2, (y // 2) * 2
        for q in range(4):
            g[by + q // 2][bx + q % 2] = c[q]
    return g


def switches(label):
    return [(int(a), int(b)) for a, b in
            re.findall(r"bg_event\s+(\d+),\s*(\d+),\s*BGEVENT_UP,\s*\w*SwitchScript", mi._src(label))]


def holes(label):
    """coord_event holes: {(x, y): (dest_label, (dx, dy))}"""
    src = mi._src(label)
    out = {}
    for m in re.finditer(r"coord_event\s+(\d+),\s*(\d+),\s*-?\d+,\s*(\w+)", src):
        b = re.search(rf"^{m[3]}:\s*\n(.*?)^\S", src, re.M | re.S)
        w = re.search(r"warp (\w+), (\d+), (\d+)", b[1]) if b else None
        if w and sp.CONST2LAB.get(w[1]):
            out[(int(m[1]), int(m[2]))] = (sp.CONST2LAB[w[1]], (int(w[2]), int(w[3])))
    return out


def floor_reach(label, start, on):
    g = grid(label, on)
    warps = {(x, y): (d, i) for x, y, d, i in mi.warps(label)}
    for hxy, dest in holes(label).items():
        warps[hxy] = ("HOLE", dest)
    H, W = len(g), len(g[0])
    seen = {start: None}
    q = deque([start])
    while q:
        x, y = q.popleft()
        if (x, y) in warps and (x, y) != start:
            continue
        for dx, dy in ((0, -1), (0, 1), (-1, 0), (1, 0)):
            n = (x + dx, y + dy)
            if n in seen or not (0 <= n[0] < W and 0 <= n[1] < H):
                continue
            c = g[n[1]][n[0]]
            if c and c.startswith("HOP_"):
                continue
            if c in gen1_reach.WALK or n in warps:
                seen[n] = (x, y)
                q.append(n)
    return seen, warps


def plan(start_label, start_xy, on, goal_label, goal_xy):
    """[(action, label, xy, ...)]: ('walk', label, to) / ('warp', label, warp_xy, pre_xy) /
    ('switch', label, stand_xy). BFS over (floor, tile, switch)."""
    start = (start_label, start_xy, on)
    prev = {start: None}
    q = deque([start])
    while q:
        node = q.popleft()
        lab, xy, st = node
        seen, warps = floor_reach(lab, xy, st)
        if lab == goal_label:
            for dx, dy in ((0, 1), (0, -1), (1, 0), (-1, 0)):
                t = (goal_xy[0] + dx, goal_xy[1] + dy)
                if t in seen:
                    acts = [("walk", lab, t, path_to(seen, t))]
                    while prev[node]:
                        pnode, act = prev[node]
                        acts.append(act)
                        node = pnode
                    return acts[::-1]
        for wxy, (dconst, idx) in warps.items():
            if wxy not in seen or wxy == xy:
                continue
            if dconst == "HOLE":
                dlab, d = idx
                dconst = sp.LAB2CONST[dlab]
            else:
                if int(idx) < 1:
                    continue
                dlab = sp.CONST2LAB.get(dconst)
                if dlab not in FLOORS:
                    continue
                d = tuple(mi.warps(dlab)[int(idx) - 1][:2])
            nn = (dlab, d, st)
            if nn not in prev:
                prev[nn] = (node, ("warp", lab, wxy, path_to(seen, wxy), dconst))
                q.append(nn)
        for sx, sy in switches(lab):
            stand = (sx, sy + 1)
            if stand in seen:
                nn = (lab, stand, not st)
                if nn not in prev:
                    prev[nn] = (node, ("switch", lab, stand, path_to(seen, stand)))
                    q.append(nn)
    return None


def path_to(seen, t):
    p = [t]
    while seen[p[-1]] is not None:
        p.append(seen[p[-1]])
    return p[::-1]


if __name__ == "__main__":
    acts = plan("PokemonMansion1FGen1", (5, 26), False, "PokemonMansionB1FGen1", (5, 13))
    for a in acts or ["NO PLAN"]:
        print(a if isinstance(a, str) else (a[0], a[1], a[2], len(a[3])))
