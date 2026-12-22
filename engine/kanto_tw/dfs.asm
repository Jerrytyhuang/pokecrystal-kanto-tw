; 12x12 double-byte font printer for Traditional Chinese.
; Written for this project. Not derived from other Chinese GSC sources.
; Glyphs: Fusion Pixel 12px monospaced zh_TW (SIL OFL 1.1).

INCLUDE "data/kanto_tw/font_info.asm"

; copy \1 screen rows from [sp] to the BG map at hl (rows start 32-aligned)
MACRO tw_bg_rows
	rept \1
	rept SCREEN_WIDTH / 2
	pop bc
	ld [hl], c
	inc l
	ld [hl], b
	inc l
	endr
	ld a, l
	add BG_MAP_WIDTH - SCREEN_WIDTH
	ld l, a
	jr nc, :+
	inc h
:
	endr
ENDM


; Main glyph ring: VRAM bank 0, tiles $80-$DF (the Latin letter part of the
; font; only punctuation/digits $E0-$FF stay loaded). VRAM bank 1 $8800 is
; NOT usable: Crystal keeps overworld NPC walking frames there.
DEF TW_RING_SLOTS EQU 24
; Extra ring in VRAM bank 1 $9000 (tile ids $00-$77 with the bank-1 attr),
; usable on full-screen menus/battle where no overworld tileset is loaded.
; Tiles $78-$7F are left alone (the stats screen uses bank-1 tile $7F).
DEF TW_ALT_SLOTS EQU 30
DEF TW_TOTAL_SLOTS EQU TW_RING_SLOTS + TW_ALT_SLOTS
DEF TW_HOLD_FRAMES EQU 90 ; how long TW_KeepDisplayedGlyphs holds a closed menu's slots back
DEF TW_LOW_SLOTS EQU 24 ; wTWAltOK 2: the "alt" slots are bank 0 tiles $00-$5F instead
; wTWAltOK 3 (overworld, tileset loaded): the tileset's second half fills VRAM
; bank 1 tiles $00-$5F, so only alt slots 24-29 (bank 1 tiles $60-$77) are free:
; 6 extra glyph slots for the save info box + overwrite prompt, dialogue, etc.
DEF TW_OW_ALT_FIRST EQU 24
; an animated front pic (base frame + delta frames, up to 98 tiles) fills VRAM
; bank 1 tiles $00-$61: alt slots 0-24
DEF TW_PIC_ALT_SLOTS EQU 25

; Half-width Latin pairs (TW_TryPlaceCJK .latin) use cache keys above every
; font glyph index.
DEF TW_LATIN_KEY_BASE EQU $4000
DEF TW_LATIN_BLANK EQU 52
	assert NUM_TW_GLYPHS < TW_LATIN_KEY_BASE

; wTWDestHL  = destination in wTilemap
; wTWHandled = 1 if a CJK character was printed

TWHiRank:
; Rank of first-bytes $00-$5F, or $FF if the byte is not a CJK prefix.
	db $ff
	db 0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18
	db $ff,$ff,$ff
	db 19,20,21,22,23,24,25,26
	db $ff
	db 27,28
	db $ff
	db 29
	db $ff,$ff
	db 30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47
	db $ff,$ff
	db 48,49,50,51,52
	db $ff
	db 53,54,55,56,57,58,59,60,61
	db $ff,$ff,$ff,$ff
	db 62
	ds 18, $ff ; $4e-$5f

TW_TryPlaceCJK::
	xor a
	ld [wTWHandled], a
	ld a, [wTWByte0]
	cp $60
	jr c, .cjk_prefix
	cp '0'
	jr c, .latin
	jp TW_DigitChars
.latin
	; English-charset letters (names written by PKHeX, an old save or a trade):
	; the Latin font tiles are recycled as glyph slots, so the letters are
	; drawn as half-width glyphs, two per 2x2 cell at the vanilla 8 px pitch.
	; (Full-width letters made a 10-letter name 20 tiles wide: it ran past
	; the end of the screen row into the next one, and used twice the slots.)
	call TW_LatinLetter
	ret c
	ld [wTWByte0], a ; left letter (0-51)
	ld a, [wTWByte1]
	call TW_LatinLetter
	ld b, 1 ; two characters used
	jr nc, .latin_pair
	ld a, TW_LATIN_BLANK
	ld b, 3 ; one character used
.latin_pair
	ld [wTWByte1], a ; right letter (0-51, or blank)
	push bc
	; cache index = TW_LATIN_KEY_BASE + left * 53 + right
	ld a, [wTWByte0]
	ld l, a
	ld h, 0
	ld b, h
	ld c, l ; bc = left
	add hl, hl
	add hl, hl ; *4
	push hl
	add hl, hl
	add hl, hl ; *16
	ld d, h
	ld e, l
	add hl, hl ; *32
	add hl, de ; *48
	pop de
	add hl, de ; *52
	add hl, bc ; *53
	ld a, [wTWByte1]
	ld e, a
	ld d, 0
	add hl, de
	ld de, TW_LATIN_KEY_BASE
	add hl, de
	call .in_range
	pop bc
	ld a, [wTWHandled]
	and a
	ret z
	ld a, b
	ld [wTWHandled], a
	ret
.cjk_prefix
	ld hl, TWHiRank
	ld c, a
	ld b, 0
	add hl, bc
	ld a, [hl]
	cp $ff
	ret z
	; a = hi rank
	ld [wTWSlot], a
	ld a, [wTWByte1]
	and a
	ret z
	cp '@'
	jp z, .bad_lo
	; lo rank: lo-1, or lo-2 if lo > $50
	ld c, a
	dec c
	cp $50
	jr c, .lo_ok
	jp z, .bad_lo
	dec c
.lo_ok
	; index = hi_rank * 254 + lo_rank = hi*256 + lo_rank - hi*2
	ld a, [wTWSlot]
	ld h, a
	ld l, 0
	add a
	ld b, a ; 2 * hi_rank (max 124)
	ld a, l
	sub b
	ld l, a
	ld a, h
	sbc 0
	ld h, a
	ld b, 0
	add hl, bc
	; hl = glyph index
	ld a, HIGH(NUM_TW_GLYPHS)
	cp h
	jp c, .bad_lo
	jr nz, .in_range
	ld a, LOW(NUM_TW_GLYPHS)
	cp l
	jp z, .bad_lo
	jp c, .bad_lo
.in_range
	; Glyph cache: if this glyph already sits in a main-ring slot,
	; reuse its tiles instead of blitting again (menus redraw often).
	push hl
	inc hl ; key = index + 1 (0 = empty slot)
	ld a, l
	ld [wTWGlyphKey], a
	ld a, [wTWInvert]
	and $80 ; inverted copies get their own cache key
	or h
	ld [wTWGlyphKey + 1], a
	ld a, [wTWAltRing]
	and a
	jr nz, .miss
	; look up the full key (with the invert bit), not just the index
	ld a, [wTWGlyphKey + 1]
	ld d, a
	ld e, l
	ldh a, [rWBK]
	push af
	ld a, BANK(wTWSlotGlyph)
	ldh [rWBK], a
	ld hl, wTWSlotGlyph
	ld b, 0
.find
	ld a, [hli]
	cp e
	jr nz, .next
	ld a, [hl]
	cp d
	jr z, .hit
.next
	inc hl
	inc b
	ld a, b
	cp TW_TOTAL_SLOTS
	jr nz, .find
	pop af
	ldh [rWBK], a
.miss
	pop hl
	jr .load_glyph

.hit
	; A slot's owner key is overwritten whenever the slot is reassigned,
	; so a hit always means the tiles in VRAM are this glyph.
	; (on screen now: a kept scan of this string must not hand it out)
	ld a, b
	add LOW(wTWSlotUsed)
	ld l, a
	ld h, HIGH(wTWSlotUsed)
	ld [hl], 3
	pop af
	ldh [rWBK], a
	pop hl
	call TW_SlotSetup
	call TW_WriteGlyphMap
	ld a, 1
	ld [wTWHandled], a
	ret

.load_glyph
	ld a, h
	cp HIGH(TW_LATIN_KEY_BASE)
	jr nc, .latin_glyph
	ld de, wTWGlyphBuf
	call TW_FetchGlyph
.blit
	ld hl, wTWGlyphBuf
	call TW_BlitGlyph
	ld a, 1
	ld [wTWHandled], a
	ret

.bad_lo
	ret

.latin_glyph
	call TW_BuildLatinPair
	jr .blit

TW_LatinLetter:
; a = English-charset character -> a = letter 0-51 (A-Z, a-z); carry if not a letter
	cp $80
	ret c
	cp $9a
	jr c, .upper
	cp $a0
	ret c
	cp $ba
	ccf
	ret c
	sub $a0 - 26
	ret ; nc
.upper
	sub $80
	and a
	ret

TW_BuildLatinPair:
; wTWGlyphBuf = letters wTWByte0 (left half) and wTWByte1 (right half)
	ld a, [wTWByte0]
	ld de, wTWGlyphBuf
	call .half
	ld a, [wTWByte1]
	ld de, wTWGlyphBuf + 1
.half
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl ; *4
	ld b, h
	ld c, l
	add hl, hl ; *8
	add hl, bc ; *12
	ld bc, TWLatinHalf
	add hl, bc
	ld c, 12
.row
	ld a, [hli]
	ld [de], a
	inc de
	inc de
	dec c
	jr nz, .row
	ret

; hl = glyph index, de = WRAM destination: copy the 24-byte glyph there.
TW_FetchGlyph:
	push de
	; chunk = hl >> 7 (128 glyphs per chunk), index_in_chunk = l & $7f
	ld a, l
	add a
	ld a, h
	adc a
	ld e, a
	ld a, l
	and $7f
	ld l, a
	ld h, 0
	; offset = index_in_chunk * 24 = index*16 + index*8
	add hl, hl
	add hl, hl
	add hl, hl ; *8
	ld b, h
	ld c, l
	add hl, hl ; *16
	add hl, bc ; *24
	push hl
	; look up chunk entry in TWFontChunks (3 bytes: db bank, dw addr)
	ld l, e
	ld h, 0
	ld b, h
	ld c, l
	add hl, hl ; *2
	add hl, bc ; *3
	ld bc, TWFontChunks
	add hl, bc
	ld a, [hli]
	ld c, [hl]
	inc hl
	ld b, [hl]
	pop hl
	add hl, bc
	pop de
	ld bc, TW_GLYPH_SIZE
	jp FarCopyBytes

INCLUDE "data/kanto_tw/font_table.asm"

; hl = 24-byte 12x12 1bpp glyph (this bank)
TW_BlitGlyph:
	push hl
	ld a, [wTWAltRing]
	and a
	jr nz, .alt_ring
	call TW_AllocSlot ; b = slot (0-53)
	; remember which glyph now owns slot b
	push bc
	ld c, b
	ld b, 0
	ld hl, wTWSlotGlyph
	add hl, bc
	add hl, bc
	ld a, [wTWGlyphKey]
	ld e, a
	ld a, [wTWGlyphKey + 1]
	ld d, a
	ldh a, [rWBK]
	push af
	ld a, BANK(wTWSlotGlyph)
	ldh [rWBK], a
	ld a, e
	ld [hli], a
	ld [hl], d
	pop af
	ldh [rWBK], a
	pop bc
	call TW_SlotSetup ; b = slot in its ring, de = VRAM base
	jr .got_ring
.alt_ring
	; Naming screen: explicit slots in VRAM bank 1 $9000 (tile ids $00-$7F).
	ld a, [wTWAltSlot]
	ld b, a
	inc a
	and 31
	ld [wTWAltSlot], a
	; that slot no longer holds a cached glyph
	ld a, b
	cp TW_ALT_SLOTS
	jr nc, .no_cache
	push bc
	add TW_RING_SLOTS
	ld c, a
	ld b, 0
	ld hl, wTWSlotGlyph
	add hl, bc
	add hl, bc
	ldh a, [rWBK]
	push af
	ld a, BANK(wTWSlotGlyph)
	ldh [rWBK], a
	xor a
	ld [hli], a
	ld [hl], a
	pop af
	ldh [rWBK], a
	pop bc
.no_cache
	ld a, b
	add a
	add a
	ld [wTWTileBase], a
	ld a, PAL_BG_TEXT | OAM_BANK1
	ld [wTWTileAttr], a
	ld de, vTiles5
