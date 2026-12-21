; =============================================================================
; Pokemon Yellow Opening Intro & Pikachu Title Screen for pokecrystal-kanto-tw
; =============================================================================
; Automatically plays during Round 1 (no save, or EVENT_GOT_HM07_FROM_OAK_TW == 0).
; Once Round 2+ is active (EVENT_GOT_HM07_FROM_OAK_TW == 1 in SRAM), the game
; switches back to Pokemon Crystal's original Suicune intro & title screen.
;
; Zero permanent WRAM0/HRAM/ROM0 usage:
; - All code & assets live in floating ROMX sections.
; - Runtime scratch state reuses wOverworldMapBlocks ($C800, unused in intro/title).
; =============================================================================

; Scratch RAM layout inside wOverworldMapBlocks (512 bytes of 1300 bytes)
DEF wYellowIntroCurrentScene EQUS "(wOverworldMapBlocks + 0)"
DEF wYellowIntroSceneTimer EQUS "(wOverworldMapBlocks + 1)"
DEF wYellowIntroAnimObjPtr EQUS "(wOverworldMapBlocks + 2)" ; 2 bytes
DEF wYellowIntroPalMode EQUS "(wOverworldMapBlocks + 4)" ; 0 = MEWMON, 1 = BEACH+MEWMON
DEF wYellowAnimCurOAMOffset EQUS "(wOverworldMapBlocks + 5)"
DEF wYellowAnimCurOAMAttr EQUS "(wOverworldMapBlocks + 6)"
DEF wYellowAnimCurVTileOff EQUS "(wOverworldMapBlocks + 7)"
DEF wYellowAnimCurXCoord EQUS "(wOverworldMapBlocks + 8)"
DEF wYellowAnimCurYCoord EQUS "(wOverworldMapBlocks + 9)"
DEF wYellowAnimCurXOffset EQUS "(wOverworldMapBlocks + 10)"
DEF wYellowAnimCurYOffset EQUS "(wOverworldMapBlocks + 11)"
DEF wYellowAnimGlobalXOff EQUS "(wOverworldMapBlocks + 12)"
DEF wYellowAnimGlobalYOff EQUS "(wOverworldMapBlocks + 13)"
DEF wYellowAnimNumLoaded EQUS "(wOverworldMapBlocks + 14)"
DEF wYellowTitleBlinkScene EQUS "(wOverworldMapBlocks + 15)"
DEF wYellowTitleBlinkTimer EQUS "(wOverworldMapBlocks + 16)"
DEF wYellowIntroBGP EQUS "(wOverworldMapBlocks + 17)"
DEF wYellowIntroOBP0 EQUS "(wOverworldMapBlocks + 18)"
DEF wYellowIntroOBP1 EQUS "(wOverworldMapBlocks + 19)"
DEF wYellowTitleWaitRelease EQUS "(wOverworldMapBlocks + 20)"
DEF wYellowAnimStructs EQUS "(wOverworldMapBlocks + 32)"  ; 10 * 16 = 160 bytes
DEF wYellowAnimStructsEnd    EQUS "(wOverworldMapBlocks + 192)"
DEF wYellowLYBuffer EQUS "(wOverworldMapBlocks + 256)" ; 256 bytes

; Yellow animated object struct field offsets
DEF YANIM_OBJ_INDEX          EQU $0
DEF YANIM_OBJ_FRAMESET       EQU $1
DEF YANIM_OBJ_CALLBACK       EQU $2
DEF YANIM_OBJ_VTILE_OFFSET   EQU $3
DEF YANIM_OBJ_X_COORD        EQU $4
DEF YANIM_OBJ_Y_COORD        EQU $5
DEF YANIM_OBJ_X_OFFSET       EQU $6
DEF YANIM_OBJ_Y_OFFSET       EQU $7
DEF YANIM_OBJ_DURATION       EQU $8
DEF YANIM_OBJ_DURATION_OFF   EQU $9
DEF YANIM_OBJ_FRAME_INDEX    EQU $a
DEF YANIM_OBJ_FIELD_B        EQU $b
DEF YANIM_OBJ_FIELD_C        EQU $c

; Yellow intro frameset & OAMset constants
	const_def
	const INTRO_FRAMESET_00              ; 00
	const INTRO_FRAMESET_PIKACHU_FAR     ; 01
	const INTRO_FRAMESET_PIKACHU_MID     ; 02
	const INTRO_FRAMESET_PIKACHU_NEAR    ; 03
	const INTRO_FRAMESET_PIKACHU_UNUSED  ; 04
	const INTRO_FRAMESET_PIKACHU_SURFING ; 05
	const INTRO_FRAMESET_PIKACHU_FLYING  ; 06
	const INTRO_FRAMESET_PIKACHU_THUNDER ; 07
	const INTRO_FRAMESET_SPEED_BAR       ; 08
	const INTRO_FRAMESET_PIKACHU_EYES    ; 09
	const INTRO_FRAMESET_CHEEK_SPARKS    ; 0a
DEF NUM_INTRO_FRAMESETS EQU const_value

	const_def
	const INTRO_OAMSET_00              ; 00
	const INTRO_OAMSET_PIKACHU_FAR_1   ; 01
	const INTRO_OAMSET_PIKACHU_FAR_2   ; 02
	const INTRO_OAMSET_PIKACHU_FAR_3   ; 03
	const INTRO_OAMSET_PIKACHU_MID_1   ; 04
	const INTRO_OAMSET_PIKACHU_MID_2   ; 05
	const INTRO_OAMSET_PIKACHU_MID_3   ; 06
	const INTRO_OAMSET_PIKACHU_NEAR_1  ; 07
	const INTRO_OAMSET_PIKACHU_NEAR_2  ; 08
	const INTRO_OAMSET_PIKACHU_NEAR_3  ; 09
	const INTRO_OAMSET_PIKACHU_UNUSED  ; 0a
	const INTRO_OAMSET_PIKACHU_SURFING ; 0b
	const INTRO_OAMSET_PIKACHU_FLYING  ; 0c
	const INTRO_OAMSET_PIKACHU_THUNDER ; 0d
	const INTRO_OAMSET_SPEED_BAR       ; 0e
	const INTRO_OAMSET_PIKACHU_EYES_1  ; 0f
	const INTRO_OAMSET_PIKACHU_EYES_2  ; 10
	const INTRO_OAMSET_PIKACHU_EYES_3  ; 11
	const INTRO_OAMSET_CHEEK_SPARKS_1  ; 12
	const INTRO_OAMSET_CHEEK_SPARKS_2  ; 13
DEF NUM_INTRO_OAMSETS EQU const_value

MACRO yintro_frame
	db \1
	DEF _yx = \2
	IF _NARG > 2
		REPT _NARG - 2
			DEF _yx |= \3 << 1
			shift
		ENDR
	ENDC
	db _yx
ENDM

MACRO yintro_endanim
	db $ff
ENDM

MACRO yintro_dorestart
	db $fe
ENDM


	const_def
	const TITLESCREENOPTION_MAIN_MENU
	const TITLESCREENOPTION_DELETE_SAVE_DATA
	const TITLESCREENOPTION_RESTART
	const TITLESCREENOPTION_UNUSED
	const TITLESCREENOPTION_RESET_CLOCK

; =============================================================================
SECTION "Kanto TW Yellow Intro & Title", ROMX
; =============================================================================

