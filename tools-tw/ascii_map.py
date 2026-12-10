#!/usr/bin/env python3
"""Print a map's collision grid (verify_slice1.map_grid) with warps/objects: ascii_map.py MAP_CONST [era]"""
import sys, re
from pathlib import Path
src = (Path(__file__).parent / "verify_slice1.py").read_text()
src = src[:src.index("from pyboy import PyBoy")]
g = {"__name__": "ascii_map", "__file__": str(Path(__file__).parent / "verify_slice1.py")}
exec(compile(src, "verify_slice1_head", "exec"), g)
import mapdb
const = sys.argv[1]
mc = mapdb.map_constants()
grp, num, w, h = mc[const]
grid = g["map_grid"]((grp, num))
sym = {}
for y, row in enumerate(grid):
    line = ""
    for x, t in enumerate(row):
        c = {"FLOOR": ".", "WALL": "#", "WATER": "~", "GRASS": ",", "TALL_GRASS": ",", "LONG_GRASS": ","}.get(t)
        if c is None:
            c = sym.setdefault(t, "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"[len(sym) % 52])
        line += c
    print(f"{y:3d} {line}")
print({v: k for k, v in sym.items()})