.got_ring
	ld l, b
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, hl ; *64
	add hl, de
	ld b, h
	ld c, l ; bc = vram dest
	pop hl ; glyph
	; four tiles
	xor a
	ld [wTWTileIdx], a ; tile 0-3
.tile_loop
	push bc
	push hl
	call TW_BuildTile
	pop hl
	pop bc
	push bc
	push hl
	call TW_CopyTileToVRAM
	pop hl
	pop bc
	ld a, c
	add TILE_SIZE
	ld c, a
	jr nc, .nc
	inc b
.nc
	ld a, [wTWTileIdx]
	inc a
	ld [wTWTileIdx], a
	cp 4
	jr nz, .tile_loop

	; fallthrough
TW_WriteGlyphMap:
	; write tilemap and attributes
	ld a, [wTWTileBase]
	ld d, a ; base tile id
	ld a, [wTWDestHL + 1]
	ld h, a
	ld a, [wTWDestHL]
	ld l, a
	ld a, d
	ld [hli], a
	inc a
	ld [hl], a
	inc a
	push af
	ld bc, SCREEN_WIDTH - 1
	add hl, bc
	pop af
	ld [hli], a
	inc a
	ld [hl], a
	; attributes 2x2
	ld a, [wTWDestHL + 1]
	ld h, a
	ld a, [wTWDestHL]
	ld l, a
	ld bc, wAttrmap - wTilemap
	add hl, bc
	; Keep the palette already on the cell (the stats pages, for one, are
	; pink/green/cyan: forcing the text palette drew white boxes behind every
	; label) and take only the VRAM-bank bit from the slot. Text boxes were
	; painted with the text palette by TextboxPalette, so they are unchanged.
	ld a, [hl]
	push af ; the cell's old attribute
	and %00000111
	ld b, a
	ld a, [wTWTileAttr]
	and %11111000
	or b
	ld [wTWTileAttr], a
	ld [hli], a
	ld [hl], a
	ld bc, SCREEN_WIDTH - 1
	add hl, bc
	ld [hli], a
	ld [hl], a
	; a glyph over a bank-1 cell: the BG attribute map still has the bank-1
	; bit, so the attributes must be sent even for a bank-0 glyph (mode 1
	; sends tile ids only)
	pop af
	and OAM_BANK1
	jr z, .old_bank0
	ld a, 1
	ld [wTWAttrDirty], a
.old_bank0
	call TW_RecordCells
	; advance dest by 2
	ld a, [wTWDestHL]
	add 2
	ld [wTWDestHL], a
	ld a, [wTWDestHL + 1]
	adc 0
	ld [wTWDestHL + 1], a
	; Show the glyph right away by writing its 2x2 tile ids and attributes
	; straight into the BG map (no multi-frame WaitBGMap2 per glyph), then
	; apply the usual typewriter delay (PrintLetterDelay is a no-op unless
	; the text engine asked for one, so menus print instantly).
	push de
	push hl
	; only when the game streams wTilemap to the visible BG map itself
	; (hBGMapMode != 0); with mode 0 the screen code copies the buffer on
	; its own (e.g. the map name sign goes to the window via HDMA), and a
	; poke would leave a stray copy in the BG map
	; (wTWForcePoke: TW_PicFramesBegin moves glyphs the LCD shows right now)
	ld a, [wTWForcePoke]
	ld b, a
	ldh a, [hBGMapMode]
	or b
	jr z, .no_poke
	ldh a, [rLCDC]
	add a
	jr nc, .no_poke
	call TW_PokeBGMap
	jr .poked
.no_poke
	; a bank-1 (alt ring) glyph left only in wAttrmap: the next WaitBGMap
	; also sends the attributes (mode 1 sends tile ids only)
	ld a, [wTWTileAttr]
	and OAM_BANK1
	jr z, .poked
	ld a, 1
	ld [wTWAttrDirty], a
.poked
	ldh a, [hInMenu]
	and a
	call z, PrintLetterDelay
	pop hl
	pop de
	ret

; Write the 2x2 glyph just placed at [wTWDestHL]-2 to the BG map in VRAM.
TW_PokeBGMap:
	ld a, [wTWDestHL]
	sub 2
	ld l, a
	ld a, [wTWDestHL + 1]
	sbc 0
	ld h, a
	ld de, -wTilemap
	add hl, de
	; hl = offset in wTilemap; ignore anything outside the screen buffer
	ld a, h
	cp HIGH(SCREEN_WIDTH * (SCREEN_HEIGHT - 1))
	jr c, .in
	ret nz
	ld a, l
	cp LOW(SCREEN_WIDTH * (SCREEN_HEIGHT - 1))
	ret nc
.in
	; row = offset / 20, col = offset % 20
	ld c, 0
.div
	ld a, l
	sub SCREEN_WIDTH
	ld e, a
	ld a, h
	sbc 0
	jr c, .divdone
	ld h, a
	ld l, e
	inc c
	jr .div
.divdone
	; vram offset = row * 32 + col
	ld a, l ; col
	ld l, c
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, hl
	ld e, a
	ld d, 0
	add hl, de
	ldh a, [hBGMapAddress]
	ld e, a
	ldh a, [hBGMapAddress + 1]
	ld d, a
	add hl, de
	; keep inside the 32x32 map
	ld a, h
	and $03
	ld h, a
	ld a, d
	and $fc
	or h
	ld h, a
	ld a, [wTWTileAttr]
	ld c, a
	ld a, [wTWTileBase]
	ld b, a
	push hl
	ld e, 0 ; VRAM bank 0: tile ids
	call .pair
	pop hl
	push hl
	call .next_row
	inc b
	inc b
	ld e, 0
	call .pair
	pop hl
	push hl
	ld e, 1 ; VRAM bank 1: attributes
	call .pair_attr
	pop hl
	call .next_row
	ld e, 1
	jr .pair_attr

.next_row
	ld a, l
	add BG_MAP_WIDTH
	ld l, a
	ld a, h
	adc 0
	and $03
	ld d, a
	ldh a, [hBGMapAddress + 1]
	and $fc
	or d
	ld h, a
	ret

.pair
	; [hl] = b, [hl+1] = b+1 in VRAM bank e
	; di before touching rVBK: a VBlank BG-map transfer that runs while
	; VBK=1 would write tile ids into the attribute map
	di
	ldh a, [rVBK]
	push af
	ld a, e
	ldh [rVBK], a
.w1
	ldh a, [rSTAT]
	and STAT_BUSY
	jr nz, .w1
	ld a, b
	ld [hli], a
.w2
	ldh a, [rSTAT]
	and STAT_BUSY
	jr nz, .w2
	ld a, b
	inc a
	ld [hl], a
	pop af
	ldh [rVBK], a
	ei
	ret

.pair_attr
	di
	ldh a, [rVBK]
	push af
	ld a, e
	ldh [rVBK], a
.w3
	ldh a, [rSTAT]
	and STAT_BUSY
	jr nz, .w3
	ld [hl], c
	inc hl
.w4
	ldh a, [rSTAT]
	and STAT_BUSY
	jr nz, .w4
	ld [hl], c
	pop af
	ldh [rVBK], a
	ei
	ret

; b = slot (0-53) -> b = slot within its ring, de = VRAM tile base,
; sets wTWTileBase / wTWTileAttr.
TW_SlotSetup:
	ld a, b
	cp TW_RING_SLOTS
	jr nc, .alt
	add a
	add a
	add $80
	ld [wTWTileBase], a
	ld a, PAL_BG_TEXT
	ld [wTWTileAttr], a
	ld de, vTiles1
	ret
.alt
	sub TW_RING_SLOTS
	ld b, a
	add a
	add a
	ld [wTWTileBase], a
	ld a, [wTWAltOK]
	cp 2
	jr z, .low
	ld a, PAL_BG_TEXT | OAM_BANK1
	ld [wTWTileAttr], a
	ld de, vTiles5
	ret
.low
	; bank 0 tiles $00-$5F (the overworld tileset, not shown in this menu):
	; no VRAM-bank attribute needed
	ld a, PAL_BG_TEXT
	ld [wTWTileAttr], a
	ld de, vTiles2
	ret

; Pick a slot for a new glyph. Slot states (wTWSlotUsed):
;   3 = its tiles are on screen (wTilemap, or a pinned / reserved slot)
;   2 = wTilemap no longer uses it but the LCD still shows it: a box is being
;       drawn with hBGMapMode 0 over the visible screen (battle FIGHT menu over
;       the main menu...); handing it out would change the visible glyph now
;   1 = its tiles are only in a screen backup that may be restored later
;       (wTempTilemap: level-up stat box, move-learn prompts...; the window
;       stack: start menu under the save info box, yes/no boxes...)
;   0 = free
; Free slots first (main ring, then the bank-1 ring if allowed), then
; backup-only slots, and only then evict at the main ring pointer.
; Re-using a backed-up slot is what garbled the start menu after saving and
; the battle text restored after the level-up stat box.
; Returns b = slot (0-53).
TW_AllocSlot:
	push hl
	push de
	ldh a, [rWBK]
	push af
	ld a, BANK(wTWSlotUsed)
	ldh [rWBK], a
	; Kanto TW: within one PlaceString the screen only gains the glyphs placed
	; by it (marked below and in .hit) and loses cells to its own text, so the
	; scan of the first glyph stays valid (conservative) for the rest of it.
	; Re-scanning for every glyph took most of a frame each (menus were slow).
	; Always rescan wTilemap on a slot miss so glyphs cleared by para/line
	; do not stay stuck as used=3 and force eviction of visible glyphs.
	jr .rescan
.rescan
	ld a, [wTWScanUse]
	ld [wTWScanOK], a
	ld a, [wTWBackupOK]
	and a
	call z, TW_BuildBackupMask
	; start from the backup states (1), on-screen tiles below overwrite with 2
	ld hl, wTWBackupMask
	ld de, wTWSlotUsed
	ld bc, TW_TOTAL_SLOTS
	call CopyBytes
	; (4 cells per loop pass: this scan runs for every string with a glyph)
	ld hl, wTilemap
	ld c, SCREEN_WIDTH * SCREEN_HEIGHT / 4
	ld d, HIGH(wTWSlotUsed)
.scan
rept 4
	ld a, [hli]
	sub $80
	cp TW_RING_SLOTS * 4 ; also skips tiles < $80 (wrapped to >= $80)
	call c, .mark_main
endr
	dec c
	jr nz, .scan
	; pinned slots (labels on a BG map that is not in wTilemap, e.g. the
	; Pokedex sidebar) are never handed out
	ld a, [wTWPinSlots]
	and a
	jr z, .no_pin
	ld hl, wTWSlotUsed
	ld c, a
.pin
	ld a, 3
	ld [hli], a
	dec c
	jr nz, .pin
.no_pin
	; bank-1 ring cells on screen (state 2)
	ld a, [wTWAltOK]
	and a
	jr z, .no_alt_scan
	cp 2
	jr z, .low_scan
	ld hl, wAttrmap
	ld c, SCREEN_WIDTH * SCREEN_HEIGHT / 4
.ascan
rept 4
	ld a, [hli]
	and OAM_BANK1
	call nz, .attr_cell
endr
	dec c
	jr nz, .ascan
	jr .no_alt_scan

.mark_main
; a = main-ring tile - $80 (d = HIGH(wTWSlotUsed))
	rrca
	rrca
	and $3f
	add LOW(wTWSlotUsed)
	ld e, a
	ld a, 3
	ld [de], a
	ret

.attr_cell
; [hl - 1] = a bank-1 attribute: its tile id may be an alt-ring glyph
	push hl
	dec hl
	ld de, wTilemap - wAttrmap
	add hl, de
	ld a, [hl]
	pop hl
	cp TW_ALT_SLOTS * 4
	ret nc
	jr .mark_alt_tile
.low_scan
	; low ring: tiles $00-$5F. Only the mart buy menu uses it, after
	; BlankScreen set every attribute to bank 0, so the tile id alone is
	; enough (and keeps each allocation short enough not to drop a tap)
	ld hl, wTilemap
	ld b, SCREEN_HEIGHT
.lrow
	ld c, SCREEN_WIDTH
.lscan
	ld a, [hli]
	cp TW_LOW_SLOTS * 4
	jr nc, .lskip
	call .mark_alt_tile
.lskip
	dec c
	jr nz, .lscan
	dec b
	jr nz, .lrow
	jr .no_alt_scan

.mark_alt_tile
	srl a
	srl a
	add LOW(wTWSlotUsed + TW_RING_SLOTS)
	ld e, a
	ld a, HIGH(wTWSlotUsed + TW_RING_SLOTS)
	adc 0
	ld d, a
	ld a, 3
	ld [de], a
	ret

