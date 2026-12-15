; Kanto TW: saves from an older build.
; Continue loads the map with LoadMapAttributes_SkipObjects, so wMapObjects is
; the copy in the save, script pointers and all. When a later build moved the
; map's scripts (M4 rebalanced banks), those pointers were stale: a Vermilion
; Gym trainer who spotted the player on Continue ran its text from a wrong
; address and the game reset. Refresh every field the ROM owns (sprite,
; movement, hours, palette/type, sight range, script pointer, event flag) from
; the map's object events; keep the saved coordinates (scripts move objects)
; and the object struct links.

TW_RefreshSavedMapObjects::
	ld hl, wMapEventsPointer
	ld a, [hli]
	ld h, [hl]
	ld l, a
	inc hl ; filler
	inc hl
	ld c, WARP_EVENT_SIZE
	call .skip_events
	ld c, COORD_EVENT_SIZE
	call .skip_events
	ld c, BG_EVENT_SIZE
	call .skip_events
	call .farbyte ; object event count
	inc hl
	cp NUM_OBJECTS ; wMap1Object .. wMap{NUM_OBJECTS - 1}Object
	jr c, .count_ok
	ld a, NUM_OBJECTS - 1
.count_ok
	and a
	ret z
	ld b, a
	ld de, wMap1Object + MAPOBJECT_SPRITE
.object
	push bc
	ld c, 0 ; field index within the object event
.field
	call .farbyte
	inc hl
	push af
	ld a, c
	cp MAPOBJECT_Y_COORD - MAPOBJECT_SPRITE
	jr z, .keep
	cp MAPOBJECT_X_COORD - MAPOBJECT_SPRITE
	jr z, .keep
	pop af
	ld [de], a
	jr .next_field
.keep
	pop af
.next_field
	inc de
	inc c
	ld a, c
	cp OBJECT_EVENT_SIZE
	jr nz, .field
	; de = this entry + 1 + OBJECT_EVENT_SIZE: on to the next entry's sprite
	ld a, MAPOBJECT_LENGTH - OBJECT_EVENT_SIZE
	add e
	ld e, a
	adc d
	sub e
	ld d, a
	pop bc
	dec b
	jr nz, .object
	ret

.skip_events
; hl = count byte of an event list with c-byte entries; hl = after the list
	call .farbyte
	inc hl
	and a
	ret z
	push de
	ld b, 0
.skip_loop
	add hl, bc
	dec a
	jr nz, .skip_loop
	pop de
	ret

.farbyte
	push bc
	push hl
	call GetMapScriptsBank
	pop hl
	push hl
	call GetFarByte
	pop hl
	pop bc
	ret
