#!/usr/bin/env python3
"""Read a built map's events (maps/gen1/<Label>.asm or maps/<Label>.asm) for the round-1 harness:
warps, objects and the trainer objects with their party const and beaten flag."""
from __future__ import annotations
import re, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]


def _src(label):
    for p in (ROOT / "maps/gen1" / f"{label}.asm", ROOT / "maps" / f"{label}.asm"):
        if p.exists():
            return p.read_text(encoding="utf-8")
    raise FileNotFoundError(label)


def warps(label):
    return [(int(m[1]), int(m[2]), m[3], m[4]) for m in
            re.finditer(r"^\s*warp_event\s+(\d+),\s*(\d+),\s*(\w+),\s*(-?\d+)", _src(label), re.M)]


def objects(label):
    out = []
    for m in re.finditer(r"^\s*object_event\s+(\d+),\s*(\d+),\s*(\w+),[^\n]*?(OBJECTTYPE_\w+),\s*(\d+),\s*(\w+),\s*(\S+)",
                         _src(label), re.M):
        out.append(dict(x=int(m[1]), y=int(m[2]), sprite=m[3], type=m[4], range=int(m[5]), script=m[6], flag=m[7]))
    return out


def trainers(label):
    """[(x, y, party_const, beaten_flag)] in object order."""
    s = _src(label)
    out = []
    for o in objects(label):
        if o["type"] != "OBJECTTYPE_TRAINER":
            continue
        m = re.search(rf"^{re.escape(o['script'])}:\s*\n\s*trainer\s+\w+,\s*(\w+),\s*(\w+)", s, re.M)
        if m:
            out.append((o["x"], o["y"], m[1], m[2]))
    return out


if __name__ == "__main__":
    for lab in sys.argv[1:]:
        print(lab, "warps", warps(lab))
        print(lab, "trainers", trainers(lab))


def reach(label, x, y, surf=False, cut=False):
    """Tiles reachable on foot from (x, y) on a Gen 1 map (gen1_reach rules)."""
    import gen1_reach, gen1_map
    from mapdb import map_constants
    const = next(l.split()[2] for l in (ROOT / "tools-tw/round1_maps.txt").read_text().splitlines()
                 if not l.startswith("#") and len(l.split()) > 2 and l.split()[1] == label)
    ts = next(v[1] for v in gen1_map.MAPS.values() if v[0] == label)
    w = map_constants()[const][2]
    return gen1_reach.reach(label, ts, w, x, y, surf=surf, cut=cut)[0]


def reachable_trainers(label, x, y, surf=False, cut=False):
    seen = reach(label, x, y, surf=surf, cut=cut)
    return [t for t in trainers(label)
            if any((t[0] + dx, t[1] + dy) in seen for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)))]
