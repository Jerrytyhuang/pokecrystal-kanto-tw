#!/usr/bin/env python3
"""M3: round-2 Johto trainers do not offer phone numbers yet (their call texts are not
translated).  After a win, talking to them shows only the after-battle text.  Inserts a
short-circuit right after the script's `opentext`; idempotent.  no_phone_offer.py Map..."""
import re, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
MARK = "\t; Kanto TW (M3): no phone-number offer yet\n"
for name in sys.argv[1:]:
    p = ROOT / "maps" / f"{name}.asm"
    s = p.read_text(encoding="utf-8")
    out, n = [], 0
    for m in re.finditer(r"(?ms)^(Trainer\w+):\n\ttrainer [^\n]*\n\n\.Script:\n(.*?)(?=^Trainer\w+:\n\ttrainer |\Z)", s):
        body = m.group(2)
        if "askforphonenumber" not in body or MARK in body:
            continue
        after = re.search(r"writetext (\w+)\n\t(?:promptbutton|waitbutton)\n\tsetevent EVENT_\w+_ASKED_FOR_PHONE_NUMBER", body)
        op = body.index("\topentext\n")
        ins = MARK + f"\twritetext {after.group(1)}\n\twaitbutton\n\tclosetext\n\tend\n\n"
        a = m.start(2) + op + len("\topentext\n")
        out.append((a, ins)); n += 1
    for a, ins in sorted(out, reverse=True):
        s = s[:a] + ins + s[a:]
    p.write_text(s, encoding="utf-8")
    print(name, n)