.no_alt_scan
	; alt slots below wTWAltFirst hold the overworld tileset / the stats screen's
	; animated pic: never handed out
	call TW_AltFirst
	and a
	jr z, .no_resv
	ld c, a
	ld hl, wTWSlotUsed + TW_RING_SLOTS
	ld a, 3
.resv
	ld [hli], a
	dec c
	jr nz, .resv
.no_resv
	call TW_LcdMark
.scanned
	; pass 1: free slots (main ring, then the bank-1 ring)
	; pass 2: main-ring slots held only by a backup (a restore re-draws them
	;         from the recorded owner keys)
	; pass 3: bank-1 slots held only by a backup (no owner keys)
	; pass 4: slots only the LCD still shows (main ring, then bank-1 ring):
	;         last resort before evicting a slot that is on screen
	ld d, 1
	ld e, 1 ; state < e
.pass
	ld a, d
	cp 3
	jr z, .alt_ring
	; main ring, from the ring pointer
	ld a, [wTWFontSlot]
	ld b, a
	ld c, TW_RING_SLOTS
.find
	ld a, b
	add LOW(wTWSlotUsed)
	ld l, a
	ld h, HIGH(wTWSlotUsed)
	ld a, [hl]
	cp e
	jr c, .found_main
	inc b
	ld a, b
	cp TW_RING_SLOTS
	jr c, .wrap_ok
	ld b, 0
.wrap_ok
	dec c
	jr nz, .find
	ld a, d
	cp 2
	jr z, .next_pass
.alt_ring
	; then the bank-1 ring
	ld a, [wTWAltOK]
	and a
	jr z, .next_pass
	call TW_AltSlotCount
	ld c, a
	ld a, [wTWAltPtr]
	cp c
	jr c, .aptr_ok
	xor a
.aptr_ok
	ld b, a
	call TW_AltFirst
	cp b
	jr c, .aptr_ok2
	ld b, a
.aptr_ok2
	call TW_AltFirst
	ld h, a
	ld a, c
	sub h
	ld c, a ; usable alt slots
.afind
	ld a, b
	add LOW(wTWSlotUsed + TW_RING_SLOTS)
	ld l, a
	ld h, HIGH(wTWSlotUsed + TW_RING_SLOTS)
	ld a, [hl]
	cp e
	jr c, .found_alt
	inc b
	call TW_AltSlotCount
	cp b
	jr nz, .awrap_ok
	call TW_AltFirst
	ld b, a
.awrap_ok
	dec c
	jr nz, .afind
.next_pass
	inc d
	ld a, d
	ld e, 2
	cp 4
	jr c, .pass
	ld e, 3
	jr z, .pass
.evict
	ld a, [wTWPinSlots]
	ld b, a
	ld a, [wTWFontSlot]
	cp b
	jr nc, .evict_ok
	ld a, b
.evict_ok
	ld b, a
.found_main
	ld a, b
	inc a
	cp TW_RING_SLOTS
	jr c, .store
	xor a
.store
	ld [wTWFontSlot], a
	jr .done
.found_alt
	call TW_AltSlotCount
	ld c, a
	ld a, b
	inc a
	cp c
	jr c, .astore
	call TW_AltFirst
.astore
	ld [wTWAltPtr], a
	ld a, b
	add TW_RING_SLOTS
	ld b, a
.done
	; the new glyph goes on screen: keep the kept scan up to date
	ld a, b
	add LOW(wTWSlotUsed)
	ld l, a
	ld h, HIGH(wTWSlotUsed)
	ld [hl], 3
	pop af
	ldh [rWBK], a
	pop de
	pop hl
	ret


; --- What the LCD shows ------------------------------------------------------
; A box drawn with hBGMapMode 0 goes to wTilemap only; the LCD keeps showing the
; old screen until the next WaitBGMap. Slots that the old screen uses are free as
; far as wTilemap goes, so re-using them changed visible glyphs at once (battle
; FIGHT: 戰鬥 -> 戰屬, 背包 -> 水包). TW_LcdMark reads the BG map itself and
; marks every slot it shows as state 2 (wTWSlotUsed: rWBK = 2).
; With hBGMapMode != 0 the game streams wTilemap to the BG map every frame, so
; the LCD follows wTilemap within a few frames (closed menus: wTWHoldMask);
; only mode 0 needs the scan. Its result stays valid until a BG transfer runs
; (UpdateBGMap / _CopyTilemapAtOnce / TW_AtomicBGTransfer clear wTWLcdValid).
TW_LcdMark:
	ldh a, [hBGMapMode]
	and a
	ret nz
	ldh a, [rLCDC]
	add a
	ret nc ; LCD off: it shows nothing
	ld a, [wTWLcdValid]
	and a
	call z, TW_LcdScan
	ld hl, wTWLcdMask
	ld de, wTWSlotUsed
	ld c, TW_TOTAL_SLOTS
.loop
	ld a, [hli]
	and a
	jr z, .next
	ld a, [de]
	cp 2
	jr nc, .next
	ld a, 2
	ld [de], a
.next
	inc de
	dec c
	jr nz, .loop
	ret

; hl = BG map address of screen row a (hBGMapAddress, 32x32 map wrap). Keeps bc, de.
TW_BGRowAddr:
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, hl
	ldh a, [hBGMapAddress]
	add l
	ld l, a
	ldh a, [hBGMapAddress + 1]
	adc h
	and $03
	ld h, a
	ldh a, [hBGMapAddress + 1]
	and $fc
	or h
	ld h, a
	ret

; next column of the same BG map row (wraps at 32). Keeps bc, de.
TW_BGNextCol:
	inc l
	ld a, l
	and BG_MAP_WIDTH - 1
	ret nz
	ld a, l
	sub BG_MAP_WIDTH
	ld l, a
	ret

; Read the screen area of the BG map (tile ids; attributes too when the bank-1
; ring is on) and build wTWLcdMask. rWBK = 2, VRAM bank 0 selected.
; About 1 frame (the BG map can only be read outside of PPU mode 3).
TW_LcdScan:
	ld a, 1
	ld [wTWLcdValid], a
	ld hl, wTWLcdMask
	ld c, TW_TOTAL_SLOTS
	xor a
.clr
	ld [hli], a
	dec c
	jr nz, .clr
	xor a
	ld [wTWSavedVBK], a ; TW_BGReadRow: tile ids
	ld de, wTWLcdTile
	ld b, 0
.row
	ld a, b
	push bc
	call TW_BGRowAddr
	call TW_BGReadRow
	pop bc
	inc b
	ld a, b
	cp SCREEN_HEIGHT
	jr c, .row
	; main ring: bank-0 tiles $80-$DF (a bank-1 tile there only over-protects)
	ld hl, wTWLcdTile
	ld d, HIGH(wTWLcdMask)
	lb bc, SCREEN_HEIGHT, SCREEN_WIDTH
.main
	ld a, [hli]
	sub $80
	cp TW_RING_SLOTS * 4
	jr nc, .main_next
	rrca
	rrca
	and $3f
	add LOW(wTWLcdMask)
	ld e, a
	ld a, d
	ld [de], a
.main_next
	dec c
	jr nz, .main
	ld c, SCREEN_WIDTH
	dec b
	jr nz, .main
	ld a, [wTWAltOK]
	cp 2
	jr z, .low
	cp 1
	jr z, .attrs
	cp 3
	ret nz
.attrs
	; bank-1 ring: cells with the VRAM-bank-1 attribute and tile ids $00-$77
	ld a, 1
	ld [wTWSavedVBK], a ; TW_BGReadRow: attributes
	ld de, wTWLcdAttr
	ld b, 0
.arow
	ld a, b
	push bc
	call TW_BGRowAddr
	call TW_BGReadRow
	pop bc
	inc b
	ld a, b
	cp SCREEN_HEIGHT
	jr c, .arow
	ld hl, wTWLcdAttr
	ld bc, SCREEN_WIDTH * SCREEN_HEIGHT
.alt
	bit B_OAM_BANK1, [hl]
	jr z, .alt_next
	push hl
	push bc
	ld bc, wTWLcdTile - wTWLcdAttr
	add hl, bc
	ld a, [hl]
	pop bc
	pop hl
	cp TW_ALT_SLOTS * 4
	jr nc, .alt_next
	call .mark_alt
.alt_next
	inc hl
	dec bc
	ld a, b
	or c
	jr nz, .alt
	ret

.low
	; bank-0 low ring: tile ids $00-$5F
	ld hl, wTWLcdTile
	ld bc, SCREEN_WIDTH * SCREEN_HEIGHT
.low_cell
	ld a, [hli]
	cp TW_LOW_SLOTS * 4
	call c, .mark_alt
	dec bc
	ld a, b
	or c
	jr nz, .low_cell
	ret

.mark_alt
	rrca
	rrca
	and $3f
	add LOW(wTWLcdMask + TW_RING_SLOTS)
	ld e, a
	ld d, HIGH(wTWLcdMask)
	ld a, d
	ld [de], a
	ret

; Copy one screen row of the BG map (hl; VRAM bank wTWSavedVBK) to de, 20 bytes.
; A row that crosses the right edge of the 32-wide map wraps to its start.
; Bank 1 (attributes) is read with interrupts off, a few bytes at a time: a
; VBlank BG transfer must not run while VBK = 1.
TW_BGReadRow:
	ld a, l
	and BG_MAP_WIDTH - 1
	cpl
	add BG_MAP_WIDTH + 1 ; a = 32 - column
	cp SCREEN_WIDTH
	jr c, .wraps
	ld b, SCREEN_WIDTH
	jr .copy
.wraps
	push af
	ld b, a
	call .copy
	ld a, l
	sub BG_MAP_WIDTH
	ld l, a
	ld a, h
	sbc 0
	ld h, a
	pop af
	cpl
	add SCREEN_WIDTH + 1 ; the rest of the row
	ld b, a
.copy
	ld a, [wTWSavedVBK]
	and a
	jr nz, .copy_bank1
	bit 0, b
	jr z, .pairs
.byte
	ldh a, [rSTAT]
	and STAT_BUSY
	jr nz, .byte
	ld a, [hli]
	ld [de], a
	inc de
	dec b
	ret z
.pairs
	srl b
.pair
	; two bytes per check: both reads land within the 20 M-cycles of
	; mode 0/1/2 that follow a non-busy STAT
	ldh a, [rSTAT]
	and STAT_BUSY
	jr nz, .pair
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	inc de
	dec b
	jr nz, .pair
	ret

.copy_bank1
	ld c, 4
	di
	ld a, 1
	ldh [rVBK], a
.abyte
	ldh a, [rSTAT]
	and STAT_BUSY
	jr nz, .abyte
	ld a, [hli]
	ld [de], a
	inc de
	dec b
	jr z, .adone
	dec c
	jr nz, .abyte
	xor a
	ldh [rVBK], a
	ei
	jr .copy_bank1
.adone
	xor a
	ldh [rVBK], a
	ei
	ret

; VBlank, hBGMapMode 1 while wTWAttrDirty is set: bank-1 glyph attributes placed
; with hBGMapMode 0 are only in wAttrmap. Streaming the tile ids alone showed
; bank-0 tiles in those cells until the next WaitBGMap (HP-bar pieces in 逃走
; when the battle menu came back). Send 3 rows of attributes and tile ids per
; VBlank instead (6 VBlanks for the screen), then clear the flag.
; wTWAttrDirty: 1 = start, 2-6 = next chunk 1-5.
TW_VBlankTilesAttrs::
	ld a, [wTWAttrDirty]
	cp 7
	jp z, .textbox
	dec a
	cp 6
	jr c, .chunk_ok
	xor a
.chunk_ok
	ld b, a
	add 2
	cp 7
	jr c, .store
	xor a
.store
	ld [wTWAttrDirty], a
	ld a, b
	add a
	add a
	ld e, a
	ld d, 0
	ld hl, .offsets
	add hl, de
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld b, a ; bc = offset in wTilemap / wAttrmap
	ld [wTWVBlankSrc], a
	ld a, c
	ld [wTWVBlankSrc + 1], a
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ldh a, [hBGMapAddress]
	add l
	ld e, a
	ldh a, [hBGMapAddress + 1]
	adc h
	ld d, a ; de = BG map address of the first row
	ld [hSPBuffer], sp
	ld hl, wAttrmap
	add hl, bc
	ld sp, hl
	ld h, d
	ld l, e
	ld a, 1
	ldh [rVBK], a
	tw_bg_rows 3
	ld a, [wTWVBlankSrc]
	ld b, a
	ld a, [wTWVBlankSrc + 1]
	ld c, a
	ld hl, wTilemap
	add hl, bc
	ld sp, hl
	ld h, d
	ld l, e
	xor a
	ldh [rVBK], a
	tw_bg_rows 3
	ldh a, [hSPBuffer]
	ld l, a
	ldh a, [hSPBuffer + 1]
	ld h, a
	ld sp, hl
	ret