; -----------------------------------------------------------------------------
; IsRound2SaveActive::
; Returns carry SET if SRAM contains a valid save AND EVENT_GOT_HM07_FROM_OAK_TW
; is set (Round 2+). Returns carry CLEAR otherwise (no save or Round 1).
; -----------------------------------------------------------------------------
IsRound2SaveActive::
	ld a, BANK(sCheckValue1)
	call OpenSRAM
	ld a, [sCheckValue1]
	cp SAVE_CHECK_VALUE_1
	jr nz, .not_round2
	ld a, [sCheckValue2]
	cp SAVE_CHECK_VALUE_2
	jr nz, .not_round2
	ld a, [sPlayerData + (wEventFlags - wPlayerData) + (EVENT_GOT_HM07_FROM_OAK_TW / 8)]
	bit EVENT_GOT_HM07_FROM_OAK_TW % 8, a
	jr z, .not_round2
	call CloseSRAM
	scf
	ret

.not_round2
	call CloseSRAM
	and a
	ret


; =============================================================================
; PART 1: YELLOW OPENING INTRO (18 scenes)
; =============================================================================

YellowIntro::
	ldh a, [rWBK]
	push af
	ld a, BANK(wLYOverrides) ; WRAM5 holds wBGPals2, wOBPals2, wLYOverrides
	ldh [rWBK], a

	call YellowIntro_InitGFXAndMusic
	call DelayFrame

.loop
	ld a, [wYellowIntroCurrentScene]
	bit 7, a
	jr nz, .done

	call GetJoypad
	ldh a, [hJoyPressed]
	and PAD_A | PAD_B | PAD_START
	jr nz, .done

	call YellowIntro_DoCutscene
	xor a
	ld [wYellowAnimCurOAMOffset], a
	call YellowAnim_RunAnimations

	ld a, [wYellowIntroCurrentScene]
	cp $7
	call z, YellowIntro_AlternateSurfingPal
	cp $b
	call z, YellowIntro_AlternateFlyingPal

	call DelayFrame
	jr .loop

.done
	call YellowIntro_BlankPalettes
	xor a
	ldh [hBGMapMode], a
	ldh [hLCDCPointer], a
	ldh [hSCX], a
	ldh [hSCY], a
	ld a, $90
	ldh [hWY], a
	call DelayFrame
	call YellowAnim_ClearBuffers
	call YellowIntro_BlankOAM
	call ClearTilemap
	call WaitBGMap

	pop af
	ldh [rWBK], a
	ret

YellowIntro_AlternateSurfingPal:
	ld a, [wShadowOAMSprite08Attributes]
	or $1
	ld [wShadowOAMSprite08Attributes], a
	ld a, [wShadowOAMSprite14Attributes]
	or $1
	ld [wShadowOAMSprite14Attributes], a
	ld a, [wShadowOAMSprite16Attributes]
	or $1
	ld [wShadowOAMSprite16Attributes], a
	ld a, [wShadowOAMSprite18Attributes]
	or $1
	ld [wShadowOAMSprite18Attributes], a
	ld a, [wShadowOAMSprite19Attributes]
	or $1
	ld [wShadowOAMSprite19Attributes], a
	ret

YellowIntro_AlternateFlyingPal:
	ld a, [wShadowOAMSprite18Attributes]
	or $1
	ld [wShadowOAMSprite18Attributes], a
	ld a, [wShadowOAMSprite19Attributes]
	or $1
	ld [wShadowOAMSprite19Attributes], a
	ld a, [wShadowOAMSprite20Attributes]
	or $1
	ld [wShadowOAMSprite20Attributes], a
	ld a, [wShadowOAMSprite25Attributes]
	or $1
	ld [wShadowOAMSprite25Attributes], a
	ld a, [wShadowOAMSprite26Attributes]
	or $1
	ld [wShadowOAMSprite26Attributes], a
	ld a, [wShadowOAMSprite28Attributes]
	or $1
	ld [wShadowOAMSprite28Attributes], a
	ret

YellowIntro_DoCutscene:
	ld a, [wYellowIntroCurrentScene]
	ld e, a
	ld d, 0
	ld hl, .Jumptable
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	jp hl

.Jumptable:
	dw YellowIntroScene0  ; running pika 1
	dw YellowIntroScene1  ; wait
	dw YellowIntroScene2  ; pikachu kick
	dw YellowIntroScene3  ; wait & scroll
	dw YellowIntroScene4  ; running pika 2
	dw YellowIntroScene5  ; wait
	dw YellowIntroScene6  ; surfing pika
	dw YellowIntroScene7  ; wait & wave
	dw YellowIntroScene8  ; running pika 3
	dw YellowIntroScene9  ; wait
	dw YellowIntroScene10 ; flying pika
	dw YellowIntroScene11 ; wait & clouds
	dw YellowIntroScene12 ; pika close up
	dw YellowIntroScene13 ; wait
	dw YellowIntroScene14 ; cheek sparks flash -> thunderbolt
	dw YellowIntroScene15 ; thunderbolt invert flash
	dw YellowIntroScene16 ; fade to white
	dw YellowIntroScene17 ; wait and quit

YellowIntro_NextScene:
	ld hl, wYellowIntroCurrentScene
	inc [hl]
	ret

YellowIntroScene0:
	xor a
	ldh [hLCDCPointer], a
	lb de, $58, $58
	ld a, INTRO_FRAMESET_PIKACHU_FAR
	call YellowIntro_SpawnAndSave
	xor a
	ldh [hSCX], a
	ldh [hSCY], a
	ld a, $90
	ldh [hWY], a
	ld [wYellowIntroPalMode], a ; will be overwritten to 0 below
	xor a
	ld [wYellowIntroPalMode], a
	ld a, $e4
	ld [wYellowIntroBGP], a
	ld [wYellowIntroOBP0], a
	ld a, $c4
	ld [wYellowIntroOBP1], a
	call YellowIntro_ApplyDMGPals
	ld a, 130
	ld [wYellowIntroSceneTimer], a
	jr YellowIntro_NextScene

YellowIntroScene1:
	call YellowIntro_CheckTimer
	ret nc
	call YellowIntro_MaskSavedObj
	jr YellowIntro_NextScene

YellowIntroScene2:
	call YellowIntro_BlankAndDisableLCD
	xor a
	ldh [hLCDCPointer], a
	ld hl, vTilemap0
	ld bc, BG_MAP_WIDTH * BG_MAP_HEIGHT
	xor a
	call ByteFill
	call YellowIntroScene2_PlaceGraphic
	call YellowIntro_LoadSpeedBars
	ld a, 1
	call YellowIntro_PrepareScenePal
	call YellowIntro_SetTimer128
	jr YellowIntro_NextScene

YellowIntroScene2_PlaceGraphic:
	hlbgcoord 20, 6
	ld de, BG_MAP_WIDTH
	ld b, 6
	ld a, $90
.row
	ld c, 6
	push af
	push hl
.col
	ld [hli], a
	inc a
	dec c
	jr nz, .col
	pop hl
	add hl, de
	pop af
	add $10
	dec b
	jr nz, .row

	; Set CGB BG palette 1 (PAL_MEWMON) on the Pikachu kick tiles
	hlbgcoord 20, 6
	ld de, BG_MAP_WIDTH
	ld b, 6
	ld a, 1
	ldh [rVBK], a
.attr_row
	ld c, 6
	push hl
.attr_col
	ld [hli], a
	dec c
	jr nz, .attr_col
	pop hl
	add hl, de
	dec b
	jr nz, .attr_row
	xor a
	ldh [rVBK], a
	ret

YellowIntro_LoadSpeedBars:
	ld hl, .SpeedBarData
	ld a, 8
.loop
	push af
	ld e, [hl]
	inc hl
	ld d, [hl]
	inc hl
	ld a, [hli]
	push hl
	push af
	ld a, INTRO_FRAMESET_SPEED_BAR
	call YellowAnim_Spawn
	pop af
	ld hl, YANIM_OBJ_FIELD_B
	add hl, bc
	ld [hl], a
	pop hl
	pop af
	dec a
	jr nz, .loop
	ret

