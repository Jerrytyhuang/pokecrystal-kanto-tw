; TrainerCard.Jumptable indexes
	const_def
	const TRAINERCARDSTATE_PAGE1_LOADGFX ; 0
	const TRAINERCARDSTATE_PAGE1_JOYPAD  ; 1
	const TRAINERCARDSTATE_PAGE2_LOADGFX ; 2
	const TRAINERCARDSTATE_PAGE2_JOYPAD  ; 3
	const TRAINERCARDSTATE_PAGE3_LOADGFX ; 4
	const TRAINERCARDSTATE_PAGE3_JOYPAD  ; 5
	const TRAINERCARDSTATE_QUIT          ; 6

TrainerCard:
	call TWEnableAltRing
	ld a, [wStateFlags]
	push af
	xor a
	ld [wStateFlags], a
	ld hl, wOptions
	ld a, [hl]
	push af
	set NO_TEXT_SCROLL, [hl]
	call .InitRAM
.loop
	call UpdateTime
	call JoyTextDelay
	ld a, [wJumptableIndex]
	bit JUMPTABLE_EXIT_F, a
	jr nz, .quit
	ldh a, [hJoyLast]
	and PAD_B
	jr nz, .quit
	call .RunJumptable
	call DelayFrame
	jr .loop

.quit
	pop af
	ld [wOptions], a
	pop af
	ld [wStateFlags], a
	ret

.InitRAM:
	call ClearBGPalettes
	call ClearSprites
	call ClearTilemap
	call DisableLCD

	farcall GetCardPic

	ld hl, CardRightCornerGFX
	ld de, vTiles2 tile $1c
	ld bc, 1 tiles
	ld a, BANK(CardRightCornerGFX)
	call FarCopyBytes

	ld hl, CardStatusGFX
	ld de, vTiles2 tile $29
	ld bc, 86 tiles
	ld a, BANK(CardStatusGFX)
	call FarCopyBytes

	call TrainerCard_PrintTopHalfOfCard

	hlcoord 0, 8
	ld d, 6
	call TrainerCard_InitBorder

	call EnableLCD
	call WaitBGMap
	xor a ; TRAINERCARDSTATE_PAGE1_LOADGFX: _CGB_TrainerCard picks the leader palettes by page
	ld [wJumptableIndex], a
	ld b, SCGB_TRAINER_CARD
	call GetSGBLayout
	call SetDefaultBGPAndOBP
	call WaitBGMap
	ld hl, wJumptableIndex
	xor a ; TRAINERCARDSTATE_PAGE1_LOADGFX
	ld [hli], a ; wJumptableIndex
	ld [hli], a ; wTrainerCardBadgeFrameCounter
	ld [hli], a ; wTrainerCardBadgeTileID
	ld [hl], a  ; wTrainerCardBadgeAttributes
	ret

.RunJumptable:
	jumptable .Jumptable, wJumptableIndex

.Jumptable:
; entries correspond to TRAINERCARDSTATE_* constants
	dw TrainerCard_Page1_LoadGFX
	dw TrainerCard_Page1_Joypad
	dw TrainerCard_Page2_LoadGFX
	dw TrainerCard_Page2_Joypad
	dw TrainerCard_Page3_LoadGFX
	dw TrainerCard_Page3_Joypad
	dw TrainerCard_Quit

TrainerCard_IncrementJumptable:
	ld hl, wJumptableIndex
	inc [hl]
	ret

TrainerCard_Quit:
	ld hl, wJumptableIndex
	set JUMPTABLE_EXIT_F, [hl]
	ret

TrainerCard_Page1_LoadGFX:
	call ClearSprites
	hlcoord 0, 8
	ld d, 6
	call TrainerCard_InitBorder
	call WaitBGMap
	ld de, CardStatusGFX
	ld hl, vTiles2 tile $29
	lb bc, BANK(CardStatusGFX), 86
	call Request2bpp
	call TrainerCard_Page1_PrintDexCaught_GameTime
	call WaitBGMap
	call TrainerCard_IncrementJumptable
	ret

TrainerCard_Page1_Joypad:
	call TrainerCard_Page1_PrintGameTime
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_RIGHT | PAD_A
	jr nz, .pressed_right_a
	ret

.pressed_right_a
	ld a, TRAINERCARDSTATE_PAGE2_LOADGFX
	ld [wJumptableIndex], a
	ret

.KantoBadgeCheck: ; unreferenced
	ld a, [wKantoBadges]
	and a
	ret z
	ld a, TRAINERCARDSTATE_PAGE3_LOADGFX
	ld [wJumptableIndex], a
	ret

