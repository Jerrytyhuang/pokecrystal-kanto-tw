"""Garbled-glyph check: every 12x12 glyph cell on screen must show, in VRAM, the font bitmap of
the glyph its slot owner table (wTWSlotGlyph) says it holds.  A slot that was re-used for
another glyph while the old one was still on screen (or still in a saved tilemap / window
backup that got restored) shows the wrong character -> reported.
Uses the harness emulator (`verify_slice1.pb`, PyBoy or the mGBA shim)."""
import os
import verify_slice1 as v
pb = v.pb
_FONT = None


def _font():
    global _FONT
    if _FONT is None:
        rom = open(os.environ.get("KTW_ROM", os.path.join(os.path.dirname(__file__), "../pokecrystal.gbc")), "rb").read()
        sym = os.path.splitext(os.environ.get("KTW_ROM", os.path.join(os.path.dirname(__file__), "../pokecrystal.gbc")))[0] + ".sym"
        labs = {}
        for l in open(sym):
            p = l.split()
            if len(p) == 2 and p[1] in ("TWFontA", "TWFontB", "TWFontC", "TWFontD"):
                b, a = p[0].split(":")
                labs[p[1]] = int(b, 16) * 0x4000 + int(a, 16) - 0x4000
        _FONT = [labs[k] for k in ("TWFontA", "TWFontB", "TWFontC", "TWFontD")]
    return _FONT


