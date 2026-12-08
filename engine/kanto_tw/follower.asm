; Overworld follower Pikachu. Written for this project.
; Uses Crystal's existing StartFollow / StopFollow object hook.

PlaceFollowerPikachu::
; Before the map's objects are spawned: put the follower's map object on the player's tile,
; so InitializeVisibleSprites creates its struct there (not at a stale spot that is later
; despawned as out of view, which left a dangling follow link).
	ld b, CHECK_FLAG
	ld de, EVENT_GOT_STARTER_PIKACHU
	call EventFlagAction
	ret z
	ld hl, wMap1Object
	ld c, 1
.find
	ld a, c
	cp NUM_OBJECTS
	ret nc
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
	pop hl
	push hl
	ld a, [wYCoord]
	add 4
	ld de, MAPOBJECT_Y_COORD
	add hl, de
	ld [hl], a
	pop hl
	ld a, [wXCoord]
	add 4
	ld de, MAPOBJECT_X_COORD
	add hl, de
	ld [hl], a
	ret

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
	push af ; struct id
	ld a, c
	ldh [hMapObjectIndex], a
	call UnmaskObject
	pop af
	; The struct may have been spawned from the map object's old coordinates (e.g. by
	; InitializeVisibleSprites before PlaceFollowerPikachu ran); put it on the player's tile.
	call GetObjectStruct
	ld a, [wXCoord]
	add 4
	ld hl, OBJECT_MAP_X
	add hl, bc
	ld [hl], a
	ld hl, OBJECT_LAST_MAP_X
	add hl, bc
	ld [hl], a
	ld hl, OBJECT_INIT_X
	add hl, bc
	ld [hl], a
	ld a, [wYCoord]
	add 4
	ld hl, OBJECT_MAP_Y
	add hl, bc
	ld [hl], a
	ld hl, OBJECT_LAST_MAP_Y
	add hl, bc
	ld [hl], a
	ld hl, OBJECT_INIT_Y
	add hl, bc
	ld [hl], a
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

FollowerSyncState::
; Yellow: Pikachu goes back into its ball while you ride the bike or surf, and comes out
; again when you walk. Called after the player's movement state may have changed (bike
; on/off, surf start/end, map load). A connection into a forced-bike map (Cycling Road)
; also puts the player on the bike here, since only warps run CheckUpdatePlayerSprite.
	ld hl, wBikeFlags
	bit BIKEFLAGS_ALWAYS_ON_BIKE_F, [hl]
	jr z, .no_force
	ld a, [wPlayerState]
	and a ; PLAYER_NORMAL
	jr nz, .no_force
	ld a, PLAYER_BIKE
	ld [wPlayerState], a
	call UpdatePlayerSprite
.no_force
	ld b, CHECK_FLAG
	ld de, EVENT_GOT_STARTER_PIKACHU
	call EventFlagAction
	ret z
	ld hl, wMap1Object
	ld c, 1
.find
	ld a, c
	cp NUM_OBJECTS
	ret nc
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
	pop hl
	ld a, [wPlayerState]
	and a ; PLAYER_NORMAL
	jr z, .walking
	cp PLAYER_SKATE
	jr z, .walking
	; riding or surfing: put Pikachu away
	ld a, [hl] ; MAPOBJECT_OBJECT_STRUCT_ID
	cp -1
	jr z, .masked
	push bc ; GetMapObject (inside) returns the map object's address in bc: keep the index
	ld a, c
	call ApplyDeletionToMapObject
	farcall _UpdateSprites
	pop bc
.masked
	ld a, c
	ldh [hMapObjectIndex], a
	call MaskObject
	farcall StopFollow
	ret
.walking
	ld a, [hl]
	cp -1
	ret nz ; already out
	jp InitFollowerPikachu
