#!/usr/bin/env python3
"""Fail on untranslated English in dialogue strings.

A 1-byte Latin letter run in text/line/cont/para/next/done strings is drawn with
the font tiles that the DFS engine recycles as CJK glyph slots, so it shows up
as garbled half-drawn glyphs.  <TOKENS>, #MON-style macros and <PLAYER> are fine.
Usage: check_text_lang.py [--all] [paths...]   (default: the slice 1-2 maps and
the shared dialogue files)
"""
import re, sys, pathlib
ROOT = pathlib.Path(__file__).resolve().parents[1]
# Maps the slice 1-2 player can reach in the Gen 1 era (era-3-only Gen 2 maps
# such as PewterCity/Route2/PewterGym are excluded; they are listed by --all).
SLICE_MAPS = """PalletTown Route1 Route1Gen1 RedsHouse1F RedsHouse2F BluesHouse OaksLab
ViridianCityGen1 ViridianMart ViridianPokecenter1F ViridianNicknameSpeechHouse Route2Gen1
Route2NuggetHouse Route2Gate PewterCityGen1 PewterGymGen1 PewterMart PewterPokecenter1F
PewterNidoranSpeechHouse PewterSnoozeSpeechHouse Route3 ViridianForest ViridianForestSouthGate
ViridianForestNorthGate ViridianSchoolHouse PewterMuseum""".split()
# Milestone 3 (round 2, Johto opening): Victory Road gate south to Violet / Sprout Tower.
# PlayersHouse1F/2F are locked in round 2 (Kris's house) and not listed.
SLICE_MAPS += """VictoryRoadGate Route26 Route26HealHouse DayOfWeekSiblingsHouse Route27
Route27SandstormHouse TohjoFalls NewBarkTown ElmsLab PlayersNeighborsHouse ElmsHouse Route29
Route29Route46Gate CherrygroveCity CherrygrovePokecenter1F CherrygroveMart GuideGentsHouse
CherrygroveGymSpeechHouse CherrygroveEvolutionSpeechHouse Route30 Route30BerryHouse
MrPokemonsHouse Route31 Route31VioletGate VioletCity VioletMart VioletPokecenter1F
VioletNicknameSpeechHouse VioletKylesHouse VioletGym EarlsPokemonAcademy SproutTower1F
SproutTower2F SproutTower3F Route32 Route32Pokecenter1F Route32RuinsOfAlphGate Route36
Route36RuinsOfAlphGate Route46 DarkCaveVioletEntrance""".split()
# Milestone 4: Route 32 south -> Union Cave -> Route 33 -> Azalea (Slowpoke Well, Bugsy) -> Ilex Forest
SLICE_MAPS += """UnionCave1F UnionCaveB1F UnionCaveB2F Route33 AzaleaTown AzaleaPokecenter1F AzaleaMart
CharcoalKiln KurtsHouse AzaleaGym SlowpokeWellB1F SlowpokeWellB2F IlexForestAzaleaGate IlexForest
Route34IlexForestGate""".split()
SHARED = ["data/text/std_text.asm", "data/text/common_1.asm", "data/text/common_2.asm", "data/text/common_3.asm",
          "data/text/battle.asm", "data/text/trade.asm"]
LINE_RE = re.compile(r'^\s*(?:text|line|cont|para|next|done|db|text_start)\s+"([^"]*)"')
def english(s):
    s = re.sub(r"<[^>]*>", "", s)
    s = re.sub(r"[#]MON|#mon", "", s)
    return re.search(r"[A-Za-z]{2,}", s)
def files(args):
    if args and args[0] != "--all":
        return [ROOT / a for a in args]
    out = []
    for n in SLICE_MAPS:
        for d in ("maps", "maps/gen1"):
            f = ROOT / d / f"{n}.asm"
            if f.exists(): out.append(f)
    if args and args[0] == "--all":
        out = sorted((ROOT / "maps").rglob("*.asm"))
    out += [ROOT / s for s in SHARED if (ROOT / s).exists()]
    return out
bad = 0
shared_en = 0
for f in files(sys.argv[1:]):
    for i, l in enumerate(f.read_text(errors="ignore").splitlines(), 1):
        m = LINE_RE.match(l.split(";")[0] if '";' not in l else l)
        if m and english(m.group(1)):
            if f.parent.name == "text" and not sys.argv[1:]:
                shared_en += 1  # shared dialogue: only part of it is reachable yet
                continue
            bad += 1
            print(f"{f.relative_to(ROOT)}:{i}: {m.group(1)}")
print(f"{bad} English dialogue lines in slice maps ({shared_en} shared-dialogue lines still English, not audited as reachable)", file=sys.stderr)
sys.exit(1 if bad else 0)
