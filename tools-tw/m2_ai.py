#!/usr/bin/env python3
"""Milestone-2 harness battle logic (whole party): move choice by type chart and a simple
damage estimate, and which party member should be fighting.  Data comes from the built
source (data/moves/moves.asm, data/types/type_matchups.asm, base stats)."""
from __future__ import annotations
import re
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]


def _consts(path, prefix_skip=0):
    out, i = {}, 0
    for line in (ROOT / path).read_text().splitlines():
        m = re.match(r"\s*const_def\s*(\d+)?", line)
        if m:
            i = int(m[1]) if m[1] else 0
            continue
        m = re.match(r"\s*const\s+(\w+)", line)
        if m:
            out[m[1]] = i
            i += 1
        m = re.match(r"\s*const_next\s+(\d+)", line)
        if m:
            i = int(m[1])
        m = re.match(r"\s*const_skip\s*(\d+)?", line)
        if m:
            i += int(m[1]) if m[1] else 1
    return out


MOVE_ID = _consts("constants/move_constants.asm")
TYPE_ID = _consts("constants/type_constants.asm")
MOVES = {}   # id -> (effect, power, type, acc)
for line in (ROOT / "data/moves/moves.asm").read_text().splitlines():
    m = re.match(r"\s*move\s+(\w+),\s*(\w+),\s*(\d+),\s*(\w+),\s*(\d+),\s*(\d+),\s*(\d+)", line)
    if m and m[1] in MOVE_ID:
        MOVES[MOVE_ID[m[1]]] = (m[2], int(m[3]), TYPE_ID[m[4]], int(m[5]))
CHART = {}
for line in (ROOT / "data/types/type_matchups.asm").read_text().splitlines():
    m = re.match(r"\s*db\s+(\w+),\s*(\w+),\s*(\w+)", line)
    if m and m[1] in TYPE_ID and m[2] in TYPE_ID:
        CHART[(TYPE_ID[m[1]], TYPE_ID[m[2]])] = {"SUPER_EFFECTIVE": 2, "NOT_VERY_EFFECTIVE": .5, "NO_EFFECT": 0}.get(m[3], 1)
SPECIES_TYPES = {}
_pk = _consts("constants/pokemon_constants.asm")
for f in (ROOT / "data/pokemon/base_stats").glob("*.asm"):
    s = f.read_text()
    m = re.search(r"db\s+(\w+)\s*;\s*\d+\s*\n", s)
    t = re.search(r"db\s+(\w+),\s*(\w+)\s*;\s*type", s)
    if m and t and m[1] in _pk:
        SPECIES_TYPES[_pk[m[1]]] = (TYPE_ID[t[1]], TYPE_ID[t[2]])
SPECIAL = TYPE_ID["FIRE"]   # types >= FIRE are special in Gen 2

BAD = {"EFFECT_SELFDESTRUCT", "EFFECT_OHKO", "EFFECT_DREAM_EATER", "EFFECT_RECOIL_HIT_UNUSED"}
TWO_TURN = {"EFFECT_SOLARBEAM", "EFFECT_FLY", "EFFECT_RAZOR_WIND", "EFFECT_SKY_ATTACK", "EFFECT_SKULL_BASH"}


def eff(mtype, deftypes):
    e = 1.0
    for t in set(deftypes):
        e *= CHART.get((mtype, t), 1)
    return e


def move_damage(move, level, atk, spa, my_types, deft, d_def, d_spd):
    """Expected damage of one use (0 for status / unusable moves)."""
    if move not in MOVES:
        return 0
    effect, power, mtype, acc = MOVES[move]
    if effect in BAD:
        return 0
    if effect == "EFFECT_LEVEL_DAMAGE":
        return level * (eff(mtype, deft) > 0)
    if power <= 1:
        return 0
    a, d = (spa, d_spd) if mtype >= SPECIAL else (atk, d_def)
    dmg = ((2 * level // 5 + 2) * power * a / max(d, 1)) / 50 + 2
    if mtype in my_types:
        dmg *= 1.5
    dmg *= eff(mtype, deft) * acc / 100
    if effect in TWO_TURN:
        dmg /= 2
    elif effect == "EFFECT_HYPER_BEAM":
        dmg /= 1.6
    elif effect in ("EFFECT_MULTI_HIT", "EFFECT_TRIPLE_KICK"):
        dmg *= 3
    elif effect in ("EFFECT_DOUBLE_HIT", "EFFECT_POISON_MULTI_HIT"):
        dmg *= 2
    return dmg


def best_move(moves, pps, level, atk, spa, my_types, deft, d_def, d_spd, disabled=0):
    best = (None, 0)
    for i, (m, pp) in enumerate(zip(moves, pps)):
        if not m or pp == 0 or m == disabled:
            continue
        d = move_damage(m, level, atk, spa, my_types, deft, d_def, d_spd)
        if d > best[1]:
            best = (i, d)
    return best
