#!/usr/bin/env python3
"""Independent Gen 2 (US Crystal) save parser, written from the vanilla layout
(the same offsets PKHeX's SAV2 uses for Crystal U), not from this build's symbols.

Checks: both checksums, player/rival/OT/nickname fields contain only the English
character set, party species/level/moves/items are vanilla IDs.  Exit 0 = PKHeX-safe.

Usage: parse_gen2_save.py <file.sav> [--expect-player RED --expect-rival BLUE]
"""
import re, subprocess, sys, os

SIZE_MIN = 0x8000
# vanilla US Crystal offsets (file offset = bank*0x2000 + (addr-0xa000))
MAIN_START, MAIN_END, MAIN_SUM = 0x2009, 0x2B82, 0x2D0D     # sGameData..sGameDataEnd-1, sChecksum
BACK_START, BACK_END, BACK_SUM = 0x1209, 0x1D82, 0x1F0D     # sBackupGameData.., sBackupChecksum
PLAYER_ID, PLAYER_NAME, RIVAL_NAME = 0x2009, 0x200B, 0x2021
MONEY = 0x23DC
JOHTO_BADGES, KANTO_BADGES = 0x23E5, 0x23E6
PARTY = 0x2865          # count, species[6]+$ff, 6x48 structs, 6x11 OTs, 6x11 nicknames

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def vanilla_list(path, kw):
    root = subprocess.check_output(["git", "-C", ROOT, "rev-list", "--max-parents=0", "HEAD"], text=True).split()[-1]
    src = subprocess.check_output(["git", "-C", ROOT, "show", f"{root}:{path}"], text=True)
    return [m.group(1) for m in re.finditer(rf'^\s*{kw} "([^"]*)"', src, re.M)]


SPECIES = vanilla_list("data/pokemon/names.asm", "dname")
MOVES = vanilla_list("data/moves/names.asm", "li")
ITEMS = vanilla_list("data/items/names.asm", "li")

CHARS = {0x7F: " "}
for i, c in enumerate("ABCDEFGHIJKLMNOPQRSTUVWXYZ():;[]"):
    CHARS[0x80 + i] = c
for i, c in enumerate("abcdefghijklmnopqrstuvwxyz"):
    CHARS[0xA0 + i] = c
for i, c in enumerate("0123456789"):
    CHARS[0xF6 + i] = c
CHARS.update({0xE1: "PK", 0xE2: "MN", 0xE3: "-", 0xE6: "?", 0xE7: "!", 0xE8: ".", 0xF3: "/", 0xF4: ",", 0xEF: "♂", 0xF5: "♀", 0xE0: "'"})


def name(buf, off, n=11):
    s, bad = "", []
    for i in range(n):
        b = buf[off + i]
        if b == 0x50:
            return s, bad
        if b in CHARS:
            s += CHARS[b]
        else:
            bad.append(b); s += f"<{b:02x}>"
    bad.append("no terminator")
    return s, bad


def csum(buf, a, b):
    return sum(buf[a:b + 1]) & 0xFFFF


def main():
    path = sys.argv[1]
    exp = dict(zip(sys.argv[2::2], sys.argv[3::2]))
    d = open(path, "rb").read()
    ok = True

    def check(cond, msg):
        nonlocal ok
        print(("  OK   " if cond else "  FAIL ") + msg)
        ok &= bool(cond)

    print(f"{path}: {len(d)} bytes")
    check(len(d) >= SIZE_MIN, "size >= 32 KiB")
    m_calc, m_st = csum(d, MAIN_START, MAIN_END), d[MAIN_SUM] | d[MAIN_SUM + 1] << 8
    b_calc, b_st = csum(d, BACK_START, BACK_END), d[BACK_SUM] | d[BACK_SUM + 1] << 8
    check(m_calc == m_st, f"main checksum {m_st:04x} (calc {m_calc:04x})")
    check(b_calc == b_st, f"backup checksum {b_st:04x} (calc {b_calc:04x})")
    check(d[MAIN_START:MAIN_END + 1] == d[BACK_START:BACK_END + 1], "backup copy == main copy")
    pn, pbad = name(d, PLAYER_NAME); rn, rbad = name(d, RIVAL_NAME)
    tid = d[PLAYER_ID] << 8 | d[PLAYER_ID + 1]
    money = d[MONEY] << 16 | d[MONEY + 1] << 8 | d[MONEY + 2]
    print(f"  TID {tid}  money {money}  johto badges {d[JOHTO_BADGES]:08b}  kanto badges {d[KANTO_BADGES]:08b}")
    check(not pbad, f"player name '{pn}' is English charset")
    check(not rbad, f"rival name '{rn}' is English charset")
    if "--expect-player" in exp: check(pn == exp["--expect-player"], f"player == {exp['--expect-player']}")
    if "--expect-rival" in exp: check(rn == exp["--expect-rival"], f"rival == {exp['--expect-rival']}")
    n = d[PARTY]
    check(1 <= n <= 6, f"party count {n}")
    species_list = d[PARTY + 1:PARTY + 1 + n]
    check(d[PARTY + 1 + n] == 0xFF, "species list terminated by $ff")
    structs = PARTY + 8
    ots, nicks = structs + 6 * 48, structs + 6 * 48 + 6 * 11
    for i in range(n):
        s = structs + 48 * i
        sp, item, mv = d[s], d[s + 1], list(d[s + 2:s + 6])
        lvl = d[s + 0x1F]
        otid = d[s + 6] << 8 | d[s + 7]
        caught = d[s + 0x1D:s + 0x1F]
        on, obad = name(d, ots + 11 * i); nn, nbad = name(d, nicks + 11 * i)
        print(f"  #{i+1} {SPECIES[sp-1] if 1 <= sp <= 251 else sp} L{lvl} item {ITEMS[item-1] if item else '-'} "
              f"moves {[MOVES[m-1] for m in mv if m]} OT '{on}' ({otid}) nick '{nn}' caught {caught.hex()}")
        check(1 <= sp <= 251 and sp == species_list[i], f"#{i+1} species id valid and matches list")
        check(1 <= lvl <= 100, f"#{i+1} level")
        check(all(m <= 251 for m in mv) and mv[0], f"#{i+1} move ids vanilla")
        check(item < 256 and (item == 0 or ITEMS[item - 1] not in ("TERU-SAMA",)), f"#{i+1} held item vanilla")
        check(not obad and not nbad, f"#{i+1} OT/nickname English charset")
        check(otid == tid or i > 0, f"#{i+1} OT ID == player TID")
    print("RESULT:", "PKHeX-safe" if ok else "PROBLEMS")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
