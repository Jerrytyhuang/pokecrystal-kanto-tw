#!/usr/bin/env python3
"""Fail the build if the ROM leaves the plain-MBC3 envelope.

Kanto TW ships as a 2 MB MBC3+TIMER+RAM+BATTERY ROM, the same mapper and size
as retail Crystal, so every emulator, flash cart and MBC3 repro cart runs it
and the RTC (day/night, weekday events) keeps working.  ROM banks $80+ only
exist on MBC30, which several emulators/carts map as MBC3 (bank & $7F).

usage: check_rom_layout.py ROM.gbc ROM.map
"""
import re
import sys

rom_path, map_path = sys.argv[1], sys.argv[2]
rom = open(rom_path, "rb").read()
errors = []
if len(rom) != 0x200000:
    errors.append(f"ROM is {len(rom):#x} bytes, expected 0x200000 (2 MB)")
if rom[0x147] != 0x10:
    errors.append(f"cart type {rom[0x147]:#04x}, expected 0x10 (MBC3+TIMER+RAM+BATTERY)")
if rom[0x148] != 0x06:
    errors.append(f"ROM size code {rom[0x148]:#04x}, expected 0x06 (2 MB)")
if rom[0x149] != 0x03:
    errors.append(f"RAM size code {rom[0x149]:#04x}, expected 0x03 (32 KB)")
bank = None
for line in open(map_path, encoding="utf-8", errors="replace"):
    m = re.match(r"ROMX bank #(\d+):", line)
    if m:
        bank = int(m.group(1))
        continue
    if re.match(r"\S", line):
        bank = None
    m = re.match(r"\s+SECTION: \$[0-9a-f]+(?:-\$[0-9a-f]+)? \(\$([0-9a-f]+) bytes?\) \[\"([^\"]+)\"\]", line)
    if m and bank is not None and bank >= 0x80 and int(m.group(1), 16):
        errors.append(f"section {m.group(2)!r} is in bank {bank:#x} (>= $80)")
if errors:
    print("check_rom_layout: " + "\n  ".join(errors), file=sys.stderr)
    sys.exit(1)
print(f"check_rom_layout: OK ({rom_path}: 2 MB, MBC3+RTC, all banks < $80)")
