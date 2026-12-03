#!/usr/bin/env python3
# Usage: KTW_ROM=... python3 tools-tw/test_pikachu_talk.py <state with the follower next to the player>
# Feature test: talk to the follower Pikachu under many happiness/mood/status values (RAM pokes
# set only the inputs; the interaction itself runs through real joypad input).
import os, sys, io
st = sys.argv[1]; sys.argv = ["x"]
sys.path.insert(0, "/workspace/pokecrystal-kanto-tw/tools-tw")
import verify_slice1 as v
from pathlib import Path
from PIL import Image
v.pb.load_state(open(st, "rb")); v.tick(30)
syms = {}
for line in open(os.environ["KTW_ROM"].replace(".gbc", ".sym")):
    p = line.split()
    if not p or line[0] == ";" or ":" not in p[0]: continue
    b, a = p[0].split(":"); syms[p[1]] = (int(b, 16), int(a, 16))
rec = {}
def on_pic(ctx): rec["pic"] = v.pb.register_file.A
def on_clip(ctx): rec["clips"] = rec.get("clips", 0) + 1
v.pb.hook_register(*syms["RunPikachuPic"], on_pic, None)
v.pb.hook_register(*syms["PlayPikachuPCMClip"], on_clip, None)
def on_tick(ctx):
    rec["ticks"] = rec.get("ticks", 0) + 1
v.pb.hook_register(*syms["PikaPicTick"], on_tick, None)
ws = v.addr("wObjectStructs"); pm = v.addr("wPartyMon1")
R = lambda a: v.pb.memory[1, a] if 0xD000 <= a < 0xE000 else v.pb.memory[a]
def W(a, x):
    if 0xD000 <= a < 0xE000: v.pb.memory[1, a] = x
    else: v.pb.memory[a] = x
def follower():
    for i in range(1, 13):
        b = ws + 0x28 * i
        if R(b) == 0x8e: return R(b + 0x10), R(b + 0x11)
base = io.BytesIO(); v.pb.save_state(base)
names = ["BLINK1","BLINK2","EXCITED","EARTWITCH","HAPPY","SAD","SIDEBLINK","JUMP","SMILE","BACKTURN","JOY","SLEEP","BORED","SIDE","ANGRYBOLT","FISTPUMP","HEART","MAD","WINK","2HEARTS","LOVE","BUCKET","SCARED","CONFUSED","HEADSHAKE","LIGHTNING","WAKEUP","SURPRISED","CRY","BLINK3"]
cases = [(h, m, 0) for h in (30, 80, 120, 150, 180, 220, 255) for m in (20, 100, 128, 180, 240)] + [(150, 128, 0x03), (150, 128, 0x08)]
sheet = []; fails = []
for (h, m, status) in cases:
    base.seek(0); v.pb.load_state(base)
    W(pm + 0x1b, h); W(v.addr("wTWPikaMood"), m); W(pm + 0x20, status)
    px, py = R(ws + 0x10), R(ws + 0x11); fx, fy = follower()
    d = {(1, 0): "right", (-1, 0): "left", (0, 1): "down", (0, -1): "up"}[(fx - px, fy - py)]
    v.hold(d, 3); v.tick(8)
    rec.clear(); v.hold("a", 10)
    shot = None
    for f in range(700):
        v.tick(1)
        if shot is None and rec.get("ticks", 0) >= 9: shot = v.pb.screen.image.copy()
        if f > 30 and v.mem("wScriptRunning") == 0 and "pic" in rec: break
    v.tick(20)
    ok = (v.mem("wScriptRunning") == 0 and R(ws) == 1 and (R(ws + 0x10), R(ws + 0x11)) == (px, py)
          and v.pb.memory[0xff4a] == 0x90 and follower() is not None)
    name = names[rec.get("pic", 29)] if "pic" in rec else "NONE"
    print(f"happy {h:3d} mood {m:3d} status {status:02x}: pic {name:10s} clips {rec.get('clips',0)} {'ok' if ok else 'FAIL'}", flush=True)
    if not ok or "pic" not in rec: fails.append((h, m, status))
    if shot: sheet.append((f"{h}/{m}/{status:x} {name}", shot))
cols = 6; rows = (len(sheet) + cols - 1) // cols
S = Image.new("RGB", (cols * 164, rows * 158), "white")
from PIL import ImageDraw
dr = ImageDraw.Draw(S)
for i, (lab, im) in enumerate(sheet):
    x, y = (i % cols) * 164, (i // cols) * 158
    S.paste(im.convert("RGB"), (x, y + 12)); dr.text((x + 2, y), lab, fill="black")
S.save(os.environ.get("KTW_SHEET", "/workspace/ktw-work/pika/matrix.png"))
print("FAILS", fails)
print("RESULT", "OK" if not fails else "FAIL")