.SpeedBarData:
	db $d0, $20, $02
	db $f0, $30, $04
	db $d0, $40, $06
	db $c0, $50, $08
	db $e0, $60, $08
	db $c0, $70, $06
	db $e0, $80, $04
	db $f0, $90, $02

YellowIntroScene3:
	call YellowIntro_CheckTimer
	jr c, .expired
	ldh a, [hSCX]
	cp $68
	ret z
	add 4
	ldh [hSCX], a
	ret
.expired
	call YellowAnim_MaskAll
	jp YellowIntro_NextScene

YellowIntroScene4:
	call YellowIntro_BlankAndDisableLCD
	; Clear BG palette 1 attributes from Scene 2
	hlbgcoord 20, 6
	ld de, BG_MAP_WIDTH
	ld b, 6
	ld a, 1
	ldh [rVBK], a
	xor a
.attr_row
	ld c, 6
	push hl
.attr_col
	ld [hli], a
	dec c
	jr nz, .attr_col
	pop hl
	add hl, de
	dec b
	jr nz, .attr_row
	xor a
	ldh [rVBK], a

	xor a
	ldh [hLCDCPointer], a
	call YellowIntro_LetterboxBG
	lb de, $58, $58
	ld a, INTRO_FRAMESET_PIKACHU_MID
	call YellowIntro_SpawnAndSave
	xor a
	call YellowIntro_PrepareScenePal
	call YellowIntro_SetTimer128
	jp YellowIntro_NextScene

YellowIntroScene5:
	call YellowIntro_CheckTimer
	ret nc
	call YellowIntro_MaskSavedObj
	jp YellowIntro_NextScene

YellowIntroScene6:
	call YellowIntro_BlankAndDisableLCD
	call YellowIntro_CopySineWave
	; Clear wLYOverrides and populate initial lines $10..$7F
	ld hl, wLYOverrides
	ld bc, $100
	xor a
	call ByteFill
	ld hl, wYellowLYBuffer + $10
	ld de, wLYOverrides + $10
	ld bc, $70
	call CopyBytes

	ld a, LOW(rSCY)
	ldh [hLCDCPointer], a

	hlbgcoord 0, 0
	ld bc, BG_MAP_WIDTH * 3
	xor a
	call ByteFill
	hlbgcoord 0, 3
	ld c, BG_MAP_WIDTH / 2
	ld a, $20
.wave_loop
	ld [hli], a
	inc a
	ld [hli], a
	dec a
	dec c
	jr nz, .wave_loop
	hlbgcoord 0, 4
	ld bc, BG_MAP_WIDTH * 24
	ld a, $10
	call ByteFill

	lb de, $40, $f8
	ld a, INTRO_FRAMESET_PIKACHU_SURFING
	call YellowIntro_SpawnAndSave
	ld a, 1
	call YellowIntro_PrepareScenePal
	call YellowIntro_SetTimer88
	jp YellowIntro_NextScene

YellowIntroScene7:
	call YellowIntro_CheckTimer
	jr c, .expired
	ld hl, hSCX
	inc [hl]
	inc [hl]
	; Rotate 256-byte wYellowLYBuffer left by 1
	ld hl, wYellowLYBuffer
	ld de, wYellowLYBuffer + 1
	ld a, [hl]
	push af
	ld c, $ff
.shift_loop
	ld a, [de]
	inc de
	ld [hli], a
	dec c
	jr nz, .shift_loop
	pop af
	ld [hl], a
	; Update wLYOverrides[$10..$7F] for HBlank rSCY wave
	ld hl, wYellowLYBuffer + $10
	ld de, wLYOverrides + $10
	ld bc, $70
	call CopyBytes
	ret
.expired
	call YellowIntro_MaskSavedObj
	jp YellowIntro_NextScene

YellowIntroScene8:
	call YellowIntro_BlankAndDisableLCD
	xor a
	ldh [hLCDCPointer], a
	call YellowIntro_LetterboxBG
	lb de, $58, $58
	ld a, INTRO_FRAMESET_PIKACHU_NEAR
	call YellowIntro_SpawnAndSave
	xor a
	call YellowIntro_PrepareScenePal
	call YellowIntro_SetTimer128
	jp YellowIntro_NextScene

YellowIntroScene9:
	call YellowIntro_CheckTimer
	ret nc
	call YellowIntro_MaskSavedObj
	jp YellowIntro_NextScene

YellowIntroScene10:
	call YellowIntro_BlankAndDisableLCD
	xor a
	ldh [hLCDCPointer], a
	ld hl, vTilemap0
	ld bc, BG_MAP_WIDTH * BG_MAP_HEIGHT
	xor a
	call ByteFill
	hlbgcoord 0, 0
	ld bc, BG_MAP_WIDTH * 8
	ld a, 2
	call ByteFill
	hlbgcoord 0, 8
	ld de, YellowIntroCloudsTilemap
	lb bc, 6, 20
	call .FillBGMapBox
	hlbgcoord 12, 4
	ld de, YellowIntroCloudPairTilemap
	lb bc, 3, 4
	call .FillBGMapBox
	hlbgcoord 3, 7
	ld de, YellowIntroSmallCloudTilemap
	lb bc, 2, 2
	call .FillBGMapBox
	lb de, $98, $58
	ld a, INTRO_FRAMESET_PIKACHU_FLYING
	call YellowIntro_SpawnAndSave
	ld a, 1
	call YellowIntro_PrepareScenePal
	call YellowIntro_SetTimer128
	jp YellowIntro_NextScene

.FillBGMapBox:
.fill_row
	push bc
	push hl
.fill_col
	ld a, [de]
	inc de
	ld [hli], a
	dec c
	jr nz, .fill_col
	pop hl
	ld bc, BG_MAP_WIDTH
	add hl, bc
	pop bc
	dec b
	jr nz, .fill_row
	ret

YellowIntroScene11:
	call YellowIntro_CheckTimer
	jr c, .expired
	ld a, [wYellowIntroSceneTimer]
	and $7
	ret nz
	ld a, [wYellowIntroSceneTimer]
	and $8
	sla a
	sla a
	sla a
	ld e, a
	ld d, 0
	ld hl, YellowIntroCloudGFX
	add hl, de
	ld d, h
	ld e, l
	ld hl, vTiles2 tile $60
	lb bc, BANK(YellowIntroCloudGFX), 4
	call Request2bpp
	ret
.expired
	call YellowIntro_MaskSavedObj
	jp YellowIntro_NextScene

YellowIntroScene12:
	call YellowIntro_BlankAndDisableLCD
	xor a
	ldh [hLCDCPointer], a
	call YellowIntro_LetterboxBG
	hlbgcoord 5, 6
	ld de, BG_MAP_WIDTH
	ld a, $04
	ld b, 8
.row
	ld c, 12
	push hl
.col
	ld [hli], a
	inc a
	dec c
	jr nz, .col
	pop hl
	add hl, de
	add $04
	dec b
	jr nz, .row
	hlbgcoord 4, 6
	ld [hl], $03
	hlbgcoord 4, 7
	ld [hl], $74
	hlbgcoord 5, 13
	ld [hl], $00
	lb de, $60, $58
	ld a, INTRO_FRAMESET_PIKACHU_EYES
	call YellowIntro_SpawnAndSave
	xor a
	call YellowIntro_PrepareScenePal
	call YellowIntro_SetTimer128
	jp YellowIntro_NextScene

YellowIntroScene13:
	call YellowIntro_CheckTimer
	ret nc
	lb de, $68, $58
	ld a, INTRO_FRAMESET_CHEEK_SPARKS
	call YellowAnim_Spawn
	jp YellowIntro_NextScene

