; ROM0 stub: copy CJK bytes before the farcall switches banks.
TW_CheckCJK::
	cp $60
	ret nc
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
	farcall TW_TryPlaceCJK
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
