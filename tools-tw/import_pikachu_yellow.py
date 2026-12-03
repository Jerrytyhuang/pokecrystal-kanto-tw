#!/usr/bin/env python3
"""One-off importer: Yellow's starter-Pikachu emotion data from the pret/pokeyellow
*source tree* (data/pikachu/*.asm, gfx/pikachu/*.png, audio/pikachu_cries/*.wav).
Nothing is taken from a ROM.  The engine that runs this data is our own
(engine/kanto_tw/pikachu_talk.asm); this script only converts the data tables:

  gfx/pikachu_tw/*.png               copied PNGs (converted to 2bpp by make)
  audio/pikachu_cries/*.wav          copied WAVs (converted to 1-bit PCM by tools-tw/wav2pcm.py)
  data/pikachu_tw/pikapic.asm        pic-animation scripts, BG frame lists, tilemaps, GFX headers
  data/pikachu_tw/pikapic_gfx.asm    GFX sections
  data/pikachu_tw/emotions.asm       emotions as Crystal event scripts
  audio/pikachu_cries_tw.asm         PCM sections + pointer table

Usage: import_pikachu_yellow.py [/path/to/pokeyellow]"""
import os, re, shutil, sys

Y = sys.argv[1] if len(sys.argv) > 1 else "/workspace/pokeyellow-zh"
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
rd = lambda p: open(os.path.join(Y, p)).read()

def camel_to_file(label):
    # PikachuEarTwitch1Pic -> pikachu_ear_twitch_1 ; Pikachu2Hearts2GFX -> pikachu_2_hearts_2
    m = re.match(r"Pikachu(\w+?)(\d)(Pic|GFX)$", label)
    name, n = m.group(1), m.group(2)
    name = re.sub(r"(?<!^)([A-Z])", r"_\1", name).lower()
    if name[0].isdigit():
        name = name[0] + "_" + name[1:].lstrip("_")
    return f"pikachu_{name}_{n}", m.group(3) == "Pic"

# ---------------------------------------------------------------- pic data
anim = rd("data/pikachu/pikachu_pic_animation.asm")
objs = rd("data/pikachu/pikachu_pic_objects.asm")
tmaps = rd("data/pikachu/pikachu_pic_tilemaps.asm")

hdr_start = anim.index("MACRO pikapicanimgfx")
scripts = anim[:hdr_start]
headers = anim[hdr_start:]
# drop the unreferenced script that loads the overworld sprite
scripts = re.sub(r"PikaPicAnimScript_Unused1:.*?pikapic_looptofinish\n", "", scripts, flags=re.S)
scripts = re.sub(r"pikapic_cry PikachuCry(\d+)", r"pikapic_cry \1", scripts)

gfx = []  # (label, file, tiles, columns)
hdr_lines = ["PikaPicAnimGFXHeaders:"]
for m in re.finditer(r"pikapicanimgfx\s+(-?\d+),\s*([^;\n]+)", headers):
    size, arg = int(m.group(1)), m.group(2).strip()
    if "," in arg or arg == "PikachuSprite":
        hdr_lines.append("\tpikapicgfx 0, NULL")
        continue
    f, pic = camel_to_file(arg)
    tiles = 25 if size == -1 else size
    gfx.append((arg, f, tiles, pic))
    hdr_lines.append(f"\tpikapicgfx {tiles}, {arg}")

out = ["; Converted from pret/pokeyellow data/pikachu/*.asm by tools-tw/import_pikachu_yellow.py.",
       "; Interpreted by engine/kanto_tw/pikachu_talk.asm.", "",
       "MACRO pikapicgfx",
       "\tIF STRCMP(\"\\2\", \"NULL\") == 0",
       "\t\tdb 0, 0",
       "\t\tdw 0",
       "\tELSE",
       "\\2_id::",
       "\t\tdb \\1",
       "\t\tdba \\2",
       "\tENDC",
       "ENDM", "",
       "MACRO dpikapic", "\tdb (\\1_id - PikaPicAnimPointers) / 2", "ENDM", ""]