YellowIntroScene14:
	ld de, YellowIntroThunderboltPalSequence
	call YellowIntro_LoadDMGPalStep
	jr c, .expired
	ld [wYellowIntroBGP], a
	ld [wYellowIntroOBP0], a
	and $f0
	ld [wYellowIntroOBP1], a
	jp YellowIntro_ApplyDMGPals
.expired
	call YellowAnim_MaskAll
	call YellowIntro_BlankOAM
	; Clear close-up from BG, keeping letterbox
	hlcoord 0, 0
	ld bc, SCREEN_WIDTH * 4
	ld a, 1
	call ByteFill
	hlcoord 0, 4
	ld bc, SCREEN_WIDTH * 10
	xor a
	call ByteFill
	hlcoord 0, 14
	ld bc, SCREEN_WIDTH * 4
	ld a, 1
	call ByteFill
	call WaitBGMap
	xor a
	ldh [hBGMapMode], a
	ld a, $e4
	ld [wYellowIntroBGP], a
	ld [wYellowIntroOBP0], a
	call YellowIntro_ApplyDMGPals
	lb de, $58, $58
	ld a, INTRO_FRAMESET_PIKACHU_THUNDER
	call YellowIntro_SpawnAndSave
	call YellowIntro_NextScene
	ld a, $28
	ld [wYellowIntroSceneTimer], a
	ret

YellowIntroScene15:
	call YellowIntro_CheckTimer
	jr c, .expired
	ld a, [wYellowIntroSceneTimer]
	and $3
	ret nz
	ld a, [wYellowIntroOBP0]
	xor $ff
	ld [wYellowIntroOBP0], a
	ld a, [wYellowIntroBGP]
	xor $03
	ld [wYellowIntroBGP], a
	jp YellowIntro_ApplyDMGPals
.expired
	xor a
	ldh [hLCDCPointer], a
	ld a, $e4
	ld [wYellowIntroBGP], a
	ld [wYellowIntroOBP0], a
	call YellowIntro_ApplyDMGPals
	call YellowIntro_NextScene
YellowIntroScene16:
	ld de, YellowIntroFadeToWhitePalSequence
	call YellowIntro_LoadDMGPalStep
	jr c, .expired
	ld [wYellowIntroBGP], a
	ld [wYellowIntroOBP0], a
	jp YellowIntro_ApplyDMGPals
.expired
	jp YellowIntro_NextScene

YellowIntroScene17:
	ld c, 64
	call DelayFrames
	ld hl, wYellowIntroCurrentScene
	set 7, [hl]
	ret

YellowIntroThunderboltPalSequence:
	db $e4, $c0, $c0, $e4
	db $e4, $c0, $c0, $e4
	db $e4, $c0, $c0, $e4
	db $e4, $c0, $c0, $e4
	db $e4, $c0, $c0, $e4
	db $e4, $c0, $c0, $e4
	db $e4, $c0, $c0, $e4
	db $e4, $c0, $c0, $e4
	db $e4, $c0, $c0, $e4
	db $e4, $c0, $c0, $e4
	db $e4, $c0, $c0, $e4
	db $e4, $c0, $c0, $e4
	db $e4, $c0, $c0, $ff

YellowIntroFadeToWhitePalSequence:
	db $e4, $90, $90, $40
	db $40, $00, $00, $ff


; --- Yellow Intro Helpers ---

YellowIntro_InitGFXAndMusic:
	call YellowIntro_BlankPalettes
	call YellowIntro_BlankOAM
	call DelayFrame
	call DisableLCD

	xor a
	ldh [hBGMapMode], a
	ldh [hSCX], a
	ldh [hSCY], a
	ldh [hLCDCPointer], a
	ld a, $90
	ldh [hWY], a
	ld a, 7
	ldh [hWX], a
	ld a, HIGH(vTilemap0)
	ldh [hBGMapAddress + 1], a
	xor a
	ldh [hBGMapAddress], a

	; Clear VRAM bank 1 BGMap0 attributes to 0
	ld a, 1
	ldh [rVBK], a
	ld hl, vTilemap0
	ld bc, BG_MAP_WIDTH * BG_MAP_HEIGHT
	xor a
	call ByteFill
	xor a
	ldh [rVBK], a

	; Load Intro Graphics directly to VRAM while LCD is off
	ld hl, YellowIntroGraphics2
	ld de, vTiles0
	ld bc, YellowIntroGraphics2End - YellowIntroGraphics2
	ld a, BANK(YellowIntroGraphics2)
	call FarCopyBytes

	ld hl, YellowIntroGraphics1
	ld de, vTiles2
	ld bc, YellowIntroGraphics1End - YellowIntroGraphics1
	ld a, BANK(YellowIntroGraphics1)
	call FarCopyBytes

	; Draw initial letterbox onto vTilemap0
	call YellowIntro_LetterboxBG

	; Enable LCD in standard 8x8 OBJ / signed BG tile mode ($e3)
	ld a, LCDC_DEFAULT
	ldh [rLCDC], a

	call YellowAnim_ClearBuffers
	xor a
	ld [wYellowIntroCurrentScene], a
	ld [wYellowIntroSceneTimer], a
	ld [wYellowIntroPalMode], a
	ld [wYellowIntroAnimObjPtr], a
	ld [wYellowIntroAnimObjPtr + 1], a

	ld de, MUSIC_YELLOW_INTRO_GEN1
	call PlayMusic
	ret

YellowIntro_SpawnAndSave:
	call YellowAnim_Spawn
	ld a, c
	ld [wYellowIntroAnimObjPtr], a
	ld a, b
	ld [wYellowIntroAnimObjPtr + 1], a
	ret

YellowIntro_MaskSavedObj:
	ld a, [wYellowIntroAnimObjPtr]
	ld c, a
	ld a, [wYellowIntroAnimObjPtr + 1]
	ld b, a
	xor a
	ld [bc], a
	ret

YellowIntro_SetTimer128:
	ld a, 128
	ld [wYellowIntroSceneTimer], a
	ret

YellowIntro_SetTimer88:
	ld a, 88
	ld [wYellowIntroSceneTimer], a
	ret

YellowIntro_CheckTimer:
	ld hl, wYellowIntroSceneTimer
	ld a, [hl]
	and a
	jr z, .expired
	dec [hl]
	and a
	ret
.expired
	scf
	ret

YellowIntro_LoadDMGPalStep:
	ld hl, wYellowIntroSceneTimer
	ld a, [hl]
	inc [hl]
	ld l, a
	ld h, 0
	add hl, de
	ld a, [hl]
	cp $ff
	jr z, .expired
	and a
	ret
.expired
	scf
	ret

YellowIntro_LetterboxBG:
	hlbgcoord 0, 0
	ld bc, BG_MAP_WIDTH * 4
	ld a, 1
	call ByteFill
	hlbgcoord 0, 4
	ld bc, BG_MAP_WIDTH * 10
	xor a
	call ByteFill
	hlbgcoord 0, 14
	ld bc, BG_MAP_WIDTH * 4
	ld a, 1
	call ByteFill
	ret

YellowIntro_BlankAndDisableLCD:
	call YellowIntro_BlankPalettes
	call DelayFrame
	call DelayFrame
	call DisableLCD
	ret

YellowIntro_PrepareScenePal:
	ld [wYellowIntroPalMode], a
	xor a
	ldh [hSCX], a
	ldh [hSCY], a
	ld a, $90
	ldh [hWY], a
	ld a, LCDC_DEFAULT
	ldh [rLCDC], a
	ld a, $e4
	ld [wYellowIntroBGP], a
	ld [wYellowIntroOBP0], a
	ld a, $e0
	ld [wYellowIntroOBP1], a
	jp YellowIntro_ApplyDMGPals

YellowIntro_BlankOAM:
	ld hl, wShadowOAM
	ld bc, wShadowOAMEnd - wShadowOAM
	xor a
	jp ByteFill

