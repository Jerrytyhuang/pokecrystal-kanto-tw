ClearBGPalettes::
	call ClearPalettes
WaitBGMap::
; Kanto TW: alt-ring glyphs placed while hBGMapMode was 0 need their
; bank-1 attributes sent too (mode 1 sends tile ids only).
; On CGB during normal VBlank, GDMA sends the whole screen in 1 frame instead of 4.
	ld a, [wTWAttrDirty]
	and a
	jr nz, WaitBGMap2.attrs
	ldh a, [hCGB]
	and a
	jr z, .dmg
	ldh a, [hVBlank]
	and a
	jr z, WaitBGMap2.attrs
.dmg
; Tell VBlank to update BG Map
	ld a, 1 ; BG Map 0 tiles
	ldh [hBGMapMode], a
; Wait for it to do its magic
	ld c, 4
	call DelayFrames
	ret

WaitBGMap2::
	ldh a, [hCGB]
	and a
	jr z, .bg0
	ldh a, [hBGMapAddress]
	and $0f
	jr nz, .unaligned
.attrs
; Kanto TW: each cell's attribute and tile id go out together (sending all the
; attributes first showed the new text palette over the old tiles: a blue flash)
	xor a
	ld [wTWAttrDirty], a
	ldh [hBGMapMode], a
	call TWAtomicBGTransfer
	ld a, 1
	ldh [hBGMapMode], a
	ret

.unaligned
	ld a, 2
	ldh [hBGMapMode], a
	ld c, 4
	call DelayFrames
.bg0
	ld a, 1
	ldh [hBGMapMode], a
	ld c, 4
	call DelayFrames
	ret

IsCGB::
	ldh a, [hCGB]
	and a
	ret

ApplyTilemap::
	ldh a, [hCGB]
	and a
	jr z, .dmg

	ld a, [wSpriteUpdatesEnabled]
	cp FALSE
	jr z, .dmg

	ld a, 1
	ldh [hBGMapMode], a
	jr CopyTilemapAtOnce

.dmg
; WaitBGMap
	ld a, 1
	ldh [hBGMapMode], a
	ld c, 4
	call DelayFrames
	ret

CGBOnly_CopyTilemapAtOnce::
	ldh a, [hCGB]
	and a
	jr z, WaitBGMap

CopyTilemapAtOnce::
	jr _CopyTilemapAtOnce

CopyAttrmapAndTilemapToWRAMBank3: ; unreferenced
	farcall HDMATransferAttrmapAndTilemapToWRAMBank3
	ret

_CopyTilemapAtOnce:
; Kanto TW: each cell's attribute and tile id are written in the same H-blank
; (TW_AtomicBGTransfer). The old copy sent every attribute, then every tile id,
; and ran past VBlank: for a frame the top rows showed the new palettes over
; the old tiles (blue/lavender battle mons).
	ldh a, [hBGMapMode]
	push af
	xor a
	ldh [hBGMapMode], a

	ldh a, [hMapAnims]
	push af
	xor a
	ldh [hMapAnims], a

	call TWAtomicBGTransfer

	pop af
	ldh [hMapAnims], a
	pop af
	ldh [hBGMapMode], a
	ret

SetDefaultBGPAndOBP::
; Inits the Palettes
; depending on the system the monochromes palettes or color palettes
	ldh a, [hCGB]
	and a
	jr nz, .SetDefaultBGPAndOBPForGameBoyColor
	ld a, %11100100
	ldh [rBGP], a
	ld a, %11010000
	ldh [rOBP0], a
	ldh [rOBP1], a
	ret

.SetDefaultBGPAndOBPForGameBoyColor:
	push de
	ld a, %11100100
	call DmgToCgbBGPals
	lb de, %11100100, %11100100
	call DmgToCgbObjPals
	pop de
	ret

ClearPalettes::
; Make all palettes white

; CGB: make all the palette colors white
	ldh a, [hCGB]
	and a
	jr nz, .cgb

; DMG: just change palettes to 0 (white)
	xor a
	ldh [rBGP], a
	ldh [rOBP0], a
	ldh [rOBP1], a
	ret

.cgb
	ldh a, [rWBK]
	push af

	ld a, BANK(wBGPals2)
	ldh [rWBK], a

; Fill wBGPals2 and wOBPals2 with $ffff (white)
	ld hl, wBGPals2
	ld bc, 16 palettes
	ld a, $ff
	call ByteFill

	pop af
	ldh [rWBK], a

; Request palette update
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

GetMemSGBLayout::
	ld b, SCGB_DEFAULT
GetSGBLayout::
; load sgb packets unless dmg

	ldh a, [hCGB]
	and a
	jr nz, .sgb

	ldh a, [hSGB]
	and a
	ret z

.sgb
	predef_jump LoadSGBLayout

SetHPPal::
; Set palette for hp bar pixel length e at hl.
	call GetHPPal
	ld [hl], d
	ret

GetHPPal::
; Get palette for hp bar pixel length e in d.
	ld d, HP_GREEN
	ld a, e
	cp (HP_BAR_LENGTH_PX * 50 / 100) ; 24
	ret nc
	assert HP_GREEN + 1 == HP_YELLOW
	inc d
	cp (HP_BAR_LENGTH_PX * 21 / 100) ; 10
	ret nc
	assert HP_YELLOW + 1 == HP_RED
	inc d
	ret