.textbox
	xor a
	ld [wTWAttrDirty], a
	ld de, TEXTBOX_INNERY * BG_MAP_WIDTH
	ldh a, [hBGMapAddress]
	add e
	ld e, a
	ldh a, [hBGMapAddress + 1]
	adc d
	ld d, a
	ld [hSPBuffer], sp
	ld hl, wAttrmap + TEXTBOX_INNERY * SCREEN_WIDTH
	ld sp, hl
	ld h, d
	ld l, e
	ld a, 1
	ldh [rVBK], a
	tw_bg_rows TEXTBOX_INNERH
	ld hl, wTilemap + TEXTBOX_INNERY * SCREEN_WIDTH
	ld sp, hl
	ld h, d
	ld l, e
	xor a
	ldh [rVBK], a
	tw_bg_rows TEXTBOX_INNERH
	ldh a, [hSPBuffer]
	ld l, a
	ldh a, [hSPBuffer + 1]
	ld h, a
	ld sp, hl
	ret

.offsets
for n, 6
	dw n * 3 * SCREEN_WIDTH, n * 3 * BG_MAP_WIDTH
endr

; CGB WaitBGMap2 (and WaitBGMap with bank-1 glyph attributes pending): send
; wTilemap and wAttrmap to the BG map one cell at a time, each cell's attribute
; and tile id in the same H-blank. The old way (all attributes for 4 frames,
; then all tile ids) showed the new box's text palette over the old tiles for
; a few frames: the battle mons flashed blue/lavender when a menu opened.
TW_AtomicBGTransfer::
	call TW_GDMAScreen ; the whole screen in one VBlank when it can
	ret nc
	call TW_FixGlyphAttrs ; VRAM-bank bits of the glyph cells (set live ones, drop stale ones)
	ldh a, [rVBK]
	push af
	ld de, wTilemap
	ld b, 0
.row
	ld a, b
	push bc
	call TW_BGRowAddr
	ld b, SCREEN_WIDTH
.cell
	push bc
	ld a, [de] ; tile id
	ld b, a
	push hl
	ld hl, wAttrmap - wTilemap
	add hl, de
	ld c, [hl] ; attribute
	pop hl
	di
.wait
	ldh a, [rSTAT]
	and STAT_BUSY
	jr nz, .wait
	ld a, 1
	ldh [rVBK], a
	ld [hl], c
	xor a
	ldh [rVBK], a
	ld [hl], b
	ei
	inc de
	call TW_BGNextCol
	pop bc
	dec b
	jr nz, .cell
	pop bc
	inc b
	ld a, b
	cp SCREEN_HEIGHT
	jr c, .row
	pop af
	ldh [rVBK], a
	xor a
	ld [wTWLcdValid], a
	ret

; Send wTilemap and wAttrmap to the BG map at hBGMapAddress during one VBlank:
; both are padded to 32 columns in wTWStageAttr / wTWStageTile and VBlank_Normal
; copies them with two general-purpose DMAs (TW_VBlankGDMA, about half a VBlank).
; The cell-by-cell TW_AtomicBGTransfer took ~4 frames and showed the new screen
; rolling down (a 16x16 glyph cut in half for a frame or more: menus closing over
; text looked garbled). Returns carry if it could not (DMG, another VBlank handler,
; a BG map address that is not a whole 32x18 block); nothing was sent then.
TW_GDMAScreen::
	ldh a, [hCGB]
	and a
	jr z, .no
	ldh a, [hVBlank]
	and a ; VBLANK_NORMAL
	jr nz, .no
	ldh a, [hBGMapAddress]
	and BG_MAP_WIDTH - 1
	jr nz, .no
	ldh a, [hBGMapAddress + 1]
	and $03
	cp HIGH((BG_MAP_HEIGHT - SCREEN_HEIGHT) * BG_MAP_WIDTH) + 1
	jr nc, .no
	cp HIGH((BG_MAP_HEIGHT - SCREEN_HEIGHT) * BG_MAP_WIDTH)
	jr c, .addr_ok
	ldh a, [hBGMapAddress]
	cp LOW((BG_MAP_HEIGHT - SCREEN_HEIGHT) * BG_MAP_WIDTH) + 1
	jr nc, .no
.addr_ok
	call TW_FixGlyphAttrs
	ldh a, [rWBK]
	push af
	ld a, BANK(wTWStageAttr)
	ldh [rWBK], a
	ld hl, wAttrmap
	ld de, wTWStageAttr
	ld c, 0
	call .stage
	ld hl, wTilemap
	ld de, wTWStageTile
	ld c, ' '
	call .stage
	pop af
	ldh [rWBK], a
	ldh a, [rLCDC]
	add a
	jr nc, .lcd_off
	ldh a, [hBGMapMode]
	push af
	xor a
	ldh [hBGMapMode], a
	ld a, 1
	ld [wTWGDMA], a
	ld b, 3
.wait
	push bc
	call DelayFrame
	pop bc
	ld a, [wTWGDMA]
	and a
	jr z, .sent
	dec b
	jr nz, .wait
	xor a
	ld [wTWGDMA], a
	pop af
	ldh [hBGMapMode], a
.no
	scf
	ret

.sent
	pop af
	ldh [hBGMapMode], a
	and a
	ret

.lcd_off
	call TW_VBlankGDMA ; VRAM is free while the LCD is off
	and a
	ret

.stage
; hl = 20x18 map -> de = 32x18, columns 20-31 = c
	ld b, SCREEN_HEIGHT
.srow
	push bc
	ld b, SCREEN_WIDTH
.scell
	ld a, [hli]
	ld [de], a
	inc de
	dec b
	jr nz, .scell
	ld a, c
	ld b, BG_MAP_WIDTH - SCREEN_WIDTH
.spad
	ld [de], a
	inc de
	dec b
	jr nz, .spad
	pop bc
	dec b
	jr nz, .srow
	ret

; _ExitMenu: the tiles under the closed box are back in wTilemap / wAttrmap.
; If the screen was live (hBGMapMode != 0), show them now in one VBlank; mode 1
; alone sends tile ids only, and the wTWAttrDirty chunks took 6 VBlanks with the
; box half erased (16x16 glyphs cut in half: the party menu after a field move).
; Otherwise leave it to the next BG transfer, attributes included.
TW_ExitMenuShow::
	ld a, [wTWExitBGMode]
	and a
	jr z, .later
	call TW_GDMAScreen
	ret nc
.later
	ld a, 1
	ld [wTWAttrDirty], a
	ret

; --- Screen backups vs. the glyph ring -------------------------------------
; A menu or text box saves the tiles under it (window stack / wTempTilemap)
; and puts them back when it closes. With only 24 main-ring slots in the
; overworld, the glyphs of the saved screen may have been replaced meanwhile
; (save info box over the start menu, level-up stat box, yes/no boxes...), so
; the restored text would show other characters. The owner keys of the ring
; are recorded with every backup; after a restore, each restored glyph cell
; whose slot changed owner is drawn again from its recorded glyph.

TW_OnTempBackup::
	ldh a, [rWBK]
	push af
	ld a, BANK(wTWCellTile)
	ldh [rWBK], a
	xor a
	ld [wTWTempPreAlt], a
	ld hl, wTWCellTile
	ld de, wTWTempCellTile
	ld bc, SCREEN_WIDTH * SCREEN_HEIGHT
	call CopyBytes
	pop af
	ldh [rWBK], a
	ld de, wTWTempKeys
	jr TW_SaveRingKeys

TW_OnWindowPush::
	ld a, [wWindowStackSize]
	cp TW_WIN_KEY_LEVELS
	jr nc, TW_InvalidateBackups
	ld hl, wTWWinKeys
	ld bc, TW_RING_KEYS_SIZE
	call AddNTimes
	ld d, h
	ld e, l
	; fallthrough
TW_SaveRingKeys:
; de = key snapshot (WRAM bank 2). Preserves nothing but the WRAM bank.
	ldh a, [rWBK]
	push af
	ld a, BANK(wTWSlotGlyph)
	ldh [rWBK], a
	assert BANK(wTWSlotGlyph) == BANK(wTWTempKeys) && BANK(wTWSlotGlyph) == BANK(wTWWinKeys)
	ld hl, wTWSlotGlyph
	ld bc, TW_RING_KEYS_SIZE
	call CopyBytes
	pop af
	ldh [rWBK], a
TW_InvalidateBackups:
	xor a
	ld [wTWBackupOK], a ; the glyph allocator re-reads the backups
	ret

TW_KeepDisplayedGlyphs::
; Before a restore: until the restored wTilemap reaches the BG map, the old
; screen is what is displayed, so its glyph slots are handed out only after
; the free ones (state 1, like backups). TW_HealTempRestore /
; TW_OnWindowRestore drop this again (wTWBackupOK = 0).
	ldh a, [rWBK]
	push af
	ld a, BANK(wTWBackupMask)
	ldh [rWBK], a
	ld a, [wTWBackupOK]
	and a
	call z, TW_BuildBackupMask
	ld hl, wTilemap
	ld bc, SCREEN_WIDTH * SCREEN_HEIGHT
.loop
	ld a, [hli]
	sub $80
	cp TW_RING_SLOTS * 4
	jr nc, .next
	add $80
	push de
	call TW_MarkBackupTile
	pop de
.next
	dec bc
	ld a, b
	or c
	jr nz, .loop
	; Keep them after the restore too: the closing menu's glyph cells leave wTilemap now, but
	; the LCD shows them until the BG map is refreshed (the battle menu's 戰鬥 / 寶可夢 cells
	; flashed as 屬性 / 電... while the FIGHT move box was drawn; free slots are used first).
	call TW_HoldTouch
	ld hl, wTWBackupMask
	ld de, wTWHoldMask
	ld c, TW_TOTAL_SLOTS
.hold_or
	ld a, [de]
	or [hl]
	ld [de], a
	inc hl
	inc de
	dec c
	jr nz, .hold_or
	pop af
	ldh [rWBK], a
	ret

; Start a fresh hold window when the last one has expired (rWBK = bank of wTWHoldMask).
; Clobbers a, bc, hl.
TW_HoldTouch:
	ldh a, [hVBlankCounter]
	ld hl, wTWHoldStamp
	sub [hl]
	cp TW_HOLD_FRAMES
	ret c
	ldh a, [hVBlankCounter]
	ld [hl], a
	ld hl, wTWHoldMask
	ld bc, TW_TOTAL_SLOTS
	xor a
	jp ByteFill

; Before a box is blanked in wTilemap: hold back the glyph slots of the cells it shows (hl =
; top-left cell in wTilemap, b = rows, c = columns). Their tiles are still what the LCD displays
; until the BG map is refreshed, so they must not be recycled for the text that is drawn next.
; Preserves everything but a.
TW_HoldCells::
	push bc
	push de
	push hl
	ldh a, [rWBK]
	push af
	push hl
	push bc
	ld a, BANK(wTWHoldMask)
	ldh [rWBK], a
	call TW_HoldTouch
	pop bc
	pop hl
.row
	push bc
	push hl
.col
	ld a, [hl]
	sub $80
	cp TW_RING_SLOTS * 4
	jr nc, .not_main
	rrca
	rrca
	and $3f
	jr .mark
.not_main
	ld a, [wTWAltOK]
	and a
	jr z, .next
	ld a, [hl]
	cp TW_ALT_SLOTS * 4
	jr nc, .next
	ld d, a
	ld a, [wTWAltOK]
	cp 2
	jr z, .alt_mark ; low ring: bank-0 tile ids, no attribute
	push hl
	push bc
	ld bc, wAttrmap - wTilemap
	add hl, bc
	bit B_OAM_BANK1, [hl]
	pop bc
	pop hl
	jr z, .next
.alt_mark
	ld a, d
	srl a
	srl a
	add TW_RING_SLOTS
.mark
	push hl
	ld e, a
	ld d, 0
	ld hl, wTWHoldMask
	add hl, de
	ld [hl], 1
	pop hl