YellowIntro_BlankPalettes:
	xor a
	ld [wYellowIntroBGP], a
	ld [wYellowIntroOBP0], a
	ld [wYellowIntroOBP1], a
	jp YellowIntro_ApplyDMGPals

YellowIntro_CopySineWave:
	ld de, wYellowLYBuffer
	ld a, 8
.loop
	push af
	ld hl, .SineWave
	ld bc, .SineWaveEnd - .SineWave
	call CopyBytes
	pop af
	dec a
	jr nz, .loop
	ret

.SineWave:
	db  0,  0,  1,  2,  2,  3,  3,  3
	db  4,  3,  3,  3,  2,  2,  1,  0
	db  0,  0, -1, -2, -2, -3, -3, -3
	db -4, -3, -3, -3, -2, -2, -1,  0
.SineWaveEnd:


; --- CGB Palette Mapping (DMG rBGP/rOBP0/rOBP1 -> Crystal wBGPals2/wOBPals2) ---
; Requires rWBK == BANK(wBGPals2) (WRAM5).
YellowIntro_ApplyDMGPals:
	; BG0: MEWMON (mode 0) or PIKACHUS_BEACH (mode 1)
	ld a, [wYellowIntroPalMode]
	and a
	ld hl, YellowPal_Mewmon
	jr z, .bg0_ready
	ld hl, YellowPal_PikachusBeach
.bg0_ready
	ld a, [wYellowIntroBGP]
	ld de, wBGPals2 palette 0
	call Yellow_MapDMGPalToCGB

	; BG1: always MEWMON (Scene 2 Pikachu kick)
	ld hl, YellowPal_Mewmon
	ld a, [wYellowIntroBGP]
	ld de, wBGPals2 palette 1
	call Yellow_MapDMGPalToCGB

	; OBJ0: MEWMON (mode 0) or PIKACHUS_BEACH (mode 1: surfboard/balloons/speed bars)
	ld a, [wYellowIntroPalMode]
	and a
	ld hl, YellowPal_Mewmon
	jr z, .obj0_ready
	ld hl, YellowPal_PikachusBeach
.obj0_ready
	ld a, [wYellowIntroOBP0]
	ld de, wOBPals2 palette 0
	call Yellow_MapDMGPalToCGB

	; OBJ1: always MEWMON (red cheeks on Surfing/Flying Pikachu via or $1)
	ld hl, YellowPal_Mewmon
	ld a, [wYellowIntroOBP0]
	ld de, wOBPals2 palette 1
	call Yellow_MapDMGPalToCGB

	; OBJ4: MEWMON (OBP1 - OAM_PAL1 sprites)
	ld hl, YellowPal_Mewmon
	ld a, [wYellowIntroOBP1]
	ld de, wOBPals2 palette 4
	call Yellow_MapDMGPalToCGB

	; OBJ5: PIKACHUS_BEACH (OBP1)
	ld hl, YellowPal_PikachusBeach
	ld a, [wYellowIntroOBP1]
	ld de, wOBPals2 palette 5
	call Yellow_MapDMGPalToCGB

	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

; Maps 4 shades in DMG palette byte `a` using 4-color RGB555 table `hl` -> `de` (8 bytes).
Yellow_MapDMGPalToCGB:
	ld c, 4
.loop
	push af
	push hl
	and %11
	add a ; * 2 bytes per RGB555 color
	add l
	ld l, a
	adc h
	sub l
	ld h, a
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hl]
	ld [de], a
	inc de
	pop hl
	pop af
	rrca
	rrca
	dec c
	jr nz, .loop
	ret

; Exact RGB555 palettes from Pokemon Yellow (data/sgb/sgb_palettes.asm)
YellowPal_Logo1:
	RGB 31, 31, 31
	RGB 31, 31, 00
	RGB 31, 00, 00
	RGB 31, 00, 00

YellowPal_Logo2:
	RGB 31, 31, 31
	RGB 31, 31, 00
	RGB 07, 07, 25
	RGB 00, 00, 17

YellowPal_Mewmon:
	RGB 31, 31, 31
	RGB 31, 31, 00
	RGB 31, 01, 01
	RGB 03, 03, 03

YellowPal_PikachusBeach:
	RGB 31, 31, 31
	RGB 31, 31, 00
	RGB 11, 23, 31
	RGB 03, 03, 03


; --- Ported Yellow Animated Objects Engine ---

YellowAnim_ClearBuffers:
	ld hl, wYellowAnimCurOAMOffset
	ld bc, wYellowAnimStructsEnd - wYellowAnimCurOAMOffset
	xor a
	jp ByteFill

YellowAnim_MaskAll:
	ld hl, wYellowAnimStructs
	ld e, 10
.loop
	ld [hl], 0
	ld bc, $10
	add hl, bc
	dec e
	jr nz, .loop
	ret

YellowAnim_Spawn:
	push de
	push af
	ld hl, wYellowAnimStructs
	ld e, 10
.loop
	ld a, [hl]
	and a
	jr z, .init
	ld bc, $10
	add hl, bc
	dec e
	jr nz, .loop
	pop af
	pop de
	scf
	ret

.init
	pop af
	ld c, l
	ld b, h
	ld hl, wYellowAnimNumLoaded
	inc [hl]
	ld e, a
	ld d, 0
	ld hl, YellowIntro_AnimatedObjectSpawnStateData
	add hl, de
	add hl, de
	add hl, de
	ld e, l
	ld d, h
	ld h, b
	ld l, c
	ld a, [wYellowAnimNumLoaded]
	ld [hli], a
	ld a, [de]
	ld [hli], a
	inc de
	ld a, [de]
	ld [hli], a
	xor a
	ld [hli], a ; vtile offset
	pop de
	ld a, e
	ld [hli], a ; x coord
	ld a, d
	ld [hli], a ; y coord
	xor a
	ld [hli], a ; x offset
	ld [hli], a ; y offset
	ld [hli], a ; duration
	ld [hli], a ; duration offset
	dec a ; $ff
	ld [hli], a ; frame index
	xor a
	ld [hli], a ; field B
	ld [hli], a ; field C
	ld [hli], a
	ld [hli], a
	ld [hl], a
	ret

YellowAnim_RunAnimations:
	ld hl, wYellowAnimStructs
	ld e, 10
.loop
	ld a, [hl]
	and a
	jr z, .next
	ld c, l
	ld b, h
	push hl
	push de
	call YellowAnim_ExecuteCallback
	call YellowAnim_UpdateFrame
	pop de
	pop hl
	jr c, .quit
.next
	ld bc, $10
	add hl, bc
	dec e
	jr nz, .loop
	ld a, [wYellowAnimCurOAMOffset]
	ld l, a
	ld h, HIGH(wShadowOAM)
.clear_oam
	ld a, l
	cp LOW(wShadowOAMEnd)
	jr nc, .quit
	xor a
	ld [hli], a
	jr .clear_oam
.quit
	ret

YellowAnim_ExecuteCallback:
	ld hl, YANIM_OBJ_CALLBACK
	add hl, bc
	ld e, [hl]
	ld d, 0
	ld hl, YellowIntro_AnimatedObjectJumptable
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	jp hl

YellowAnim_UpdateFrame:
	xor a
	ld [wYellowAnimCurOAMAttr], a
	ld hl, YANIM_OBJ_VTILE_OFFSET
	add hl, bc
	ld a, [hli]
	ld [wYellowAnimCurVTileOff], a
	ld a, [hli]
	ld [wYellowAnimCurXCoord], a
	ld a, [hli]
	ld [wYellowAnimCurYCoord], a
	ld a, [hli]
	ld [wYellowAnimCurXOffset], a
	ld a, [hl]
	ld [wYellowAnimCurYOffset], a

	call YellowAnim_StepDuration
	cp $fd
	jr z, .finish
	cp $fc
	jr z, .delete_anim

	ld e, a
	ld d, 0
	ld hl, YellowIntro_AnimatedObjectOAMData
	add hl, de
	add hl, de
	add hl, de
	ld a, [wYellowAnimCurVTileOff]
	add [hl]
	ld [wYellowAnimCurVTileOff], a
	inc hl
	ld a, [hli]
	ld h, [hl]
	ld l, a
	push bc
	ld a, [wYellowAnimCurOAMOffset]
	ld e, a
	ld d, HIGH(wShadowOAM)
	ld a, [hli]
	ld c, a
