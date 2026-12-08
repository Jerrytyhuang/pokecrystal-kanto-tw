; Round 1 (Yellow) Vermilion Gym trash-can locks, called from maps/gen1/VermilionGymGen1.asm.
; Yellow keeps the lock positions in WRAM; here they live in two scene bytes of the mobile
; rooms (unreachable without a Mobile Adapter), so the save layout is unchanged:
;   wMobileTradeRoomSceneID  = first lock can (even 0..14, as Yellow's `and $e`)
;   wMobileBattleRoomSceneID = second lock candidates (low/high nibble), drawn from the
;                              first can's neighbours. (Yellow's 3-neighbour sampling bug is
;                              not reproduced: both candidates are real neighbours.)

VermilionGymG1RandomizeLock::
	call Random
	and $e
	ld [wMobileTradeRoomSceneID], a
	ret

; in: wScriptVar = can index. out: wScriptVar = 0 trash, 1 first lock found,
; 2 second lock found, 3 wrong second guess (the locks reset).
VermilionGymG1Can::
	ld a, [wScriptVar]
	push af
	ld de, EVENT_VERMILION_GYM_LOCK2_G1
	ld b, CHECK_FLAG
	call EventFlagAction
	ld a, c
	and a
	jr nz, .trash
	ld de, EVENT_VERMILION_GYM_LOCK1_G1
	ld b, CHECK_FLAG
	call EventFlagAction
	ld a, c
	and a
	jr nz, .second
	pop af
	ld [wScriptVar], a
	call VermilionGymG1CheckFirst
	ld a, [wScriptVar]
	and a
	ret z
	ld a, 1
	ld [wScriptVar], a
	ret
.second
	pop af
	ld [wScriptVar], a
	call VermilionGymG1CheckSecond
	ld a, [wScriptVar]
	and a
	ld a, 2
	jr nz, .store
	ld a, 3
.store
	ld [wScriptVar], a
	ret
.trash
	pop af
	xor a
	ld [wScriptVar], a
	ret

; in: wScriptVar = can index. out: wScriptVar = TRUE if it was the first lock.
VermilionGymG1CheckFirst::
	ld a, [wMobileTradeRoomSceneID]
	cp 15
	jr c, .ok
	call VermilionGymG1RandomizeLock
.ok
	ld b, a
	ld a, [wScriptVar]
	cp b
	jr nz, .no
	; hl = neighbour row for this can
	ld hl, VermilionGymG1Neighbours
	ld c, a
	ld b, 0
	add hl, bc
	add hl, bc
	add hl, bc
	add hl, bc
	add hl, bc
	ld a, [hli] ; count
	ld c, a
	call .pick
	ld b, a
	call .pick
	swap a
	or b
	ld [wMobileBattleRoomSceneID], a
	ld a, TRUE
	ld [wScriptVar], a
	ret
.no
	xor a
	ld [wScriptVar], a
	ret

.pick
; a = hl[Random mod c]
	push hl
	call Random
.mod
	cp c
	jr c, .got
	sub c
	jr .mod
.got
	ld e, a
	ld d, 0
	add hl, de
	ld a, [hl]
	pop hl
	ret

; in: wScriptVar = can index. out: wScriptVar = TRUE if it was a second lock; otherwise the
; first lock moves (Yellow resets both locks after a wrong guess).
VermilionGymG1CheckSecond::
	ld a, [wScriptVar]
	ld b, a
	ld a, [wMobileBattleRoomSceneID]
	ld c, a
	and $f
	cp b
	jr z, .yes
	ld a, c
	swap a
	and $f
	cp b
	jr z, .yes
	call VermilionGymG1RandomizeLock
	xor a
	ld [wScriptVar], a
	ret
.yes
	ld a, TRUE
	ld [wScriptVar], a
	ret

VermilionGymG1Neighbours:
; count, up to four neighbouring cans (Yellow's GymTrashCans)
	db 2,  1,  3, -1, -1 ; 0
	db 3,  0,  2,  4, -1 ; 1
	db 2,  1,  5, -1, -1 ; 2
	db 3,  0,  4,  6, -1 ; 3
	db 4,  1,  3,  5,  7 ; 4
	db 3,  2,  4,  8, -1 ; 5
	db 3,  3,  7,  9, -1 ; 6
	db 4,  4,  6,  8, 10 ; 7
	db 3,  5,  7, 11, -1 ; 8
	db 3,  6, 10, 12, -1 ; 9
	db 4,  7,  9, 11, 13 ; 10
	db 3,  8, 10, 14, -1 ; 11
	db 2,  9, 13, -1, -1 ; 12
	db 3, 10, 12, 14, -1 ; 13
	db 2, 11, 13, -1, -1 ; 14