; Kanto TW: round 1 card = page 1 + KANTO badge page 2 (Gen 1 leaders/badges, wKantoBadges);
; page 3 (JOHTO) only once a Johto badge is owned.  After the New Bark welcome
; (EVENT_ENTERED_JOHTO_TW) the card is Johto style: page 2 = JOHTO badges, page 3 = KANTO badges.
TrainerCard_JohtoStyle::
; nz: Johto-style card (clobbers bc, de, hl)
	ld de, EVENT_ENTERED_JOHTO_TW
	ld b, CHECK_FLAG
	call EventFlagAction
	ld a, c
	and a
	ret

TrainerCard_Page2_LoadGFX:
	call TrainerCard_BadgePageInit
	call TrainerCard_JohtoStyle
	jr nz, TrainerCard_LoadJohtoBadgePage
	jr TrainerCard_LoadKantoBadgePage

TrainerCard_Page3_LoadGFX:
	call TrainerCard_BadgePageInit
	call TrainerCard_JohtoStyle
	jr nz, TrainerCard_LoadKantoBadgePage
	jr TrainerCard_LoadJohtoBadgePage

TrainerCard_BadgePageInit:
	call ClearSprites
	hlcoord 0, 8
	ld d, 6
	call TrainerCard_InitBorder
	jp WaitBGMap

TrainerCard_LoadKantoBadgePage:
	ld de, KantoLeaderGFX
	ld hl, vTiles2 tile $29
	lb bc, BANK(KantoLeaderGFX), 86
	call Request2bpp
	ld de, KantoBadgeGFX
	ld hl, vTiles0 tile $00
	lb bc, BANK(KantoBadgeGFX), 44
	call Request2bpp
	jr TrainerCard_FinishBadgePage

TrainerCard_LoadJohtoBadgePage:
	ld de, LeaderGFX
	ld hl, vTiles2 tile $29
	lb bc, BANK(LeaderGFX), 86
	call Request2bpp
	ld de, BadgeGFX
	ld hl, vTiles0 tile $00
	lb bc, BANK(BadgeGFX), 44
	call Request2bpp
TrainerCard_FinishBadgePage:
	call TrainerCard_Page2_3_InitObjectsAndStrings
	call TrainerCard_ReloadPals
	call TrainerCard_IncrementJumptable
	ret

TrainerCard_Page2_Joypad:
	call TrainerCard_JohtoStyle
	ld hl, TrainerCard_KantoBadgesOAM
	jr z, .got_oam
	ld hl, TrainerCard_JohtoBadgesOAM
.got_oam
	call TrainerCard_Page2_3_AnimateBadges
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_A
	jr nz, TrainerCard_GoQuit
	ld a, [hl]
	and PAD_LEFT
	jr nz, TrainerCard_GoPage1
	ld a, [hl]
	and PAD_RIGHT
	ret z
	call TrainerCard_JohtoStyle
	jr nz, .page3 ; the Kanto page is always there
	ld a, [wJohtoBadges]
	and a
	ret z ; no Johto badge yet: nothing to show
.page3
	ld a, TRAINERCARDSTATE_PAGE3_LOADGFX
	ld [wJumptableIndex], a
	ret

TrainerCard_Page3_Joypad:
	call TrainerCard_JohtoStyle
	ld hl, TrainerCard_JohtoBadgesOAM
	jr z, .got_oam
	ld hl, TrainerCard_KantoBadgesOAM
.got_oam
	call TrainerCard_Page2_3_AnimateBadges
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_A
	jr nz, TrainerCard_GoQuit
	ld a, [hl]
	and PAD_LEFT
	jr nz, .left
	ld a, [hl]
	and PAD_RIGHT
	jr nz, TrainerCard_GoPage1
	ret

.left
	ld a, TRAINERCARDSTATE_PAGE2_LOADGFX
	ld [wJumptableIndex], a
	ret

TrainerCard_GoPage1:
	ld a, TRAINERCARDSTATE_PAGE1_LOADGFX
	ld [wJumptableIndex], a
	ret

TrainerCard_GoQuit:
	ld a, TRAINERCARDSTATE_QUIT
	ld [wJumptableIndex], a
	ret

TrainerCard_ReloadPals:
; the leader face palettes depend on the page (wJumptableIndex)
	ld b, SCGB_TRAINER_CARD
	call GetSGBLayout
	jp SetDefaultBGPAndOBP