.next
	inc hl
	dec c
	jr nz, .col
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop bc
	dec b
	jr nz, .row
	pop af
	ldh [rWBK], a
	pop hl
	pop de
	pop bc
	ret

TW_HealTempRestore::
	push bc
	push de
	call TW_RestoreCellBanks
	hlcoord 0, 0
	lb bc, SCREEN_HEIGHT - 1, SCREEN_WIDTH - 1
	ld de, wTWTempKeys
	call TW_HealRegion
	pop de
	pop bc
	ret

; wTempTilemap is back in wTilemap but wAttrmap still has the closing box's
; VRAM-bank bits: set them again for the restored bank-1 glyph cells (from
; wTWTempCellTile) and clear the ones only the box's own bank-1 glyphs had.
TW_RestoreCellBanks:
	ldh a, [rWBK]
	push af
	ld a, BANK(wTWCellTile)
	ldh [rWBK], a
	ld hl, wTWCellTile
	ld de, wTWTempCellTile
	ld bc, SCREEN_WIDTH * SCREEN_HEIGHT
.loop
	push bc
	ld a, [de] ; recorded at backup time
	ld b, a
	ld c, [hl] ; the box's record
	ld [hl], 0
	push hl
	push de
	ld de, wTilemap - wTWCellTile
	add hl, de
	ld a, b
	and a
	jr z, .not_glyph
	ld a, [hl]
	inc a
	cp b
	jr nz, .not_glyph
	ld de, wAttrmap - wTilemap
	add hl, de
	set B_OAM_BANK1, [hl]
	pop de
	pop hl
	ld [hl], b
	jr .next
.not_glyph
	ld a, c
	and a
	jr z, .keep
	ld de, wAttrmap - wTilemap
	add hl, de
	res B_OAM_BANK1, [hl]
.keep
	pop de
	pop hl
.next
	inc hl
	inc de
	pop bc
	dec bc
	ld a, b
	or c
	jr nz, .loop
	ld a, 1
	ld [wTWAttrDirty], a
	pop af
	ldh [rWBK], a
	ret

TW_OnWindowRestore::
; Called by _ExitMenu right after RestoreTileBackup (wMenuBorder* = the box).
	ld hl, wTWSkipHeal
	ld a, [hl]
	ld [hl], 0
	and a
	jp nz, TW_InvalidateBackups
	ld a, [wWindowStackSize]
	dec a
	cp TW_WIN_KEY_LEVELS
	jp nc, TW_InvalidateBackups
	ld hl, wTWWinKeys
	ld bc, TW_RING_KEYS_SIZE
	call AddNTimes
	ld d, h
	ld e, l
	call GetMenuBoxDims ; b = rows - 1, c = cols - 1
	push bc
	call MenuBoxCoord2Tile
	pop bc
	; fallthrough

TW_HealRegion:
; hl = top-left cell in wTilemap, b = rows - 1, c = columns - 1,
; de = owner keys (bank 2) recorded when the region was backed up.
; 1) collect the restored glyph cells whose slot changed owner and blank them,
; 2) show that screen at once (the closing box must not stay on screen while
;    its slots are re-used), 3) draw the recorded glyphs again.
	xor a
	ld [wTWHealCount], a
	inc b
	inc c
.row
	push bc
	push hl
.col
	push bc
	call TW_HealCollect
	pop bc
	inc hl
	dec c
	jr nz, .col
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop bc
	dec b
	jr nz, .row
	ld a, [wTWHealCount]
	and a
	jp z, TW_InvalidateBackups
	; the old screen is gone once the blanked one is up: forget its marks
	call TW_InvalidateBackups
	ldh a, [hBGMapMode]
	push af
	; hBGMapMode 0: the caller sends the restored screen itself (with its
	; palettes: the battle move menu repaints the layout first); the LCD keeps
	; the old screen meanwhile and TW_LcdMark keeps its slots
	and a
	jr z, .placing
	ldh a, [rLCDC]
	bit B_LCDC_ENABLE, a
	call nz, CopyTilemapAtOnce
	ldh a, [rLCDC]
	rlca
	and 1
	ldh [hBGMapMode], a ; LCD on: glyphs go straight to the BG map
.placing
	ldh a, [hInMenu]
	push af
	ld a, 1
	ldh [hInMenu], a ; no typewriter delay
	ld a, [wTWInvert]
	push af
	ld a, [wTWDestHL]
	push af
	ld a, [wTWDestHL + 1]
	push af
	ld hl, wTWHealList
.place
	ldh a, [rWBK]
	push af
	ld a, BANK(wTWHealList)
	ldh [rWBK], a
	ld a, [hli]
	ld [wTWDestHL], a
	ld a, [hli]
	ld [wTWDestHL + 1], a
	ld e, [hl]
	inc hl
	ld d, [hl]
	inc hl
	pop af
	ldh [rWBK], a
	push hl
	ld a, d
	and $80
	ld [wTWInvert], a
	ld a, d
	and $7f
	ld h, a
	ld l, e
	dec hl ; key = glyph index + 1
	call TW_TryPlaceCJK.in_range
	pop hl
	ld a, [wTWHealCount]
	dec a
	ld [wTWHealCount], a
	jr nz, .place
	pop af
	ld [wTWDestHL + 1], a
	pop af
	ld [wTWDestHL], a
	pop af
	ld [wTWInvert], a
	pop af
	ldh [hInMenu], a
	pop af
	ldh [hBGMapMode], a
	jp TW_InvalidateBackups

TW_HealCollect:
; hl = cell. If it is the top-left of a main-ring glyph whose slot no longer
; holds the recorded glyph (de = recorded keys), blank the 2x2 cell and add
; (cell, key) to wTWHealList. Preserves hl, de.
	ld a, [wTWHealCount]
	cp TW_HEAL_MAX
	ret nc
	ld a, [hl]
	sub $80
	cp TW_RING_SLOTS * 4
	ret nc
	ld b, a
	and 3
	ret nz
	; must be a whole 2x2 glyph cell: right tile +1, lower tile +2, bank 0
	push hl
	ld a, [hli]
	inc a
	cp [hl]
	pop hl
	ret nz
	push hl
	push de
	ld de, SCREEN_WIDTH
	add hl, de
	ld a, [hl]
	sub 2
	ld de, wAttrmap - wTilemap - SCREEN_WIDTH
	add hl, de
	bit B_OAM_BANK1, [hl]
	pop de
	pop hl
	ret nz
	sub $80 ; lower-left tile - 2 must be the same slot base
	cp b
	ret nz
	srl b ; b = 2 * slot
	push hl
	push de
	ldh a, [rWBK]
	push af
	ld a, BANK(wTWSlotGlyph)
	ldh [rWBK], a
	; recorded key -> bc
	ld h, d
	ld l, e
	ld e, b
	ld d, 0
	add hl, de
	ld c, [hl]
	inc hl
	ld b, [hl]
	; current key
	ld hl, wTWSlotGlyph
	add hl, de
	ld a, [hli]
	cp c
	jr nz, .changed
	ld a, [hl]
	cp b
	jr z, .done
.changed
	ld a, b
	or c
	jr z, .done ; nothing recorded (uncached glyph)
	; append (cell, key)
	ld a, [wTWHealCount]
	ld e, a
	inc a
	ld [wTWHealCount], a
	ld d, 0
	ld hl, wTWHealList
	add hl, de
	add hl, de
	add hl, de
	add hl, de
	ld d, h
	ld e, l
	pop af
	push af
	; cell address from the stack (below rWBK and de)
	ld hl, sp + 4
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hl]
	ld [de], a
	inc de
	ld a, c
	ld [de], a
	inc de
	ld a, b
	ld [de], a
	; blank the cell's 2x2 tiles
	ld hl, sp + 4
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, " "
	ld [hli], a
	ld [hl], a
	ld bc, SCREEN_WIDTH - 1
	add hl, bc
	ld [hli], a
	ld [hl], a
.done
	pop af
	ldh [rWBK], a
	pop de
	pop hl
	ret

; Rebuild wTWBackupMask (WRAM bank 2 must be mapped): 1 for every slot whose
; tiles appear in wTempTilemap or in the window stack (WRAM bank 7).
TW_BuildBackupMask:
	; held slots (see TW_KeepDisplayedGlyphs) expire after TW_HOLD_FRAMES frames: the BG map has
	; caught up with wTilemap long before that
	ldh a, [hVBlankCounter]
	ld hl, wTWHoldStamp
	sub [hl]
	cp TW_HOLD_FRAMES
	jr c, .hold_young
	ld hl, wTWHoldMask
	ld bc, TW_TOTAL_SLOTS
	xor a
	call ByteFill
.hold_young
	ld hl, wTWHoldMask
	ld de, wTWBackupMask
	ld bc, TW_TOTAL_SLOTS
	call CopyBytes
	assert BANK(wTempTilemap) == BANK(wTWBackupMask)
	; Kanto TW: tight loops (a call and two WRAM bank switches per byte took
	; ~5 frames whenever a menu opened); only a glyph tile id calls .mark.
	ld a, [wTWTempPreAlt]
	call .alt_limit
	ld d, 0 ; same WRAM bank
	ld hl, wTempTilemap
	ld bc, SCREEN_WIDTH * SCREEN_HEIGHT
	call .scan
	; window stack: bytes [wWindowStackPointer]+1 .. wWindowStackBottom. Bytes
	; above wTWAltFloor were pushed before the alt ring was on (no alt glyphs).
	ld a, [wWindowStackPointer]
	ld l, a
	ld a, [wWindowStackPointer + 1]
	ld h, a
	inc hl ; first byte
	ld a, [wTWAltFloor]
	ld c, a
	ld a, [wTWAltFloor + 1]
	ld b, a
	inc bc ; first "old" byte
	; clamp bc to [hl, wWindowStackBottom + 1]
	ld a, b
	cp HIGH(wWindowStackBottom + 1)
	jr c, .f_below_end
	jr nz, .f_end
	ld a, c
	cp LOW(wWindowStackBottom + 1)
	jr c, .f_below_end
.f_end
	ld bc, wWindowStackBottom + 1
.f_below_end
	ld a, b
	cp h
	jr c, .f_start
	jr nz, .f_ok
	ld a, c
	cp l
	jr nc, .f_ok
.f_start
	ld b, h
	ld c, l
.f_ok
	push bc
	ld a, c
	sub l
	ld c, a
	ld a, b
	sbc h
	ld b, a ; newer bytes: hl .. first old byte
	xor a
	call .alt_limit
	ld d, 1 ; marks switch to the mask's bank
	ld a, BANK(wWindowStack)
	ldh [rWBK], a
	call .scan
	pop hl
	ld a, LOW(wWindowStackBottom + 1)
	sub l
	ld c, a
	ld a, HIGH(wWindowStackBottom + 1)
	sbc h
	ld b, a ; older bytes: .. wWindowStackBottom
	ld a, 1
	call .alt_limit
	call .scan
	ld a, BANK(wTWBackupMask)
	ldh [rWBK], a
	xor a
	ld [wTWMarkNoAlt], a
	inc a
	ld [wTWBackupOK], a
	ret

.alt_limit
; a = 1: tile ids < $78 are not alt glyphs here -> e = alt tile ids are 0 .. e-1
	ld e, 0
	and a
	ret nz
	ld a, [wTWAltOK]
	and a
	ret z
	ld e, TW_ALT_SLOTS * 4
	cp 2
	ret nz
	ld e, TW_LOW_SLOTS * 4
	assert TW_LOW_SLOTS <= TW_ALT_SLOTS
	ret

.scan
; hl = bytes, bc = count, e = alt limit, d = 1: switch WRAM banks to mark
	ld a, b
	or c
	ret z
	ld a, c
	and a
	jr z, .s_loop
	inc b
.s_loop
	ld a, [hli]
	cp $80
	jr c, .s_low
	cp $80 + TW_RING_SLOTS * 4
	jr nc, .s_next
	sub $80
	rrca
	rrca
	and $3f
	call .mark
	jr .s_next
.s_low
	cp e
	jr nc, .s_next
	srl a
	srl a
	add TW_RING_SLOTS
	call .mark
.s_next
	dec c
	jr nz, .s_loop
	dec b
	jr nz, .s_loop
	ret

