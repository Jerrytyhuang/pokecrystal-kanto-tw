LoadTilemapToTempTilemap::
; Load wTilemap into wTempTilemap
	farcall TW_OnTempBackup ; glyph slot owners at backup time
	ldh a, [rWBK]
	push af
	ld a, BANK(wTempTilemap)
	ldh [rWBK], a
	hlcoord 0, 0
	decoord 0, 0, wTempTilemap
	ld bc, wTilemapEnd - wTilemap
	call CopyBytes
	pop af
	ldh [rWBK], a
	ret

SafeLoadTempTilemapToTilemap::
	xor a
	ldh [hBGMapMode], a
	call LoadTempTilemapToTilemap
	ld a, 1
	ldh [hBGMapMode], a
	ret

LoadTempTilemapToTilemap::
; Load wTempTilemap into wTilemap
	farcall TW_KeepDisplayedGlyphs ; the current screen stays up while glyphs are re-drawn
	ldh a, [rWBK]
	push af
	ld a, BANK(wTempTilemap)
	ldh [rWBK], a
	hlcoord 0, 0, wTempTilemap
	decoord 0, 0
	ld bc, wTilemapEnd - wTilemap
	call CopyBytes
	pop af
	ldh [rWBK], a
	farcall TW_HealTempRestore ; re-draw glyphs whose slot was re-used meanwhile
.healed ; (harness hook: restored screen checked here)
	ret
