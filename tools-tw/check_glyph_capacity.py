#!/usr/bin/env python3
"""Build-time glyph capacity lint for the fixed (non-dialogue) screens.

The DFS printer draws every distinct CJK glyph into one of a small number of VRAM
slots (engine/kanto_tw/dfs.asm). A screen that needs more distinct glyphs *at once*
than it has slots would have to evict a glyph that is still on screen (= the garbled
cells seen in the battle menu / save screen / stats pages). For each fixed screen this
computes the worst-case number of distinct glyphs visible at the same time (a base set
plus the largest phase, plus worst-case player/nickname/OT/type names) and fails the
build if it is above the screen's slot capacity.

Every literal below must still exist in the repo's asm so the table cannot drift
silently from the real strings.  Capacities come from dfs.asm.
"""
import re, sys, pathlib
ROOT = pathlib.Path(__file__).resolve().parents[1]
dfs = (ROOT / "engine/kanto_tw/dfs.asm").read_text()
C = {k: int(v) for k, v in re.findall(r"^DEF (TW_\w+)\s+EQU\s+(\d+)", dfs, re.M)}
RING, ALT, OW_FIRST = C["TW_RING_SLOTS"], C["TW_ALT_SLOTS"], C["TW_OW_ALT_FIRST"]
STATS_FIRST = 25  # TW_StatsAnimReserve: alt slots 0-24 hold the animated pic's tiles
PIC = C["TW_PIC_ALT_SLOTS"]  # TW_PicFramesBegin..End: an animated front pic's frames hold alt slots 0-24

# worst-case distinct glyphs of the dynamic names that are on a screen at once
NAME = dict(player=4, nick=5, species=5, ot=4, types=4, move=5)
MSG = 18  # a dialogue/battle text box: 2 lines x 9 glyphs, all distinct (worst case)

def worst_moves(n=4):
    """greedy worst case: the n zh move names that add the most distinct glyphs"""
    mv = re.findall(r'li "([^"]*)"', (ROOT / "data/moves/names.asm").read_text())
    got = set()
    for _ in range(n):
        got |= set(max(mv, key=lambda m: len(set(m) - got)))
    return len(got)
MOVES4 = worst_moves()

# screen: (capacity, base literals, dynamic name counts, [phases: literal lists])
SCREENS = {
 "save screen (info box + prompt + yes/no)": (RING + ALT - OW_FIRST,
    ["主角", "徽章", "圖鑑", "時間", "紀錄"], dict(player=NAME["player"]),
    [["要紀錄進度嗎？", "是", "否"],
     ["已經有紀錄檔了。", "可以覆蓋嗎？", "是", "否"]]),
 "start menu": (RING + ALT - OW_FIRST,
    ["圖鑑", "寶可夢", "背包", "紀錄", "設定", "關閉"], dict(player=NAME["player"]),
    [["查看自己", "的狀態"]]),
 "stats page 1 (info)": (RING + ALT - STATS_FIRST,
    ["狀態/", "屬性/", "正常", "經驗值", "距離升級", "到"],
    dict(nick=NAME["nick"], species=NAME["species"], types=NAME["types"]), [[]]),
 "stats page 2 (moves, default nickname)": (RING + ALT - STATS_FIRST,  # pages can be flipped while the pic still animates (~4 s)
    ["道具", "招式"],
    dict(species=NAME["species"], move=4 * 4), [[]]),
 "stats page 2 (renamed mon + 4 most distinct move names) [warn only]": (RING + ALT - STATS_FIRST,
    ["道具", "招式"],
    dict(nick=NAME["nick"], species=NAME["species"], move=MOVES4), [[]], 0, True),
 "stats page 3 (trainer memo)": (RING + ALT - STATS_FIRST,
    ["攻擊", "防禦", "特攻", "特防", "速度", "訓練家/"],
    dict(nick=NAME["nick"], species=NAME["species"], ot=NAME["ot"]), [[]]),
 "battle menu": (RING + ALT,
    ["戰鬥", "寶可夢", "背包", "逃走"],
    dict(nick=NAME["nick"], species=NAME["species"]),
    [[]], MSG),
 "battle send-out (enemy pic frames held; text names the mon, HUD adds the player's)": (RING + ALT - PIC,
    ["派出了"], dict(nick=NAME["nick"]), [[]], MSG),
 "evolution screen (pic frames held)": (RING + ALT - PIC,
    ["什麼？", "要進化了！", "恭喜！你的", "進化成了"], dict(nick=NAME["nick"], species=NAME["species"]), [[]]),
 "battle move menu + info box": (RING + ALT,
    ["屬性/", "招式"],
    dict(nick=NAME["nick"], species=NAME["species"], move=MOVES4, types=2), [[]]),
}

src = "\n".join(p.read_text(errors="ignore") for p in ROOT.rglob("*.asm")
                if "tools-tw" not in p.parts)
cjk = re.compile(r"[\u3400-\u9fff]")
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
        glyphs = {c for l in lits for c in l if cjk.match(c)}
        worst = max(worst, len(glyphs) + sum(dyn.values()))
    status = "ok" if worst <= cap else ("WARN (over, adversarial case)" if soft else "OVER")
    if worst > cap and not soft:
        bad += 1
    print(f"glyph capacity: {name}: worst {worst} of {cap} slots {status}")
if bad:
    print(f"glyph capacity: {bad} problem(s)")
    sys.exit(1)
