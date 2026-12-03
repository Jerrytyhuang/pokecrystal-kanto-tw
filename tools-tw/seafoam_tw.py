#!/usr/bin/env python3
"""Round 1: Seafoam Islands 1F-B4F (zh-TW). Layout/warps/boulders/holes from pret/pokeyellow
(data/maps/objects/SeafoamIslands*.asm, scripts/SeafoamIslands*.asm, special_warps.asm).
Boulders are Crystal Strength boulders; holes are inert warp_events (so CMDQUEUE_STONETABLE sees a
boulder on them) plus coord_events that drop the player to the floor below (Yellow's dungeon warps).
A boulder that falls is gone on its floor and shows up on the floor below (Yellow's toggles).
Not simulated: the strong currents on B3F/B4F."""
import re, subprocess, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
T = ROOT / "tools-tw"
FL = ["1F", "B1F", "B2F", "B3F", "B4F"]
HOLES = {"1F": [(17, 6), (24, 6)], "B1F": [(18, 6), (23, 6)], "B2F": [(19, 6), (22, 6)], "B3F": [(3, 16), (6, 16)]}
LAND = {"1F": [(18, 7), (23, 7)], "B1F": [(19, 7), (22, 7)], "B2F": [(18, 7), (19, 7)], "B3F": [(4, 14), (5, 14)]}
# pushable boulders per floor (x, y); "fallen" boulders that appear from the floor above use
# index k = hole k of the floor above.
PUSH = {"1F": [(18, 10), (26, 7)], "B1F": [(17, 6), (22, 6)], "B2F": [(18, 6), (23, 6)],
        "B3F": [(5, 14), (3, 15), (8, 14), (9, 14)], "B4F": []}
STATIC = {"B3F": [(18, 6), (19, 6)], "B4F": [(4, 15), (5, 15)]}   # shown when the hole above is filled
FROM_ABOVE = {"B1F": "1F", "B2F": "B1F"}   # pushable boulders that only exist after falling from above
STATIC_FROM = {"B3F": "B2F", "B4F": "B3F"}

def flag_d(f, h): return f"EVENT_SEAFOAM_{f}_HOLE{h}_FILLED_G1"
def flag_g(f, k): return f"EVENT_SEAFOAM_{f}_BOULDER{k}_GONE_G1"
def flag_h(f, k): return f"EVENT_SEAFOAM_{f}_BOULDER{k}_HIDDEN_G1"
def flag_s(f, k): return f"EVENT_SEAFOAM_{f}_STATIC{k}_HIDDEN_G1"
NEXT = {"1F": "B1F", "B1F": "B2F", "B2F": "B3F", "B3F": "B4F"}
MAPC = {f: f"SEAFOAM_ISLANDS_{f}_G1" for f in FL}

def draft_warps(f):
    s = (T / "drafts" / f"SeafoamIslands{f}Gen1.src").read_text()
    return re.findall(r"^\twarp_event.*$", s, re.M)