# command macros (same byte layout as Yellow's macros/pikachu.asm)
out += """	const_def
	const pikapic_nop_command
	const pikapic_writebyte_command
	const pikapic_loadgfx_command
	const pikapic_animation_command
	const pikapic_nop4_command
	const pikapic_nop5_command
	const pikapic_deleteobject_command
	const pikapic_nop7_command
	const pikapic_nop8_command
	const pikapic_jump_command
	const pikapic_setduration_command
	const pikapic_cry_command
	const pikapic_thunderbolt_command
	const pikapic_waitbgmap_command
	const pikapic_ret_command
DEF NUM_PIKAPIC_COMMANDS EQU const_value

MACRO pikapic_writebyte
	db pikapic_writebyte_command, \\1
ENDM
MACRO pikapic_loadgfx
	db pikapic_loadgfx_command
	db (\\1_id - PikaPicAnimGFXHeaders) / 4
ENDM
MACRO pikapic_animation
	db pikapic_animation_command
	db (\\1_id - PikaPicAnimBGFramesPointers) / 2
	db 0, \\2, \\3, \\4
ENDM
MACRO pikapic_jump
	db pikapic_jump_command
	dw \\1
ENDM
MACRO pikapic_setduration
	db pikapic_setduration_command
	dw \\1
ENDM
MACRO pikapic_cry
	db pikapic_cry_command
	IF _NARG == 0
		db $ff
	ELSE
		db \\1
	ENDC
ENDM
MACRO pikapic_thunderbolt
	db pikapic_thunderbolt_command
ENDM
MACRO pikapic_waitbgmap
	db pikapic_waitbgmap_command
ENDM
MACRO pikapic_ret
	db pikapic_ret_command
ENDM
MACRO pikapic_looptofinish
.loop\\@
	pikapic_waitbgmap
	pikapic_jump .loop\\@
ENDM

""".splitlines()
# pointer table (lifted from the engine file)
eng = rd("engine/pikachu/pikachu_pic_animation.asm")
ptr = eng[eng.index("MACRO pikapic_def"):eng.index("ExecutePikaPicAnimScript:")]
out.append(ptr.strip())
out.append("")
mood = eng[eng.index("PikachuMoodLookupTable:"):eng.index("StarterPikachuEmotionCommand_pikapic:")]
out.append(mood.strip())
out.append("")
out.append(scripts.strip())
out.append("")
out += hdr_lines
out.append("")
out.append(objs.strip())
out.append("")
out.append(tmaps.strip())
open(os.path.join(ROOT, "data/pikachu_tw/pikapic.asm"), "w").write("\n".join(out) + "\n")

# GFX: copy PNGs, emit sections of <= ~6 KB
g = ["; Yellow's Pikachu emotion pictures (pret/pokeyellow gfx/pikachu/*.png).",
     "; *_1 pictures are stored column-major (like Yellow's decompressed .pic data)."]
size, sec = 1 << 30, 0
for label, f, tiles, pic in gfx:
    shutil.copy(os.path.join(Y, "gfx/pikachu", f + ".png"), os.path.join(ROOT, "gfx/pikachu_tw", f + ".png"))
    if size + tiles * 16 > 6000:
        sec += 1
        size = 0
        g.append(f'\nSECTION "Pikachu Emotion GFX {sec}", ROMX\n')
    size += tiles * 16
    ext = ".col.2bpp" if pic else ".2bpp"
    if pic:
        shutil.copy(os.path.join(Y, "gfx/pikachu", f + ".png"), os.path.join(ROOT, "gfx/pikachu_tw", f + ".col.png"))
        os.remove(os.path.join(ROOT, "gfx/pikachu_tw", f + ".png"))
    g.append(f'{label}:: INCBIN "gfx/pikachu_tw/{f}{ext}"')
open(os.path.join(ROOT, "data/pikachu_tw/pikapic_gfx.asm"), "w").write("\n".join(g) + "\n")

# ---------------------------------------------------------------- emotions -> Crystal scripts
emo = rd("data/pikachu/pikachu_emotions.asm")
EMOTES = {"EXCLAMATION_BUBBLE": "EMOTE_SHOCK", "QUESTION_BUBBLE": "EMOTE_QUESTION",
          "SMILE_BUBBLE": "EMOTE_HAPPY", "SKULL_BUBBLE": "EMOTE_SAD", "HEART_BUBBLE": "EMOTE_HEART",
          "BOLT_BUBBLE": "EMOTE_BOLT", "ZZZ_BUBBLE": "EMOTE_SLEEP", "FISH_BUBBLE": "EMOTE_FISH"}
MOVES = {"PikachuMovementData_FastJump": "pikahop 0", "PikachuMovementData_Jump": "pikahop 1",
         "PikachuMovementData_TurnToSide": "pikaturn 1", "PikachuMovementData_TurnAwayFromPlayer": "pikaturn 2"}