.mark
; a = slot: state 1 in wTWBackupMask
	push hl
	assert HIGH(wTWBackupMask) == HIGH(wTWBackupMask + TW_TOTAL_SLOTS - 1)
	add LOW(wTWBackupMask)
	ld l, a
	ld h, HIGH(wTWBackupMask)
	ld a, d
	and a
	jr z, .mark_here
	ld a, BANK(wTWBackupMask)
	ldh [rWBK], a
	ld [hl], 1
	ld a, BANK(wWindowStack)
	ldh [rWBK], a
	pop hl
	ret
.mark_here
	ld [hl], 1
	pop hl
	ret

; a = a tile id found in a screen backup: mark the glyph slot it belongs to
; as state 1 (main ring $80-$DF; bank-1 ring ids $00-$77 when that ring is in
; use, since backups do not tell the tile's VRAM bank). Preserves bc, hl.
TW_MarkBackupTile:
	sub $80
	cp TW_RING_SLOTS * 4
	jr nc, .not_main
	rrca
	rrca
	and $3f
	jr .mark
.not_main
	add $80
	cp TW_ALT_SLOTS * 4
	ret nc
	ld d, a
	ld a, [wTWMarkNoAlt]
	and a
	ret nz
	ld a, [wTWAltOK]
	and a
	ret z
	cp 2
	ld a, d
	jr nz, .mark_alt
	cp TW_LOW_SLOTS * 4
	ret nc
.mark_alt
	srl a
	srl a
	add TW_RING_SLOTS
.mark
	push hl
	assert HIGH(wTWBackupMask) == HIGH(wTWBackupMask + TW_TOTAL_SLOTS - 1)
	add LOW(wTWBackupMask)
	ld l, a
	ld h, HIGH(wTWBackupMask)
	ld a, 1
	ld [hl], a
	pop hl
	ret

TW_AltFirst:
; a = first usable alt slot. Keeps bc, de, hl.
; While an animated front pic's frames are loaded (wTWPicHold), alt slots
; 0-24 (VRAM bank 1 tiles $00-$63) belong to them.
	ld a, [wTWPicHold]
	and a
	ld a, [wTWAltFirst]
	ret z
	cp TW_PIC_ALT_SLOTS
	ret nc
	ld a, TW_PIC_ALT_SLOTS
	ret

; Stats screen: the animated front pic (base frame + delta frames, up to 98 tiles) is
; loaded into VRAM bank 1 $9000 (alt slots 0-24) and read by the animation, so
; glyphs must not use those slots until it has finished.
TW_StatsAnimReserve::
	ld a, TW_PIC_ALT_SLOTS
	ld [wTWAltFirst], a
	ret

TW_StatsAnimRelease::
	xor a
	ld [wTWPicHold], a
	ld a, [wTWAltOK]
	cp 3
	ld a, 0
	jr nz, .set
	ld a, TW_OW_ALT_FIRST
.set
	ld [wTWAltFirst], a
	ret

TW_AltSlotCount:
; a = slots in the alt ring (TW_LOW_SLOTS for the bank-0 low ring). Flags clobbered.
	ld a, [wTWAltOK]
	cp 2
	ld a, TW_ALT_SLOTS
	ret nz
	ld a, TW_LOW_SLOTS
	ret

TW_EnableAltRing::
	call TW_AltRingFloor
	ld a, 1
	ld [wTWAltOK], a
	xor a
	ld [wTWAltFirst], a
	xor a
	ld [wTWBackupOK], a
	ret

; Called before the alt ring is switched on: if it was off, the screen
; backups taken so far (overworld boxes) hold map tiles, not alt glyphs, in
; tile ids $00-$77; remember where they end so the allocator does not count
; them as alt slots in use.
TW_AltRingFloor:
	ld a, [wTWAltOK]
	and a
	jr z, .floor
	cp 3
	ret nz
.floor
	push hl
	ld a, [wWindowStackPointer]
	ld l, a
	ld a, [wWindowStackPointer + 1]
	ld h, a
	ldh a, [rWBK]
	push af
	ld a, BANK(wTWAltFloor)
	ldh [rWBK], a
	ld a, l
	ld [wTWAltFloor], a
	ld a, h
	ld [wTWAltFloor + 1], a
	ld a, 1
	ld [wTWTempPreAlt], a
	pop af
	ldh [rWBK], a
	pop hl
	ret

TW_EnableLowRing::
; Full-screen menus drawn over a blank screen that keep the overworld tileset
; in VRAM bank 1 (the mart's buy list): extra glyphs go to bank 0 tiles
; $00-$5F, which need no VRAM-bank attribute (stale bank-1 attribute bits
; would garble the boxes drawn over them later). The tileset is reloaded
; on exit (LoadTilesetGFX -> TW_DisableAltRing).
	call TW_AltRingFloor
	ld a, 2
	ld [wTWAltOK], a
	xor a
	ld [wTWAltFirst], a
	xor a
	ld [wTWBackupOK], a
	ret

TW_DisableAltRing::
; The overworld tileset is (re)loaded into VRAM bank 1 $9000.
	xor a
	ld [wTWPicHold], a ; any pic frames there are gone
	ld a, 3
	ld [wTWAltOK], a
	ld a, TW_OW_ALT_FIRST
	ld [wTWAltFirst], a
	xor a
	ld [wTWBackupOK], a
	ldh a, [rWBK]
	push af
	ld a, BANK(wTWSlotGlyph)
	ldh [rWBK], a
	xor a
	; Forget every cached glyph, not just bank-1 ones: menus, battles and
	; the Pokedex load their own graphics over the main ring too, so after a
	; screen change a cache hit could point at overwritten tiles.
	ld hl, wTWSlotGlyph
	ld bc, TW_TOTAL_SLOTS * 2
	call ByteFill
	; every bank-1 glyph cell is gone now; forget them so the attr fix-up
	; cannot mark overworld tiles that happen to share a tile id
	xor a
	ld hl, wTWCellTile
	ld bc, SCREEN_WIDTH * SCREEN_HEIGHT
	call ByteFill
	pop af
	ldh [rWBK], a
	ret

; hl = glyph, [wTWTileBuf+2] = tile index 0=TL 1=TR 2=BL 3=BR
TW_BuildTile:
	call TW_BuildTileRaw
	ld a, [wTWInvert]
	and a
	ret z
	; white glyph on a dark background (Pokedex list): swap colors 0 and 3
	ld hl, wTWTileBuf
	ld b, 16
.invert
	ld a, [hl]
	cpl
	ld [hli], a
	dec b
	jr nz, .invert
	ret

TW_BuildTileRaw:
	ld a, [wTWTileIdx]
	ld de, 8 ; bytes to skip for right tiles? we'll compute
	; source row offset and x nibble
	bit 1, a
	jr z, .top
	; bottom tiles: rows 8-11 of glyph, then 4 blank
	ld de, 8 * 2 ; 16 bytes (8 rows * 2)
	add hl, de
.top
	ld b, 8
	ld de, wTWTileBuf
	ld a, [wTWTileIdx]
	bit 0, a
	jr nz, .right
.left
	; left tiles: first byte of each glyph row (pixels 0-7)
	; for bottom, only first 4 rows exist, then blank
.left_row
	ld a, [wTWTileIdx]
	bit 1, a
	jr z, .left_have
	; bottom: if b <= 4, blank (we're counting down from 8)
	ld a, b
	cp 5
	jr nc, .left_have
	xor a
	jr .left_write
.left_have
	ld a, [hl]
	inc hl
	inc hl ; skip right byte
.left_write
	ld [de], a ; plane 0
	inc de
	ld [de], a ; plane 1 (color 3)
	inc de
	dec b
	jr nz, .left_row
	ret

.right
	; right tiles: high nibble of second byte is pixels 8-11, shift to left
.right_row
	ld a, [wTWTileIdx]
	bit 1, a
	jr z, .right_have
	ld a, b
	cp 5
	jr nc, .right_have
	xor a
	jr .right_write
.right_have
	inc hl ; skip left byte
	ld a, [hl]
	inc hl
	; (no mask: digit-pair glyphs use all 16 columns; CJK glyph bytes
	; already have a zero low nibble)
.right_write
	ld [de], a
	inc de
	ld [de], a
	inc de
	dec b
	jr nz, .right_row
	ret

; Copy 16 bytes at wTWTileBuf to VRAM dest bc (bank from wTWTileAttr).
TW_CopyTileToVRAM:
	ldh a, [rLCDC]
	add a
	jr nc, .lcd_off
	di ; keep VBlank (which assumes VBK=0) out while VBK may be 1
	call .set_vbk
	srl e ; two bytes per STAT check: mode 0/1 seen -> at least the
	      ; 80-cycle mode 2 still follows before VRAM locks again
.loop
	ldh a, [rSTAT]
	and STAT_BUSY
	jr nz, .loop
	ld a, [hli]
	ld [bc], a
	inc bc
	ld a, [hli]
	ld [bc], a
	inc bc
	dec e
	jr nz, .loop
	ld a, [wTWSavedVBK]
	ldh [rVBK], a
	ei
	ret
.lcd_off
	call .set_vbk ; LCD off: VRAM is always accessible
.copy
	ld a, [hli]
	ld [bc], a
	inc bc
	dec e
	jr nz, .copy
	ld a, [wTWSavedVBK]
	ldh [rVBK], a
	ret

.set_vbk
	ldh a, [rVBK]
	ld [wTWSavedVBK], a
	ld a, [wTWTileAttr]
	and OAM_BANK1
	jr z, .vbk
	ld a, 1
.vbk
	ldh [rVBK], a
	ld hl, wTWTileBuf
	ld e, 16
	ret

; Remember which cells hold bank-1 glyph tiles (see wTWCellTile).
TW_RecordCells:
	ld a, [wTWDestHL]
	ld l, a
	ld a, [wTWDestHL + 1]
	ld h, a
	ld de, -wTilemap
	add hl, de
	ld a, h
	cp HIGH(SCREEN_WIDTH * (SCREEN_HEIGHT - 1))
	jr c, .in
	ret nz
	ld a, l
	cp LOW(SCREEN_WIDTH * (SCREEN_HEIGHT - 1))
	ret nc
.in
	ld de, wTWCellTile
	add hl, de
	ld a, [wTWTileAttr]
	and OAM_BANK1
	ld d, 0
	jr z, .got
	ld a, [wTWTileBase]
	inc a
	ld d, a
.got
	ldh a, [rWBK]
	push af
	ld a, BANK(wTWCellTile)
	ldh [rWBK], a
	ld a, d
	ld [hli], a
	and a
	jr z, .z1
	inc a
.z1
	ld [hl], a
	ld bc, SCREEN_WIDTH - 1
	add hl, bc
	ld a, d
	and a
	jr z, .z2
	add 2
.z2
	ld [hli], a
	ld a, d
	and a
	jr z, .z3
	add 3
.z3
	ld [hl], a
	pop af
	ldh [rWBK], a
	ret

; Before wAttrmap is pushed to VRAM: put the VRAM-bank-1 bit back on cells
; that still show a bank-1 glyph tile (CGB layouts rebuild wAttrmap).
; hl, b, c as in ClearBox after pointing hl at wAttrmap:
; keep palette bits, clear VRAM bank 1 + flips on a c-wide, b-tall box.
TW_ClearBox::
; ClearBox body: hl = top-left cell in wTilemap, b rows, c columns. Preserves de.
	push de
	call TW_HoldCells
	push hl
	push bc
	ld a, ' '
	call FillBoxWithByte
	pop bc
	pop hl
	ld de, wAttrmap - wTilemap
	add hl, de
	call TW_ClearBoxKeepPal
	pop de
	ret

TW_ClearBoxKeepPal::
; Also drops the VRAM-bank bits; if any was set, the BG attribute map still
; has it (mode 1 sends tile ids only), so the next WaitBGMap / VBlank must send
; the attributes too.  Without this a bank-0 glyph drawn there later with
; hBGMapMode 0 (DrawEnemyHUD after a switch) showed bank-1 tiles: the trainer
; sprites in place of the enemy's name.  Clobbers d.
	ld d, 0
.row
	push bc
	push hl
.col
	ld a, [hl]
	ld e, a
	and %00000111
	ld [hli], a
	ld a, e
	and OAM_BANK1
	or d
	ld d, a
	dec c
	jr nz, .col
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop bc
	dec b
	jr nz, .row
	ld a, d
	and a
	ret z
	ld a, 1
	ld [wTWAttrDirty], a
	ret

TW_FixGlyphAttrs::
	ld a, [wTWAltOK]
	and a
	ret z
	ldh a, [rWBK]
	push af
	ld a, BANK(wTWCellTile)
	ldh [rWBK], a
	ld hl, wTWCellTile
	ld bc, SCREEN_WIDTH * SCREEN_HEIGHT
.loop
	ld a, [hl]
	and a
	jr z, .next
	push hl
	push bc
	ld d, a
	ld bc, wTilemap - wTWCellTile
	add hl, bc
	ld a, [hl]
	inc a
	cp d
	jr nz, .stale
	ld bc, wAttrmap - wTilemap
	add hl, bc
	set B_OAM_BANK1, [hl]
	pop bc
	pop hl
	jr .next
.stale
	; the glyph is gone (HUD text, a box border... drawn over it): drop its
	; VRAM-bank bit too, or that cell shows a bank-1 tile (the player HUD's
	; level showed as garbage next to the nickname)
	ld bc, wAttrmap - wTilemap
	add hl, bc
	res B_OAM_BANK1, [hl]
	pop bc
	pop hl
	xor a
	ld [hl], a
.next
	inc hl
	dec bc
	ld a, b
	or c
	jr nz, .loop
	pop af
	ldh [rWBK], a
	ret

TW_ScrollTextAttrs::
; TextScroll moved the text box's tile ids up one row; move the attributes and
; wTWCellTile with them.  Left behind, a scrolled-up line kept the VRAM-bank
; bits of the line that was there before, so a bank-0 glyph under an old
; bank-1 cell showed a bank-1 tile (part of a battle pic: "派出了" after
; "道館館主" came out as "派出" + pic garbage).
	hlcoord TEXTBOX_INNERX, TEXTBOX_INNERY + 1, wAttrmap
	decoord TEXTBOX_INNERX, TEXTBOX_INNERY, wAttrmap
	call .rows
	; the new bottom line is blank: no bank-1 tiles
	hlcoord TEXTBOX_INNERX, TEXTBOX_INNERY + TEXTBOX_INNERH - 1, wAttrmap
	ld c, TEXTBOX_INNERW
.attr_clear
	res B_OAM_BANK1, [hl]
	inc hl
	dec c
	jr nz, .attr_clear
	ldh a, [rWBK]
	push af
	ld a, BANK(wTWCellTile)
	ldh [rWBK], a
	ld hl, wTWCellTile + (TEXTBOX_INNERY + 1) * SCREEN_WIDTH + TEXTBOX_INNERX
	ld de, wTWCellTile + TEXTBOX_INNERY * SCREEN_WIDTH + TEXTBOX_INNERX
	call .rows
	ld hl, wTWCellTile + (TEXTBOX_INNERY + TEXTBOX_INNERH - 1) * SCREEN_WIDTH + TEXTBOX_INNERX
	ld bc, TEXTBOX_INNERW
	xor a
	call ByteFill
	pop af
	ldh [rWBK], a
	; send attributes and tile ids together (mode 1 sends tile ids only);
	; 7 = transfer all TEXTBOX_INNERH rows in one VBlank so TextScroll never
	; shows a half-scrolled line.
	ld a, [wTWAttrDirty]
	and a
	ret nz
	ld a, 7
	ld [wTWAttrDirty], a
	ret

.rows
; copy TEXTBOX_INNERH - 1 rows of TEXTBOX_INNERW bytes from hl to de (one row up)
	ld b, TEXTBOX_INNERH - 1
.row
	ld c, TEXTBOX_INNERW
.cell
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .cell
	ld a, SCREEN_WIDTH - TEXTBOX_INNERW
	add l
	ld l, a
	adc h
	sub l
	ld h, a
	ld a, SCREEN_WIDTH - TEXTBOX_INNERW
	add e
	ld e, a
	adc d
	sub e
	ld d, a
	dec b
	jr nz, .row
	ret

TW_InvalidateGlyphCache::
	xor a
	ld [wTWPinSlots], a
	ldh a, [rWBK]
	push af
	ld a, BANK(wTWSlotGlyph)
	ldh [rWBK], a
	xor a
	ld hl, wTWSlotGlyph
	ld bc, TW_TOTAL_SLOTS * 2
	call ByteFill
	pop af
	ldh [rWBK], a
	ret

TW_InvalidateAltSlots::
	ld bc, (TW_TOTAL_SLOTS - TW_RING_SLOTS) * 2
TW_InvalidateAltKeys:
; forget the owner keys of the first c/2 alt slots
	ldh a, [rWBK]
	push af
	ld a, BANK(wTWSlotGlyph)
	ldh [rWBK], a
	xor a
	ld hl, wTWSlotGlyph + TW_RING_SLOTS * 2
	call ByteFill
	pop af
	ldh [rWBK], a
	ret

; --- Animated front pics vs. the bank-1 ring ---------------------------------
; GetAnimatedFrontpic writes the pic and its animation frames (up to 98 tiles)
; to VRAM bank 1 tiles $00-$61 = alt slots 0-24. Glyphs on screen in those
; slots were overwritten by pic data (enemy send-out text, the enemy HUD name,
; the evolution text box). TW_PicFramesBegin, called just before the load:
; - holds alt slots 0-24 for the frames (wTWPicHold) until the animation is
;   over (TW_PicFramesEnd, end of AnimateFrontpic),
; - draws each glyph on screen that uses those slots again in another slot,
;   straight to the BG map as well, so the LCD never shows the pic data.
TW_PicFramesBegin::
	ld a, [wTWAltOK]
	cp 2
	ret z ; bank-0 low ring (mart): no pics there
	ld a, 1
	ld [wTWPicHold], a ; also before the battle switches the ring on
	ld a, [wTWAltOK]
	and a
	ret z
	; collect the glyph cells in slots wTWAltFirst..24 (keys are in bank 2)
	xor a
	ld [wTWHealCount], a
	ldh a, [rWBK]
	push af
	ld a, BANK(wTWSlotGlyph)
	ldh [rWBK], a
	ld hl, wTilemap
	ld bc, SCREEN_WIDTH * (SCREEN_HEIGHT - 1)
.scan
	push bc
	call .collect
	pop bc
	inc hl
	dec bc
	ld a, b
	or c
	jr nz, .scan
	pop af
	ldh [rWBK], a
	; their keys are about to be wrong
	ld bc, TW_PIC_ALT_SLOTS * 2
	call TW_InvalidateAltKeys
	ld a, [wTWHealCount]
	and a
	ret z
	ld a, 1
	ld [wTWForcePoke], a
	ldh a, [hInMenu]
	push af
	ld a, 1
	ldh [hInMenu], a ; no typewriter delay
	ld a, [wTWInvert]
	push af
	ld a, [wTWDestHL]
	push af
	ld a, [wTWDestHL + 1]
	push af
	ld hl, wTWHealList
.place
	ldh a, [rWBK]
	push af
	ld a, BANK(wTWHealList)
	ldh [rWBK], a
	ld a, [hli]
	ld [wTWDestHL], a
	ld a, [hli]
	ld [wTWDestHL + 1], a
	ld e, [hl]
	inc hl
	ld d, [hl]
	inc hl
	pop af
	ldh [rWBK], a
	push hl
	ld a, d
	and $80
	ld [wTWInvert], a
	ld a, d
	and $7f
	ld h, a
	ld l, e
	dec hl ; key = glyph index + 1
	call TW_TryPlaceCJK.in_range
	pop hl
	ld a, [wTWHealCount]
	dec a
	ld [wTWHealCount], a
	jr nz, .place
	pop af
	ld [wTWDestHL + 1], a
	pop af
	ld [wTWDestHL], a
	pop af
	ld [wTWInvert], a
	pop af
	ldh [hInMenu], a
	xor a
	ld [wTWForcePoke], a
	ret

.collect
; hl = cell: the top-left of a 2x2 bank-1 glyph in alt slots wTWAltFirst..24
; with a known owner key -> add (cell, key) to wTWHealList. Keeps hl.
	ld a, [wTWHealCount]
	cp TW_HEAL_MAX
	ret nc
	ld a, [hl]
	cp TW_PIC_ALT_SLOTS * 4
	ret nc
	ld b, a
	and 3
	ret nz
	ld a, [wTWAltFirst]
	add a
	add a
	ld c, a
	ld a, b
	cp c
	ret c
	push hl
	ld de, wAttrmap - wTilemap
	add hl, de
	bit B_OAM_BANK1, [hl]
	pop hl
	ret z
	push hl
	ld a, [hli]
	inc a
	cp [hl] ; right tile = +1
	pop hl
	ret nz
	push hl
	ld de, SCREEN_WIDTH
	add hl, de
	ld a, [hl]
	sub 2
	pop hl
	cp b ; lower tile = +2
	ret nz
	; key of slot 24 + b / 4
	ld a, b
	rrca
	rrca
	add TW_RING_SLOTS
	add a
	add LOW(wTWSlotGlyph)
	ld e, a
	ld a, HIGH(wTWSlotGlyph)
	adc 0
	ld d, a
	ld a, [de]
	ld c, a
	inc de
	ld a, [de]
	ld d, a
	ld e, c
	or e
	ret z
	; append (hl, de)
	push hl
	ld a, [wTWHealCount]
	ld c, a
	inc a
	ld [wTWHealCount], a
	ld b, 0
	ld a, l
	push hl
	ld hl, wTWHealList
	add hl, bc
	add hl, bc
	add hl, bc
	add hl, bc
	pop bc ; cell
	ld [hl], c
	inc hl
	ld [hl], b
	inc hl
	ld [hl], e
	inc hl
	ld [hl], d
	pop hl
	ret

TW_InvalidatePicSlots::
; after the pic load: alt slots 0-24 hold pic tiles, not glyphs
	ld bc, TW_PIC_ALT_SLOTS * 2
	jp TW_InvalidateAltKeys

TW_PicFramesEnd::
; the pic animation is over (or will not run): the frames' slots are glyph slots again
	xor a
	ld [wTWPicHold], a
	ret

TW_PicFramesKeep::
; GetEnemyMonFrontpic released the frames; the send-out animates the pic next
	ld a, [wTWAltOK]
	cp 2
	ret z
	ld a, 1
	ld [wTWPicHold], a
	ret

; Pokedex sidebar: draw its labels into ring slots 0-3 and keep them there.
TW_DexPinBegin::
	call TW_InvalidateGlyphCache
	xor a
	ld [wTWFontSlot], a
	; the sidebar labels must take slots 0.. (only these few get pinned):
	; ignore the screen backups meanwhile (a restore later re-draws its glyphs
	; from the owner keys), or slots busy in a backup push the pins up to the
	; whole main ring and the entry page runs out of slots
	ldh a, [rWBK]
	push af
	ld a, BANK(wTWBackupMask)
	ldh [rWBK], a
	xor a
	ld hl, wTWBackupMask
	ld bc, TW_TOTAL_SLOTS
	call ByteFill
	pop af
	ldh [rWBK], a
	ld a, 1
	ld [wTWBackupOK], a
	ret

TW_DexPinEnd::
	ld a, [wTWFontSlot]
	ld [wTWPinSlots], a
	xor a
	ld [wTWBackupOK], a ; read the backups again
	ret


TW_DexUnpin::
; The option/search screens redraw the whole tilemap; give the pinned
; sidebar slots back to the ring.
	xor a
	ld [wTWPinSlots], a
	jr TW_DexPinBegin

; PrintNumBig: PrintNum, but the digits are drawn as 2x2-tile glyph cells
; (12 px tall like the CJK text, two digits per cell at an 8 px pitch).
; In: wTWDestHL = top-left tile of the first cell (a text line's upper
; glyph row); de, b, c as for PrintNum. The money flag is ignored.
; An odd digit count is padded on the left; a lone digit is centred.
; Out: wTWDestHL = tile after the last cell. Preserves bc, de.
TW_PrintNumBig::
	push de
	push bc
	add sp, -10 ; scratch for the digits (WRAM0 is full)
	ld hl, sp+0
	ld a, ' '
	rept 8
		ld [hli], a
	endr
	ld hl, sp+8
	ld a, b
	and 1 << PRINTNUM_LEFTALIGN_F
	ld [hl], a ; left-aligned numbers pad an odd digit count on the right
	ld hl, sp+0
	res PRINTNUM_MONEY_F, b
	call PrintNum
	ld d, h
	ld e, l
	ld hl, sp+0
	ld a, e
	sub l
	cp 9
	jr c, .len_ok
	ld a, 8
.len_ok
	ld e, a ; e = digit count
	and a
	jr z, .done
	ld c, a
.conv ; characters -> digit values (10 = blank)
	ld a, [hl]
	sub '0'
	cp 10
	jr c, .isdigit
	add '0'
	cp '<DOT>'
	ld a, 10
	jr nz, .isdigit
	inc a ; decimal point
.isdigit
	ld [hli], a
	dec c
	jr nz, .conv
	ld hl, sp+8
	ld d, [hl]
	ld hl, sp+0
	call TW_DrawDigitCells
.done
	add sp, 10
	pop bc
	pop de
	ret

TW_DigitCell:
; a = left digit (0-9, 10 = blank), b = right digit. Preserves hl, bc, de.
	push hl
	push de
	push bc
	ld c, a
	ld a, b
	cp 10
	jr nz, .has
	ld a, c
	cp 10
	jr nz, .has
	; both blank: just skip the cell
	ld a, [wTWDestHL]
	add 2
	ld [wTWDestHL], a
	jr nc, .skipped
	ld hl, wTWDestHL + 1
	inc [hl]
.skipped
	jr .cell_done
.has
	; index = TW_DIGIT_BASE + left * 12 + right (0-9, 10 blank, 11 '.')
	ld l, c
	ld h, 0
	add hl, hl
	add hl, hl ; *4
	ld d, h
	ld e, l
	add hl, hl ; *8
	add hl, de ; *12
	ld e, b
	ld d, 0
	add hl, de
	ld de, TW_DIGIT_BASE
	add hl, de
	call TW_TryPlaceCJK.in_range
.cell_done
	pop bc
	pop de
	pop hl
	ret

; TW_GlyphIndex: b = first byte, c = second byte -> hl = glyph index.
; Carry set if the pair is not a valid glyph code.
TW_GlyphIndex:
	ld a, b
	cp $60
	jr nc, .bad
	ld hl, TWHiRank
	ld e, a
	ld d, 0
	add hl, de
	ld a, [hl]
	cp $ff
	jr z, .bad
	ld d, a ; hi rank
	ld a, c
	and a
	jr z, .bad
	cp '@'
	jr z, .bad
	ld e, a
	dec e
	cp $50
	jr c, .lo_ok
	dec e
.lo_ok
	; hl = rank * 254 + lo rank
	ld l, 0
	ld h, d
	ld a, d
	add a
	ld c, a
	ld a, l
	sub c
	ld l, a
	ld a, h
	sbc 0
	ld h, a
	ld d, 0
	add hl, de
	ld a, h
	cp HIGH(NUM_TW_GLYPHS)
	jr c, .ok
	jr nz, .bad
	ld a, l
	cp LOW(NUM_TW_GLYPHS)
	jr nc, .bad
.ok
	and a
	ret
.bad
	scf
	ret

; Squeezed name printer: names of four or more 12x12 glyphs are drawn at a
; 12 px pitch (two glyphs share three tiles) instead of 16 px, so a 4-glyph
; name takes 6 tiles like a 3-glyph one.  Anything else prints as usual.
; In: de = string, wTWDestHL = destination (top-left tile of the first cell).
; Out: bc = tile after the last cell (like PlaceString); wTWDestHL = same.
TW_PlaceStringSq::
	push de
	ld b, 0 ; glyph count
	push de
.count
	ld a, [de]
	cp '@'
	jr z, .counted
	cp $60
	jr nc, .plain_pop
	inc de
	inc de
	inc b
	jr .count
.plain_pop
	pop de
	jr .plain
.counted
	pop de
	ld a, b
	cp 4
	jr nc, .squeeze
.plain
	pop de
	ld a, [wTWDestHL]
	ld l, a
	ld a, [wTWDestHL + 1]
	ld h, a
	jp PlaceString
.squeeze
	pop hl ; drop saved start, keep de = start
	ld a, [wTWScanUse]
	push af
	and a
	jr nz, .sq_scan_ok
	xor a
	ld [wTWScanOK], a
	inc a
	ld [wTWScanUse], a
.sq_scan_ok
	add sp, -TW_GLYPH_SIZE
	ld c, b ; c = glyph count
.pair
	ld a, c
	cp 2
	jr c, .single
	push bc
	; first glyph -> wTWGlyphBuf
	ld a, [de]
	ld b, a
	inc de
	ld a, [de]
	inc de
	ld c, a
	push de
	call TW_GlyphIndex
	jr c, .skip_pair
	ld de, wTWGlyphBuf
	call TW_FetchGlyph
	pop de
	push de
	ld a, [de]
	ld b, a
	inc de
	ld a, [de]
	ld c, a
	call TW_GlyphIndex
	jr c, .skip_pair
	push hl ; glyph index
	ld hl, sp+6 ; buffer sits above the saved index, de and bc
	ld d, h
	ld e, l
	pop hl
	call TW_FetchGlyph
	; merge: A = columns 0-15 (wTWGlyphBuf), B = columns 16-23 (stack)
	ld hl, sp+4
	ld d, h
	ld e, l
	ld hl, wTWGlyphBuf
	ld c, 12
.row
	ld a, [de]
	ld b, a ; b = second glyph, left byte
	inc hl ; first glyph, right byte
	ld a, [hl]
	and $f0
	ld [hl], a
	ld a, b
	swap a
	and $0f
	or [hl]
	ld [hl], a ; A.right = g0.right | g1.left >> 4
	inc de ; second glyph, right byte
	ld a, b
	swap a
	and $f0
	ld b, a
	ld a, [de]
	swap a
	and $0f
	or b
	dec de
	ld [de], a ; B.left = g1.left << 4 | g1.right >> 4
	inc de
	xor a
	ld [de], a ; B.right = 0
	inc de
	inc hl
	dec c
	jr nz, .row
	xor a
	ld [wTWGlyphKey], a
	ld [wTWGlyphKey + 1], a
	ld hl, wTWGlyphBuf
	call TW_BlitGlyph
	ld hl, sp+4
	call TW_BlitGlyph
	; the next pair starts one tile after the second cell's left tile
	ld hl, wTWDestHL
	ld a, [hl]
	sub 1
	ld [hli], a
	ld a, [hl]
	sbc 0
	ld [hl], a
.skip_pair
	pop de
	inc de
	inc de
	pop bc
	dec c
	dec c
	jr .pair
.single
	and a
	jr z, .end
	ld a, [de]
	ld [wTWByte0], a
	inc de
	ld a, [de]
	ld [wTWByte1], a
	call TW_TryPlaceCJK
.end
	add sp, TW_GLYPH_SIZE
	pop af
	ld [wTWScanUse], a
	ld a, [wTWDestHL]
	ld c, a
	ld a, [wTWDestHL + 1]
	ld b, a
	ret

; de = string -> e = number of 12x12 glyphs (0 if the string has anything
; else before its terminator)
TW_CountName::
	ld b, 0
.loop
	ld a, [de]
	cp '@'
	jr z, .done
	cp $60
	jr nc, .other
	inc de
	inc de
	inc b
	jr .loop
.other
	ld b, 0
.done
	ld e, b
	ret

; Returns carry CLEAR if wOTClassName + " " + wStringBuffer1 fits in <= 16 tiles,
; or carry SET if > 16 tiles (caller should print wStringBuffer1 alone).
TW_ShouldOmitOTClass::
	ld de, wOTClassName
	call .measure
	ld c, b
	inc c ; space
	ld de, wStringBuffer1
	call .measure
	ld a, c
	add b
	cp 17
	ccf
	ret

.measure
	ld b, 0
.mloop
	ld a, [de]
	cp '@'
	ret z
	cp $60
	jr c, .two_byte
	inc de
	inc b
	jr .mloop
.two_byte
	inc de
	inc de
	inc b
	inc b
	jr .mloop

; hl = digit values (0-9, 10 = blank), e = count: draw them as big cells at
; wTWDestHL (an odd count is padded on the left, or on the right when d != 0;
; a lone digit is centred).
TW_DrawDigitCells:
	ld a, e
	cp 1
	jr nz, .not_single
	ld a, [hl]
	ld b, 10
	call TW_DigitCell ; lone digit, centred
	ret
.not_single
	bit 0, a
	jr z, .even
	ld a, d
	and a
	jr nz, .odd_right
	ld a, 10
	ld b, [hl]
	call TW_DigitCell ; odd count: blank + first digit
	inc hl
	jr .even
.odd_right ; left-aligned: the lone digit goes last, so the text starts flush left
	ld a, e
	srl a
	ld c, a
.odd_loop
	ld a, [hli]
	ld b, [hl]
	inc hl
	call TW_DigitCell
	dec c
	jr nz, .odd_loop
	ld a, [hl]
	ld b, 10
	call TW_DigitCell
	ret
.even
	ld a, e
	srl a
	ret z
	ld c, a
.pair_loop
	ld a, [hli]
	ld b, [hl]
	inc hl
	call TW_DigitCell
	dec c
	jr nz, .pair_loop
	ret

; A digit character inside a string (wTWByte0, next char in wTWByte1): draw
; it as a 12 px cell, paired with the following digit if there is one.
; wTWHandled = 2: two characters used, 3: one (the lone digit is centred).
TW_DigitChars:
	sub '0'
	ld b, a
	ld a, [wTWByte1]
	sub '0'
	cp 10
	jr nc, .lone
	ld c, a
	ld a, b
	ld b, c
	call TW_DigitCell
	ld a, 2
	ld [wTWHandled], a
	ret
.lone
	ld a, b
	ld b, 10
	call TW_DigitCell
	ld a, 3
	ld [wTWHandled], a
	ret

TW_PlaceStatusPair::
; Kanto TW: status labels are two-character words (麻痺, 中毒, 灼傷, 冰凍,
; 睡眠, 瀕死). One 12x12 glyph per character does not fit the party menu's
; status slot (cols 11-12, left of the HP digits) or the battle HUD, so draw
; both characters as 8px glyphs side by side in one 16x16 cell.
; de = status string (one of the *String labels in engine/pokemon/mon_stats.asm)
; wTWDestHL = destination tile.
	ld hl, .Table
.loop
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld b, a
	or c
	jr z, .fallback
	ld a, c
	cp e
	jr nz, .next
	ld a, b
	cp d
	jr z, .found
.next
	inc hl
	inc hl
	inc hl
	jr .loop
.found
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld b, a
	ld a, [hl]
	ld [wTWGlyphKey], a
	ld a, $60
	ld [wTWGlyphKey + 1], a
	ld l, c
	ld h, b
	ld de, wTWGlyphBuf
	ld bc, TW_GLYPH_SIZE
	call CopyBytes
	ld hl, wTWGlyphBuf
	jp TW_BlitGlyph
.fallback
	ld a, [wTWDestHL]
	ld l, a
	ld a, [wTWDestHL + 1]
	ld h, a
	jp PlaceString

.Table:
	dw FntString, .Fnt
	db $f1
	dw SlpString, .Slp
	db $f2
	dw PsnString, .Psn
	db $f3
	dw BrnString, .Brn
	db $f4
	dw FrzString, .Frz
	db $f5
	dw ParString, .Par
	db $f6
	dw 0

.Fnt: ; 瀕死
	db $00, $00, $00, $00, $00, $00, $ae, $fe
	db $34, $48, $ae, $6a, $7a, $ac, $ae, $68
	db $90, $4a, $ea, $8e, $00, $00, $00, $00

.Slp: ; ねむ
	db $00, $00, $00, $00, $00, $00, $20, $20
	db $2c, $f4, $f2, $22, $22, $60, $66, $a0
	db $aa, $62, $26, $3c, $00, $00, $00, $00

.Psn: ; どく
	db $00, $00, $00, $00, $00, $00, $2a, $04
	db $20, $08, $24, $30, $18, $40, $20, $30
	db $40, $08, $3e, $04, $00, $00, $00, $00

.Brn: ; 火傷
	db $00, $00, $00, $00, $00, $00, $10, $30
	db $10, $5e, $54, $f4, $58, $5c, $10, $5e
	db $28, $6a, $c6, $56, $00, $00, $00, $00

.Frz: ; 氷結
	db $00, $00, $00, $00, $00, $00, $50, $48
	db $12, $be, $f4, $48, $38, $9c, $54, $40
	db $92, $dc, $30, $5c, $00, $00, $00, $00

.Par: ; まひ
	db $00, $00, $00, $00, $00, $00, $08, $28
	db $7e, $e4, $08, $26, $7e, $44, $08, $44
	db $7c, $44, $7a, $38, $00, $00, $00, $00

INCLUDE "data/kanto_tw/latin_half.asm"
