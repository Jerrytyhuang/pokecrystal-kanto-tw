; 12x12 double-byte font printer for Traditional Chinese.
; Written for this project. Not derived from other Chinese GSC sources.
; Glyphs: Fusion Pixel 12px monospaced zh_TW (SIL OFL 1.1).

INCLUDE "data/kanto_tw/font_info.asm"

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
	ret nc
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
	jr z, .bad_lo
	; lo rank: lo-1, or lo-2 if lo > $50
	ld c, a
	dec c
	cp $50
	jr c, .lo_ok
	jr z, .bad_lo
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
	jr c, .bad_lo
	jr nz, .in_range
	ld a, LOW(NUM_TW_GLYPHS)
	cp l
	jr z, .bad_lo
	jr c, .bad_lo
.in_range
	; Pick font bank (682 glyphs per bank) and copy 24 bytes to WRAM.
	ld a, l
	sub LOW(TW_FONT0_COUNT)
	ld e, a
	ld a, h
	sbc HIGH(TW_FONT0_COUNT)
	jr c, .font_a
	ld l, e
	ld h, a
	ld de, TWFontB
	ld a, BANK(TWFontB)
	jr .got_font
.font_a
	ld de, TWFontA
	ld a, BANK(TWFontA)
.got_font
	push af
	; offset = index * 24 = index*16 + index*8
	add hl, hl
	add hl, hl
	add hl, hl ; *8
	ld b, h
	ld c, l
	add hl, hl ; *16
	add hl, bc ; *24
	add hl, de
	pop af
	ld de, wTWGlyphBuf
	ld bc, TW_GLYPH_SIZE
	call FarCopyBytes
	ld hl, wTWGlyphBuf
	call TW_BlitGlyph
	ld a, 1
	ld [wTWHandled], a
	ret

.bad_lo
	ret

; hl = 24-byte 12x12 1bpp glyph (this bank)
TW_BlitGlyph:
	push hl
	ld a, [wTWFontSlot]
	ld b, a
	inc a
	cp 32
	jr c, .store_slot
	xor a
.store_slot
	ld [wTWFontSlot], a
	; VRAM dest = vTiles4 + b * 64
	ld a, b
	ld [wTWSlot], a
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, hl ; *64
	ld de, vTiles4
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

	; write tilemap and attributes
	ld a, [wTWSlot]
	add a
	add a ; *4
	add $80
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
	ld a, PAL_BG_TEXT | (1 << 3)
	ld [hli], a
	ld [hl], a
	ld bc, SCREEN_WIDTH - 1
	add hl, bc
	ld [hli], a
	ld [hl], a
	; advance dest by 2
	ld a, [wTWDestHL]
	add 2
	ld [wTWDestHL], a
	ld a, [wTWDestHL + 1]
	adc 0
	ld [wTWDestHL + 1], a
	; Flush attributes (bank 1) and tiles, then typewriter delay.
	; Skip VBlank wait when the LCD is off, and also inside menus
	; (naming keyboard). Menu callers flush once via WaitBGMap.
	; Skip the typewriter delay inside menus.
	push de
	push hl
	ldh a, [rLCDC]
	add a
	jr nc, .noflush
	ldh a, [hInMenu]
	and a
	jr nz, .noflush
	call WaitBGMap2
	call PrintLetterDelay
.noflush
	pop hl
	pop de
	ret

; Build one 8x8 2bpp tile into wTWTileBuf+8.
; hl = glyph, [wTWTileBuf+2] = tile index 0=TL 1=TR 2=BL 3=BR
TW_BuildTile:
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
	and $f0
.right_write
	ld [de], a
	inc de
	ld [de], a
	inc de
	dec b
	jr nz, .right_row
	ret

; Copy 16 bytes at wTWTileBuf to VRAM dest bc, VRAM bank 1.
TW_CopyTileToVRAM:
	ldh a, [rVBK]
	ld [wTWSavedVBK], a
	ld a, 1
	ldh [rVBK], a
	ld hl, wTWTileBuf
	ld e, 16
	ldh a, [rLCDC]
	add a
	jr nc, .copy ; LCD off: VRAM is always accessible
	di
.loop
	ldh a, [rSTAT]
	and STAT_BUSY
	jr nz, .loop
	ld a, [hli]
	ld [bc], a
	inc bc
	dec e
	jr nz, .loop
	ld a, [wTWSavedVBK]
	ldh [rVBK], a
	ei
	ret
.copy
	ld a, [hli]
	ld [bc], a
	inc bc
	dec e
	jr nz, .copy
	ld a, [wTWSavedVBK]
	ldh [rVBK], a
	ret
