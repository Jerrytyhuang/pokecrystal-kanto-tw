#!/usr/bin/env python3
"""Round-2 (Johto) trainer levels, generated at build time (docs/kanto_eras.md §2.1).

Rule:  L' = min(round_half_up(1.5 * L), CAP)  with CAP = 65, the adjusted level of
Clair's ace (Clair's ace is anchored to CAP).  Species evolve at the adjusted level
(EVOLVE_LEVEL; stone 36, trade 45, happiness 30, as in gen_rematch.py).  Curated
movesets (TRAINERTYPE_MOVES) are kept while the species is unchanged; an evolved mon
gets the last four level-up moves of its new species (gen_rematch.moveset).

Source levels come from the pristine pret party file tools-tw/data/parties_pret.asm,
so the generator is idempotent.  A trainer is "round 2" when any map with a Johto
landmark (or Route 26/27, Tohjo Falls, Crystal's Victory Road) battles it; Red, the
Elite Four rooms and Fast Ship are not round 2.  Names: tools-tw/names/johto_trainers_tw.tsv
(EN -> zh) replaces the English name when present.

  gen_johto_parties.py          rewrite data/trainers/parties.asm in place
  gen_johto_parties.py --check  lint: fail when parties.asm differs from the rule
"""
import re, sys, os
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "tools-tw"))
import gen_rematch as GR  # noqa: E402

CAP = 65
EXTRA_MAPS = {"Route26", "Route27", "TohjoFalls", "VictoryRoad"}
SKIP_CLASSES = {"RED", "CAL", "MYSTICALMAN"}
# Rival and Team Rocket (incl. Rocket Scientists) keep the previous 1.5x round-2 curve.
KEEP_15X_CLASSES = {"RIVAL1", "RIVAL2", "GRUNTM", "GRUNTF", "EXECUTIVEM", "EXECUTIVEF", "SCIENTIST"}


