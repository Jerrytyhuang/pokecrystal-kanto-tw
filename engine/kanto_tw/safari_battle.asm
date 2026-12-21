; Round 1 Safari Zone normal-mode battle helpers (¥500 tier).
; VIP (¥5000) keeps wSafariTimeRemaining = 0, so battles remain normal wild battles.
; Enemy state is stored in wEnemyFuryCutterCount:
;   0 = normal, 1 = eating (after 丟餌), 2 = angry (after 丟泥巴).

TW_InitSafariBattleType::
	ld a, [wBattleMode]
	cp WILD_BATTLE
	ret nz
	ld a, [wBattleType]
	cp BATTLETYPE_SAFARI
	ret z
	ld hl, wSafariTimeRemaining
	ld a, [hli]
	or [hl]
	ret z ; 0 = inactive or VIP unlimited steps
	ld a, [wMapGroup]
	cp GROUP_SAFARI_ZONE_CENTER_G1
	ret nz
	ld a, [wMapNumber]
	cp MAP_SAFARI_ZONE_CENTER_G1
	ret c
	cp MAP_SAFARI_ZONE_SECRET_HOUSE_G1 + 1
	ret nc
	ld a, BATTLETYPE_SAFARI
	ld [wBattleType], a
	ret

TW_SafariMudAction::
	ld hl, .ThrewMudText
	call StdBattleTextbox
	ld a, 2 ; angry
	ld [wEnemyFuryCutterCount], a
	ld hl, .AngryText
	call StdBattleTextbox
	jp TW_SafariEnemyTurn

.ThrewMudText:
	text "<PLAYER> threw"
	line "a ROCK!"
	prompt

.AngryText:
	text "Wild <ENEMY>"
	line "is angry!"
	prompt

TW_SafariBaitAction::
	ld hl, .ThrewBaitText
	call StdBattleTextbox
	ld a, 1 ; eating
	ld [wEnemyFuryCutterCount], a
	ld hl, .EatingText
	call StdBattleTextbox
	jr TW_SafariEnemyTurn

.ThrewBaitText:
	text "<PLAYER> threw"
	line "some BAIT!"
	prompt

.EatingText:
	text "Wild <ENEMY>"
	line "is eating!"
	prompt

TW_SafariBallsOutAction::
	ld hl, .BallsOutText
	call StdBattleTextbox
	ld a, [wBattleResult]
	and BATTLERESULT_BITMASK
	add DRAW
	ld [wBattleResult], a
	scf
	ret

.BallsOutText:
	text "You're out of"
	line "SAFARI BALLS!"
	prompt

; Returns carry set if the wild mon fled (battle over), nc to continue.
TW_SafariEnemyTurn::
	; Flee probability out of 256: normal=42, eating(1)=16, angry(2)=85
	ld a, [wEnemyFuryCutterCount]
	ld c, 42
	cp 1
	jr nz, .not_eating
	ld c, 16
	jr .roll
.not_eating
	cp 2
	jr nz, .roll
	ld c, 85
.roll
	call Random
	cp c
	jr c, .fled
	ld a, [wEnemyFuryCutterCount]
	cp 1
	jr z, .still_eating
	cp 2
	jr z, .still_angry
	ld hl, .WatchingText
	call StdBattleTextbox
	and a
	ret
.still_eating
	ld hl, .EatingText
	call StdBattleTextbox
	and a
	ret
.still_angry
	ld hl, .AngryText
	call StdBattleTextbox
	and a
	ret
.fled
	ld hl, .FledText
	call StdBattleTextbox
	ld a, [wBattleResult]
	and BATTLERESULT_BITMASK
	add DRAW
	ld [wBattleResult], a
	scf
	ret

.WatchingText:
	text "Wild <ENEMY>"
	line "is watching"
	cont "carefully!"
	prompt

.EatingText:
	text "Wild <ENEMY>"
	line "is eating!"
	prompt

.AngryText:
	text "Wild <ENEMY>"
	line "is angry!"
	prompt

.FledText:
	text "Wild <ENEMY>"
	line "fled!"
	prompt
