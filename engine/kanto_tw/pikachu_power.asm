; The player's own Pikachu (the starter / follower) fights with base 120 in all six stats.
; Only the battle copy (wBattleMon*) is boosted: the party struct and the save keep the
; standard Pikachu stats, so PKHeX sees a legal mon. HP is scaled between the party max HP
; and the boosted max HP when the mon enters battle and whenever the battle copies HP back.
; Written for this project.

DEF PIKACHU_POWER_BASE EQU 120

IsOwnPikachu:
; a = party index. Returns carry if it is the player's starter Pikachu: species PIKACHU,
; the player's OT ID, no caught data (a gift) and the starter flag set. hl = party struct.
	push bc
	push de
	ld e, a
	ld d, 0
	ld hl, wPartySpecies
	add hl, de
	ld a, [hl]
	cp PIKACHU
	jr nz, .no
	ld a, e
	ld hl, wPartyMon1
	ld bc, PARTYMON_STRUCT_LENGTH
	call AddNTimes
	push hl
	ld bc, MON_OT_ID
	add hl, bc
	ld a, [wPlayerID]
	cp [hl]
	jr nz, .no_pop
	inc hl
	ld a, [wPlayerID + 1]
	cp [hl]
	jr nz, .no_pop
	pop hl
	push hl
	ld bc, MON_CAUGHTDATA
	add hl, bc
	ld a, [hli]
	or [hl]
	jr nz, .no_pop
	ld b, CHECK_FLAG
	ld de, EVENT_GOT_STARTER_PIKACHU
	call EventFlagAction
	pop hl
	jr z, .no
	pop de
	pop bc
	scf
	ret
.no_pop
	pop hl
.no
	pop de
	pop bc
	and a
	ret

PikachuPowerStats::
; After wBattleMon* was loaded from party mon [wCurBattleMon]: if it is the player's own
; Pikachu, recompute wBattleMonMaxHP..wBattleMonSpclDef from base 120 (same DVs, stat exp
; and level) and scale wBattleMonHP to the new max. Does not touch wPlayerStats.
	push bc
	push de
	push hl
	ld a, [wBattleMonSpecies]
	cp PIKACHU
	jr nz, .done
	ld a, [wCurBattleMon]
	call IsOwnPikachu
	jr nc, .done
	push hl ; party struct
	ld a, PIKACHU
	ld [wCurSpecies], a
	call GetBaseData
	ld hl, wBaseStats
	ld a, PIKACHU_POWER_BASE
	ld bc, NUM_STATS
	call ByteFill
	ld a, [wCurPartyLevel]
	push af
	ld a, [wBattleMonLevel]
	ld [wCurPartyLevel], a
	pop af
	pop hl
	push hl
	push af ; saved wCurPartyLevel
	ld bc, MON_STAT_EXP - 1
	add hl, bc
	ld de, wBattleMonMaxHP
	ld b, TRUE
	predef CalcMonStats
	pop af
	ld [wCurPartyLevel], a
	; restore the real base data (types etc. are read from it later)
	ld a, [wBattleMonSpecies]
	ld [wCurSpecies], a
	call GetBaseData
	pop hl
	call PikachuPowerScaleHPIn
.done
	pop hl
	pop de
	pop bc
	ret

PikachuPowerHPToBattle::
; After the party HP of the active mon changed in battle (a healing item): rescale it.
	push bc
	push de
	push hl
	call PikachuPowerActive
	call c, PikachuPowerScaleHPIn
	pop hl
	pop de
	pop bc
	ret

PikachuPowerActive:
; Carry (hl = party struct of [wCurBattleMon]) if wBattleMon is the boosted own Pikachu.
	ld a, [wBattleMonSpecies]
	cp PIKACHU
	jr nz, .no
	ld a, [wCurBattleMon]
	call IsOwnPikachu
	ret nc
	push hl
	ld bc, MON_MAXHP
	add hl, bc
	ld a, [wBattleMonMaxHP]
	cp [hl]
	jr nz, .yes
	inc hl
	ld a, [wBattleMonMaxHP + 1]
	cp [hl]
	jr nz, .yes
	pop hl
.no
	and a
	ret
.yes
	pop hl
	scf
	ret

PikachuPowerScaleHPIn:
; hl = party struct: wBattleMonHP = party HP * battle max / party max (at least 1 if alive).
	push hl
	ld bc, MON_HP
	add hl, bc
	ld a, [hli]
	ld d, a
	ld a, [hli]
	ld e, a ; de = party HP
	ld a, [hli]
	ld b, a
	ld c, [hl] ; bc = party max HP
	ld a, [wBattleMonMaxHP]
	ld h, a
	ld a, [wBattleMonMaxHP + 1]
	ld l, a
	push de
	xor a ; round down
	call MulDiv16 ; hl = de * hl / bc
	pop de
	ld a, d
	or e
	jr z, .store ; fainted stays fainted
	ld a, h
	or l
	jr nz, .store
	inc l
