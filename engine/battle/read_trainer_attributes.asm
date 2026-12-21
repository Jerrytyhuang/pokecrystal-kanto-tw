GetTrainerClassName:
	call KantoTW_RivalNameDE
	ld h, d
	ld l, e
	ld a, c
	cp RIVAL1
	jr z, .rival

	ld [wCurSpecies], a
	ld a, TRAINER_NAME
	ld [wNamedObjectType], a
	call GetName
	ld de, wStringBuffer1
	ret

.rival
	ld de, wStringBuffer1
	push de
	ld bc, NAME_LENGTH
	call CopyBytes
	pop de
	ret

GetOTName:
	ld hl, wOTPlayerName
	ld a, [wLinkMode]
	and a
	jr nz, .ok

	call KantoTW_RivalNameDE
	ld h, d
	ld l, e
	ld a, c
	cp RIVAL1
	jr z, .ok
	cp RIVAL2
	jr z, .ok
	cp KOGA
	jr nz, .not_koga_gym
	ld a, [wOtherTrainerID]
	cp KOGA1
	jr z, .not_koga_gym
	ld hl, KantoTW_GymLeaderName
	jr .ok
.not_koga_gym
	ld a, c

	ld [wCurSpecies], a
	ld a, TRAINER_NAME
	ld [wNamedObjectType], a
	call GetName
	ld hl, wStringBuffer1

.ok
	ld bc, TRAINER_CLASS_NAME_LENGTH
	ld de, wOTClassName
	push de
	call CopyBytes
	pop de
	ret

GetTrainerAttributes:
	ld a, [wTrainerClass]
	ld c, a
	call GetOTName
	ld a, [wTrainerClass]
	dec a
	ld hl, TrainerClassAttributes + TRNATTR_ITEM1
	ld bc, NUM_TRAINER_ATTRIBUTES
	call AddNTimes
	ld de, wEnemyTrainerItem1
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	ld a, [hl]
	ld [wEnemyTrainerBaseReward], a
	ret

INCLUDE "data/trainers/attributes.asm"

KantoTW_RivalNameDE:
; Kanto TW: wRivalName is the Kanto rival (round 1).  Crystal's own rival fights
; (RIVAL1 ids 1-NUM_CRYSTAL_RIVAL1, every RIVAL2) use the Johto rival's fixed name.
	ld de, wRivalName
	ld a, c
	cp RIVAL2
	jr z, .silver
	cp RIVAL1
	ret nz
	ld a, [wOtherTrainerID]
	cp NUM_CRYSTAL_RIVAL1 + 1
	ret nc
.silver
	ld de, KantoTW_SilverName
	ret

KantoTW_SilverName:
	db "SILVER@"

KantoTW_GymLeaderName:
	db "LEADER@"
