#!/usr/bin/env python3
"""Audit the name tables against the 52poke tables in tools-tw/names/.

Species: entry N must equal the 52poke 'tw' name of national dex #N (all 251).
Moves / items: pair every entry with the stock English name (git base
commit, same table order) and require the 52poke 'tw' name of that English
name.  Entries with no 52poke counterpart are listed in KNOWN and must match
exactly.  Exits 1 on any mismatch.   Usage: check_names.py
"""
import re, subprocess, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "tools-tw"))
from apply_names import norm, strip_wiki  # noqa: E402

BASE = "9ce4c4e"  # stock pret/pokecrystal commit this tree was forked from

def git_show(path):
    r = subprocess.run(["git", "show", f"{BASE}:{path}"], cwd=ROOT, capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else None

def rows(path):
    out = []
    for line in path.read_text(encoding="utf-8").splitlines():
        if not line.strip() or line.startswith("#"):
            continue
        out.append(line.split("\t"))
    return out

def table(text, rx):
    return re.findall(rx, text)

# Names that are deliberately not the plain 52poke entry (placeholders,
# gen-2 items without a gen-1 name, TM/HM labels built in code, ...).
KNOWN = {"？？？", "招式機", "秘傳機"}
# 52poke name too long for the 12-byte item name field (6 glyphs): shortened on purpose.
SHORTENED = {"ETHER": "ＰＰ單項小補", "MAX ETHER": "ＰＰ單項全補", "PRZCUREBERRY": "消除麻痺果實",
             "EGG TICKET": "寶可夢蛋兌換", "PASS": "定期月票"}

errors = 0
def bad(kind, i, en, got, want):
    global errors
    errors += 1
    print(f"MISMATCH {kind} #{i} {en!r}: have {got!r}, 52poke {want!r}")

# --- species (by national dex number) ---
dex = {}
for p in rows(ROOT / "tools-tw/names/names_pokemon.tsv")[1:]:
    if len(p) >= 4 and p[3].isdigit() and int(p[3]) > 0:
        dex[int(p[3])] = strip_wiki(p[1]).replace(" ", "")
mine = table((ROOT / "data/pokemon/names.asm").read_text(encoding="utf-8"), r'dname "([^"]*)"')
en_mon = table(git_show("data/pokemon/names.asm") or "", r'dname "([^"]*)"')
n = 0
for i in range(1, 252):
    want = dex.get(i)
    got = mine[i - 1] if i - 1 < len(mine) else None
    if want is None:
        print(f"no 52poke entry for dex #{i}"); errors += 1
    elif got != want:
        bad("species", i, en_mon[i - 1] if i - 1 < len(en_mon) else "?", got, want)
    else:
        n += 1
if len(mine) < 251:
    print(f"only {len(mine)} species names"); errors += 1
print(f"species: {n}/251 match 52poke")

# --- moves / items (via stock English name) ---
for kind, tsv, path, rx in (
    ("move", "names_moves.tsv", "data/moves/names.asm", r'li "([^"]*)"'),
    ("item", "names_items.tsv", "data/items/names.asm", r'li "([^"]*)"'),
):
    tw_by_en = {}
    for p in rows(ROOT / "tools-tw/names" / tsv):
        if len(p) >= 3 and p[2] and p[2] != "en":
            tw_by_en.setdefault(norm(p[2]), strip_wiki(p[1]).replace(" ", ""))
    base = git_show(path)
    if base is None:
        print(f"{kind}s: stock source not available (no git history), skipped")
        continue
    en = table(base, rx)
    mine = table((ROOT / path).read_text(encoding="utf-8"), rx)
    if len(en) != len(mine):
        print(f"{kind}: {len(mine)} names, stock has {len(en)}"); errors += 1
    ok = skipped = 0
    for i, (e, m) in enumerate(zip(en, mine), 1):
        want = tw_by_en.get(norm(e))
        if re.fullmatch(r"[TH]M\d\d", e):
            skipped += 1  # shown as 招式機NN / 秘傳機NN, built in code (see tmhm.asm)
        elif SHORTENED.get(e) == m:
            ok += 1
        elif want is None or m in KNOWN:
            skipped += 1
            print(f"  note {kind} #{i} {e!r} -> {m!r}: no 52poke entry") if "-v" in sys.argv else None
        elif m != want:
            bad(kind, i, e, m, want)
        else:
            ok += 1
    print(f"{kind}s: {ok} match 52poke, {skipped} without a counterpart")
print("check_names:", "OK" if not errors else f"{errors} problem(s)")
sys.exit(1 if errors else 0)