.oam_loop
	ld a, [wYellowAnimCurYCoord]
	ld b, a
	ld a, [wYellowAnimCurYOffset]
	add b
	ld b, a
	ld a, [wYellowAnimGlobalYOff]
	add b
	ld b, a
	call YellowAnim_GetTileY
	add b
	ld [de], a
	inc hl
	inc de

	ld a, [wYellowAnimCurXCoord]
	ld b, a
	ld a, [wYellowAnimCurXOffset]
	add b
	ld b, a
	ld a, [wYellowAnimGlobalXOff]
	add b
	ld b, a
	call YellowAnim_GetTileX
	add b
	ld [de], a
	inc hl
	inc de

	ld a, [wYellowAnimCurVTileOff]
	add [hl]
	ld [de], a
	inc hl
	inc de

	call YellowAnim_CalcOAMAttr
	ld b, a
	ld a, [wYellowIntroCurrentScene]
	cp $7
	ld a, b
	jr z, .skip_attr_write
	ld [de], a
.skip_attr_write
	inc hl
	inc de
	ld a, e
	ld [wYellowAnimCurOAMOffset], a
	cp LOW(wShadowOAMEnd)
	jr nc, .oam_full
	dec c
	jr nz, .oam_loop
	pop bc
	jr .finish

.delete_anim
	xor a
	ld [bc], a
.finish
	and a
	ret

.oam_full
	pop bc
	scf
	ret

YellowAnim_GetTileY:
	push hl
	ld a, [hl]
	ld hl, wYellowAnimCurOAMAttr
	bit B_OAM_YFLIP, [hl]
	jr z, .done
	add 8
	cpl
	inc a
.done
	pop hl
	ret

YellowAnim_GetTileX:
	push hl
	ld a, [hl]
	ld hl, wYellowAnimCurOAMAttr
	bit B_OAM_XFLIP, [hl]
	jr z, .done
	add 8
	cpl
	inc a
.done
	pop hl
	ret

YellowAnim_CalcOAMAttr:
	ld a, [wYellowAnimCurOAMAttr]
	ld b, a
	ld a, [hl]
	xor b
	and OAM_XFLIP | OAM_YFLIP | OAM_PRIO
	ld b, a
	ld a, [hl]
	and OAM_PAL1
	or b
	bit B_OAM_PAL1, a
	ret z
	or $04 ; CGB OBJ palette 4 (maps from OBP1)
	ret

YellowAnim_StepDuration:
.loop
	ld hl, YANIM_OBJ_DURATION
	add hl, bc
	ld a, [hl]
	and a
	jr z, .next_frame
	dec [hl]
	call YellowAnim_GetFrameScriptPtr
	ld a, [hli]
	push af
	jr .finish

.next_frame
	ld hl, YANIM_OBJ_FRAME_INDEX
	add hl, bc
	inc [hl]
	call YellowAnim_GetFrameScriptPtr
	ld a, [hli]
	cp $fe
	jr z, .restart
	cp $ff
	jr z, .hold_last
	push af
	ld a, [hl]
	push hl
	and $3f
	ld hl, YANIM_OBJ_DURATION_OFF
	add hl, bc
	add [hl]
	ld hl, YANIM_OBJ_DURATION
	add hl, bc
	ld [hl], a
	pop hl
.finish
	ld a, [hl]
	and $c0
	srl a
	ld [wYellowAnimCurOAMAttr], a
	pop af
	ret

.hold_last
	xor a
	ld hl, YANIM_OBJ_DURATION
	add hl, bc
	ld [hl], a
	ld hl, YANIM_OBJ_FRAME_INDEX
	add hl, bc
	dec [hl]
	dec [hl]
	jr .loop

.restart
	xor a
	ld hl, YANIM_OBJ_DURATION
	add hl, bc
	ld [hl], a
	dec a
	ld hl, YANIM_OBJ_FRAME_INDEX
	add hl, bc
	ld [hl], a
	jr .loop

YellowAnim_GetFrameScriptPtr:
	ld hl, YANIM_OBJ_FRAMESET
	add hl, bc
	ld e, [hl]
	ld d, 0
	ld hl, YellowIntro_AnimatedObjectFramesData
	add hl, de
	add hl, de
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld hl, YANIM_OBJ_FRAME_INDEX
	add hl, bc
	ld l, [hl]
	ld h, 0
	add hl, hl
	add hl, de
	ret


; --- Yellow Intro Object Callbacks & Spawn Tables ---

YellowIntro_AnimatedObjectSpawnStateData:
	db $00, $00, $00
	db $01, $01, $00
	db $02, $01, $00
	db $03, $01, $00
	db $04, $02, $00
	db $05, $03, $00
	db $06, $04, $00
	db $07, $01, $00
	db $08, $05, $00
	db $09, $01, $00
	db $0a, $01, $00

YellowIntro_AnimatedObjectJumptable:
	dw .DoNothing
	dw .DoNothing
	dw .MoveLeft
	dw .MoveRightAndDown
	dw .MoveUpThenBob
	dw .ChangeXCoord

.DoNothing:
	ret

.MoveLeft:
	ld hl, YANIM_OBJ_X_COORD
	add hl, bc
	ld a, [hl]
	cp $58
	ret z
	sub 4
	ld [hl], a
	ret

.MoveRightAndDown:
	ld hl, YANIM_OBJ_X_COORD
	add hl, bc
	ld a, [hl]
	cp $58
	jr z, .moved_right
	add 4
	ld [hl], a
.moved_right
	ld hl, YANIM_OBJ_Y_COORD
	add hl, bc
	ld a, [hl]
	cp $58
	ret z
	add 1
	ld [hl], a
	ret

.MoveUpThenBob:
	ld hl, YANIM_OBJ_FIELD_B
	add hl, bc
	ld a, [hl]
	and a
	jr nz, .bob
	ld hl, YANIM_OBJ_Y_COORD
	add hl, bc
	ld a, [hl]
	cp $58
	jr z, .moved_up
	sub 2
	ld [hl], a
	ret
.moved_up
	ld hl, YANIM_OBJ_FIELD_B
	add hl, bc
	inc [hl]
.bob
	ld hl, YANIM_OBJ_FIELD_C
	add hl, bc
	ld a, [hl]
	inc [hl]
	ld d, 8
	call Sine
	ld hl, YANIM_OBJ_Y_OFFSET
	add hl, bc
	ld [hl], a
	ret

.ChangeXCoord:
	ld hl, YANIM_OBJ_FIELD_B
	add hl, bc
	ld a, [hl]
	ld hl, YANIM_OBJ_X_COORD
	add hl, bc
	add [hl]
	ld [hl], a
	ret


; =============================================================================
; PART 2: YELLOW PIKACHU TITLE SCREEN
; =============================================================================

