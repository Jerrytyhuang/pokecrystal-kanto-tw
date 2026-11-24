; Overworld follower Pikachu. Written for this project.
; Uses Crystal's existing StartFollow / StopFollow object hook.

InitFollowerPikachu::
	ld b, CHECK_FLAG
	ld de, EVENT_GOT_STARTER_PIKACHU
	call EventFlagAction
	ret z
	; Find a visible object struct whose sprite is Pikachu (skip the player).
	ld a, 1
.loop
	ldh [hObjectStructIndex], a
	push af
	call GetObjectStruct
	ld hl, OBJECT_SPRITE
	add hl, bc
	ld a, [hl]
	and a
	jr z, .next
	cp SPRITE_PIKACHU
	jr nz, .next
	ld hl, OBJECT_MAP_OBJECT_INDEX
	add hl, bc
	ld a, [hl]
	ld c, a
	xor a
	ld b, a
	pop af
	jp StartFollow
.next
	pop af
	inc a
	cp NUM_OBJECT_STRUCTS
	jr nz, .loop
	ret
