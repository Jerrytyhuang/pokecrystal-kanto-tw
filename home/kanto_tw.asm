; ROM0 stub: copy CJK bytes before the farcall switches banks.
TW_CheckCJK::
	push af
	ldh a, [hVBlank]
	cp VBLANK_CREDITS
	jr z, .credits_bypass
	pop af
	cp $60
	jr c, .try
	cp '0' ; digit characters ($f6-$ff) also go to the far routine
	jr nc, .try
	cp $80 ; so do the English-charset letters ($80-$99, $a0-$b9)
	jr c, .none
	cp $ba
	jr c, .try
.none
	and a
	ret
.credits_bypass
	pop af
	and a
	ret
.try
	and a
	ret z
	ld [wTWByte0], a
	inc de
	ld a, [de]
	ld [wTWByte1], a
	dec de
	ld a, l
	ld [wTWDestHL], a
	ld a, h
	ld [wTWDestHL + 1], a
	xor a
	ld [wTWHandled], a
	push de
	ld a, [wTWScanUse]
	push af
	ld a, 1
	ld [wTWScanUse], a
	farcall TW_TryPlaceCJK
	pop af
	ld [wTWScanUse], a
	pop de
	ld a, [wTWDestHL]
	ld l, a
	ld a, [wTWDestHL + 1]
	ld h, a
	ld a, [wTWHandled]
	and a
	jr nz, .ok
	ld a, [de]
	and a
	ret
.ok
	inc de
	inc de
	cp 3 ; a lone digit consumed one character only
	jr nz, .done
	dec de
.done
	scf
	ret

TWEnableAltRing::
; Full-screen menus / battle: VRAM bank 1 $9000 may hold extra glyphs.
; Preserves all registers.
	push af
	push hl
	ldh a, [hROMBank]
	push af
	ld a, BANK(TW_EnableAltRing)
	rst Bankswitch
	call TW_EnableAltRing
	pop af
	rst Bankswitch
	pop hl
	pop af
	ret

PrintNumBig::
; PrintNum with 12 px tall digits (see TW_PrintNumBig).
; In: hl = top-left tile of the first 2x2 cell, de/b/c as for PrintNum.
; Out: hl = tile after the last cell. Preserves bc, de.
	ld a, l
	ld [wTWDestHL], a
	ld a, h
	ld [wTWDestHL + 1], a
	farcall TW_PrintNumBig
	ld a, [wTWDestHL]
	ld l, a
	ld a, [wTWDestHL + 1]
	ld h, a
	ret

Era1TrainerPicIndex::
; a = trainer class -> a = pic/palette index (round-1 Yellow pics, engine/gfx/era1_pics.asm).
; Preserves bc and de.
	push de
	ld d, a
	farcall Era1PicRemap
	ld a, d
	pop de
	ret