def r15(l):
    return min((3 * l + 1) // 2, CAP)


def r_postgame(l):
    # Mirror vanilla Crystal Johto->Kanto gap: Falkner 7-9 -> 40-41, Clair 37-40 -> 56-58 (Blue 54-58).
    return min((55 * l + 50) // 100 + 36, CAP)


def parse_groups(text):
    out = {}
    for m in re.finditer(r"^(\w+Group):\n(.*?)(?=^\w+Group:|\Z)", text, re.M | re.S):
        trainers = []
        for t in re.finditer(r'(\tdb "([^"]*)", (TRAINERTYPE_\w+)[^\n]*\n)((?:\s*;[^\n]*\n|\tdb (?!-1)[^\n]*\n)*?)(\tdb -1[^\n]*\n)', m.group(2)):
            mons = [l for l in t.group(4).splitlines() if l.strip().startswith("db")]
            trainers.append(dict(name=t.group(2), type=t.group(3), mons=mons,
                                 span=(m.start(2) + t.start(1), m.start(2) + t.end(5)), head=t.group(1)))
        out[m.group(1)] = trainers
    return out


def class_ids():
    t = (ROOT / "constants/trainer_constants.asm").read_text()
    classes, cur = [], None
    for l in t.splitlines():
        m = re.match(r"\s*trainerclass (\w+)", l)
        if m:
            cur = [m.group(1), []]; classes.append(cur); continue
        m = re.match(r"\s*const (\w+)", l)
        if m and cur:
            cur[1].append(m.group(1))
    classes = [c for c in classes if c[0] != "TRAINER_NONE"]
    groups = re.findall(r"dw (\w+Group)", (ROOT / "data/trainers/party_pointers.asm").read_text())
    return {c: (g, ids) for (c, ids), g in zip(classes, groups)}


def round2_uses():
    maps = {}
    for m in re.finditer(r"^\tmap (\w+), \w+, \w+, (LANDMARK_\w+)", (ROOT / "data/maps/maps.asm").read_text(), re.M):
        maps[m.group(1)] = m.group(2)
    lm = (ROOT / "constants/landmark_constants.asm").read_text()
    johto = set(re.findall(r"const (LANDMARK_\w+)", lm.split("DEF KANTO_LANDMARK EQU")[0])) - {"LANDMARK_SILVER_CAVE"}
    uses = set()
    for f in (ROOT / "maps").glob("*.asm"):
        name = f.stem
        if not (maps.get(name) in johto or name in EXTRA_MAPS):
            continue
        for c, i in re.findall(r"^\s*(?:trainer|loadtrainer)\s+(\w+),\s*(\w+)", f.read_text(), re.M):
            uses.add((c, i))
    return uses


def mon_fields(line, ttype):
    t = [x.strip() for x in line.split(";")[0].strip().removeprefix("db").split(",")]
    lv, sp = int(t[0]), t[1]
    item = t[2] if ttype in ("TRAINERTYPE_ITEM", "TRAINERTYPE_ITEM_MOVES") else None
    moves = t[-4:] if ttype in ("TRAINERTYPE_MOVES", "TRAINERTYPE_ITEM_MOVES") else None
    return lv, sp, item, moves


def scaled_lines(trainer, data, keep_15x=False):
    rows = [mon_fields(l, trainer["type"]) for l in trainer["mons"]]
    out = []
    fn = r15 if keep_15x else r_postgame
    for lv, sp, item, moves in rows:
        nl = fn(lv)
        sp2 = GR.evolve(sp, nl, data)
        if moves is not None and sp2 != sp:
            moves = GR.moveset(sp2, nl, data)
        f = [f"{nl:2d}", sp2]
        if item:
            f.append(item)
        if moves:
            f += moves
        out.append("\tdb " + ", ".join(f) + "\n")
    return out


def load_names():
    p = ROOT / "tools-tw/names/johto_trainers_tw.tsv"
    d = {}
    if p.exists():
        for l in p.read_text(encoding="utf-8").splitlines():
            if l.strip() and not l.startswith("#"):
                en, zh = l.split("\t")[:2]
                d[en.strip()] = zh.strip()
    return d


def build():
    data = GR.load_evos()
    pret = parse_groups((ROOT / "tools-tw/data/parties_pret.asm").read_text())
    path = ROOT / "data/trainers/parties.asm"
    cur_text = path.read_text(encoding="utf-8")
    cur = parse_groups(cur_text)
    cids = class_ids()
    names = load_names()
    edits = []
    for c, i in sorted(round2_uses()):
        if c in SKIP_CLASSES or c not in cids:
            continue
        g, ids = cids[c]
        if i not in ids:
            continue
        n = ids.index(i)
        if n >= len(pret[g]):
            print(f"gen_johto_parties: {c} {i} is not a pret trainer, skipped", file=sys.stderr)
            continue
        src = pret[g][n]
        dst = cur[g][n]
        lines = scaled_lines(src, data, keep_15x=(c in KEEP_15X_CLASSES))
        en = src["name"].rstrip("@")
        name = names.get(en, dst["name"].rstrip("@"))
        head = re.sub(r'db "[^"]*"', f'db "{name}@"', dst["head"], count=1)
        edits.append((dst["span"], head + "".join(lines) + "\tdb -1 ; end\n", f"{c} {i}"))
    edits.sort()
    out, last = [], 0
    for (a, b), txt, _ in edits:
        out.append(cur_text[last:a]); out.append(txt); last = b
    out.append(cur_text[last:])
    return cur_text, "".join(out), edits


if __name__ == "__main__":
    old, new, edits = build()
    if "--check" in sys.argv:
        if old != new:
            import difflib
            d = list(difflib.unified_diff(old.splitlines(), new.splitlines(), lineterm="", n=0))
            print("check_johto_trainers: parties.asm differs from the round-2 rule (run gen_johto_parties.py):", file=sys.stderr)
            print("\n".join(d[:40]), file=sys.stderr)
            sys.exit(1)
        bad = [l for l in new.splitlines() if False]
        print(f"check_johto_trainers: {len(edits)} round-2 trainers, levels <= {CAP}")
        sys.exit(0)
    (ROOT / "data/trainers/parties.asm").write_text(new, encoding="utf-8")
    print(f"gen_johto_parties: {len(edits)} round-2 trainers rewritten")
