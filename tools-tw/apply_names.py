#!/usr/bin/env python3
"""Rewrite Crystal name tables using official TW 52poke names.

Names are stored in the original fixed-width / $-terminated slots;
CJK fits because each character is two bytes and official names are
short enough after a few manual shortenings (TM/HM).
"""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

ITEM_ALIASES = {
    "MASTERBALL": "MASTERBALL",
    "ULTRABALL": "ULTRABALL",
    "BRIGHTPOWDER": "BRIGHTPOWDER",
    "GREATBALL": "GREATBALL",
    "POKEBALL": "POKEBALL",
    "BICYCLE": "BICYCLE",
    "MOONSTONE": "MOONSTONE",
    "ANTIDOTE": "ANTIDOTE",
    "BURNHEAL": "BURNHEAL",
    "ICEHEAL": "ICEHEAL",
    "AWAKENING": "AWAKENING",
    "PARLYZHEAL": "PARALYZEHEAL",
    "PARALYZEHEAL": "PARALYZEHEAL",
    "FULLRESTORE": "FULLRESTORE",
    "MAXPOTION": "MAXPOTION",
    "HYPERPOTION": "HYPERPOTION",
    "SUPERPOTION": "SUPERPOTION",
    "POTION": "POTION",
    "ESCAPEROPE": "ESCAPEROPE",
    "REPEL": "REPEL",
    "MAXELIXER": "MAXELIXIR",
    "MAXELIXIR": "MAXELIXIR",
    "FIRESTONE": "FIRESTONE",
    "THUNDERSTONE": "THUNDERSTONE",
    "WATERSTONE": "WATERSTONE",
    "OAKSPARCEL": "OAKSPARCEL",
    "HPUP": "HPUP",
    "PROTEIN": "PROTEIN",
    "IRON": "IRON",
    "CARBOS": "CARBOS",
    "LUCKYPUNCH": "LUCKYPUNCH",
    "CALCIUM": "CALCIUM",
    "RARECANDY": "RARECANDY",
    "XACCURACY": "XACCURACY",
    "LEAFSTONE": "LEAFSTONE",
    "METALPOWDER": "METALPOWDER",
    "NUGGET": "NUGGET",
    "POKEDOLL": "POKEDOLL",
    "FULLHEAL": "FULLHEAL",
    "REVIVE": "REVIVE",
    "MAXREVIVE": "MAXREVIVE",
    "GUARDSPEC": "GUARDSPEC",
    "SUPERREPEL": "SUPERREPEL",
    "MAXREPEL": "MAXREPEL",
    "DIREHIT": "DIREHIT",
    "FRESHWATER": "FRESHWATER",
    "SODAPOP": "SODAPOP",
    "LEMONADE": "LEMONADE",
    "XATTACK": "XATTACK",
    "XDEFEND": "XDEFENSE",
    "XDEFENSE": "XDEFENSE",
    "XSPEED": "XSPEED",
    "XSPECIAL": "XSPATK",  # may not match; try also SPECIAL
    "COINCASE": "COINCASE",
    "ITEMFINDER": "ITEMFINDER",
    "DOWSINGMACHINE": "ITEMFINDER",
    "EXPSHARE": "EXPSHARE",
    "OLDROD": "OLDROD",
    "GOODROD": "GOODROD",
    "SILVERLEAF": "SILVERLEAF",
    "SUPERROD": "SUPERROD",
    "PPUP": "PPUP",
    "ETHER": "ETHER",
    "MAXETHER": "MAXETHER",
    "ELIXER": "ELIXIR",
    "ELIXIR": "ELIXIR",
    "REDSCALE": "REDSCALE",
    "SECRETPOTION": "SECRETPOTION",
    "SSTICKET": "SSTICKET",
    "MYSTERYEGG": "MYSTERYEGG",
    "CLEARBELL": "CLEARBELL",
    "SILVERWING": "SILVERWING",
    "MOOMOOMILK": "MOOMOOMILK",
    "QUICKCLAW": "QUICKCLAW",
    "PSNCUREBERRY": "PRZNCUREBERRY",
    "GOLDLEAF": "GOLDLEAF",
    "SOFTSAND": "SOFTSAND",
    "SHARPBEAK": "SHARPBEAK",
    "PRZCUREBERRY": "PRZCUREBERRY",
    "BURNTBERRY": "BURNTBERRY",
    "ICEBERRY": "ICEBERRY",
    "POISONBARB": "POISONBARB",
    "KINGSROCK": "KINGSROCK",
    "BITTERBERRY": "BITTERBERRY",
    "MINTBERRY": "MINTBERRY",
    "REDAPRICORN": "REDAPRICORN",
    "TINYMUSHROOM": "TINYMUSHROOM",
    "BIGMUSHROOM": "BIGMUSHROOM",
    "SILVERPOWDER": "SILVERPOWDER",
    "BLUAPRICORN": "BLUEAPRICORN",
    "BLUEAPRICORN": "BLUEAPRICORN",
    "AMULETCOIN": "AMULETCOIN",
    "YLWAPRICORN": "YELLOWAPRICORN",
    "YELLOWAPRICORN": "YELLOWAPRICORN",
    "GRNAPRICORN": "GREENAPRICORN",
    "GREENAPRICORN": "GREENAPRICORN",
    "CLEANSETAG": "CLEANSETAG",
    "MYSTICWATER": "MYSTICWATER",
    "TWISTEDSPOON": "TWISTEDSPOON",
    "WHTAPRICORN": "WHITEAPRICORN",
    "WHITEAPRICORN": "WHITEAPRICORN",
    "BLACKBELT": "BLACKBELT",
    "BLKAPRICORN": "BLACKAPRICORN",
    "BLACKAPRICORN": "BLACKAPRICORN",
    "PNKAPRICORN": "PINKAPRICORN",
    "PINKAPRICORN": "PINKAPRICORN",
    "BLACKGLASSES": "BLACKGLASSES",
    "SLOWPOKETAIL": "SLOWPOKETAIL",
    "PINKBOW": "PINKBOW",
    "STICK": "STICK",
    "SMOKEBALL": "SMOKEBALL",
    "NEVERMELTICE": "NEVERMELTICE",
    "MAGNET": "MAGNET",
    "MIRACLEBERRY": "MIRACLEBERRY",
    "PEARL": "PEARL",
    "BIGPEARL": "BIGPEARL",
    "EVERSTONE": "EVERSTONE",
    "SPELLTAG": "SPELLTAG",
    "RAGECANDYBAR": "RAGECANDYBAR",
    "GSBALL": "GSBALL",
    "BLUECARD": "BLUECARD",
    "MIRACLESEED": "MIRACLESEED",
    "THICKCLUB": "THICKCLUB",
    "FOCUSBAND": "FOCUSBAND",
    "ENERGYPOWDER": "ENERGYPOWDER",
    "ENERGYROOT": "ENERGYROOT",
    "HEALPOWDER": "HEALPOWDER",
    "REVIVALHERB": "REVIVALHERB",
    "HARDSTONE": "HARDSTONE",
    "LUCKYEGG": "LUCKYEGG",
    "CARDKEY": "CARDKEY",
    "MACHINEPART": "MACHINEPART",
    "EGGTICKET": "EGGTICKET",
    "LOSTITEM": "LOSTITEM",
    "STARDUST": "STARDUST",
    "STARPIECE": "STARPIECE",
    "BASEMENTKEY": "BASEMENTKEY",
    "PASS": "PASS",
    "CHARCOAL": "CHARCOAL",
    "BERRYJUICE": "BERRYJUICE",
    "SCOPELENS": "SCOPELENS",
    "METALCOAT": "METALCOAT",
    "DRAGONFANG": "DRAGONFANG",
    "LEFTOVERS": "LEFTOVERS",
    "MYSTERYBERRY": "MYSTERYBERRY",
    "DRAGONSCALE": "DRAGONSCALE",
    "BERSERKGENE": "BERSERKGENE",
    "SACREDASH": "SACREDASH",
    "HEAVYBALL": "HEAVYBALL",
    "FLOWERMAIL": "FLOWERMAIL",
    "LEVELBALL": "LEVELBALL",
    "LUREBALL": "LUREBALL",
    "FASTBALL": "FASTBALL",
    "LIGHTBALL": "LIGHTBALL",
    "FRIENDBALL": "FRIENDBALL",
    "MOONBALL": "MOONBALL",
    "LOVEBALL": "LOVEBALL",
    "NORMALBOX": "NORMALBOX",
    "GORGEOUSBOX": "GORGEOUSBOX",
    "SUNSTONE": "SUNSTONE",
    "POLKADOTBOW": "POLKADOTBOW",
    "UPGRADE": "UPGRADE",
    "BERRY": "BERRY",
    "GOLDBERRY": "GOLDBERRY",
    "SQUIRTBOTTLE": "SQUIRTBOTTLE",
    "PARKBALL": "PARKBALL",
    "RAINBOWWING": "RAINBOWWING",
    "BRICKPIECE": "BRICKPIECE",
    "SURFMAIL": "SURFMAIL",
    "LITEBLUEMAIL": "LITEBLUEMAIL",
    "PORTRAITMAIL": "PORTRAITMAIL",
    "LOVELYMAIL": "LOVELYMAIL",
    "EONMAIL": "EONMAIL",
    "MORPHMAIL": "MORPHMAIL",
    "BLUESKYMAIL": "BLUESKYMAIL",
    "MUSICMAIL": "MUSICMAIL",
    "MIRAGEMAIL": "MIRAGEMAIL",
}

