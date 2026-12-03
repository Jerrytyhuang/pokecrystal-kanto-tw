#!/usr/bin/env python3
"""Spinner-aware path search for the Gen 1 Rocket Hideout maps (harness + offline check).
Spinner tiles come from maps/gen1/src/<Label>.spin (tools-tw/gen_spinners.py): stepping onto one
slides the player along Yellow's path to its end tile.
  spinner_path.py Label sx sy tx ty     (offline: prints the step list)"""
import re, sys
from collections import deque
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
D = {"UP": (0, -1), "DOWN": (0, 1), "LEFT": (-1, 0), "RIGHT": (1, 0)}


def spinners(label):
    p = ROOT / f"maps/gen1/src/{label}.spin"
    if not p.exists():
        return {}
    s = p.read_text()
    moves = {}
    for m in re.finditer(r"^(\w+SpinMove\w+):\n((?:\tslide_step \w+\n)+)", s, re.M):
        moves[m.group(1).replace("SpinMove", "Spin")] = re.findall(r"slide_step (\w+)", m.group(2))
    out = {}
    for x, y, scr in re.findall(r"coord_event\s+(\d+),\s*(\d+),\s*-1,\s*(\w+)", s):
        x, y = int(x), int(y)
        cx, cy = x, y
        for d in moves[scr]:
            cx += D[d][0]; cy += D[d][1]
        out[(x, y)] = (cx, cy)
    return out


def solve(walkable, spin, start, goal, blocked=()):
    """walkable(x, y) -> bool.  Returns a list of (direction, landing) steps or None."""
    prev = {start: None}
    q = deque([start])
    while q:
        cur = q.popleft()
        if cur == goal:
            steps = []
            while prev[cur] is not None:
                p, d = prev[cur]
                steps.append((d, cur))
                cur = p
            return steps[::-1]
        for d, (dx, dy) in D.items():
            n = (cur[0] + dx, cur[1] + dy)
            if n in blocked or not walkable(*n):
                continue
            land = spin.get(n, n)
            if land not in prev:
                prev[land] = (cur, d)
                q.append(land)
    return None


if __name__ == "__main__":
    import gen1_reach as r
    label, sx, sy, tx, ty = sys.argv[1], *map(int, sys.argv[2:6])
    g = r.grid(label, "facility", 15)
    W = {"FLOOR", "STAIRCASE"}
    ok = lambda x, y: 0 <= y < len(g) and 0 <= x < len(g[0]) and g[y][x] == "FLOOR" or (x, y) == (tx, ty)
    st = solve(ok, spinners(label), (sx, sy), (tx, ty))
    print(len(st) if st else None, st)