TrainerCard_PrintTopHalfOfCard:
	hlcoord 0, 0
	ld d, 5
	call TrainerCard_InitBorder
	hlcoord 2, 1 ; Kanto TW: 2-row glyphs sit above the divider on row 3
	ld de, .Name_Money
	call PlaceString
	hlcoord 2, 4
	ld de, .ID_No
	call TrainerCardSetup_PlaceTilemapString
	hlcoord 7, 1
	ld de, wPlayerName
	call PlaceString
	hlcoord 5, 4
	ld de, wPlayerID
	lb bc, PRINTNUM_LEADINGZEROS | 2, 5
	call PrintNum
	hlcoord 6, 5
	ld de, wMoney
	lb bc, 3, 6
	call PrintNumBig
	ld de, .YuanString
	call PlaceString
	hlcoord 1, 3
	ld de, .HorizontalDivider
	call TrainerCardSetup_PlaceTilemapString
	hlcoord 14, 1
	lb bc, 5, 7
	xor a
	ldh [hGraphicStartTile], a
	predef PlaceGraphic
	ret

.Name_Money:
	db   "名前/"
	next ""
	next "<LF>お金@"

.YuanString:
	db "円@"

.ID_No:
	db $27, $28, -1 ; ID NO

.HorizontalDivider:
	db $25, $25, $25, $25, $25, $25, $25, $25, $25, $25, $25, $25, $26, -1 ; ____________>

TrainerCard_Page1_PrintChampionStar:
; Kanto TW: a star once the round-1 (Gen 1 Kanto) Champion is beaten.  Page 1 is
; shared by the Kanto and the Johto card styles, so it stays after New Bark.
	ld de, EVENT_KANTO_HALL_OF_FAME_G1
	ld b, CHECK_FLAG
	call EventFlagAction
	ld a, c
	and a
	ret z
	hlcoord 2, 15
	ld de, .KantoChampion
	jp PlaceString

.KantoChampion:
	db "★王者@"

TrainerCard_Page1_PrintDexCaught_GameTime:
	hlcoord 2, 10
	ld de, .Dex_PlayTime
	call PlaceString
	hlcoord 10, 15
	ld de, .Badges
	call PlaceString
	call TrainerCard_Page1_PrintChampionStar
	ld hl, wPokedexCaught
	ld b, wEndPokedexCaught - wPokedexCaught
	call CountSetBits
	ld de, wNumSetBits
	hlcoord 14, 10
	lb bc, 1, 3
	call PrintNumBig
	call TrainerCard_Page1_PrintGameTime
	hlcoord 2, 8
	ld de, .StatusTilemap
	call TrainerCardSetup_PlaceTilemapString
	ld a, [wStatusFlags]
	bit STATUSFLAGS_POKEDEX_F, a
	ret nz
	hlcoord 1, 9
	lb bc, 2, 17
	call ClearBox
	ret

.Dex_PlayTime:
	db   "ずかん"
	next "プレイ時間@"

.Unused: ; unreferenced
	db "@"

.Badges:
	db " バッジ▶@"

.StatusTilemap:
	db $29, $2a, $2b, $2c, $2d, -1

TrainerCard_Page2_3_InitObjectsAndStrings:
	; TW: caption is zh-TW text (was the "BADGES" graphic tiles $79-$7d)
	hlcoord 2, 8
	ld de, .BadgesText
	call PlaceString
	hlcoord 2, 10
	ld a, $29
	ld c, 4
.loop
	call TrainerCard_Page2_3_PlaceLeadersFaces
rept 4
	inc hl
endr
	dec c
	jr nz, .loop
	hlcoord 2, 13
	ld a, $51
	ld c, 4
.loop2
	call TrainerCard_Page2_3_PlaceLeadersFaces
rept 4
	inc hl
endr
	dec c
	jr nz, .loop2
	xor a
	ld [wTrainerCardBadgeFrameCounter], a
	ld hl, TrainerCard_JohtoBadgesOAM
	call TrainerCard_Page2_3_OAMUpdate
	ret

.BadgesText:
	db "バッジ@"

TrainerCardSetup_PlaceTilemapString:
.loop
	ld a, [de]
	cp -1
	ret z
	ld [hli], a
	inc de
	jr .loop

TrainerCard_InitBorder:
	ld e, SCREEN_WIDTH
.loop1
	ld a, $23
	ld [hli], a
	dec e
	jr nz, .loop1

	ld a, $23
	ld [hli], a

	ld e, SCREEN_WIDTH - 3
	ld a, ' '
.loop2
	ld [hli], a
	dec e
	jr nz, .loop2

	ld a, $1c
	ld [hli], a
	ld a, $23
	ld [hli], a

.loop3
	ld a, $23
	ld [hli], a

	ld e, SCREEN_WIDTH - 2
	ld a, ' '