# Crystal English (normalized) -> official TW when TSV is messy/missing
ITEM_FORCE = {
    "寶貝球": "寶貝球",  # already TW; prefer existing slice wording unless TSV used
    "大木的包裹": "大木的包裹",
    "TERUSAMA": "？？？",
    "?": "？",
}

MOVE_ALIASES = {
    "DOUBLESLAP": "DOUBLESLAP",
    "THUNDERPUNCH": "THUNDERPUNCH",
    "VICEGRIP": "VICEGRIP",
    "VICEGRIP": "VISEGRIP",
    "SANDATTACK": "SANDATTACK",
    "SONICBOOM": "SONICBOOM",
    "BUBBLEBEAM": "BUBBLEBEAM",
    "SOLARBEAM": "SOLARBEAM",
    "POISONPOWDER": "POISONPOWDER",
    "THUNDERSHOCK": "THUNDERSHOCK",
    "SELFDESTRUCT": "SELFDESTRUCT",
    "SOFTBOILED": "SOFTBOILED",
    "HIJUMPKICK": "HIGHJUMPKICK",
    "HIGHJUMPKICK": "HIGHJUMPKICK",
    "FAINTATTACK": "FEINTATTACK",
    "FEINTATTACK": "FEINTATTACK",
    "CONVERSION2": "CONVERSION2",
    "DYNAMICPUNCH": "DYNAMICPUNCH",
    "DRAGONBREATH": "DRAGONBREATH",
    "EXTREMESPEED": "EXTREMESPEED",
    "ANCIENTPOWER": "ANCIENTPOWER",
    "DOUBLESLAP": "DOUBLESLAP",
}