RunYellowTitleScreen::
	; Called from StartTitleScreen with rWBK already set to BANK(wLYOverrides) (WRAM5).
	call ClearBGPalettes
	call ClearSprites
	call DelayFrame
	call DisableLCD

	xor a
	ldh [hLCDCPointer], a
	ldh [hSCX], a
	ld a, $40
	ldh [hSCY], a
	ld a, 7
	ldh [hWX], a
	ld a, $40
	ldh [hWY], a
	ld a, HIGH(vTilemap0)
	ldh [hBGMapAddress + 1], a
	xor a
	ldh [hBGMapAddress], a
	ldh [hClockResetTrigger], a

	; Load Title Screen 2bpp graphics directly to VRAM while LCD is off
	ld hl, YellowTitle_PokemonLogoGFX
	ld de, vTiles2
	ld bc, YellowTitle_PokemonLogoGFXEnd - YellowTitle_PokemonLogoGFX
	ld a, BANK(YellowTitle_PokemonLogoGFX)
	call FarCopyBytes

	ld hl, YellowTitle_PokemonLogoCornerGFX
	ld de, vTiles1 tile $7d
	ld bc, YellowTitle_PokemonLogoCornerGFXEnd - YellowTitle_PokemonLogoCornerGFX
	ld a, BANK(YellowTitle_PokemonLogoCornerGFX)
	call FarCopyBytes

	ld hl, YellowTitle_PikachuBGGFX
	ld de, vTiles1
	ld bc, YellowTitle_PikachuBGGFXEnd - YellowTitle_PikachuBGGFX
	ld a, BANK(YellowTitle_PikachuBGGFX)
	call FarCopyBytes

	ld hl, YellowTitle_PikachuOBGFX
	ld de, vTiles1 tile $70
	ld bc, YellowTitle_PikachuOBGFXEnd - YellowTitle_PikachuOBGFX
	ld a, BANK(YellowTitle_PikachuOBGFX)
	call FarCopyBytes

	; Blank vTilemap0 and vTilemap1 with white tile $7f
	ld hl, vTilemap0
	ld bc, BG_MAP_WIDTH * BG_MAP_HEIGHT * 2
	ld a, $7f
	call ByteFill

	; Build wTilemap with Pokemon Logo + Pikachu
	ld hl, wTilemap
	ld bc, SCREEN_WIDTH * SCREEN_HEIGHT
	ld a, $7f
	call ByteFill

	hlcoord 2, 1
	ld de, YellowTitle_PokemonLogoTilemap
	lb bc, 7, 16
	call YellowTitle_CopyBox

	hlcoord 4, 8
	ld de, YellowTitle_PikachuTilemap
	lb bc, 9, 12
	call YellowTitle_CopyBox
	hlcoord 16, 10
	ld [hl], $96
	hlcoord 16, 11
	ld [hl], $9d
	hlcoord 16, 12
	ld [hl], $a7
	hlcoord 16, 13
	ld [hl], $b1

	; Copy wTilemap (20x18) into vTilemap0 while LCD is off
	call YellowTitle_CopyTilemapToVRAM

	; Populate wAttrmap so WaitBGMap preserves PAL_LOGO2 (rows 0-7) & PAL_MEWMON (rows 8-17)
	hlcoord 0, 0, wAttrmap
	ld bc, SCREEN_WIDTH * 8
	xor a
	call ByteFill
	hlcoord 0, 8, wAttrmap
	ld bc, SCREEN_WIDTH * 10
	ld a, 2
	call ByteFill
	hlcoord 9, 8, wAttrmap
	xor a
	ld [hli], a
	ld [hl], a

	; Set CGB BG Map Attributes in VRAM bank 1
	ld a, 1
	ldh [rVBK], a
	; Rows 0-7: BG Pal 0 (PAL_LOGO2)
	ld hl, vTilemap0
	ld bc, BG_MAP_WIDTH * 8
	xor a
	call ByteFill
	; Rows 8-17: BG Pal 2 (PAL_MEWMON)
	hlbgcoord 0, 8
	ld bc, BG_MAP_WIDTH * 10
	ld a, 2
	call ByteFill
	; Pika speech bubble tail at (9,8) and (10,8): BG Pal 0 (PAL_LOGO2)
	hlbgcoord 9, 8
	xor a
	ld [hli], a
	ld [hl], a
	; Clear vTilemap1 attributes (Window cover) to BG Pal 0
	ld hl, vTilemap1
	ld bc, BG_MAP_WIDTH * BG_MAP_HEIGHT
	xor a
	call ByteFill
	xor a
	ldh [rVBK], a

	; Load Yellow Title Screen CGB palettes into wBGPals2 & wOBPals2
	call YellowTitle_LoadPalettes

	; Turn LCD back on ($e3: Window ON at $9C00, BG at $8800, 8x8 OBJ)
	ld a, LCDC_DEFAULT
	ldh [rLCDC], a
	call DelayFrame

	; Bounce the Pokemon logo down (skippable with A/Start)
	ld hl, .LogoBounceData
.bounce_loop
	ld a, [hli]
	and a
	jr z, .bounce_done
	ld d, a
	cp -3
	jr nz, .no_crash
	push hl
	push de
	ld de, SFX_POUND
	call PlaySFX
	pop de
	pop hl
.no_crash
	ld a, [hli]
	ld e, a
.bounce_step
	push hl
	push de
	call DelayFrame
	pop de
	pop hl
	ldh a, [hSCY]
	add d
	ldh [hSCY], a
	dec e
	jr nz, .bounce_step
	jr .bounce_loop

.LogoBounceData:
	db -4, 16
	db  3,  4
	db -3,  4
	db  2,  2
	db -2,  2
	db  1,  2
	db -1,  2
	db  0

.bounce_done
	xor a
	ldh [hSCY], a
	ld c, 24
	call DelayFrames

	; Place the "PIKA" speech bubble and reveal Pikachu + eyes!
	hlcoord 6, 4
	ld de, YellowTitle_PikaBubbleTilemap
	lb bc, 4, 7
	call YellowTitle_CopyBox
	hlcoord 9, 8
	ld [hl], $64
	inc hl
	ld [hl], $65
	call WaitBGMap

	; Copy Pikachu eyes OAM (8 sprites)
	ld hl, YellowTitle_PikachuEyesOAM
	ld de, wShadowOAM
	ld bc, 8 * 4
	call CopyBytes

	ld a, $90
	ldh [hWY], a
	call DelayFrame

	; Play Pikachu "Pika!" PCM voice, then start Yellow Title BGM
	ld e, 1 ; PikachuCry1
	farcall PlayOwnPikachuPCM

	ld de, MUSIC_TITLE_SCREEN_GEN1
	call PlayMusic

	; Init blink state & timeout timer (73s + 36f, matching Crystal)
	xor a
	ld [wYellowTitleBlinkScene], a
	ld [wYellowTitleBlinkTimer], a
	ld a, 1
	ld [wYellowTitleWaitRelease], a
	ld hl, wTitleScreenTimer
	ld de, 73 * 60 + 36
	ld [hl], e
	inc hl
	ld [hl], d

.main_loop
	call DelayFrame
	call YellowTitle_DoBlink

	; Decrement timeout timer
	ld hl, wTitleScreenTimer
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld a, e
	or d
	jr z, .timeout
	dec de
	ld [hl], d
	dec hl
	ld [hl], e

	call GetJoypad
	ld hl, hJoyDown

	; Wait for held A/Start from intro skip to be released once
	ld a, [wYellowTitleWaitRelease]
	and a
	jr z, .check_buttons
	ld a, [hl]
	and PAD_A | PAD_START
	jr nz, .main_loop
	xor a
	ld [wYellowTitleWaitRelease], a

.check_buttons
	; Delete save: Up + B + Select
	ld a, [hl]
	and PAD_UP + PAD_B + PAD_SELECT
	cp  PAD_UP + PAD_B + PAD_SELECT
	jr z, .delete_save

	; Reset clock: Down + B + Select, then hold Left + Up and release Select
	ldh a, [hClockResetTrigger]
	cp $34
	jr z, .check_clock_reset
	ld a, [hl]
	and PAD_DOWN + PAD_B + PAD_SELECT
	cp  PAD_DOWN + PAD_B + PAD_SELECT
	jr nz, .check_start
	ld a, $34
	ldh [hClockResetTrigger], a
	jr .check_start