.loop4
	ld [hli], a
	dec e
	jr nz, .loop4

	ld a, $23
	ld [hli], a

	dec d
	jr nz, .loop3

	ld a, $23
	ld [hli], a
	ld a, $24
	ld [hli], a

	ld e, SCREEN_WIDTH - 3
	ld a, ' '
.loop5
	ld [hli], a
	dec e
	jr nz, .loop5

	ld a, $23
	ld [hli], a

	ld e, SCREEN_WIDTH
.loop6
	ld a, $23
	ld [hli], a
	dec e
	jr nz, .loop6
	ret

TrainerCard_Page2_3_PlaceLeadersFaces:
	push de
	push hl
	ld [hli], a
	inc a
	ld [hli], a
	inc a
	ld [hli], a
	inc a
	ld [hli], a
	inc a
	ld de, SCREEN_WIDTH - 3
	add hl, de
	ld [hli], a
	inc a
	ld [hli], a
	inc a
	ld [hli], a
	inc a
	ld de, SCREEN_WIDTH - 3
	add hl, de
	ld [hli], a
	inc a
	ld [hli], a
	inc a
	ld [hli], a
	inc a
	pop hl
	pop de
	ret

TrainerCard_Page1_PrintGameTime:
	hlcoord 12, 12
	ld de, wGameTimeHours
	lb bc, 2, 3
	call PrintNumBig
	inc hl ; the blinking colon tile
	ld de, wGameTimeMinutes
	lb bc, PRINTNUM_LEADINGZEROS | 1, 2
	call PrintNumBig
	ldh a, [hVBlankCounter]
	and $1f
	ret nz
	hlcoord 15, 12
	ld a, [hl]
	xor ' ' ^ $2e ; alternate between space and small colon ($2e) tiles
	ld [hl], a
	ret

TrainerCard_Page2_3_AnimateBadges:
	ldh a, [hVBlankCounter]
	and %111
	ret nz
	ld a, [wTrainerCardBadgeFrameCounter]
	inc a
	and %111
	ld [wTrainerCardBadgeFrameCounter], a
	jr TrainerCard_Page2_3_OAMUpdate

TrainerCard_Page2_3_OAMUpdate:
; copy flag array pointer
	ld a, [hli]
	ld e, a
	ld a, [hli]
; get flag array
	ld d, a
	ld a, [de]
	ld c, a
	ld de, wShadowOAMSprite00
	ld b, NUM_JOHTO_BADGES
.loop
	srl c
	push bc
	jr nc, .skip_badge
	push hl
	ld a, [hli] ; y
	ld b, a
	ld a, [hli] ; x
	ld c, a
	ld a, [hli] ; pal
	ld [wTrainerCardBadgeAttributes], a
	ld a, [wTrainerCardBadgeFrameCounter]
	add l
	ld l, a
	ld a, 0
	adc h
	ld h, a
	ld a, [hl]
	ld [wTrainerCardBadgeTileID], a
	call .PrepOAM
	pop hl
.skip_badge
	ld bc, $b ; 3 + 2 * 4
	add hl, bc
	pop bc
	dec b
	jr nz, .loop
	ret

.PrepOAM:
	ld a, [wTrainerCardBadgeTileID]
	and 1 << 7
	jr nz, .xflip
	ld hl, .facing1
	jr .loop2

.xflip
	ld hl, .facing2
.loop2
	ld a, [hli]
	cp -1
	ret z
	add b
	ld [de], a ; y
	inc de

	ld a, [hli]
	add c
	ld [de], a ; x
	inc de

	ld a, [wTrainerCardBadgeTileID]
	and ~(1 << 7)
	add [hl]
	ld [de], a ; tile id
	inc hl
	inc de

	ld a, [wTrainerCardBadgeAttributes]
	add [hl]
	ld [de], a ; attributes
	inc hl
	inc de
	jr .loop2

.facing1
	dbsprite  0,  0,  0,  0, $00, 0
	dbsprite  1,  0,  0,  0, $01, 0
	dbsprite  0,  1,  0,  0, $02, 0
	dbsprite  1,  1,  0,  0, $03, 0
	db -1

.facing2
	dbsprite  0,  0,  0,  0, $01, 0 | OAM_XFLIP
	dbsprite  1,  0,  0,  0, $00, 0 | OAM_XFLIP
	dbsprite  0,  1,  0,  0, $03, 0 | OAM_XFLIP
	dbsprite  1,  1,  0,  0, $02, 0 | OAM_XFLIP
	db -1