table = eng_emo = rd("engine/pikachu/pikachu_emotions.asm")
names = re.findall(r"pikaemotion_def (\w+)", eng_emo)
e = ["; Yellow's starter-Pikachu emotions (pret/pokeyellow data/pikachu/pikachu_emotions.asm),",
     "; rewritten as Crystal event scripts by tools-tw/import_pikachu_yellow.py.", "",
     "PikachuEmotionScripts:"]
for n in names:
    e.append(f"\tdw {n}")
e.append("")
bodies = {}
for m in re.finditer(r"^(PikachuEmotion\w+):\n(.*?)^\tdb \$ff", emo, flags=re.M | re.S):
    bodies[m.group(1)] = m.group(2)
cries = set()
for n in names:
    e.append(f"{n}:")
    for line in bodies.get(n, "").splitlines():
        line = line.split(";")[0].strip()
        if not line:
            continue
        parts = line.split(None, 1)
        cmd, arg = parts[0], (parts[1] if len(parts) > 1 else "")
        if cmd == "pikaemotion_emotebubble":
            e.append(f"\tshowemote {EMOTES[arg]}, LAST_TALKED, 15")
        elif cmd == "pikaemotion_pcm":
            if arg:
                k = int(arg.replace("PikachuCry", ""))
                cries.add(k)
                e.append(f"\tpikapcm {k}")
        elif cmd == "pikaemotion_pikapic":
            e.append(f"\tpikapic {arg.replace('PikaPicAnimScript_', 'PIKAPIC_').upper()}")
        elif cmd == "pikaemotion_movement":
            e.append(f"\t{MOVES[arg]}")
        elif cmd == "pikaemotion_9":
            e.append("\tpikaturn 2")
        elif cmd in ("pikaemotion_dummy2", "pikaemotion_subcmd"):
            pass  # sprite reloads / map-specific checks handled by the engine
        else:
            raise SystemExit(f"unhandled {line} in {n}")
    e.append("\tend")
    e.append("")
open(os.path.join(ROOT, "data/pikachu_tw/emotions.asm"), "w").write("\n".join(e) + "\n")

# pic-anim constants (PIKAPIC_*)
pics = re.findall(r"pikapic_def PikaPicAnimScript_(\w+)", eng)
c = ["; generated by tools-tw/import_pikachu_yellow.py", "\tconst_def"]
c += [f"\tconst PIKAPIC_{p.upper()}" for p in pics]
c += ["", "\tconst_def"] + [f"\tconst PIKAEMOTION_{n.replace('PikachuEmotion', '').upper() or 'NONE'}" for n in names]
open(os.path.join(ROOT, "constants/pikachu_tw_constants.asm"), "w").write("\n".join(c) + "\n")

# ---------------------------------------------------------------- PCM
cries |= {int(x) for x in re.findall(r"pikapic_cry (\d+)", scripts)}
cries |= {4, 11, 37}  # battle: faint, send-out, send-out while asleep
a = ["; Yellow's Pikachu voice clips (pret/pokeyellow audio/pikachu_cries/*.wav),",
     "; 1-bit PCM built by tools-tw/wav2pcm.py.  Played only for the player's own Pikachu.", "",
     "; each clip: dw (number of bytes - 1), then the bytes (Yellow's layout)", ""]
size, sec = 1 << 30, 0
for k in sorted(cries):
    w = os.path.join(Y, f"audio/pikachu_cries/pikachu_cry_{k}.wav")
    shutil.copy(w, os.path.join(ROOT, f"audio/pikachu_cries/pikachu_cry_{k}.wav"))
    n = (os.path.getsize(w) - 44 + 7) // 8 + 2
    if size + n > 12000:
        sec += 1
        size = 0
        a.append(f'\nSECTION "Pikachu PCM {sec}", ROMX\n')
    size += n
    a.append(f'PikachuPCM{k}:\n\tdw PikachuPCM{k}End - PikachuPCM{k} - 3\n\tINCBIN "audio/pikachu_cries/pikachu_cry_{k}.pcm"\nPikachuPCM{k}End:')
a += ["", 'SECTION "Pikachu PCM Pointers", ROMX', "", "PikachuPCMPointers::",
      "; indexed by Yellow's cry number; bank 0 = no clip"]
for k in range(0, 42):
    a.append(f"\tdba PikachuPCM{k}" if k in cries else "\tdb 0\n\tdw 0")
a.append("DEF NUM_PIKACHU_PCM EQU 42")
open(os.path.join(ROOT, "audio/pikachu_cries_tw.asm"), "w").write("\n".join(a) + "\n")
print(f"{len(gfx)} gfx, {len(names)} emotions, {len(cries)} cries: {sorted(cries)}")
