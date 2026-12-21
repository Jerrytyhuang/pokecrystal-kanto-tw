; Traditional Chinese naming keyboard: 12x12 glyphs, 5×3 cells, command row.

INCLUDE "data/kanto_tw/naming_chars.asm"

TW_DrawNamingKeyboard::
	ld a, [wNamingScreenLetterCase]
	cp TW_NAMING_NUM_PAGES
	jr c, .page_ok
	xor a
	ld [wNamingScreenLetterCase], a
.page_ok
	xor a
	ld [wTWFontSlot], a
	ld [wTWAltRing], a
	call TW_InvalidateNameEntry
	ld a, [wNamingScreenLetterCase]
	ld hl, TWNamingChars
	ld bc, TW_NAMING_PAGE_BYTES
	call AddNTimes
	ld d, h
	ld e, l

	hlcoord 2, 8
	ld b, 3
.row
	push hl
	ld c, 5
.col
	push bc
	push hl
	push de
	call .PlaceOne
	pop de
	inc de
	inc de
	pop hl
	inc hl
	inc hl
	inc hl
	pop bc
	dec c
	jr nz, .col
	pop hl
	push bc
	ld bc, 2 * SCREEN_WIDTH
	add hl, bc
	pop bc
	dec b
	jr nz, .row

	hlcoord 1, 14
	lb bc, 2, 18
	call ClearBox
	hlcoord 2, 14
	ld de, .Page
	call PlaceString
	hlcoord 8, 14
	ld de, .Del
	call PlaceString
	hlcoord 13, 14
	ld de, .End
	call PlaceString
	ret

.Page:
	db "ページ@"
.Del:
	db "けす@"
.End:
	db "おわり@"

.PlaceOne:
	ld a, [de]
	ld [wNamingScreenLastCharacter], a
	inc de
	ld a, [de]
	ld [wNamingScreenLastCharacter2], a
	ld a, '@'
	ld [wNamingScreenLastCharacterEnd], a
	ld de, wNamingScreenLastCharacter
	jp PlaceString

TW_GetNamingChar::
	ld hl, wNamingScreenCursorObjectPointer
	ld c, [hl]
	inc hl
	ld b, [hl]
	ld hl, SPRITEANIMSTRUCT_VAR2
	add hl, bc
	ld a, [hl]
	ld d, a
	add a
	add a
	add d ; row * 5
	ld d, a
	ld hl, SPRITEANIMSTRUCT_VAR1
	add hl, bc
	ld a, [hl]
	add d
	ld e, a
	ld a, [wNamingScreenLetterCase]
	ld hl, TWNamingChars
	ld bc, TW_NAMING_PAGE_BYTES
	call AddNTimes
	ld a, e
	ld c, a
	ld b, 0
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld [wNamingScreenLastCharacter], a
	ld a, [hl]
	ld [wNamingScreenLastCharacter2], a
	ret

TW_TryAddNamingChar::
	ld a, [wNamingScreenMaxNameLength]
	ld c, a
	ld a, [wNamingScreenCurNameLength]
	add 2
	cp c
	jr z, .room
	jr nc, .no_room
.room
	call TW_GetNamingChar
	ld a, [wNamingScreenLastCharacter]
	call .WriteByte
	ld a, [wNamingScreenLastCharacter2]
	call .WriteByte
.no_room
	and a
	ret

.WriteByte:
	push af
	call .CursorPos
	pop af
	ld [hl], a
	ld hl, wNamingScreenCurNameLength
	inc [hl]
	call .CursorPos
	ld a, [hl]
	cp '@'
	ret z
	ld [hl], $f2
	ret

.CursorPos:
	ld hl, wNamingScreenDestinationPointer
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, [wNamingScreenCurNameLength]
	ld e, a
	ld d, 0
	add hl, de
	ret

TW_DeleteNamingChar::
	ld a, [wNamingScreenCurNameLength]
	and a
	ret z
	cp 2
	jr c, .one
	call .PosMinus2
	ld a, [hl]
	and a
	jr z, .one
	cp $60
	jr nc, .one
	call .Blank
	call .Blank
	ret

.one
	call .Blank
	ret

.PosMinus2:
	ld hl, wNamingScreenDestinationPointer
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, [wNamingScreenCurNameLength]
	dec a
	dec a
	ld e, a
	ld d, 0
	add hl, de
	ret

.Blank:
	ld hl, wNamingScreenCurNameLength
	dec [hl]
	ld hl, wNamingScreenDestinationPointer
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, [wNamingScreenCurNameLength]
	ld e, a
	ld d, 0
	add hl, de
	ld [hl], $f2
	inc hl
	ld a, [hl]
	cp $f2
	ret nz
	ld [hl], $eb
	ret

TW_InvalidateNameEntry::
	ld a, $ff
	ld [wTWNameCache], a
	ret

; Return carry if the name being entered changed since the last draw.
; Only adding/deleting a character (length change) or a page redraw
; (which invalidates the cache) changes what the entry line shows.
TW_NameEntryChanged::
	ld a, [wNamingScreenCurNameLength]
	ld hl, wTWNameCache
	cp [hl]
	ret z ; z and nc: unchanged
	ld [hl], a
	scf
	ret