def norm(s: str) -> str:
    s = s.upper()
    s = s.replace("♀", "F").replace("♂", "M")
    s = s.replace("#", "POKE").replace("POKé", "POKE").replace("POKÉ", "POKE")
    for ch in " .-'/_":
        s = s.replace(ch, "")
    return s


def strip_wiki(s: str) -> str:
    s = re.sub(r"\{\{[^}]*\}\}", "", s)
    s = re.sub(r"<[^>]+>", "", s)
    return s.strip()


def enc_len(s: str) -> int:
    return sum(2 if ord(c) > 0x7F else 1 for c in s)


def load_tsv(path: Path) -> dict[str, str]:
    mapping: dict[str, str] = {}
    for line in path.read_text(encoding="utf-8").splitlines():
        if not line.strip() or line.startswith("#"):
            continue
        parts = line.split("\t")
        if len(parts) < 3:
            continue
        sc, tw, en = parts[0], strip_wiki(parts[1]), parts[2]
        if en.strip().lower() in {"en", ""} or tw.strip().lower() in {"tw", "sc"}:
            if "tw" in (sc, tw, en) and "en" in (sc, tw, en):
                continue
        tw = tw.replace(" ", "")
        if not tw or not en or en.lower() == "en":
            continue
        mapping[norm(en)] = tw
        # also index without female/male marks
        mapping[norm(en.replace("♀", "").replace("♂", ""))] = tw
    return mapping


def shorten(tw: str, limit: int) -> str:
    if enc_len(tw) <= limit:
        return tw
    # drop 的 / middle punctuation first
    for ch in "的・·－- ":
        if enc_len(tw) <= limit:
            break
        tw = tw.replace(ch, "")
    if enc_len(tw) <= limit:
        return tw
    # keep as many leading CJK chars as fit
    out = ""
    for c in tw:
        if enc_len(out + c) > limit:
            break
        out += c
    return out


