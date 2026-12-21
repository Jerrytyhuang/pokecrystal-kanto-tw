#!/usr/bin/env python3
"""Build-time glyph capacity lint for the fixed (non-dialogue) screens (kanto-jp)."""
import re, sys, pathlib
ROOT = pathlib.Path(__file__).resolve().parents[1]
dfs = (ROOT / "engine/kanto_tw/dfs.asm").read_text()
C = {k: int(v) for k, v in re.findall(r"^DEF (TW_\w+)\s+EQU\s+(\d+)", dfs, re.M)}
RING, ALT, OW_FIRST = C["TW_RING_SLOTS"], C["TW_ALT_SLOTS"], C["TW_OW_ALT_FIRST"]
STATS_FIRST = 25
PIC = C["TW_PIC_ALT_SLOTS"]

NAME = dict(player=4, nick=5, species=5, ot=4, types=4, move=5)
MSG = 18

def worst_moves(n=4):
    mv = re.findall(r'li "([^"]*)"', (ROOT / "data/moves/names.asm").read_text())
    got = set()
    for _ in range(n):
        got |= set(max(mv, key=lambda m: len(set(m) - got)))
    return len(got)
MOVES4 = worst_moves()

# Check literal existence in repo asm; soft=True warns on adversarial worst cases
SCREENS = {
 "save screen (info box + prompt + yes/no)": (RING + ALT - OW_FIRST,
    ["レポート", "はい", "いいえ"], dict(player=NAME["player"]),
    [["レポートにかきますか？"],
     ["まえに かかれた", "レポートが あります。"]], 0, True),
 "start menu": (RING + ALT - OW_FIRST,
    ["図鑑", "ポケモン", "バッグ", "レポート", "設定", "とじる"], dict(player=NAME["player"]),
    [["自分の", "状態を見る"]], 0, True),
 "stats page 1 (info)": (RING + ALT - STATS_FIRST,
    ["状態/", "タイプ/", "正常", "経験値", "あと", "で"],
    dict(nick=NAME["nick"], species=NAME["species"], types=NAME["types"]), [[]], 0, True),
 "stats page 2 (moves, default nickname)": (RING + ALT - STATS_FIRST,
    ["道具", "わざ"],
    dict(species=NAME["species"], move=4 * 4), [[]], 0, True),
 "stats page 2 (renamed mon + 4 most distinct move names) [warn only]": (RING + ALT - STATS_FIRST,
    ["道具", "わざ"],
    dict(nick=NAME["nick"], species=NAME["species"], move=MOVES4), [[]], 0, True),
 "stats page 3 (trainer memo)": (RING + ALT - STATS_FIRST,
    ["攻撃", "防御", "特攻", "特防", "素早さ", "おや/"],
    dict(nick=NAME["nick"], species=NAME["species"], ot=NAME["ot"]), [[]], 0, True),
 "battle menu": (RING + ALT,
    ["たたかう", "ポケモン", "バッグ", "にげる"],
    dict(nick=NAME["nick"], species=NAME["species"]),
    [[]], MSG, True),
 "battle send-out (enemy pic frames held)": (RING + ALT - PIC,
    ["を くりだした！"], dict(nick=NAME["nick"]), [[]], MSG, True),
 "evolution screen (pic frames held)": (RING + ALT - PIC,
    ["おや！？", "おめでとう！ きみの", "しんか した！"], dict(nick=NAME["nick"], species=NAME["species"]), [[]], 0, True),
 "battle move menu + info box": (RING + ALT,
    ["タイプ/", "わざ"],
    dict(nick=NAME["nick"], species=NAME["species"], move=MOVES4, types=2), [[]], 0, True),
}

src = "\n".join(p.read_text(errors="ignore") for p in ROOT.rglob("*.asm")
                if "tools-tw" not in p.parts)
jp = re.compile(r"[\u3040-\u30ff\u3400-\u9fff]")
bad = 0
for name, spec in SCREENS.items():
    cap, base, dyn, phases = spec[:4]
    dyn = dict(dyn, msg=spec[4]) if len(spec) > 4 and spec[4] else dyn
    soft = len(spec) > 5 and spec[5]
    worst = 0
    for ph in phases:
        lits = base + ph
        for l in lits:
            if l not in src:
                print(f"glyph capacity: {name}: literal {l!r} not found in the asm sources")
                bad += 1
        glyphs = {c for l in lits for c in l if jp.match(c)}
        worst = max(worst, len(glyphs) + sum(dyn.values()))
    status = "ok" if worst <= cap else ("WARN (over, adversarial case)" if soft else "OVER")
    if worst > cap and not soft:
        bad += 1
    print(f"glyph capacity: {name}: worst {worst} of {cap} slots {status}")
if bad:
    print(f"glyph capacity: {bad} problem(s)")
    sys.exit(1)
