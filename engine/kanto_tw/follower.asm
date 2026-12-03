; Overworld follower Pikachu. Written for this project.
; Uses Crystal's existing StartFollow / StopFollow object hook.

InitFollowerPikachu::
	ld b, CHECK_FLAG
	ld de, EVENT_GOT_STARTER_PIKACHU
	call EventFlagAction
	ret z

	; Find the map object with sprite Pikachu (skip the player at index 0).
	ld hl, wMap1Object
	ld c, 1
.find
	ld a, c
	cp NUM_OBJECTS
	jr nc, .none
	push hl
	inc hl ; MAPOBJECT_SPRITE
	ld a, [hl]
	cp SPRITE_PIKACHU
	jr z, .found
	pop hl
	ld de, MAPOBJECT_LENGTH
	add hl, de
	inc c
	jr .find

.found
	pop hl ; hl = map object
	; Stand on the player's tile so the object is visible after a warp.
	push hl
	ld a, [wYCoord]
	add 4 ; map object coords are stored with a +4 border offset
	ld de, MAPOBJECT_Y_COORD
	add hl, de
	ld [hl], a
	pop hl
	push hl
	ld a, [wXCoord]
	add 4
	ld de, MAPOBJECT_X_COORD
	add hl, de
	ld [hl], a
	pop hl

	; Unmask it and make sure it has an object struct. (UnmaskObject returns hl at
	; wObjectMasks, so the struct id must be read from the map object first; an
	; object masked by EVENT_HIDE_FOLLOWER_PIKACHU or out of view at map load has none.)
	ld a, [hl] ; MAPOBJECT_OBJECT_STRUCT_ID
	push bc
	cp -1
	jr nz, .loaded
	ld a, c
	call UnmaskCopyMapObjectStruct
	jr .follow
.loaded
	ld a, c
	ldh [hMapObjectIndex], a
	call UnmaskObject
.follow
	pop bc
	ld b, PLAYER
	; c = map object index
	farcall StartFollow
	ret

.none
	; No follower object on this map: drop any follow link left over from the
	; previous map (a stale link made another NPC "follow" and crashed Pewter).
	farcall StopFollow
	ret