def load_current_names(path: Path, pattern: str) -> list[tuple[str, str]]:
    """Return list of (full_line, name) for dname/li lines, plus non-name lines as (line, None)."""
    rows = []
    rx = re.compile(pattern)
    for line in path.read_text(encoding="utf-8").splitlines(True):
        m = rx.search(line)
        if m:
            rows.append((line, m.group(1), m))
        else:
            rows.append((line, None, None))
    return rows


def main() -> int:
    mon_map = load_tsv(ROOT / "tools-tw/names/names_pokemon.tsv")
    item_map = load_tsv(ROOT / "tools-tw/names/names_items.tsv")
    move_map = load_tsv(ROOT / "tools-tw/names/names_moves.tsv")

    # Extra English keys that 52poke may list with different punctuation
    extra_item = {
        "XSPATK": None,
        "XSPECIAL": None,
        "POKEBALL": None,
    }
    # Debug: show some keys
    sample = [k for k in item_map if "BALL" in k][:12]
    print("item ball keys", sample)
    print("pikachu", mon_map.get("PIKACHU"), "eevee", mon_map.get("EEVEE"))
    print("thundershock", move_map.get("THUNDERSHOCK"), move_map.get("THUNDERSHOCK"))

    unmatched = {"mon": [], "item": [], "move": []}
    shortened = []

    # Pokemon
    path = ROOT / "data/pokemon/names.asm"
    out = []
    for line, name, _ in load_current_names(path, r'\tdname "([^"]*)"'):
        if name is None:
            out.append(line)
            continue
        if name.startswith("？") or name == "?????":
            tw = "？？？？？"
        elif name == "EGG":
            tw = "蛋"
        else:
            key = norm(name)
            tw = mon_map.get(key)
            if tw is None:
                # NIDORAN♀ already in name
                unmatched["mon"].append(name)
                tw = name
            tw = shorten(tw, 10)
            if tw != mon_map.get(key, tw) and mon_map.get(key):
                shortened.append((name, mon_map[key], tw))
        out.append(f'\tdname "{tw}"\n' if line.endswith("\n") else f'\tdname "{tw}"')
    path.write_text("".join(out), encoding="utf-8")

    # Items
    path = ROOT / "data/items/names.asm"
    out = []
    for line, name, _ in load_current_names(path, r'\tli "([^"]*)"'):
        if name is None:
            out.append(line)
            continue
        if name in ("寶貝球", "大木的包裹"):
            tw = name
        elif name == "TERU-SAMA":
            tw = "？？？"
        elif name == "?":
            tw = "？"
        elif re.fullmatch(r"TM\d{2}", name):
            tw = "ＴＭ" + name[2:]  # ＴＭ01 ASCII digits ok; prefer fullwidth digits
            tw = "ＴＭ" + "".join(chr(0xFF10 + int(d)) for d in name[2:])
        elif re.fullmatch(r"HM\d{2}", name):
            tw = "ＨＭ" + "".join(chr(0xFF10 + int(d)) for d in name[2:])
        else:
            key = ITEM_ALIASES.get(norm(name), norm(name))
            tw = item_map.get(key) or item_map.get(norm(name))
            if tw is None:
                unmatched["item"].append(name)
                tw = name
            orig = tw
            tw = shorten(tw, 12)
            if orig != tw:
                shortened.append((name, orig, tw))
        out.append(f'\tli "{tw}"\n')
    path.write_text("".join(out), encoding="utf-8")

    # Moves
    path = ROOT / "data/moves/names.asm"
    out = []
    for line, name, _ in load_current_names(path, r'\tli "([^"]*)"'):
        if name is None:
            out.append(line)
            continue
        key = MOVE_ALIASES.get(norm(name), norm(name))
        tw = move_map.get(key) or move_map.get(norm(name))
        if tw is None:
            unmatched["move"].append(name)
            tw = name
        orig = tw
        tw = shorten(tw, 12)
        if orig != tw:
            shortened.append((name, orig, tw))
        out.append(f'\tli "{tw}"\n')
    path.write_text("".join(out), encoding="utf-8")

    print("UNMATCHED mon", unmatched["mon"])
    print("UNMATCHED item", unmatched["item"])
    print("UNMATCHED move", unmatched["move"])
    print("SHORTENED", shortened)
    return 0


if __name__ == "__main__":
    sys.exit(main())
