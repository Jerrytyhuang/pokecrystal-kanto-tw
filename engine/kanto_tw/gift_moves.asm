; Gift Pokemon whose default (level-up) moveset is not obtainable in Gen 2.
; Called with callasm right after givepoke (wScriptVar: 0 = party, 1 = box).
; Fighting Dojo: Hitmonlee/Hitmonchan only exist in Gen 2 as Tyrogue evolutions (L20+),
; so their L30 moves must be Tyrogue's Tackle + their own moves learned at L21+.

KantoTW_DojoHitmonleeMoves::
	ld hl, .moves
	jr KantoTW_SetGiftMoves
.moves
	db TACKLE, FOCUS_ENERGY, HI_JUMP_KICK, 0

KantoTW_DojoHitmonchanMoves::
	ld hl, .moves
	jr KantoTW_SetGiftMoves
.moves
	db TACKLE, THUNDERPUNCH, ICE_PUNCH, FIRE_PUNCH

KantoTW_SetGiftMoves:
; hl = 4 move ids; target = the last party mon (wScriptVar 0) or box slot 1 (wScriptVar 1).
	ld a, [wScriptVar]
	and a
	jr z, .party
	dec a
	ret nz
	ld a, BANK(sBoxMon1)
	call OpenSRAM
	ld de, sBoxMon1Moves
	call .copy
	ld hl, sBoxMon1Moves
	ld de, sBoxMon1PP
	predef FillPP
	jp CloseSRAM

.party
	push hl
	ld a, [wPartyCount]
	dec a
	ld hl, wPartyMon1Moves
	ld bc, PARTYMON_STRUCT_LENGTH
	call AddNTimes
	ld d, h
	ld e, l
	pop hl
	push de
	call .copy
	pop hl
	ld de, MON_PP - MON_MOVES
	push hl
	add hl, de
	ld d, h
	ld e, l
	pop hl
	predef FillPP
	ret

.copy
	ld bc, NUM_MOVES
	jp CopyBytes
