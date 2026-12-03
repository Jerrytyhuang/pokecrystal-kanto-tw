#!/usr/bin/env python3
"""Append round-1 event flags into Crystal's unused event-flag gaps (NUM_EVENTS and the save
layout stay unchanged).  add_flags.py EVENT_A EVENT_B ...  (skips flags that already exist).
Fills the `; Unused: next N events` gaps in order, largest-first list below."""
import re, sys
from pathlib import Path
P = Path(__file__).resolve().parents[1] / "constants/event_flags.asm"
s = P.read_text()
todo = [e for e in sys.argv[1:] if not re.search(rf"\bconst {e}\b", s)]
for m in list(re.finditer(r"; Unused: next (\d+) events\n", s)):
    pass
while todo:
    gaps = [(m.start(), int(m.group(1)), m.group(0)) for m in re.finditer(r"; Unused: next (\d+) events\n", s) if int(m.group(1)) > 0]
    gaps = [g for g in gaps if g[1] >= 1]
    if not gaps:
        sys.exit("out of unused event flags!")
    # prefer the first gap with room (the round-1 block)
    pos, n, text = max(gaps, key=lambda g: g[1]) if False else next(g for g in sorted(gaps, key=lambda g: -g[1]))
    take, todo = todo[:n], todo[n:]
    s = s[:pos] + "".join(f"\tconst {e}\n" for e in take) + f"; Unused: next {n - len(take)} events\n" + s[pos + len(text):]
P.write_text(s)
print("free:", [int(x) for x in re.findall(r"; Unused: next (\d+) events", s)])
