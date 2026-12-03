#!/usr/bin/env python3
"""Build-time check: every round-1 (Gen 1 era) trainer uses its Pokemon Yellow party.

Round 1 is original Gen 1 Kanto, so every trainer reachable in an era-1 map must have the
level and species of its Yellow counterpart (tools-tw/yellow_trainers.txt, regenerated with
gen_yellow_ref.py from pret/pokeyellow). Each era-1 party in data/trainers/parties.asm carries a
`; yellow <Class>Data <n>` annotation that names its Yellow source; this script compares
level+species against it and fails on a missing annotation or any mismatch.

Era-1 trainer sources:
  * maps/gen1/*.asm        every `trainer` / `loadtrainer` (Brock's badge-scaled rematches,
                           BROCK_REMATCH1..8, are the one documented exception)
  * maps/OaksLab.asm       the Eevee rival (era-invariant map)
  * era-1 maps whose MapEvents are an alias of a Crystal map (data/maps/gen1_attributes.asm):
    that Crystal map must not contain a trainer object (it would show up in round 1 with
    Crystal L25+ parties).
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
EXEMPT = re.compile(r"[A-Z_]+_REMATCH\d")
CLASS_TO_YELLOW = {
    "BUG_CATCHER": "BugCatcherData", "YOUNGSTER": "YoungsterData", "LASS": "LassData",
    "CAMPER": "JrTrainerMData", "RIVAL1": "Rival1Data", "BROCK": "BrockData",
    "MISTY": "MistyData", "PICNICKER": "JrTrainerFData", "SWIMMERM": "SwimmerData",
    "HIKER": "HikerData", "SUPER_NERD": "SuperNerdData", "GRUNTM": "RocketData", "EXECUTIVEM": "RocketData",
    "RIVAL2": "Rival2Data", "GENTLEMAN": "GentlemanData", "FISHER": "FisherData", "SAILOR": "SailorData",
    "GUITARIST": "RockerData", "LT_SURGE": "LtSurgeData", "POKEMANIAC": "PokemaniacData",
    "ERIKA": "ErikaData", "BEAUTY": "BeautyData", "COOLTRAINERF": "CooltrainerFData", "POKEFANM": "GamblerData",
}


def read_expanded(path):
    out = []
    for line in path.read_text(encoding="utf-8").splitlines():
        m = re.match(r'\s*INCLUDE\s+"([^"]+)"', line)
        if m and (ROOT / m.group(1)).exists():
            out += read_expanded(ROOT / m.group(1))
        else:
            out.append(line)
    return out


def trainer_class_order():
    return re.findall(r"^\s*trainerclass (\w+)", (ROOT / "constants/trainer_constants.asm").read_text(), re.M)


def trainer_consts():
    """class -> [const names in group order]"""
    res, cur = {}, None
    for line in (ROOT / "constants/trainer_constants.asm").read_text().splitlines():
        line = line.split(";")[0]
        m = re.match(r"\s*trainerclass (\w+)", line)
        if m:
            cur = m.group(1)
            res[cur] = []
            continue
        m = re.match(r"\s*const (\w+)", line)
        if m and cur:
            res[cur].append(m.group(1))
    return res


def group_labels():
    return re.findall(r"^\s*dw (\w+Group)", (ROOT / "data/trainers/party_pointers.asm").read_text(), re.M)


def parse_parties():
    """group label -> [(name, annotation or None, [(level, species)])]"""
    groups, cur, ann, block = {}, None, None, None
    for raw in read_expanded(ROOT / "data/trainers/parties.asm"):
        code = raw.split(";")[0].strip()
        com = raw.partition(";")[2].strip()
        m = re.match(r"(\w+Group):", code)
        if m:
            cur, ann, block = m.group(1), None, None
            groups[cur] = []
            continue
        if cur is None:
            continue
        m = re.match(r"yellow (\w+Data) (\d+)$", com)
        if m and block is None:
            ann = (m.group(1), int(m.group(2)))
        if code.startswith("db ") and "TRAINERTYPE_" in code:
            block = {"ann": ann, "mons": []}
            groups[cur].append(block)
            ann = None
        elif code.startswith("db -1"):
            block = None
        elif code.startswith("db ") and block is not None:
            vals = [v.strip() for v in code[3:].split(",")]
            if vals[0].isdigit():
                block["mons"].append((int(vals[0]), vals[1]))
    return groups


def yellow_ref():
    ref = {}
    for line in (ROOT / "tools-tw/yellow_trainers.txt").read_text().splitlines():
        if line.startswith("#") or not line.strip():
            continue
        t = line.split()
        ref[(t[0], int(t[1]))] = [(int(t[i]), {"FARFETCHD": "FARFETCH_D", "MR_MIME": "MR__MIME"}.get(t[i + 1], t[i + 1])) for i in range(2, len(t), 2)]
    return ref


def era1_trainer_refs():
    refs = []  # (file, class, const)
    files = sorted((ROOT / "maps/gen1").glob("*.asm")) + [ROOT / "maps/OaksLab.asm"]
    for f in files:
        for n, line in enumerate(f.read_text(encoding="utf-8").splitlines(), 1):
            code = line.split(";")[0]
            m = re.match(r"\s*(?:trainer|loadtrainer)\s+(\w+),\s*(\w+)", code)
            if m:
                refs.append((f"{f.relative_to(ROOT)}:{n}", m.group(1), m.group(2)))
    return refs


def alias_event_problems():
    probs = []
    attrs = (ROOT / "data/maps/gen1_attributes.asm").read_text()
    for m in re.finditer(r'DEF (\w+)_MapEvents EQUS "(\w+)_MapEvents"', attrs):
        target = m.group(2)
        for f in (ROOT / "maps").glob("*.asm"):
            text = f.read_text(encoding="utf-8")
            if re.search(rf"^{target}_MapEvents:", text, re.M):
                if "OBJECTTYPE_TRAINER" in text.split(f"{target}_MapEvents:")[1]:
                    probs.append(f"{m.group(1)}: MapEvents alias of {target} (maps/{f.name}) has Crystal trainers")
    return probs


def main():
    classes = trainer_class_order()
    labels = group_labels()
    consts = trainer_consts()
    groups = parse_parties()
    ref = yellow_ref()
    problems = alias_event_problems()
    checked = 0
    seen = set()
    for where, cls, const in era1_trainer_refs():
        if EXEMPT.fullmatch(const) or (cls, const) in seen:
            continue
        seen.add((cls, const))
        if cls not in consts or const not in consts[cls]:
            problems.append(f"{where}: unknown trainer {cls}, {const}")
            continue
        idx = consts[cls].index(const)
        label = labels[classes.index(cls) - 1]  # trainerclass TRAINER_NONE has no group
        blocks = groups.get(label, [])
        if idx >= len(blocks):
            problems.append(f"{where}: {const} has no party in {label}")
            continue
        b = blocks[idx]
        if b["ann"] is None:
            problems.append(f"{where}: {const} party lacks a `; yellow {CLASS_TO_YELLOW.get(cls, '<Class>Data')} <n>` annotation")
            continue
        want = ref.get(b["ann"])
        if want is None:
            problems.append(f"{where}: {const}: no such Yellow party {b['ann']}")
        elif want != b["mons"]:
            fmt = lambda p: ", ".join(f"L{l} {s}" for l, s in p)
            problems.append(f"{where}: {const} is [{fmt(b['mons'])}] but Yellow {b['ann'][0]} {b['ann'][1]} is [{fmt(want)}]")
        checked += 1
    if problems:
        print("check_era1_trainers: FAILED")
        for p in problems:
            print("  " + p)
        return 1
    print(f"check_era1_trainers: OK ({checked} era-1 trainer parties match Pokemon Yellow)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
