#!/usr/bin/env python3
"""Build-time lint: simulate the engine's outdoor sprite VRAM allocation
(AddSpriteGFX + SortUsedSprites + ArrangeUsedSprites) for every map group's
GroupSprites list.  Two tile tables of $80 tiles hold at most 20 twelve-tile
sprites; entries past that get no slot and the engine then keeps their sprite
*type* (1-3) as their tile number, so e.g. the fruit tree's graphics landed on
the player's tiles 3-6 and a follower could be drawn with another sprite's tiles.
Fails if any entry of any list does not fit, and if the player/follower do not
sit in the first (walking-frame) table."""
import re, sys, os
os.chdir(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))

ids = {}
for l in open('constants/sprite_constants.asm'):
    m = re.match(r'\s*const (SPRITE_\w+)\s*;\s*([0-9a-fA-F]+)', l)
    if m:
        ids[m.group(1)] = int(m.group(2), 16)
by_id = {v: k for k, v in ids.items()}

types = {}      # sprite id -> (length in tiles, type)
n = 0
for l in open('data/sprites/sprites.asm'):
    m = re.match(r'\s*overworld_sprite\s+\w+,\s*(\d+),\s*(\w+_SPRITE)', l)
    if m:
        n += 1
        types[n] = (int(m.group(1)), {'WALKING_SPRITE': 1, 'STANDING_SPRITE': 2, 'STILL_SPRITE': 3}[m.group(2)])
MAXLIST = int(re.search(r'MAX_OUTDOOR_SPRITES EQU (\d+)', open('constants/map_data_constants.asm').read()).group(1))
CAP = 32


def length(t):
    return 4 if t == 3 else 12


def simulate(names):
    """Exact model of AddSpriteGFX + SortUsedSprites (exchange sort, ascending type,
    unstable) + ArrangeUsedSprites.  Returns ([sprite ids in final order], {id: tile}).
    An id missing from the dict got no slot (the engine leaves its type as its tile)."""
    used = [1]                      # the player's sprite (a walking sprite) is entry 0
    for nm in names:
        s = ids[nm]
        if s not in used:
            used.append(s)
    def ty(s):
        return types[s][1] if s in types else 1   # mon sprites are walking-type icons
    e = list(used)
    n = len(e)
    for i in range(n - 1):
        for j in range(n - 1, i, -1):
            if ty(e[j]) < ty(e[i]):
                e[i], e[j] = e[j], e[i]
    slots = {}
    b = 0
    i = 0
    while i < n:                     # first table
        a = b + length(ty(e[i]))
        if a > 0x80:
            break
        slots[e[i]] = b
        b = a
        i += 1
    b = 0x80
    while i < n:                     # second table (a carry quits)
        a = b + length(ty(e[i]))
        if a >= 0x100:
            break
        slots[e[i]] = b
        b = a
        i += 1
    return e, slots


rc = 0
src = open('data/maps/outdoor_sprites.asm').read()
for m in re.finditer(r'(\w+)GroupSprites:\n((?:\tdb \w+\n)+)', src):
    grp, body = m.group(1), re.findall(r'db (\w+)', m.group(2))
    if grp == 'CableClub':
        continue            # vanilla's short list (never used outdoors)
    if len(body) != MAXLIST:
        print(f"check_sprite_capacity: {grp}GroupSprites has {len(body)} entries, expected {MAXLIST}", file=sys.stderr); rc = 1
    entries, slots = simulate([b for b in body if b in ids])
    lost = [by_id[e] for e in entries if e not in slots]
    if lost:
        print(f"check_sprite_capacity: {grp}GroupSprites does not fit in VRAM; no slot for {', '.join(lost)}", file=sys.stderr)
        rc = 1
    if grp in ('Pallet', 'Viridian', 'Pewter', 'Cerulean', 'NewBark', 'Cherrygrove', 'Violet', 'Blackthorn'):
        for need in ('SPRITE_PIKACHU',):
            if slots.get(ids[need], 0x80) >= 0x80:
                print(f"check_sprite_capacity: {grp}: {need} is not in the first (walking) table", file=sys.stderr); rc = 1
sys.exit(rc)
