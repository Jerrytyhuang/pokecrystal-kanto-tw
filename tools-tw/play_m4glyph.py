#!/usr/bin/env python3
"""M4 glyph / palette watch: replays M4 segments (play_round2_m4.py, real joypad input, from the
checkpoints of a run_round2_m4.sh chain in KTW_STATES) with the per-frame LCD watcher of
play_r2glyph.py on (swap / badkey / pal7 / bankmiss).  usage: play_m4glyph.py SEG [SEG...]"""
from __future__ import annotations
import sys
import play_r2glyph as g            # patches v.tick with the watcher
import play_round2_m4 as m4
from play_slice2 import log

total = {}
for seg in sys.argv[1:]:
    g.EV.clear(); g._state.clear(); g._on[0] = True
    getattr(m4, seg)()
    g._on[0] = False
    k = g.report(f"M4 {seg}")
    for a, b in k.items():
        total[a] = total.get(a, 0) + b
log(f"M4 glyph watch total: {total}")
