"""Absolute check of the follower Pikachu's sprite tiles in VRAM.

The follower is a mon-icon sprite (SPRITE_PIKACHU); its 12-tile slot must always
hold the Pikachu icon frames, in VRAM bank 1 for slots < $80 (the walking frames
live at slot + $80, also bank 1) and bank 0 for slots >= $80 (standing only).
The expected bytes come straight from gfx/icons/pikachu.2bpp, so a slot that holds
another NPC's tiles (or half-written glyph tiles) can never match."""
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PIKACHU_SPRITE = 0x8E
_icon = (ROOT / "gfx/icons/pikachu.2bpp").read_bytes()[:128]
A, B = _icon[:64], _icon[64:128]
EXPECT_STANDING = A + B + A          # tiles 0-7 = frames A B, 8-11 = A
EXPECT_WALKING = B + A + B           # slot + $80


def _vram(pb, bank, addr, n):
    return bytes(pb.memory[bank, addr + i] for i in range(n))


def follower_struct(pb, wObjectStructs):
    for i in range(1, 13):
        o = wObjectStructs + i * 0x28
        if _wram(pb, o) == PIKACHU_SPRITE:
            return i, o, _wram(pb, o + 2)
    return None


def read_slot(pb, tile):
    """(standing bytes, walking bytes or None) of the 12-tile slot starting at `tile`."""
    bank = 1 if tile < 0x80 else 0
    addr = 0x8000 + 16 * (tile & 0x7F)
    standing = _vram(pb, bank, addr, 192)
    walking = _vram(pb, 1, addr + 0x800, 192) if tile < 0x80 else None
    return standing, walking


def problems(pb, wObjectStructs):
    """List of human-readable problems with the follower's tiles (empty = fine, None = no follower)."""
    f = follower_struct(pb, wObjectStructs)
    if f is None:
        return None
    _, o, tile = f
    st, wk = read_slot(pb, tile)
    out = []
    if st != EXPECT_STANDING:
        bad = [k for k in range(12) if st[16 * k:16 * k + 16] != EXPECT_STANDING[16 * k:16 * k + 16]]
        out.append(f"standing tiles {bad} of slot ${tile:02x} are not the Pikachu icon")
    if wk is not None and wk != EXPECT_WALKING:
        bad = [k for k in range(12) if wk[16 * k:16 * k + 16] != EXPECT_WALKING[16 * k:16 * k + 16]]
        out.append(f"walking tiles {bad} of slot ${tile:02x}+$80 are not the Pikachu icon")
    return out


# ---- generic slot identification (debug / audit) ------------------------------
def _sources():
    src = {}
    for pat, d in (("gfx/sprites/*.2bpp", ROOT), ("gfx/icons/*.2bpp", ROOT)):
        for f in sorted(ROOT.glob(pat)):
            data = f.read_bytes()
            for k in range(len(data) // 16):
                src.setdefault(data[16 * k:16 * k + 16], (f.stem, k))
    return src


_SRC = None


def identify(tile_bytes):
    global _SRC
    if _SRC is None:
        _SRC = _sources()
    return _SRC.get(bytes(tile_bytes))


def describe_slot(pb, tile, walking=False):
    """['chris:0', 'chris:1', ...] naming each of the 12 tiles of a slot (None = unknown)."""
    st, wk = read_slot(pb, tile)
    data = wk if walking else st
    if data is None:
        return None
    return [(lambda r: f"{r[0]}:{r[1]}" if r else "?")(identify(data[16 * k:16 * k + 16])) for k in range(12)]


# ---- every object's tiles --------------------------------------------------------
import re as _re

_TABLE = None


def _sprite_table():
    """sprite id -> (gfx bytes, length in tiles, type) from data/sprites/sprites.asm + gfx/sprites.asm."""
    global _TABLE
    if _TABLE is None:
        files = dict(_re.findall(r'(\w+)::\s+INCBIN "([^"]+)"', (ROOT / "gfx/sprites.asm").read_text()))
        _TABLE = {}
        n = 0
        for l in (ROOT / "data/sprites/sprites.asm").read_text().splitlines():
            m = _re.match(r'\s*overworld_sprite\s+(\w+),\s*(\d+),\s*(\w+_SPRITE)', l)
            if m:
                n += 1
                _TABLE[n] = ((ROOT / files[m.group(1)]).read_bytes(), int(m.group(2)), m.group(3))
    return _TABLE


def _wram(pb, a):
    # Object structs live in WRAMX bank 1; read that bank explicitly (the game may have
    # another bank mapped at the sampled instant, which gave bogus "obj 0 sprite $0c").
    return pb.memory[1, a] if 0xD000 <= a < 0xE000 else pb.memory[a]


def object_problems(pb, wObjectStructs):
    """For every loaded object (player, NPCs, follower): its 12-tile slot must hold its own
    sprite's graphics.  Returns a list of 'obj N sprite $xx slot $yy: ...' strings."""
    out = []
    tab = _sprite_table()
    for i in range(0, 13):
        o = wObjectStructs + i * 0x28
        sp = _wram(pb, o)
        if sp == 0:
            continue
        tile = _wram(pb, o + 2)
        if sp == PIKACHU_SPRITE:
            if i:
                pr = problems(pb, wObjectStructs)
                out += [f"follower (obj {i}) slot ${tile:02x}: {x}" for x in (pr or [])]
            continue
        if sp not in tab:
            continue
        gfx, length, typ = tab[sp]
        n = length * 16
        st, wk = read_slot(pb, tile)
        if st[:n] != gfx[:n]:
            bad = [k for k in range(length) if st[16 * k:16 * k + 16] != gfx[16 * k:16 * k + 16]]
            who = [describe for describe in [describe_slot(pb, tile)]][0]
            out.append(f"obj {i} sprite ${sp:02x} slot ${tile:02x}: standing tiles {bad} differ ({who})")
        elif wk is not None and typ == "WALKING_SPRITE" and len(gfx) >= 2 * n and wk[:n] != gfx[n:2 * n]:
            bad = [k for k in range(length) if wk[16 * k:16 * k + 16] != gfx[n + 16 * k:n + 16 * k + 16]]
            out.append(f"obj {i} sprite ${sp:02x} slot ${tile:02x}: walking tiles {bad} differ")
    return out
