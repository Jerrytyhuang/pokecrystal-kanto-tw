#!/usr/bin/env python3
"""Print a draft MapEvents block for a converted Gen 1 map (from its skeleton).
  gen1_events_draft.py Label PREFIX
Trainers become OBJECTTYPE_TRAINER objects named Trainer<PREFIX><n> with the Yellow sight
range; items become itemballs; others OBJECTTYPE_SCRIPT <PREFIX><Name>Script."""
import re, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
Y = Path("/workspace/pokeyellow-zh")
label, pre = sys.argv[1], sys.argv[2]
sk = (ROOT / "tools-tw/gen1_skeletons" / f"{label}.txt").read_text()
g1 = re.match(r"; (\w+) ->", sk).group(1)
scr = (Y / "scripts" / f"{g1}.asm").read_text() if (Y / "scripts" / f"{g1}.asm").exists() else ""
ranges = [int(m) for m in re.findall(r"trainer EVENT_\w+,\s*(\d+)", scr)]
MOVE = {("STAY", "DOWN"): "STANDING_DOWN", ("STAY", "UP"): "STANDING_UP", ("STAY", "LEFT"): "STANDING_LEFT",
        ("STAY", "RIGHT"): "STANDING_RIGHT", ("STAY", "NONE"): "STILL", ("WALK", "ANY_DIR"): "WANDER",
        ("WALK", "LEFT_RIGHT"): "WALK_LEFT_RIGHT", ("WALK", "UP_DOWN"): "WALK_UP_DOWN"}
print("\tdef_warp_events")
for t in re.findall(r"^warp \((.*)\)", sk, re.M):
    a = [x.strip("' ") for x in t.split(",")]
    print(f"\twarp_event {a[0]:>2}, {a[1]:>2}, {a[2]}, {a[3]}")
print("\n\tdef_coord_events\n\n\tdef_bg_events")
for t in re.findall(r"^bg \((.*)\)", sk, re.M):
    a = [x.strip("' ") for x in t.split(",")]
    print(f"\tbg_event {a[0]:>2}, {a[1]:>2}, BGEVENT_READ, {pre}{a[2].split('_',2)[-1].title().replace('_','')}")
print("\n\tdef_object_events")
ti = 0
for t in re.findall(r"^obj \((.*)\)", sk, re.M):
    a = [x.strip("' ") for x in t.split(",")]
    x, y, spr, mv, d, txt = a[:6]
    m = "SPRITEMOVEDATA_" + MOVE.get((mv, d), "STANDING_DOWN")
    nm = pre + txt.split("_", 2)[-1].title().replace("_", "")
    if len(a) >= 8 and a[6].startswith("OPP_"):
        r = ranges[ti] if ti < len(ranges) else 3; ti += 1
        print(f"\tobject_event {x:>2}, {y:>2}, {spr}, {m}, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, {r}, Trainer{nm}, -1 ; {a[6]} {a[7]}")
    elif len(a) == 7:
        print(f"\tobject_event {x:>2}, {y:>2}, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, {nm}, EVENT_{nm.upper()} ; {a[6]}")
    else:
        print(f"\tobject_event {x:>2}, {y:>2}, {spr}, {m}, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, {nm}Script, -1")
print("\tobject_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU")
