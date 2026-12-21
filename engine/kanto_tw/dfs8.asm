; Native 8x8 1-tile-per-character Dynamic Font System (JP8) for kanto-jp.
; Uses vTiles1 tiles $80-$DF (96 single-tile slots) and Misaki Gothic 2nd 8x8 1bpp glyphs.
; Encoding: hi in $01..$10, lo in $80..$FF -> idx = ((hi - 1) << 7) | (lo & $7f).

DEF JP8_NUM_SLOTS EQU 96

SECTION "JP8 Font Engine", ROMX

JP8_ResetCache::
	ldh a, [rSVBK]
	push af
	ld a, BANK(wJP8SlotGlyph)
	ldh [rSVBK], a
	ld hl, wJP8SlotGlyph
	ld bc, JP8_NUM_SLOTS * 2
	xor a
	call ByteFill
	ld [wTWSlot], a
	pop af
	ldh [rSVBK], a
	ret

; Input:  wTWByte0 = hi ($01..$10), wTWByte1 = lo ($80..$FF)
; Output: a = VRAM tile ID ($80..$DF)
JP8_PlaceChar::
	ldh a, [rSVBK]
	push af
	ld a, BANK(wJP8SlotGlyph)
	ldh [rSVBK], a

	; Compute 16-bit glyph index: idx = ((hi - 1) << 7) | (lo & $7f)
	ld a, [wTWByte0]
	dec a
	ld h, 0
	ld l, a
	; hl = (hi - 1) * 128
	add hl, hl ; *2
	add hl, hl ; *4
	add hl, hl ; *8
	add hl, hl ; *16
	add hl, hl ; *32
	add hl, hl ; *64
	add hl, hl ; *128
	ld a, [wTWByte1]
	and $7f
	or l
	ld l, a
	; key = idx + 1 (1..2048, never 0)
	inc hl
	ld d, h
	ld e, l ; de = key

	; 1. Search cache wJP8SlotGlyph[0..95] for de
	ld hl, wJP8SlotGlyph
	ld c, 0
.search_loop
	ld a, [hli]
	cp e
	jr nz, .next_slot
	ld a, [hl]
	cp d
	jp z, .cache_hit
.next_slot
	inc hl
	inc c
	ld a, c
	cp JP8_NUM_SLOTS
	jr c, .search_loop

	; 2. Cache miss: scan wTilemap (360 bytes) to mark slots currently visible
	push de ; save key
	ld hl, wJP8SlotUsed
	ld bc, JP8_NUM_SLOTS
	xor a
	call ByteFill

	ld hl, wTilemap
	ld bc, SCREEN_WIDTH * SCREEN_HEIGHT
.scan_tilemap
	ld a, [hli]
	sub $80
	cp JP8_NUM_SLOTS
	jr nc, .scan_next
	push hl
	ld l, a
	ld h, 0
	ld de, wJP8SlotUsed
	add hl, de
	ld [hl], 1
	pop hl
.scan_next
	dec bc
	ld a, b
	or c
	jr nz, .scan_tilemap

	; Pick first unused slot starting from wTWSlot
	ld a, [wTWSlot]
	ld c, a
	ld b, JP8_NUM_SLOTS
.find_free
	ld l, c
	ld h, 0
	ld de, wJP8SlotUsed
	add hl, de
	ld a, [hl]
	and a
	jr z, .got_slot
	inc c
	ld a, c
	cp JP8_NUM_SLOTS
	jr c, .find_next
	ld c, 0
.find_next
	dec b
	jr nz, .find_free
	; All 96 slots on screen (rare): evict wTWSlot
	ld a, [wTWSlot]
	ld c, a

.got_slot
	; Advance round-robin pointer: wTWSlot = (c + 1) % 96
	ld a, c
	inc a
	cp JP8_NUM_SLOTS
	jr c, .store_next
	xor a
.store_next
	ld [wTWSlot], a

	; Store key in wJP8SlotGlyph[c * 2]
	pop de ; de = key
	push bc ; save slot in c
	ld l, c
	ld h, 0
	add hl, hl
	ld bc, wJP8SlotGlyph
	add hl, bc
	ld a, e
	ld [hli], a
	ld [hl], d

	; Copy 8-byte 1bpp glyph from JP8FontData + (key - 1) * 8 to vTiles1 + slot * 16
	dec de ; de = idx
	ld h, d
	ld l, e
	add hl, hl ; *2
	add hl, hl ; *4
	add hl, hl ; *8
	ld bc, JP8FontData
	add hl, bc
	ld d, h
	ld e, l ; de = source 1bpp glyph in this bank

	pop bc ; c = slot (0..95)
	push bc
	ld l, c
	ld h, 0
	add hl, hl ; *2
	add hl, hl ; *4
	add hl, hl ; *8
	add hl, hl ; *16
	ld bc, vTiles1
	add hl, bc ; hl = vTiles1 + slot * 16

	lb bc, BANK(JP8FontData), 1
	ldh a, [rLCDC]
	bit B_LCDC_ENABLE, a
	jr z, .lcd_off
	call Get1bpp
	jr .copied
.lcd_off
	call Copy1bpp
.copied
	pop bc ; c = slot

.cache_hit
	ld a, c
	add $80
	ld b, a
	pop af
	ldh [rSVBK], a
	ld a, b
	ret


; Input:  a = tile ID from wTilemap
; Output: b = hi ($01..$10 if JP8 cached tile, else $00), c = lo (or native tile ID)
JP8_TileToChar::
	ld a, c
	sub $80
	cp JP8_NUM_SLOTS
	jr c, .cached
	ld b, 0
	ret
.cached
	ldh a, [rSVBK]
	push af
	ld a, BANK(wJP8SlotGlyph)
	ldh [rSVBK], a
	ld a, c
	sub $80
	ld l, a
	ld h, 0
	add hl, hl
	ld de, wJP8SlotGlyph
	add hl, de
	ld e, [hl]
	inc hl
	ld d, [hl]
	pop af
	ldh [rSVBK], a
	ld a, d
	or e
	jr nz, .valid
	ld b, 0
	ld c, ' '
	ret
.valid
	dec de ; idx = key - 1
	ld a, e
	or $80
	ld c, a ; lo
	sla e
	rl d
	inc d
	ld b, d ; hi ($01..$10)
	ret

JP8FontData::
INCBIN "gfx/kanto_tw/font_8x8.bin"
