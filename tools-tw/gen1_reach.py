#!/usr/bin/env python3
"""Reachability check for a converted Gen 1 map: which warps / objects / bg events can be
reached on foot from a start tile (ledges one-way, no Surf/Cut unless flags).
  gen1_reach.py Label tileset x y [--surf] [--cut]"""
import re, sys
from collections import deque
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]


def load(label, ts):
    blk = (ROOT / "maps/gen1" / f"{label}.blk").read_bytes()
    coll = [l.split(";")[0].replace("tilecoll", "").replace(",", " ").split()
            for l in (ROOT / f"data/tilesets/gen1_{ts}_collision.asm").read_text().splitlines() if "tilecoll" in l]
    return blk, coll


def grid(label, ts, w):
    blk, coll = load(label, ts)
    h = len(blk) // w
    g = [[None] * (w * 2) for _ in range(h * 2)]
    for by in range(h):
        for bx in range(w):
            c = coll[blk[by * w + bx]]
            for q in range(4):
                g[by * 2 + q // 2][bx * 2 + q % 2] = c[q]
    return g


def events(label):
    s = (ROOT / "maps/gen1" / f"{label}.asm").read_text()
    s = s.split("_MapEvents:")[1]
    ev = []
    for kind in ("warp_event", "bg_event", "object_event", "coord_event"):
        for m in re.finditer(rf"{kind}\s+(\d+),\s*(\d+),\s*([^\n]*)", s):
            ev.append((kind, int(m.group(1)), int(m.group(2)), m.group(3)[:60]))
    return ev


WALK = {"FLOOR", "TALL_GRASS", "DOOR", "STAIRCASE", "WARP_CARPET_UP", "WARP_CARPET_DOWN", "WARP_CARPET_LEFT",
        "WARP_CARPET_RIGHT", "LADDER", "CAVE", "PIT", "WARP_PANEL", "LONG_GRASS", "SHORT_GRASS", "ICE"}


def reach(label, ts, w, sx, sy, surf=False, cut=False, blocked=()):
    g = grid(label, ts, w)
    H, W = len(g), len(g[0])
    seen = {(sx, sy)}
    q = deque([(sx, sy)])
    D = {"UP": (0, -1), "DOWN": (0, 1), "LEFT": (-1, 0), "RIGHT": (1, 0)}
    while q:
        x, y = q.popleft()
        if g[y][x] in ("DOOR", "STAIRCASE") or (g[y][x] or "").startswith("WARP_CARPET"):
            if (x, y) != (sx, sy):
                continue  # stepping on a warp leaves the map
        for d, (dx, dy) in D.items():
            nx, ny = x + dx, y + dy
            if not (0 <= nx < W and 0 <= ny < H) or (nx, ny) in seen or (nx, ny) in blocked:
                continue
            c = g[ny][nx]
            ok = c in WALK or (surf and c == "WATER") or (cut and c == "CUT_TREE")
            if c and c.startswith("HOP_"):
                hop = c[4:]
                if hop == d:
                    nx2, ny2 = nx + dx, ny + dy
                    if (nx2, ny2) not in seen and 0 <= nx2 < W and 0 <= ny2 < H:
                        seen.add((nx2, ny2)); q.append((nx2, ny2))
                continue
            if ok:
                seen.add((nx, ny)); q.append((nx, ny))
    return seen, g


if __name__ == "__main__":
    a = sys.argv[1:]
    label, ts, x, y = a[0], a[1], int(a[2]), int(a[3])
    from mapdb import map_constants
    mc = map_constants()
    w = next(ww for k, (gg, nn, ww, hh) in mc.items() if k.replace("_", "") == label.upper().replace("_", ""))
    seen, g = reach(label, ts, w, x, y, "--surf" in a, "--cut" in a)
    for kind, ex, ey, rest in events(label):
        adj = any((ex + dx, ey + dy) in seen for dx, dy in ((0, 0), (1, 0), (-1, 0), (0, 1), (0, -1)))
        on = (ex, ey) in seen
        print(f"{'ON ' if on else ('ADJ' if adj else '-- ')} {kind:12} {ex:2},{ey:2} {rest}")
