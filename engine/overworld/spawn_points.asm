INCLUDE "data/maps/spawn_points.asm"

EnterMapSpawnPoint:
	; loads the spawn point in wDefaultSpawnpoint
	push hl
	push de
	ld a, [wDefaultSpawnpoint]
	cp SPAWN_N_A
	jr z, .spawn_n_a
	ld e, a
	ld a, [wKantoEra]
	cp KANTO_ERA_GSC
	jr nc, .vanilla_spawn
	ld hl, Era1SpawnOverrides
.override_loop
	ld a, [hli]
	cp -1
	jr z, .vanilla_spawn
	cp e
	jr z, .load_spawn
	inc hl
	inc hl
	inc hl
	inc hl
	jr .override_loop
.vanilla_spawn
	ld l, e
	ld h, 0
	add hl, hl
	add hl, hl
	ld de, SpawnPoints
	add hl, de
.load_spawn
	ld a, [hli]
	ld [wMapGroup], a
	ld a, [hli]
	ld [wMapNumber], a
	ld a, [hli]
	ld [wXCoord], a
	ld a, [hli]
	ld [wYCoord], a
.spawn_n_a
	pop de
	pop hl
	ret

Era1SpawnOverrides:
	; Kanto TW rounds 1-2 (wKantoEra < KANTO_ERA_GSC):
	; Route 23 / Indigo Plateau uses Gen 1 Indigo Plateau instead of GSC Route 23,
	; and Kanto towns whose Pokecenter moved in Gen 2 land in front of the Gen 1 door.
	db SPAWN_INDIGO
	spawn INDIGO_PLATEAU_G1, 9,  6
	db SPAWN_ROCK_TUNNEL
	spawn ROUTE_10_NORTH,   11, 20
	db SPAWN_VERMILION
	spawn VERMILION_CITY,   11,  4
	db SPAWN_CERULEAN
	spawn CERULEAN_CITY,    19, 18
	db SPAWN_LAVENDER
	spawn LAVENDER_TOWN,     3,  6
	db SPAWN_CELADON
	spawn CELADON_CITY,     41, 10
	db -1

IsSpawnPoint:
; Checks if the map loaded in de is a spawn point.  Returns carry if it's a spawn point.
	ld hl, SpawnPoints
	ld c, 0
.loop
	ld a, [hl]
	cp SPAWN_N_A
	jr z, .nope
	cp d
	jr nz, .next
	inc hl
	ld a, [hld]
	cp e
	jr z, .yes

.next
	push bc
	ld bc, 4 ; length of a spawn table entry
	add hl, bc
	pop bc
	inc c
	jr .loop

.nope
	and a
	ret

.yes
	scf
	ret