.store
	ld a, h
	ld [wBattleMonHP], a
	ld a, l
	ld [wBattleMonHP + 1], a
	pop hl
	ret

PikachuPowerHPToParty::
; Called after UpdateBattleMon copied wBattleMonHP into the party mon whose index is in e. If wBattleMon is the boosted own Pikachu and party mon [a] is that Pikachu,
; party HP = ceil(battle HP * party max / battle max). Party index in e (farcall eats a).
	push bc
	push de
	push hl
	ld c, e
	ld a, [wBattleMonSpecies]
	cp PIKACHU
	jr nz, .done
	ld a, c
	call IsOwnPikachu
	jr nc, .done
	push hl
	ld bc, MON_MAXHP
	add hl, bc
	ld a, [hli]
	ld b, a
	ld c, [hl] ; bc = party max
	ld a, [wBattleMonMaxHP]
	cp b
	jr nz, .boosted
	ld a, [wBattleMonMaxHP + 1]
	cp c
	jr z, .same
.boosted
	ld a, [wBattleMonHP]
	ld d, a
	ld a, [wBattleMonHP + 1]
	ld e, a
	ld h, b
	ld l, c
	ld a, [wBattleMonMaxHP]
	ld b, a
	ld a, [wBattleMonMaxHP + 1]
	ld c, a
	; ceil: (de * hl + bc - 1) / bc
	ld a, TRUE ; round up
	call MulDiv16
	ld d, h
	ld e, l
	pop hl
	push hl
	ld bc, MON_HP
	add hl, bc
	ld a, d
	ld [hli], a
	ld [hl], e
.same
	pop hl
.done
	pop hl
	pop de
	pop bc
	ret

MulDiv16:
; hl = de * hl / bc, rounded up if a != 0. 32-bit product in hProduct.
	push af
	push bc
	xor a
	ldh [hProduct], a
	ldh [hProduct + 1], a
	ldh [hProduct + 2], a
	ldh [hProduct + 3], a
	ld b, 16
.mul
	ldh a, [hProduct + 3]
	add a
	ldh [hProduct + 3], a
	ldh a, [hProduct + 2]
	rla
	ldh [hProduct + 2], a
	ldh a, [hProduct + 1]
	rla
	ldh [hProduct + 1], a
	ldh a, [hProduct]
	rla
	ldh [hProduct], a
	sla e
	rl d
	jr nc, .noadd
	ldh a, [hProduct + 3]
	add l
	ldh [hProduct + 3], a
	ldh a, [hProduct + 2]
	adc h
	ldh [hProduct + 2], a
	ldh a, [hProduct + 1]
	adc 0
	ldh [hProduct + 1], a
	ldh a, [hProduct]
	adc 0
	ldh [hProduct], a
.noadd
	dec b
	jr nz, .mul
	pop bc
	pop af
	and a
	jr z, .div
	; product += bc - 1
	ld a, c
	sub 1
	ld e, a
	ld a, b
	sbc 0
	ld d, a
	ldh a, [hProduct + 3]
	add e
	ldh [hProduct + 3], a
	ldh a, [hProduct + 2]
	adc d
	ldh [hProduct + 2], a
	ldh a, [hProduct + 1]
	adc 0
	ldh [hProduct + 1], a
	ldh a, [hProduct]
	adc 0
	ldh [hProduct], a
.div
	ld de, 0
	ld l, 32
.dloop
	ldh a, [hProduct + 3]
	add a
	ldh [hProduct + 3], a
	ldh a, [hProduct + 2]
	rla
	ldh [hProduct + 2], a
	ldh a, [hProduct + 1]
	rla
	ldh [hProduct + 1], a
	ldh a, [hProduct]
	rla
	ldh [hProduct], a
	rl e
	rl d
	jr c, .sub
	ld a, e
	sub c
	ld a, d
	sbc b
	jr c, .next
.sub
	ld a, e
	sub c
	ld e, a
	ld a, d
	sbc b
	ld d, a
	ldh a, [hProduct + 3]
	or 1
	ldh [hProduct + 3], a
.next
	dec l
	jr nz, .dloop
	ldh a, [hProduct + 2]
	ld h, a
	ldh a, [hProduct + 3]
	ld l, a
	ret