.check_clock_reset
	bit B_PAD_SELECT, [hl]
	jr nz, .check_start
	xor a
	ldh [hClockResetTrigger], a
	ld a, [hl]
	and PAD_LEFT + PAD_UP
	cp  PAD_LEFT + PAD_UP
	jr z, .reset_clock

.check_start
	ld a, [hl]
	and PAD_START | PAD_A
	jr z, .main_loop

	; Start or A pressed: play Pikachu "Pikachu!" PCM voice!
	ld e, 11 ; PikachuCry11
	farcall PlayOwnPikachuPCM
	ld c, 12
	call DelayFrames
	ld a, TITLESCREENOPTION_MAIN_MENU
	ld [wTitleScreenSelectedOption], a
	ret

.delete_save
	ld a, TITLESCREENOPTION_DELETE_SAVE_DATA
	ld [wTitleScreenSelectedOption], a
	ret

.reset_clock
	ld a, TITLESCREENOPTION_RESET_CLOCK
	ld [wTitleScreenSelectedOption], a
	ret

.timeout
	xor a
	ld [wMusicFadeID], a
	ld [wMusicFadeID + 1], a
	ld a, 8
	ld [wMusicFade], a
.fade_wait
	call DelayFrame
	ld a, [wMusicFade]
	and a
	jr nz, .fade_wait
	ld a, TITLESCREENOPTION_RESTART
	ld [wTitleScreenSelectedOption], a
	ret

YellowTitle_LoadPalettes:
	; BG0 = PAL_LOGO2, BG1 = PAL_LOGO1, BG2 = PAL_MEWMON
	ld hl, YellowPal_Logo2
	ld de, wBGPals2 palette 0
	ld bc, 8
	call CopyBytes
	ld hl, YellowPal_Logo1
	ld de, wBGPals2 palette 1
	ld bc, 8
	call CopyBytes
	ld hl, YellowPal_Mewmon
	ld de, wBGPals2 palette 2
	ld bc, 8
	call CopyBytes

	; OBJ0 = PAL_LOGO2, OBJ1 = PAL_LOGO1, OBJ2 = PAL_MEWMON (for Pikachu eyes)
	ld hl, YellowPal_Logo2
	ld de, wOBPals2 palette 0
	ld bc, 8
	call CopyBytes
	ld hl, YellowPal_Logo1
	ld de, wOBPals2 palette 1
	ld bc, 8
	call CopyBytes
	ld hl, YellowPal_Mewmon
	ld de, wOBPals2 palette 2
	ld bc, 8
	call CopyBytes

	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

YellowTitle_CopyBox:
; Copy c x b (width x height) from de to wTilemap at hl
.row
	push bc
	push hl
.col
	ld a, [de]
	inc de
	ld [hli], a
	dec c
	jr nz, .col
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop bc
	dec b
	jr nz, .row
	ret

YellowTitle_CopyTilemapToVRAM:
	ld hl, wTilemap
	ld de, vTilemap0
	ld b, SCREEN_HEIGHT
.row
	push de
	ld c, SCREEN_WIDTH
.col
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .col
	pop de
	ld a, e
	add BG_MAP_WIDTH
	ld e, a
	adc d
	sub e
	ld d, a
	dec b
	jr nz, .row
	ret

YellowTitle_DoBlink:
	ld hl, wYellowTitleBlinkTimer
	ld a, [hl]
	inc [hl]
	and a
	jr z, .start_blink
	cp $80
	jr z, .start_blink
	cp $90
	jr nz, .run_state
.start_blink
	ld a, 1
	ld [wYellowTitleBlinkScene], a
.run_state
	ld a, [wYellowTitleBlinkScene]
	ld e, a
	ld d, 0
	ld hl, .Jumptable
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	jp hl

.Jumptable:
	dw .Nop
	dw .BlinkHalf
	dw .BlinkWait
	dw .BlinkWait
	dw .BlinkClosed
	dw .BlinkWait
	dw .BlinkWait
	dw .BlinkHalf
	dw .BlinkWait
	dw .BlinkWait
	dw .BlinkOpen
	dw .Reset

.Reset:
	xor a
	ld [wYellowTitleBlinkScene], a
.Nop:
	ret

.BlinkOpen:
	ld e, 0
	jr .SetEyeTiles
.BlinkHalf:
	ld e, 4
	jr .SetEyeTiles
.BlinkClosed:
	ld e, 8
.SetEyeTiles:
	ld hl, wShadowOAMSprite00TileID
	ld c, 8
.eye_loop
	ld a, [hl]
	and $f3
	or e
	ld [hli], a
	inc hl
	inc hl
	inc hl
	dec c
	jr nz, .eye_loop
.BlinkWait:
	ld hl, wYellowTitleBlinkScene
	inc [hl]
	ret

YellowTitle_PikachuEyesOAM:
	db $60, $40, $f1, $22
	db $60, $48, $f0, $22
	db $68, $40, $f3, $22
	db $68, $48, $f2, $22
	db $60, $60, $f0, $02
	db $60, $68, $f1, $02
	db $68, $60, $f2, $02
	db $68, $68, $f3, $02


; --- Intro & Title Data Tables & Small Assets (same bank as code) ---

YellowIntroCloudsTilemap:     INCBIN "gfx/kanto_tw/yellow_title/clouds.tilemap"
YellowIntroCloudPairTilemap:  INCBIN "gfx/kanto_tw/yellow_title/cloud_pair.tilemap"
YellowIntroSmallCloudTilemap: INCBIN "gfx/kanto_tw/yellow_title/small_cloud.tilemap"
YellowIntroCloudGFX:          INCBIN "gfx/kanto_tw/yellow_title/clouds.2bpp"

YellowTitle_PokemonLogoTilemap: INCBIN "gfx/kanto_tw/yellow_title/pokemon_logo.tilemap"
YellowTitle_PikaBubbleTilemap:  INCBIN "gfx/kanto_tw/yellow_title/pika_bubble.tilemap"
YellowTitle_PikachuTilemap:     INCBIN "gfx/kanto_tw/yellow_title/pikachu.tilemap"

INCLUDE "data/kanto_tw/yellow_intro_frames.asm"
INCLUDE "data/kanto_tw/yellow_intro_oam.asm"


; =============================================================================
SECTION "Kanto TW Yellow Intro GFX", ROMX
; =============================================================================

YellowIntroGraphics1:
	INCBIN "gfx/kanto_tw/yellow_title/yellow_intro_1.2bpp"
YellowIntroGraphics1End:

YellowIntroGraphics2:
	INCBIN "gfx/kanto_tw/yellow_title/yellow_intro_2.2bpp"
YellowIntroGraphics2End:


; =============================================================================
SECTION "Kanto TW Yellow Title GFX", ROMX
; =============================================================================

YellowTitle_PokemonLogoGFX:
	INCBIN "gfx/kanto_tw/yellow_title/pokemon_logo.2bpp"
YellowTitle_PokemonLogoGFXEnd:

YellowTitle_PokemonLogoCornerGFX:
	INCBIN "gfx/kanto_tw/yellow_title/pokemon_logo_corner.2bpp"
YellowTitle_PokemonLogoCornerGFXEnd:

YellowTitle_PikachuBGGFX:
	INCBIN "gfx/kanto_tw/yellow_title/pikachu_bg.2bpp"
YellowTitle_PikachuBGGFXEnd:

YellowTitle_PikachuOBGFX:
	INCBIN "gfx/kanto_tw/yellow_title/pikachu_ob.2bpp"
YellowTitle_PikachuOBGFXEnd:
