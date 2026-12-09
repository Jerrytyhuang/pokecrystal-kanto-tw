#!/usr/bin/env python3
"""Yellow Rocket Hideout spinner tiles -> Crystal coord_events + player movements.
Reads pret pokeyellow scripts/RocketHideoutB{2,3}F.asm (map_coord_movement x, y, list; lists are
played from the end backwards) and writes maps/gen1/src/<Label>.spin (included by gen1_src via
the SPINNERS marker). Checks every start tile is an arrow tile and every stop tile is not."""
import re, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
Y = Path("/workspace/pokeyellow-zh")
ARROWS = {0x20, 0x21, 0x30, 0x31}
DIRS = {"PAD_UP": ("UP", 0, -1), "PAD_DOWN": ("DOWN", 0, 1), "PAD_LEFT": ("LEFT", -1, 0), "PAD_RIGHT": ("RIGHT", 1, 0)}


def tile(blk, bst, w, x, y):
    b = blk[(y // 2) * w + x // 2]
    return bst[b * 16 + ((y % 2) * 2 + 1) * 4 + (x % 2) * 2]


def gen(ymap, label, prefix, w):
    s = (Y / f"scripts/{ymap}.asm").read_text()
    coords = re.findall(r"map_coord_movement\s+(\d+),\s*(\d+),\s*(\w+)", s)
    lists = {}
    for m in re.finditer(r"^(\w+ArrowMovement\d+):\n((?:\s+db .*\n)+)", s, re.M):
        steps = re.findall(r"db (PAD_\w+), (\d+)", m.group(2))
        lists[m.group(1)] = list(reversed([(d, int(n)) for d, n in steps]))
    blk = (Y / f"maps/{ymap}.blk").read_bytes()
    bst = (Y / "gfx/blocksets/facility.bst").read_bytes()
    out, movs, bad = [], {}, []
    for x, y, name in coords:
        x, y = int(x), int(y)
        if tile(blk, bst, w, x, y) not in ARROWS:
            bad.append(f"start {x},{y} tile {tile(blk, bst, w, x, y):02x}")
        cx, cy = x, y
        for d, n in lists[name]:
            _, dx, dy = DIRS[d]
            cx += dx * n; cy += dy * n
        if tile(blk, bst, w, cx, cy) in ARROWS:
            bad.append(f"{x},{y} stops on arrow {cx},{cy}")
        out.append(f"\tcoord_event {x:2d}, {y:2d}, -1, {prefix}Spin{name.split('Movement')[-1]}")
        movs[name] = lists[name]
    scr = []
    for name, steps in movs.items():
        n = name.split("Movement")[-1]
        scr.append(f"{prefix}Spin{n}:\n\tplaysound SFX_SQUEAK\n\tapplymovement PLAYER, {prefix}SpinMove{n}\n\tend\n")
        scr.append(f"{prefix}SpinMove{n}:")
        for d, k in steps:
            scr += [f"\tslide_step {DIRS[d][0]}"] * k
        scr.append("\tstep_end\n")
    (ROOT / f"maps/gen1/src/{label}.spin").write_text("\n".join(scr) + "\n;;COORDS\n" + "\n".join(out) + "\n")
    return bad


def gen_viridian():
    """Viridian Gym: one (direction, count) per arrow tile."""
    s = (Y / "scripts/ViridianGym.asm").read_text()
    coords = re.findall(r"map_coord_movement\s+(\d+),\s*(\d+),\s*ViridianGymArrowMovement(\d+)", s)
    lists = {m.group(1): (m.group(2), int(m.group(3))) for m in
             re.finditer(r"^ViridianGymArrowMovement(\d+):\n\s+db (PAD_\w+), (\d+)", s, re.M)}
    scr, out = [], []
    for x, y, n in coords:
        out.append(f"\tcoord_event {int(x):2d}, {int(y):2d}, -1, ViridianGymSpin{n}")
        d, k = lists[n]
        scr.append(f"ViridianGymSpin{n}:\n\tplaysound SFX_SQUEAK\n\tapplymovement PLAYER, ViridianGymSpinMove{n}\n\tend\n")
        scr.append(f"ViridianGymSpinMove{n}:")
        scr += [f"\tslide_step {DIRS[d][0]}"] * k
        scr.append("\tstep_end\n")
    (ROOT / "maps/gen1/src/ViridianGymGen1.spin").write_text("\n".join(scr) + "\n;;COORDS\n" + "\n".join(out) + "\n")


gen_viridian()
bad = gen("RocketHideoutB2F", "RocketHideoutB2FGen1", "HideoutB2F", 15) + \
      gen("RocketHideoutB3F", "RocketHideoutB3FGen1", "HideoutB3F", 15)
print("\n".join(bad) or "spinners OK")
sys.exit(1 if bad else 0)
