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
