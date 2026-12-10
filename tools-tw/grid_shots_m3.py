#!/usr/bin/env python3
"""Re-run one play_round2 segment from the chain's checkpoints and also shoot the textbox the
moment a given line appears (for the M3 overview grid).  Joypad input only, same segment code.
usage: grid_shots_m3.py SEGMENT 'substring=shotname' ..."""
import sys
import play_round2 as r2
import play_slice2 as s2
import play_slice1 as p1
seg, hooks = sys.argv[1], dict(a.split("=", 1) for a in sys.argv[2:])
done = set()
orig = p1.note_dialogue
def hooked(tag):
    orig(tag)
    txt = "".join(r.strip() for r in p1.screen_text()[-4:])
    for sub, name in hooks.items():
        if sub in txt and name not in done:
            done.add(name); p1.v.shot(name)
p1.note_dialogue = hooked
s2.note_dialogue = hooked
getattr(r2, seg)()
print("  STATS", s2.STATS)
print("  hooks hit:", sorted(done))
for line, tag in s2.DIALOGUE.items():
    print(f"  [dialogue {tag}] {line}")
