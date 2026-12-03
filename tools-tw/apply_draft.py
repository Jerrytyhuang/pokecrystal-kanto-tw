#!/usr/bin/env python3
"""Turn a tools-tw/drafts/<Label>.src into maps/gen1/src/<Label>.src with zh-TW text.

  apply_draft.py Label tw_file        (tw_file: lines  KEY<TAB or ' = '>zh text)
KEY is a TRAINER/NPC/SIGN label (TrainerRoute11G1A, Route11G1FooScript, Route11G1Sign).
For TRAINER, the zh text is 'seen || beaten || after'. Special keys:
  @warp N = CONST IDX      rewrite warp N (1-based)
  @drop warp N             drop warp N (and later ones keep their order)
  @drop LABEL              drop a NPC/SIGN line and its object/bg event
  @raw                     the rest of the file is appended before ;;TEXTS verbatim
  @obj LABEL = sprite|pal|...   (sprite replacement: '@sprite LABEL = SPRITE_X')
Meta (flags, era1 trainer lines) are applied too (add_flags + era1_trainers.txt, idempotent)."""
import re, subprocess, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
label, twf = sys.argv[1], sys.argv[2]
src = (ROOT / "tools-tw/drafts" / f"{label}.src").read_text().splitlines()
meta = (ROOT / "tools-tw/drafts" / f"{label}.meta").read_text().splitlines()
tw, raw, warps, drops, sprites, extra_flags = {}, [], {}, set(), {}, []
dropw = set()
droplines, consts, objflags = set(), [], {}
lines = Path(twf).read_text().splitlines()
i = 0
while i < len(lines):
    l = lines[i]
    i += 1
    if not l.strip() or l.startswith("#"):
        continue
    if l.strip() == "@raw":
        raw = lines[i:]
        break
    if l.startswith("@warp "):
        n, rest = l[6:].split("=", 1)
        warps[int(n)] = rest.strip()
    elif l.startswith("@dropline "):
        droplines.add(l[10:].strip())
    elif l.startswith("@const "):
        consts.append(l[7:].strip())
    elif l.startswith("@objflag "):
        k, v = l[9:].split("=", 1)
        objflags[k.strip()] = v.strip()
    elif l.startswith("@drop warp "):
        dropw.add(int(l[11:]))
    elif l.startswith("@drop "):
        drops.add(l[6:].strip())
    elif l.startswith("@sprite "):
        k, v = l[8:].split("=", 1)
        sprites[k.strip()] = v.strip()
    elif l.startswith("@flags "):
        extra_flags += l[7:].split()
    else:
        k, v = re.split(r"\t| = ", l, maxsplit=1)
        tw[k.strip()] = v.strip()
out, wn = [], 0
missing = []
for l in src:
    if l.startswith("; TODO") or l.startswith("; other Yellow texts") or "DRAFT from" in l:
        if "DRAFT from" in l:
            out.append(l.replace(" DRAFT from gen1_draft_src.py", ""))
        continue
    m = re.match(r"(TRAINER (\w+) .*?): (.*)", l) or re.match(r"((?:NPC|SIGN) (\w+)): (.*)", l)
    if m:
        k = m.group(2)
        if k in drops or k in droplines:
            continue
        if k not in tw:
            missing.append(k)
            out.append(l)
        else:
            out.append(f"{m.group(1)}: {tw[k]}")
        continue
    if l.startswith(";;TEXTS") and raw:
        out += raw + [""]
    mw = re.match(r"\twarp_event\s+(\d+),\s*(\d+),", l)
    if mw:
        wn += 1
        if wn in dropw:
            continue
        if wn in warps:
            l = f"\twarp_event {mw.group(1):>2}, {mw.group(2):>2}, {warps[wn]}"
        elif "TODO" in l:
            missing.append(f"warp {wn}")
    mo = re.search(r"OBJECTTYPE_\w+, \d+, (\w+?)(?:Script)?, ", l) or re.search(r"BGEVENT_READ, (\w+)", l)
    names = (mo.group(1), mo.group(1) + "Script") if mo else ()
    if any(n in drops for n in names):
        continue
    for n in names:
        if n in objflags:
            l = re.sub(r", -1$", f", {objflags[n]}", l)
        if n in sprites:
            l = re.sub(r"SPRITE_\w+", sprites[n], l, 1)
    out.append(l)
    if l.strip() == "object_const_def":
        out += [f"\tconst {c}" for c in consts]
dst = ROOT / "maps/gen1/src" / f"{label}.src"
dst.write_text("\n".join(out) + "\n")
flags = meta[0].split()[1:] + extra_flags
if flags:
    subprocess.run([sys.executable, str(ROOT / "tools-tw/add_flags.py")] + flags, check=True)
era = ROOT / "tools-tw/era1_trainers.txt"
have = era.read_text()
new = [m for m in meta[1:] if m.strip() and f" {m.split()[1]} " not in have]
if new:
    era.write_text(have.rstrip("\n") + "\n" + "\n".join(new) + "\n")
print(label, "written;", "MISSING:", missing if missing else "none")
