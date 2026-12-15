#!/usr/bin/env python3
"""Save every LCD frame in [F1, F2] (pb.frame_count) while replaying one M4 segment.
usage: frames_m4seg.py SEG F1 F2 OUTDIR   (KTW_ROM / KTW_STATES / KTW_SHOTS as for play_round2_m4.py)"""
import sys, os
import play_round2_m4 as m4
from play_slice2 import v, pb
seg, F1, F2, out = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), sys.argv[4]
os.makedirs(out, exist_ok=True)
_orig = v.tick
def tick(n=1):
    for _ in range(n):
        _orig(1)
        f = pb.frame_count
        if F1 <= f <= F2:
            pb.screen.image.save(f"{out}/{f:05d}.png")
v.tick = tick
getattr(m4, seg)()