def build(f):
    P = f"Seafoam{f}G1"
    lab = f"SeafoamIslands{f}Gen1"
    flags = []
    consts, objs, scripts, texts = [], [], [], []
    warps = draft_warps(f)
    if f == "1F":
        warps = [w.replace("LAST_MAP, 1 ; TODO dest", "ROUTE_20, 1").replace("LAST_MAP, 2 ; TODO dest", "ROUTE_20, 2") for w in warps]
    hole_idx = []
    base_dest = {g: len(draft_warps(g)) for g in FL}
    for h, (x, y) in enumerate(HOLES.get(f, []), 1):
        nxt = NEXT[f]
        warps.append(f"\twarp_event {x:2}, {y:2}, {MAPC[nxt]}, {base_dest[nxt] + 2 + h} ; hole {h} (pit)")
        hole_idx.append(len(warps))
    prev = {v: k for k, v in NEXT.items()}.get(f)
    if prev:
        while len(warps) < base_dest[f] + 2:
            warps.append(f"\twarp_event  0,  0, {MAPC[f]}, 1 ; (padding)")
        for h, (x, y) in enumerate(LAND[prev], 1):
            warps.append(f"\twarp_event {x:2}, {y:2}, {MAPC[f]}, 1 ; landing from hole {h} above (floor: inert)")
    # objects
    for k, (x, y) in enumerate(PUSH[f], 1):
        c = f"{P.upper()}_BOULDER{k}"
        consts.append(c)
        if f in FROM_ABOVE:
            hf = flag_h(f, k); flags.append(hf)
        else:
            hf = flag_g(f, k)
        flags.append(flag_g(f, k))
        objs.append(f"\tobject_event {x:2}, {y:2}, SPRITE_BOULDER, SPRITEMOVEDATA_STRENGTH_BOULDER, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, {P}BoulderScript, {hf}")
    for k, (x, y) in enumerate(STATIC.get(f, []), 1):
        c = f"{P.upper()}_STATIC{k}"
        consts.append(c)
        flags.append(flag_s(f, k))
        objs.append(f"\tobject_event {x:2}, {y:2}, SPRITE_BOULDER, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, {P}StaticBoulderScript, {flag_s(f, k)}")
    callbacks, coords, bgs = [], [], []
    # visibility callback
    vis = []
    if f in FROM_ABOVE:
        up = FROM_ABOVE[f]
        for k in range(1, len(PUSH[f]) + 1):
            vis += [f"\tsetevent {flag_h(f, k)}", f"\tcheckevent {flag_g(f, k)}", f"\tiftrue .done{k}",
                    f"\tcheckevent {flag_d(up, k)}", f"\tiffalse .done{k}", f"\tclearevent {flag_h(f, k)}", f".done{k}"]
    if f in STATIC_FROM:
        up = STATIC_FROM[f]
        for k in range(1, len(STATIC[f]) + 1):
            vis += [f"\tsetevent {flag_s(f, k)}", f"\tcheckevent {flag_d(up, k)}", f"\tiffalse .sdone{k}",
                    f"\tclearevent {flag_s(f, k)}", f".sdone{k}"]
    if vis:
        callbacks.append(f"\tcallback MAPCALLBACK_OBJECTS, {P}BouldersCallback")
        scripts += [f"{P}BouldersCallback:"] + vis + ["\tendcallback", ""]
    if f in HOLES:
        callbacks.append(f"\tcallback MAPCALLBACK_CMDQUEUE, {P}StoneTableCallback")
        scripts += [f"{P}StoneTableCallback:", f"\twritecmdqueue .CommandQueue", "\tendcallback", "",
                    ".CommandQueue:", "\tcmdqueue CMDQUEUE_STONETABLE, .StoneTable", "", ".StoneTable:"]
        for k in range(1, len(PUSH[f]) + 1):
            for h in (1, 2):
                scripts.append(f"\tstonetable {hole_idx[h - 1]}, {P.upper()}_BOULDER{k}, .Fall{k}_{h}")
        scripts += ["\tdb -1 ; end", ""]
        for k in range(1, len(PUSH[f]) + 1):
            for h in (1, 2):
                scripts += [f".Fall{k}_{h}:", f"\tdisappear {P.upper()}_BOULDER{k}", f"\tsetevent {flag_g(f, k)}"]
                if f in FROM_ABOVE:
                    scripts.append(f"\tsetevent {flag_h(f, k)}")
                scripts += [f"\tsetevent {flag_d(f, h)}", "\tsjump .Finish"]
        scripts += [".Finish:", "\tpause 30", "\tplaysound SFX_STRENGTH", "\tearthquake 80",
                    "\topentext", f"\twritetext {P}BoulderFellText", "\twaitbutton", "\tclosetext", "\tend", ""]
        texts.append(f"T {P}BoulderFellText: 巨石掉進/洞裡了！")
        for h, (x, y) in enumerate(HOLES[f], 1):
            lx, ly = LAND[f][h - 1]
            scripts += [f"{P}Hole{h}Script:", "\tplaysound SFX_KINESIS", f"\twarp {MAPC[NEXT[f]]}, {lx}, {ly}", "\tend", ""]
        for h in (1, 2):
            flags.append(flag_d(f, h))
    scripts += [f"{P}BoulderScript:", "\tjumpstd StrengthBoulderScript", "",
                f"{P}StaticBoulderScript:", f"\tjumptext {P}StaticBoulderText", ""]
    texts.append(f"T {P}StaticBoulderText: 巨石擋住了/水流。")
    if f == "B4F":
        consts.append("SEAFOAMB4FG1_ARTICUNO")
        flags.append("EVENT_BEAT_ARTICUNO_G1")
        objs.append("\tobject_event  6,  1, SPRITE_BIRD, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, SeafoamB4FG1ArticunoScript, EVENT_BEAT_ARTICUNO_G1")
        scripts += ["SeafoamB4FG1ArticunoScript:", "\tfaceplayer", "\topentext", "\twritetext SeafoamB4FG1ArticunoText",
                    "\tcry ARTICUNO", "\tpause 15", "\tclosetext", "\tloadvar VAR_BATTLETYPE, BATTLETYPE_FORCEITEM",
                    "\tloadwildmon ARTICUNO, 50", "\tstartbattle", "\tdisappear SEAFOAMB4FG1_ARTICUNO",
                    "\tsetevent EVENT_BEAT_ARTICUNO_G1", "\treloadmapafterbattle", "\tend", ""]
        texts += ["T SeafoamB4FG1ArticunoText: 嘎啊！",
                  "SIGN SeafoamB4FG1BouldersSign: 巨石也許能/改變水流的/方向！",
                  "SIGN SeafoamB4FG1DangerSign: 危險/水流湍急！"]
        bgs += ["\tbg_event  9, 15, BGEVENT_READ, SeafoamB4FG1BouldersSign",
                "\tbg_event 23,  1, BGEVENT_READ, SeafoamB4FG1DangerSign"]
    objs.append("\tobject_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU")
    out = [f"; Seafoam Islands {f} (round 1, Gen 1 layout) -- generated by tools-tw/seafoam_tw.py", "\tobject_const_def"]
    out += [f"\tconst {c}" for c in consts]
    out += ["", f"{lab}_MapScripts:", "\tdef_scene_scripts", "", "\tdef_callbacks"] + callbacks + [""]
    out += scripts + texts + ["", ";;TEXTS", f"{lab}_MapEvents:", "\tdb 0, 0 ; filler", "", "\tdef_warp_events"] + warps
    out += ["", "\tdef_coord_events"] + coords + ["", "\tdef_bg_events"] + bgs + ["", "\tdef_object_events"] + objs
    (ROOT / "maps/gen1/src" / f"{lab}.src").write_text("\n".join(out) + "\n")
    return flags

allflags = []
for f in FL:
    allflags += build(f)
subprocess.run([sys.executable, str(T / "add_flags.py")] + list(dict.fromkeys(allflags)), check=True)
print("seafoam done", len(set(allflags)), "flags")
