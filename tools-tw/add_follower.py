#!/usr/bin/env python3
"""Give Crystal maps the follower Pikachu object (engine/overworld/map_setup.asm moves it onto
the player on every map setup).  add_follower.py MapName ...  (idempotent)"""
import re, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
LINE = ("\tobject_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, "
        "OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU\n")
for name in sys.argv[1:]:
    p = ROOT / "maps" / f"{name}.asm"
    s = p.read_text(encoding="utf-8")
    if "FollowerPikachuScript" in s:
        continue
    i = s.index("\tdef_object_events\n")
    j = s.find("\n\n", i)
    j = len(s.rstrip("\n")) if j < 0 else j
    n = len(re.findall(r"^\s*object_event", s[i:j], re.M))
    assert n < 15, f"{name}: {n} objects"
    s = s[:j] + "\n" + LINE.rstrip("\n") + s[j:]
    p.write_text(s, encoding="utf-8")
    print("follower added:", name, n + 1, "objects")
