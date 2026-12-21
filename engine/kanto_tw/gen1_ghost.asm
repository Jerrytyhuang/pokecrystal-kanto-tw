; Kanto TW: Gen 1 (Yellow) Pokemon Tower ghosts.
; Round-1 Pokemon Tower 1F-7F, wild battle, no Silph Scope (EVENT_GOT_SILPH_SCOPE_G1):
; the enemy is shown as an unidentified "幽靈" with the Gen 1 ghost picture,
; neither side can attack, balls are dodged and running always works.

TW_IsGhostBattle::
; Returns carry if the current battle is an unidentified-ghost battle.
	push hl
	push de
	push bc
	ld a, [wBattleMode]
	dec a
	jr nz, .no
	ld a, [wMapGroup]
	cp GROUP_POKEMON_TOWER_1F_G1
	jr nz, .no
	ld a, [wMapNumber]
	cp MAP_POKEMON_TOWER_1F_G1
	jr c, .no
	cp MAP_POKEMON_TOWER_7F_G1 + 1
	jr nc, .no
	ld de, EVENT_GOT_SILPH_SCOPE_G1
	ld b, CHECK_FLAG
	call EventFlagAction
	ld a, c
	and a
	jr nz, .no
	pop bc
	pop de
	pop hl
	scf
	ret
.no
	pop bc
	pop de
	pop hl
	and a
	ret

TW_GhostFrontpic::
; After the wild mon's frontpic is loaded: swap in the ghost picture and name.
	call TW_IsGhostBattle
	ret nc
	ld de, TWGhostPicGFX
	ld hl, vTiles2
	lb bc, BANK(TWGhostPicGFX), 7 * 7
	call Get2bpp
	ld hl, TWGhostName
	ld de, wEnemyMonNickname
	ld bc, MON_NAME_LENGTH
	jp CopyBytes

TW_GhostCantIDText::
	call TW_IsGhostBattle
	ret nc
	ld hl, TWGhostCantBeIDdText
	jp BattleTextbox

TW_GhostTurn::
; Returns carry (and prints the Gen 1 message) if the mon whose turn it is
; can't act because of the ghost.
	call TW_IsGhostBattle
	ret nc
	ldh a, [hBattleTurn]
	and a
	jr nz, .ghost
	ld a, [wBattleMonStatus]
	and 1 << FRZ | SLP_MASK
	ret nz ; carry is clear: sleep/freeze handled normally
	ld hl, TWGhostScaredText
	call BattleTextbox
	scf
	ret
.ghost
	ld hl, TWGhostGetOutText
	call BattleTextbox
	scf
	ret

TWGhostName:
	dname "GHOST", MON_NAME_LENGTH

TWGhostCantBeIDdText:
	text "No! The GHOST"
	line "can't be ID'd!"
	prompt

TWGhostScaredText:
	text_ram wBattleMonNickname
	text "is too scared"
	line "to move!"
	prompt

TWGhostGetOutText:
	text "Get out..."
	line "Get out..."
	prompt

TWGhostPicGFX:
; Yellow gfx/battle/ghost.png as 7x7 column-major tiles, one blank top row
INCBIN "gfx/battle/ghost_gen1.tiles"