TrainerCard_JohtoBadgesOAM:
; Template OAM data for each badge on the trainer card.
; Format:
	; y, x, palette
	; cycle 1: face tile, in1 tile, in2 tile, in3 tile
	; cycle 2: face tile, in1 tile, in2 tile, in3 tile

	dw wJohtoBadges

	; Zephyrbadge
	db $68, $18, 0
	db $00, $20, $24, $20 | (1 << 7)
	db $00, $20, $24, $20 | (1 << 7)

	; Hivebadge
	db $68, $38, 0
	db $04, $20, $24, $20 | (1 << 7)
	db $04, $20, $24, $20 | (1 << 7)

	; Plainbadge
	db $68, $58, 0
	db $08, $20, $24, $20 | (1 << 7)
	db $08, $20, $24, $20 | (1 << 7)

	; Fogbadge
	db $68, $78, 0
	db $0c, $20, $24, $20 | (1 << 7)
	db $0c, $20, $24, $20 | (1 << 7)

	; Mineralbadge
	db $80, $38, 0
	db $10, $20, $24, $20 | (1 << 7)
	db $10, $20, $24, $20 | (1 << 7)

	; Stormbadge
	db $80, $18, 0
	db $14, $20, $24, $20 | (1 << 7)
	db $14, $20, $24, $20 | (1 << 7)

	; Glacierbadge
	db $80, $58, 0
	db $18, $20, $24, $20 | (1 << 7)
	db $18, $20, $24, $20 | (1 << 7)

	; Risingbadge
	; X-flips on alternate cycles.
	db $80, $78, 0
	db $1c,            $20, $24, $20 | (1 << 7)
	db $1c | (1 << 7), $20, $24, $20 | (1 << 7)

TrainerCard_KantoBadgesOAM:
; Kanto TW: slot order = leader order (Soul = Koga = slot 5, Marsh = Sabrina = slot 6).
; Template OAM data for each badge on the trainer card.
; Format:
	; y, x, palette
	; cycle 1: face tile, in1 tile, in2 tile, in3 tile
	; cycle 2: face tile, in1 tile, in2 tile, in3 tile

	dw wKantoBadges

	; Boulderbadge (Gen 1 art, OBJ palette 0: its own colours)
	db $68, $18, 0
	db $00, $00, $00, $00 ; Gen 1 badges do not spin
	db $00, $00, $00, $00 ; Gen 1 badges do not spin

	; Cascadebadge (Gen 1 art, OBJ palette 1: its own colours)
	db $68, $38, 1
	db $04, $04, $04, $04 ; Gen 1 badges do not spin
	db $04, $04, $04, $04 ; Gen 1 badges do not spin

	; Thunderbadge (Gen 1 art, OBJ palette 2: its own colours)
	db $68, $58, 2
	db $08, $08, $08, $08 ; Gen 1 badges do not spin
	db $08, $08, $08, $08 ; Gen 1 badges do not spin

	; Rainbowbadge (Gen 1 art, OBJ palette 3: its own colours)
	db $68, $78, 3
	db $0c, $0c, $0c, $0c ; Gen 1 badges do not spin
	db $0c, $0c, $0c, $0c ; Gen 1 badges do not spin

	; Soulbadge (Gen 1 art, OBJ palette 4: its own colours)
	db $80, $18, 4
	db $10, $10, $10, $10 ; Gen 1 badges do not spin
	db $10, $10, $10, $10 ; Gen 1 badges do not spin

	; Marshbadge (Gen 1 art, OBJ palette 5: its own colours)
	db $80, $38, 5
	db $14, $14, $14, $14 ; Gen 1 badges do not spin
	db $14, $14, $14, $14 ; Gen 1 badges do not spin

	; Volcanobadge (Gen 1 art, OBJ palette 6: its own colours)
	db $80, $58, 6
	db $18, $18, $18, $18 ; Gen 1 badges do not spin
	db $18, $18, $18, $18 ; Gen 1 badges do not spin

	; Earthbadge (Gen 1 art, OBJ palette 7: its own colours)
	db $80, $78, 7
	db $1c, $1c, $1c, $1c ; Gen 1 badges do not spin
	db $1c, $1c, $1c, $1c ; Gen 1 badges do not spin

CardStatusGFX: INCBIN "gfx/trainer_card/card_status.2bpp"

LeaderGFX:       INCBIN "gfx/trainer_card/leaders.2bpp"
BadgeGFX:        INCBIN "gfx/trainer_card/badges.2bpp"
KantoLeaderGFX:  INCBIN "gfx/trainer_card/kanto_leaders.2bpp"
KantoBadgeGFX:   INCBIN "gfx/trainer_card/kanto_badges.2bpp"

CardRightCornerGFX: INCBIN "gfx/trainer_card/card_right_corner.2bpp"