def glyph_bits(index):
    """12x12 glyph `index` (0-based) as a set of (x, y) ink pixels."""
    f = _font()
    rom = _rom()
    off = f[index // 682] + (index % 682) * 24
    px = set()
    for y in range(12):
        w = rom[off + 2 * y] << 8 | rom[off + 2 * y + 1]
        for x in range(16):        # 12 px CJK glyphs; digit pairs use all 16 columns
            if w & (0x8000 >> x):
                px.add((x, y))
    return px


_ROMB = None


def _rom():
    global _ROMB
    if _ROMB is None:
        _ROMB = open(os.environ.get("KTW_ROM", os.path.join(os.path.dirname(__file__), "../pokecrystal.gbc")), "rb").read()
    return _ROMB


def _tile_px(t, bank):
    a0 = (0x9000 if t < 0x80 else 0x8000) + t * 16      # BG tiles: $8800 addressing
    out = []
    for r in range(8):
        lo, hi = pb.memory[bank, a0 + 2 * r], pb.memory[bank, a0 + 2 * r + 1]
        out.append([((lo >> (7 - c)) & 1) | (((hi >> (7 - c)) & 1) << 1) for c in range(8)])
    return out


def cell_bits(t, bank):
    """16x16 2x2 glyph cell (tiles t..t+3: TL TR BL BR) -> {(x, y): colour}."""
    px = {}
    for k, (ox, oy) in enumerate(((0, 0), (8, 0), (0, 8), (8, 8))):
        for r, row in enumerate(_tile_px(t + k, bank)):
            for c, col in enumerate(row):
                px[(ox + c, oy + r)] = col
    return px


def _matches(cell, want, invert):
    bg = max(set(cell.values()), key=list(cell.values()).count) if invert else 0
    ink = {p for p, c in cell.items() if (c != bg)}
    if not want:
        return not ink
    for dy in range(5):
        for dx in range(5):
            if {(x + dx, y + dy) for x, y in want} == ink:
                return True
    return False


def garbled():
    """[(x, y, expected char)] for glyph cells whose VRAM tiles are not their glyph."""
    import play_slice1 as p1
    mode = p1.alt_mode()
    k2c = p1.key_to_char()
    g = v.addr("wTWSlotGlyph")
    keys = [pb.memory[2, g + 2 * i] | pb.memory[2, g + 2 * i + 1] << 8 for i in range(54)]
    base, ab = v.addr("wTilemap"), v.addr("wAttrmap")
    tm = [pb.memory[base + i] for i in range(360)]
    am = [pb.memory[ab + i] for i in range(360)]
    bad = []
    sq = squeezed_cells(tm, am, mode)
    for y in range(17):
        for x in range(19):
            t, at = tm[y * 20 + x], am[y * 20 + x]
            if (x, y) in sq:
                continue
            sl = p1._slot_of(t, at, mode)
            if sl is None or t % 4 or tm[y * 20 + x + 1] != t + 1 or tm[(y + 1) * 20 + x] != t + 2:
                continue
            key = keys[sl]
            if not key & 0x7fff:
                continue                  # bank-1 ring slots are not cached (owner unknown)
            if (key & 0x7fff) not in k2c:
                continue                  # 12 px digits / non-CJK cells: not font glyphs
            idx = (key & 0x7fff) - 1
            if not _matches(cell_bits(t, 1 if at & 0x08 else 0), glyph_bits(idx), key & 0x8000):
                bad.append((x, y, k2c.get(key & 0x7fff, "?")))
    return bad



def squeezed_cells(tm, am, mode):
    """{(x, y)} of glyph tiles in a squeezed run: long names (e.g. 4-glyph move / item
    names in 7 cells) are packed, so a 2x2 cell holds parts of two glyphs and is no
    single font bitmap.  Such a run has a ring tile whose right neighbour is a ring tile
    that does not continue it (t, then not t+1)."""
    import play_slice1 as p1
    out = set()
    for y in range(18):
        ring = [p1._slot_of(tm[y * 20 + x], am[y * 20 + x], mode) is not None for x in range(20)]
        hit = False
        for x in range(19):
            t = tm[y * 20 + x]
            if ring[x] and ring[x + 1] and t % 4 == 0 and tm[y * 20 + x + 1] != t + 1:
                hit = True
        if not hit:
            continue
        x = 0
        while x < 20:
            if not ring[x]:
                x += 1
                continue
            x0 = x
            while x < 20 and ring[x]:
                x += 1
            run = range(x0, x)
            if any(tm[y * 20 + i] % 4 == 0 and i + 1 < x and tm[y * 20 + i + 1] != tm[y * 20 + i] + 1 for i in run):
                for i in run:
                    out.add((i, y))
                    out.add((i, y - 1))   # lower half rows: the cell starts one row up
    return out

WATCH = {"hits": [], "frames": 0, "shots": 0}


def install_watch(every=4, max_shots=40):
    """Probe the screen every `every` frames while the harness runs (any segment): record
    garbled glyph cells, with a screenshot of the first few."""
    import play_slice1 as p1
    orig = v.tick

    def tick(n=1):
        while n > 0:
            step = min(n, every)
            orig(step)
            n -= step
            WATCH["frames"] += step
            try:
                g = garbled()
                if os.environ.get("GW_ORPHANS"):
                    import play_slice1 as _p1
                    g += [("orphan",) + o for o in _p1.orphans()]
                g += [("restore",) + h for h in check_restores()]
            except Exception:   # mid-transition RAM: ignore
                g = []
            if g:
                txt = [r for r in p1.screen_text() if r.strip()]
                WATCH["hits"].append((WATCH["frames"], g, txt))
                if WATCH["shots"] < max_shots:
                    WATCH["shots"] += 1
                    v.shot(f"glyphwatch_{WATCH['shots']:03d}")
                    print("  GLYPHWATCH", g, txt, flush=True)
    v.tick = tick
    install_restore_watch()


_REV = None


def _norm(px):
    """Ink set shifted to its top-left corner (offset-free)."""
    if not px:
        return frozenset()
    mx, my = min(x for x, _ in px), min(y for _, y in px)
    return frozenset((x - mx, y - my) for x, y in px)


def _rev():
    """normalised ink bitmap -> char, over the whole font."""
    global _REV
    if _REV is None:
        import play_slice1 as p1
        _REV = {}
        for key, ch in p1.key_to_char().items():
            try:
                _REV.setdefault(_norm(glyph_bits(key - 1)), ch)
            except IndexError:
                pass
        # 12 px digit pairs (TW_PrintNumBig): index TW_DIGIT_BASE + left * 12 + right
        # (0-9, 10 blank, 11 '.'); "5 " and " 5" look alike once normalised -> "5"
        info = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../data/kanto_tw/font_info.asm")
        base = next(int(l.split()[-1]) for l in open(info) if "TW_DIGIT_BASE" in l)
        dig = "0123456789 ."
        for l in range(12):
            for r in range(12):
                txt = (dig[l] + dig[r]).strip()
                if txt:
                    try:
                        _REV.setdefault(_norm(glyph_bits(base + l * 12 + r)), txt)
                    except IndexError:
                        pass
    return _REV


def displayed_text():
    """The screen as actually displayed: every 2x2 glyph cell is identified from its VRAM
    pixels (not from the slot owner table).  Returns (rows, unreadable) where unreadable =
    [(x, y)] glyph cells whose pixels are no glyph of the font (half-overwritten / mixed)."""
    import play_slice1 as p1
    mode = p1.alt_mode()
    rev = _rev()
    k2c = p1.key_to_char()
    g = v.addr("wTWSlotGlyph")
    keys = [(pb.memory[2, g + 2 * i] | pb.memory[2, g + 2 * i + 1] << 8) & 0x7fff for i in range(54)]
    base, ab = v.addr("wTilemap"), v.addr("wAttrmap")
    tm = [pb.memory[base + i] for i in range(360)]
    am = [pb.memory[ab + i] for i in range(360)]
    rows, bad = [], []
    sq = squeezed_cells(tm, am, mode)
    for y in range(18):
        out, x = [], 0
        while x < 20:
            t, at = tm[y * 20 + x], am[y * 20 + x]
            sl = p1._slot_of(t, at, mode)
            if sl is not None and t % 4 == 0 and y < 17 and x < 19 \
                    and tm[y * 20 + x + 1] == t + 1 and tm[(y + 1) * 20 + x] == t + 2:
                cell = cell_bits(t, 1 if at & 0x08 else 0)
                ink = {p for p, c in cell.items() if c}
                ch = rev.get(_norm(ink))
                if ch is None:
                    # inverted (white on black) copies
                    bgc = max(set(cell.values()), key=list(cell.values()).count)
                    ch = rev.get(_norm({p for p, c in cell.items() if c != bgc}))
                if ch is None and ink and keys[sl] and keys[sl] not in k2c:
                    ch = "#"              # 12 px digit pair (TW_PrintNumBig), not a font glyph
                if ch is None and ink and (x, y) in sq:
                    ch = "≈"              # squeezed long name: not one font bitmap per cell
                elif ch is None and ink:
                    bad.append((x, y))
                    ch = "▒"
                out.append(ch or " ")
                x += 2
                continue
            if sl is not None:
                out.append(" "); x += 1; continue
            if at & 0x08:
                out.append(" ")
            elif 0xF6 <= t <= 0xFF:
                out.append(str(t - 0xF6))
            elif t in p1.SMALL:
                out.append(p1.SMALL[t])
            else:
                out.append(" ")
            x += 1
        rows.append("".join(out).rstrip())
    return rows, bad


def glyph_cells():
    """{(x, y): (tile, bank, char)} for every 2x2 glyph cell in wTilemap, char read from VRAM."""
    import play_slice1 as p1
    mode = p1.alt_mode()
    rev = _rev()
    base, ab = v.addr("wTilemap"), v.addr("wAttrmap")
    tm = [pb.memory[base + i] for i in range(360)]
    am = [pb.memory[ab + i] for i in range(360)]
    out = {}
    for y in range(17):
        for x in range(19):
            t, at = tm[y * 20 + x], am[y * 20 + x]
            if p1._slot_of(t, at, mode) is None or t % 4 or tm[y * 20 + x + 1] != t + 1 or tm[(y + 1) * 20 + x] != t + 2:
                continue
            bank = 1 if at & 0x08 else 0
            cell = cell_bits(t, bank)
            ch = rev.get(_norm({p for p, c in cell.items() if c}))
            if ch is None:
                ch = "~%x" % hash(frozenset(p for p, c in cell.items() if c))
            out[(x, y)] = (t, bank, ch)
    return out


RESTORE = {"stack": [], "temp": None, "exiting": None, "pending": [], "hits": [], "checks": 0}


def install_restore_watch():
    """Root-cause detector for 'menu text changes after a box closes': snapshot the glyph cells
    (as read from VRAM) whenever the screen is backed up (LoadTilemapToTempTilemap, _PushWindow)
    and, once it has been restored and the glyph heal has run (LoadTempTilemapToTilemap.healed,
    _ExitMenu.loop), check every restored glyph cell shows the same character again.
    PyBoy only (needs PC hooks); returns False elsewhere."""
    if not hasattr(pb, "hook_register"):
        return False
    syms = {}
    for line in open(v.SYM):
        q = line.split()
        if len(q) == 2 and ":" in q[0] and not line.startswith(";"):
            b, a = q[0].split(":"); syms[q[1]] = (int(b, 16), int(a, 16))

    def snap():
        try:
            return glyph_cells()
        except Exception:
            return {}

    def on_save_temp(_):
        RESTORE["temp"] = snap()

    def on_temp_healed(_):
        if RESTORE["temp"] is not None:
            _compare("tempmap", RESTORE["temp"], None)

    def on_push(_):
        RESTORE["stack"].append(snap())

    def on_exit(_):
        RESTORE["exiting"] = RESTORE["stack"].pop() if RESTORE["stack"] else None
        RESTORE["skip"] = pb.memory[v.addr("wTWSkipHeal")]

    def on_exit_done(_):
        before, RESTORE["exiting"] = RESTORE["exiting"], None
        if before is None or not pb.memory[v.addr("wMenuFlags")] & 1 or RESTORE.get("skip"):
            return       # no tile restore / save done: the start menu is closed unseen at once
        t, l, b, r = (pb.memory[v.addr("wMenuBorderTopCoord") + i] for i in range(4))
        _compare("window", before, (t, l, b, r))

    pb.hook_register(*syms["LoadTilemapToTempTilemap"], on_save_temp, None)
    pb.hook_register(*syms["LoadTempTilemapToTilemap.healed"], on_temp_healed, None)
    pb.hook_register(*syms["_ExitMenu"], on_exit, None)
    pb.hook_register(*syms["_ExitMenu.loop"], on_exit_done, None)
    pb.hook_register(*syms["_PushWindow"], on_push, None)
    del RESTORE["stack"][:]
    return True


def _vram_char(t, bank):
    cell = cell_bits(t, bank)
    ch = _rev().get(_norm({p for p, c in cell.items() if c}))
    return ch if ch is not None else "~%x" % hash(frozenset(p for p, c in cell.items() if c))


def _compare(kind, before, region):
    """After a restore + heal: each glyph cell of the backup (inside `region` = (top, left,
    bottom, right) for a window) must be a glyph cell again and show the same character."""
    RESTORE["checks"] += 1
    now = snap_now = glyph_cells()
    bad = []
    for (x, y), (_, _, ch) in before.items():
        if region and not (region[0] <= y and y + 1 <= region[2] and region[1] <= x and x + 1 <= region[3]):
            continue
        cur = snap_now.get((x, y))
        if cur is None or cur[2] != ch:
            bad.append((kind, (x, y), ch, cur[2] if cur else None))
    if bad:
        RESTORE["pending"].append(bad)


def check_restores(tag=""):
    """Collect restore mismatches found by the hooks since the last call."""
    new = []
    while RESTORE["pending"]:
        new += RESTORE["pending"].pop(0)
    if new:
        RESTORE["hits"].append((tag, new))
    return new


def stale_keys():
    """Glyph-cache invariant (a hit in TW_TryPlaceCJK trusts it): every ring slot with an owner key
    must hold that glyph's bitmap in VRAM.  Returns [(slot, char, why)] for slots whose VRAM tiles
    differ from their key (a later redraw of that glyph would show the wrong character).
    Slots >= 24 (bank-1 / low ring) are only checked while wTWAltOK says they exist."""
    import play_slice1 as p1
    mode = p1.alt_mode()
    k2c = p1.key_to_char()
    g = v.addr("wTWSlotGlyph")
    keys = [pb.memory[2, g + 2 * i] | pb.memory[2, g + 2 * i + 1] << 8 for i in range(54)]
    bad = []
    for sl, key in enumerate(keys):
        if not key & 0x7fff or (key & 0x7fff) not in k2c:
            continue
        if sl < 24:
            t, bank = 0x80 + 4 * sl, 0
        elif mode == 1 and sl - 24 < 30:
            t, bank = 4 * (sl - 24), 1
        elif mode == 2 and sl - 24 < 24:
            t, bank = 4 * (sl - 24), 0
        else:
            continue
        want = glyph_bits((key & 0x7fff) - 1)
        if not _matches(cell_bits(t, bank), want, key & 0x8000):
            bad.append((sl, k2c[key & 0x7fff], "VRAM != key"))
    return bad
