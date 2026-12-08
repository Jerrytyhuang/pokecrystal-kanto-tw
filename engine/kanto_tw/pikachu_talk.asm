; Talking to the follower Pikachu, Yellow style.
; Our own engine for the data converted from pret/pokeyellow (data/pikachu_tw/*):
;  - the emotion is picked from mood (wTWPikaMood, not saved) and happiness (the
;    Crystal MON_HAPPINESS byte of the starter, so saves stay standard);
;  - each emotion is a Crystal event script (emote bubble, hop/turn, voice clip, picture);
;  - the picture box runs Yellow's pic-animation scripts (BG tile tracks);
;  - voice clips are Yellow's 1-bit PCM, played only for the player's own Pikachu.

INCLUDE "constants/pikachu_tw_constants.asm"

DEF PIKAPIC_X EQU 7 ; picture origin inside the box at (6,5)-(12,11)
DEF PIKAPIC_Y EQU 6
DEF PIKAPIC_MAX_TRACKS EQU 3
DEF PIKAPIC_TRACK_SIZE EQU 8

MACRO pikapcm
	setval \1
	callasm PikaScript_PCM
ENDM

MACRO pikapic
	setval \1
	callasm PikaScript_Pic
ENDM

MACRO pikahop
	setval \1
	callasm PikaScript_Hop
ENDM

MACRO pikaturn
	setval \1
	callasm PikaScript_Turn
ENDM

INCLUDE "data/pikachu_tw/pikapic.asm"
DEF NUM_PIKAPIC_ANIMS EQU (PikaPicAnimScript_Blink3_id - PikaPicAnimPointers) / 2 + 1
DEF NUM_PIKAPIC_FRAMESETS EQU (PikaPicAnimBGFrames_35_id - PikaPicAnimBGFramesPointers) / 2 + 1

INCLUDE "data/pikachu_tw/emotions.asm"

FollowerPikachuScriptMain::
	faceplayer
	callasm SelectPikachuEmotion ; calls the chosen emotion script (returns on its `end`)
	callasm RestoreFollowerMovement
	end

RestoreFollowerMovement:
; Talking to an object resets its movement to the map object's (standing); make the
; follower follow again (otherwise it stays behind and its sprite slot goes stale).
	ld a, [wObjectFollow_Follower]
	cp -1
	ret z
	call GetObjectStruct
	ld hl, OBJECT_MOVEMENT_TYPE
	add hl, bc
	ld [hl], SPRITEMOVEDATA_FOLLOWING
	ld hl, OBJECT_STEP_TYPE
	add hl, bc
	ld [hl], STEP_TYPE_RESET
	ret

SelectPikachuEmotion:
	call InitPikachuMood
	call FindOwnPikachuInParty
	ld a, PIKAEMOTION_BLINK
	jr nc, .go
	ld bc, MON_STATUS
	add hl, bc
	ld a, [hl]
	and SLP_MASK
	ld a, PIKAEMOTION_SLEEP
	jr nz, .go
	ld a, [hl]
	and a
	ld a, PIKAEMOTION_CRY
	jr nz, .go
	call PikachuMapSpecificEmotion
	jr c, .go
	ld bc, MON_HAPPINESS - MON_STATUS
	add hl, bc
	ld a, [hl]
	call GetPikachuMoodEmotion
.go
	ld e, a
	ld d, 0
	ld hl, PikachuEmotionScripts
	add hl, de
	add hl, de
	ld a, [hli]
	ld d, [hl]
	ld e, a
	; like the script engine's ScriptCall: push the current position, jump to de
	ld hl, wScriptStackSize
	ld a, [hl]
	inc [hl]
	ld c, a
	ld b, 0
	ld hl, wScriptStack
	add hl, bc
	add hl, bc
	add hl, bc
	ld a, [wScriptBank]
	ld [hli], a
	ld a, [wScriptPos]
	ld [hli], a
	ld a, [wScriptPos + 1]
	ld [hl], a
	ld a, e
	ld [wScriptPos], a
	ld a, d
	ld [wScriptPos + 1], a
	ret

PikachuMapSpecificEmotion:
; carry + a = emotion for maps where Yellow's Pikachu reacts specially
; (Yellow MapSpecificPikachuExpression / BillsHouse_CheckPikachuEmotion).
	push hl
	ld a, [wMapGroup]
	ld b, a
	ld a, [wMapNumber]
	ld c, a
	ld a, b
	cp GROUP_BILLS_HOUSE
	jr nz, .not_bill
	ld a, c
	cp MAP_BILLS_HOUSE
	jr nz, .not_bill
	ld de, EVENT_HELPED_BILL_G1
	call .check
	ld a, PIKAEMOTION_CONFUSED
	jr z, .found
	ld de, EVENT_GOT_SS_TICKET_G1
	call .check
	ld a, PIKAEMOTION_CONFUSED3
	jr z, .found
	ld a, PIKAEMOTION_CONFUSED2
	jr .found
.not_bill
	ld hl, .Maps
.loop
	ld a, [hli]
	cp -1
	jr z, .none
	cp b
	jr nz, .next
	ld a, [hl]
	cp c
	jr nz, .next
	inc hl
	ld a, [hl]
.found
	pop hl
	scf
	ret
.next
	inc hl
	inc hl
	jr .loop
.none
	pop hl
	and a
	ret

.check:
; z if event de is not set
	push bc
	ld b, CHECK_FLAG
	call EventFlagAction
	pop bc
	ld a, c
	and a
	ret

.Maps:
	db GROUP_POKEMON_FAN_CLUB, MAP_POKEMON_FAN_CLUB, PIKAEMOTION_JOY2
	db GROUP_PEWTER_POKECENTER_1F, MAP_PEWTER_POKECENTER_1F, PIKAEMOTION_WAKEUP
	db GROUP_POKEMON_TOWER_1F_G1, MAP_POKEMON_TOWER_1F_G1, PIKAEMOTION_SCARED
	db GROUP_POKEMON_TOWER_2F_G1, MAP_POKEMON_TOWER_2F_G1, PIKAEMOTION_SCARED
	db GROUP_POKEMON_TOWER_3F_G1, MAP_POKEMON_TOWER_3F_G1, PIKAEMOTION_SCARED
	db GROUP_POKEMON_TOWER_4F_G1, MAP_POKEMON_TOWER_4F_G1, PIKAEMOTION_SCARED
	db GROUP_POKEMON_TOWER_5F_G1, MAP_POKEMON_TOWER_5F_G1, PIKAEMOTION_SCARED
	db GROUP_POKEMON_TOWER_6F_G1, MAP_POKEMON_TOWER_6F_G1, PIKAEMOTION_SCARED
	db GROUP_POKEMON_TOWER_7F_G1, MAP_POKEMON_TOWER_7F_G1, PIKAEMOTION_SCARED
	db -1

GetPikachuMoodEmotion:
; a = happiness. Yellow's GetPikaPicAnimationScriptIndex.
	ld d, a
	push de
	ld hl, PikachuMoodLookupTable
	ld a, [wTWPikaMood]
	ld d, a
.get_mood_param
	ld a, [hli]
	inc hl
	cp d
	jr c, .get_mood_param
	dec hl
	ld e, [hl]
	pop af ; a = happiness (was d)
	ld d, a
	ld hl, PikaPicAnimationScriptPointerLookupTable
	ld bc, 6
.get_happiness_param
	ld a, [hl]
	cp d
	jr nc, .got
	add hl, bc
	jr .get_happiness_param
.got
	ld d, 0
	add hl, de
	ld a, [hl]
	ret

FindOwnPikachuInParty::
; carry + hl = party struct of the player's own Pikachu (alive), a = index
	ld a, [wPartyCount]
	and a
	ret z
	ld c, a
	xor a
.loop
	push af
	push bc
	call IsOwnPikachu
	pop bc
	jr c, .found
	pop af
	inc a
	dec c
	jr nz, .loop
	and a
	ret
.found
	pop af
	scf
	ret

InitPikachuMood:
	ld a, [wTWPikaMood]
	and a
	ret nz
	ld a, $80
	ld [wTWPikaMood], a
	ret

PikachuMoodOnHappiness::
; c = HAPPINESS_* action on wCurPartyMon (Yellow's PikachuMoods targets)
	ld a, c
	cp NUM_PIKA_MOOD_ACTIONS + 1
	ret nc
	push bc
	ld a, [wCurPartyMon]
	call IsOwnPikachu
	pop bc
	ret nc
	ld b, 0
	ld hl, PikachuMoodTargets - 1
	add hl, bc
	ld b, [hl]
	; fallthrough
SetPikachuMoodTarget:
; b = target mood: above $80 only raises, below $80 only lowers, $80 = no change
	call InitPikachuMood
	ld a, b
	cp $80
	ret z
	ld a, [wTWPikaMood]
	jr c, .lower
	cp b
	ret nc
	jr .set
.lower
	cp b
	ret c
.set
	ld a, b
	ld [wTWPikaMood], a
	ret

PikachuMoodTargets:
	db $8a ; HAPPINESS_GAINLEVEL
	db $83 ; HAPPINESS_USEDITEM
	db $80 ; HAPPINESS_USEDXITEM
	db $80 ; HAPPINESS_GYMBATTLE
	db $94 ; HAPPINESS_LEARNMOVE
	db $6c ; HAPPINESS_FAINTED
	db $62 ; HAPPINESS_POISONFAINT
	db $6c ; HAPPINESS_BEATENBYSTRONGFOE
DEF NUM_PIKA_MOOD_ACTIONS EQU 8

PikachuMoodAfterBattle::
; Yellow: after a battle the starter's mood is at least $82
	call FindOwnPikachuInParty
	ret nc
	call InitPikachuMood
	ld a, [wTWPikaMood]
	cp $82
	ret nc
	ld a, $82
	ld [wTWPikaMood], a
	ret

; ---------------------------------------------------------------- script helpers

PikaScript_PCM:
	ld a, [wScriptVar]
	ld e, a
	jp PlayOwnPikachuPCM

PikaScript_Hop:
	call GetLastTalkedStruct
	ret c
	ld a, [wScriptVar]
	and a
	ld hl, .Fast
	jr z, .go
	ld hl, .Slow
.go
	ld d, 2
.hop
	push hl
.frame
	ld a, [hli]
	cp $7f
	jr z, .hop_done
	push hl
	ld hl, OBJECT_SPRITE_Y_OFFSET
	add hl, bc
	ld [hl], a
	push bc
	push de
	call UpdateSprites
	call DelayFrame
	pop de
	pop bc
	pop hl
	jr .frame
.hop_done
	pop hl
	dec d
	jr nz, .hop
	ld hl, OBJECT_SPRITE_Y_OFFSET
	add hl, bc
	ld [hl], 0
	jp UpdateSprites

.Fast: ; 8 frames
	db -2, -4, -5, -6, -6, -5, -4, -2, 0, $7f
.Slow: ; 16 frames
	db -1, -2, -2, -3, -3, -4, -4, -4, -4, -4, -3, -3, -2, -2, -1, 0, $7f

PikaScript_Turn:
; wScriptVar 1 = turn to the side, 2 = turn away from the player
	call GetLastTalkedStruct
	ret c
	call GetSpriteDirection
	ld e, a
	ld a, [wScriptVar]
	cp 2
	ld a, e
	jr z, .away
	xor %1000
	jr .set
.away
	xor %0100
.set
	call SetSpriteDirection
	call UpdateSprites
	ld c, 30
	jp DelayFrames

GetLastTalkedStruct:
; bc = object struct of the last talked object; carry if it has none
	ldh a, [hLastTalked]
	call GetMapObject
	ld hl, MAPOBJECT_OBJECT_STRUCT_ID
	add hl, bc
	ld a, [hl]
	cp -1
	scf
	ret z
	call GetObjectStruct
	and a
	ret

; ---------------------------------------------------------------- voice clips

BattleSendOutCry::
; bc = party mon being sent out. Own Pikachu: Yellow clip 11 (37 if asleep);
; others: Crystal's cry unless fainted/frozen/asleep.
	ld a, [wCurBattleMon]
	call IsOwnPikachu
	jr nc, .normal
	ld bc, MON_STATUS
	add hl, bc
	ld a, [hl]
	and SLP_MASK
	ld e, 11
	jr z, .play
	ld e, 37
.play
	jp PlayOwnPikachuPCM
.normal
	farcall CheckFaintedFrzSlp
	ret c
	ld a, $f0
	ld [wCryTracks], a
	ld a, [wCurPartySpecies]
	jp PlayStereoCry

BattleFaintCry::
	ld a, [wCurBattleMon]
	call IsOwnPikachu
	ld e, 4
	jp c, PlayOwnPikachuPCM
	ld a, $f0
	ld [wCryTracks], a
	ld a, [wBattleMonSpecies]
	jp PlayStereoCry

PlayOwnPikachuPCM::
; e = Yellow cry number (1-41)
	ld a, e
	cp NUM_PIKACHU_PCM
	ret nc
	ld d, 0
	ld hl, PikachuPCMPointers
	add hl, de
	add hl, de
	add hl, de
	ld a, BANK(PikachuPCMPointers)
	call GetFarByte
	and a
	ret z
	push af
	inc hl
	ld a, BANK(PikachuPCMPointers)
	call GetFarWord
	pop af
	ld b, a
	push bc
	push hl
	call WaitSFX
	pop hl
	pop bc
	di
	ldh a, [rNR50]
	push af
	ldh a, [rNR51]
	push af
	push hl
	add sp, -16 ; saved wave pattern
	ld hl, sp+0
	ld a, $80
	ldh [rNR52], a
	ld a, $77
	ldh [rNR50], a
	xor a
	ldh [rNR30], a
	ld de, AUD3WAVERAM
.save
	ld a, [de]
	ld [hli], a
	ld a, $ff
	ld [de], a
	inc e
	ld a, e
	cp LOW(AUD3WAVERAM + 16)
	jr nz, .save
	ld a, $80
	ldh [rNR30], a
	ldh a, [rNR51]
	or $44
	ldh [rNR51], a
	ld a, $ff
	ldh [rNR31], a
	ld a, $20
	ldh [rNR32], a
	ld a, $ff
	ldh [rNR33], a
	ld a, $87
	ldh [rNR34], a
	ld hl, sp+16
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call PlayPikachuPCMClip
	xor a
	ldh [rNR30], a
	ld hl, sp+0
	ld de, AUD3WAVERAM
.restore
	ld a, [hli]
	ld [de], a
	inc e
	ld a, e
	cp LOW(AUD3WAVERAM + 16)
	jr nz, .restore
	ld a, $80
	ldh [rNR30], a
	add sp, 16
	pop hl
	pop af
	ldh [rNR51], a
	pop af
	ldh [rNR50], a
	reti

; ---------------------------------------------------------------- picture box

PikaScript_Pic:
	ld a, [wScriptVar]
RunPikachuPic::
; a = PIKAPIC_* animation
	cp NUM_PIKAPIC_ANIMS
	jr c, .ok
	xor a
.ok
	push af
	ld hl, wPikaPicState
	ld bc, wPikaPicStateEnd - wPikaPicState
	xor a
	call ByteFill
	ld a, 100
	ld [wPikaPicTimer], a
	pop af
	ld e, a
	ld d, 0
	ld hl, PikaPicAnimPointers
	add hl, de
	add hl, de
	ld a, [hli]
	ld [wPikaPicPointer], a
	ld a, [hl]
	ld [wPikaPicPointer + 1], a

	; like OpenText (anchors the BG map, drops the map name sign), minus the speech box
	call ClearWindowData
	farcall ReanchorBGMap_NoOAMUpdate
	call PikaPicSaveBackground
	ld hl, PikaPicMenuHeader
	call CopyMenuHeader
	call MenuBox
	call PikaPicLoadPalette
	call HDMATransferTilemapAndAttrmap_Menu ; text-mode BG transfer, as OpenText does
	ld a, $90 ; show BG map 0 again (LoadFonts_NoOAMUpdate does this in OpenText)
	ldh [hWY], a
	call UpdateSprites
	xor a
	ldh [hBGMapMode], a
.loop
	call PikaPicRunSetupScript
	call PikaPicAnimateTracks
	ld a, 1
	ldh [hBGMapMode], a
	ld c, 3
	call DelayFrames
	call PikaPicTick
	jr nz, .done
	call GetJoypad
	ldh a, [hJoyPressed]
	and A_BUTTON | B_BUTTON
	jr z, .loop
.done
	xor a
	ldh [hBGMapMode], a
	jp PikaPicRestoreBackground

PikaPicMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 6, 5, 12, 11
	dw NULL
	db 1 ; default option

PikaPicLoadPalette:
; Yellow's PAL_PIKACHU_PORTRAIT in BG palette 7 for the whole box
	ldh a, [rWBK]
	push af
	ld a, BANK(wBGPals1)
	ldh [rWBK], a
	ld hl, PikaPortraitPalette
	ld de, wBGPals2 + PAL_BG_TEXT palettes
	ld bc, 1 palettes
	call CopyBytes
	pop af
	ldh [rWBK], a
	hlcoord PIKAPIC_X - 1, PIKAPIC_Y - 1, wAttrmap
	ld b, 7
.row
	push hl
	ld c, 7
.col
	ld a, PAL_BG_TEXT
	ld [hli], a
	dec c
	jr nz, .col
	pop hl
	ld de, SCREEN_WIDTH
	add hl, de
	dec b
	jr nz, .row
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

PikaPortraitPalette:
	RGB 31, 31, 30
	RGB 28, 23, 09
	RGB 18, 14, 10
	RGB 06, 06, 06

PikaPicSaveBackground:
	ldh a, [rWBK]
	push af
	ld a, BANK(wBGPals2)
	ldh [rWBK], a
	ld hl, wBGPals2 + PAL_BG_TEXT palettes
	ld de, wPikaPicSavedPal
	ld bc, 1 palettes
	call CopyBytes
	pop af
	ldh [rWBK], a
	ret

PikaPicRestoreBackground:
	ldh a, [rWBK]
	push af
	ld a, BANK(wBGPals2)
	ldh [rWBK], a
	ld hl, wPikaPicSavedPal
	ld de, wBGPals2 + PAL_BG_TEXT palettes
	ld bc, 1 palettes
	call CopyBytes
	pop af
	ldh [rWBK], a
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	call LoadStandardFont ; the picture used the glyph ring tiles
	jp CloseText ; back to the overworld BG map, sprites and font

PikaPicTick:
; nz when the duration has run out
	ld hl, wPikaPicTimer
	dec [hl]
	jr nz, .no
	inc hl
	ld a, [hl]
	and a
	jr z, .expired
	dec [hl]
.no
	xor a
	ret
.expired
	inc a
	ret

PikaPicGetByte:
	push hl
	ld hl, wPikaPicPointer
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, [hli]
	push af
	ld a, l
	ld [wPikaPicPointer], a
	ld a, h
	ld [wPikaPicPointer + 1], a
	pop af
	pop hl
	ret

PikaPicRunSetupScript:
	ld a, [wPikaPicDelay]
	and a
	jr z, .run
	dec a
	ld [wPikaPicDelay], a
	ret
.run
	xor a
	ld [wPikaPicSetupDone], a
.loop
	call PikaPicGetByte
	cp NUM_PIKAPIC_COMMANDS
	jr c, .valid
	xor a
.valid
	ld e, a
	ld d, 0
	ld hl, .Commands
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call _hl_
	ld a, [wPikaPicSetupDone]
	and a
	jr z, .loop
	ret

.Commands:
	dw PikaPicCmd_Nop          ; 00
	dw PikaPicCmd_WriteByte    ; 01
	dw PikaPicCmd_LoadGFX      ; 02
	dw PikaPicCmd_Animation    ; 03
	dw PikaPicCmd_Nop          ; 04
	dw PikaPicCmd_Nop          ; 05
	dw PikaPicCmd_DeleteObject ; 06
	dw PikaPicCmd_Nop          ; 07
	dw PikaPicCmd_Nop          ; 08
	dw PikaPicCmd_Jump         ; 09
	dw PikaPicCmd_SetDuration  ; 0a
	dw PikaPicCmd_Cry          ; 0b
	dw PikaPicCmd_Thunderbolt  ; 0c
	dw PikaPicCmd_WaitBGMap    ; 0d
	dw PikaPicCmd_Ret          ; 0e

PikaPicCmd_Nop:
	ret

PikaPicCmd_WriteByte:
	call PikaPicGetByte
	ld [wPikaPicDelay], a
	ret

PikaPicCmd_Ret:
	ld a, 1
	ld [wPikaPicTimer], a
	xor a
	ld [wPikaPicTimer + 1], a
PikaPicCmd_WaitBGMap:
	ld a, $ff
	ld [wPikaPicSetupDone], a
	ret

PikaPicCmd_Jump:
	call PikaPicGetByte
	ld e, a
	call PikaPicGetByte
	ld [wPikaPicPointer + 1], a
	ld a, e
	ld [wPikaPicPointer], a
	ret

PikaPicCmd_SetDuration:
	call PikaPicGetByte
	ld [wPikaPicTimer], a
	call PikaPicGetByte
	ld [wPikaPicTimer + 1], a
	ret

PikaPicCmd_Cry:
	call PikaPicGetByte
	cp $ff
	ret z
	ld e, a
	jp PlayOwnPikachuPCM

PikaPicCmd_Thunderbolt:
	ld de, SFX_THUNDER
	call PlaySFX
	jp WaitSFX

PikaPicCmd_LoadGFX:
	call PikaPicGetByte
	ld d, a ; graphic id
	ld e, a
	push de
	ld d, 0
	ld hl, PikaPicAnimGFXHeaders
	add hl, de
	add hl, de
	add hl, de
	add hl, de
	pop de
	ld a, [hli] ; tiles
	and a
	ret z
	ld c, a
	; already loaded?
	push hl
	ld hl, wPikaPicUsedGFX
	ld b, 5
.find
	ld a, [hl]
	and a
	jr z, .free
	cp d
	jr z, .loaded
	inc hl
	inc hl
	dec b
	jr nz, .find
.loaded
	pop hl
	ret
.free
	ld [hl], d
	inc hl
	ld a, [wPikaPicUsedCount]
	ld e, a
	add $80
	ld [hl], a
	ld a, e
	add c
	cp $81
	jr nc, .loaded ; no room
	ld [wPikaPicUsedCount], a
	pop hl
	ld a, [hli]
	ld b, a ; bank
	ld a, [hli]
	ld h, [hl]
	ld l, a
	push hl
	; destination = vTiles1 + count tiles
	ld l, e
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, hl
	ld de, vTiles1
	add hl, de
	pop de
	jp Get2bpp

PikaPicCmd_Animation:
	ld hl, wPikaPicTracks
	ld de, PIKAPIC_TRACK_SIZE
	ld c, PIKAPIC_MAX_TRACKS
.find
	ld a, [hl]
	and a
	jr z, .found
	add hl, de
	dec c
	jr nz, .find
	; no free track: skip the 5 parameter bytes
	ld c, 5
.skip
	call PikaPicGetByte
	dec c
	jr nz, .skip
	ret
.found
	ld a, [wPikaPicTrackCount]
	inc a
	ld [wPikaPicTrackCount], a
	ld [hli], a          ; 0: id
	call PikaPicGetByte
	ld [hli], a          ; 1: frame list
	call PikaPicGetByte  ; (unused byte)
	xor a
	ld [hli], a          ; 2: frame index
	ld [hli], a          ; 3: frame timer
	call PikaPicGetByte
	ld [hli], a          ; 4: tile offset
	call PikaPicGetByte
	ld [hli], a          ; 5: x offset
	call PikaPicGetByte
	ld [hli], a          ; 6: y offset
	ret

PikaPicCmd_DeleteObject:
	call PikaPicGetByte
	ld b, a
	ld hl, wPikaPicTracks
	ld de, PIKAPIC_TRACK_SIZE
	ld c, PIKAPIC_MAX_TRACKS
.find
	ld a, [hl]
	cp b
	jr z, .delete
	add hl, de
	dec c
	jr nz, .find
	ret
.delete
	ld [hl], 0
	ret

PikaPicAnimateTracks:
	ld hl, wPikaPicTracks
	ld c, PIKAPIC_MAX_TRACKS
.loop
	ld a, [hl]
	and a
	jr z, .next
	push hl
	push bc
	inc hl
	call PikaPicAnimateTrack
	pop bc
	pop hl
.next
	ld de, PIKAPIC_TRACK_SIZE
	add hl, de
	dec c
	jr nz, .loop
	ret

PikaPicAnimateTrack:
; hl = track + 1 (frame list, frame index, timer, tile offset, x, y)
	push hl
	ld a, [hli]
	cp NUM_PIKAPIC_FRAMESETS
	jr c, .ok
	ld a, 4
.ok
	ld e, a
	ld d, 0
	ld a, [hl] ; frame index
	push af
	ld hl, PikaPicAnimBGFramesPointers
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	pop af
	ld e, a
	add hl, de
	add hl, de
	ld a, [hli] ; tilemap
	cp $e0
	jr nz, .frame
	; end of list: restart
	pop hl
	inc hl
	xor a
	ld [hli], a
	ld [hld], a
	dec hl
	jr PikaPicAnimateTrack
.frame
	ld b, [hl] ; duration
	pop hl
	push hl
	push bc
	call PikaPicDrawTilemap
	pop bc
	pop hl
	ld a, b
	and a
	ret z ; lasts forever
	inc hl
	inc hl ; timer
	inc [hl]
	ld a, [hl]
	cp b
	ret nz
	ld [hl], 0
	dec hl
	inc [hl]
	ret

PikaPicDrawTilemap:
; a = tilemap id (0 = none), hl = track + 1
	and a
	ret z
	ld e, a
	ld d, 0
	inc hl
	inc hl
	inc hl
	ld a, [hli] ; tile offset
	ld [wPikaPicCurTileOffset], a
	ld a, [hli] ; x
	ld c, a
	ld a, [hl] ; y
	ld b, a
	push bc
	ld hl, PikaPicTilemapPointers
	add hl, de
	add hl, de
	ld a, [hli]
	ld d, [hl]
	ld e, a
	pop bc
	; hl = wTilemap + (PIKAPIC_Y + y) * SCREEN_WIDTH + PIKAPIC_X + x
	ld a, b
	add PIKAPIC_Y
	push de
	ld hl, wTilemap
	ld de, SCREEN_WIDTH
	and a
	jr z, .gotrow
.rowloop
	add hl, de
	dec a
	jr nz, .rowloop
.gotrow
	ld a, c
	add PIKAPIC_X
	ld e, a
	ld d, 0
	add hl, de
	pop de
	ld a, [de] ; rows
	ld c, a
	inc de
	ld a, [de] ; columns
	ld b, a
	inc de
.row
	push bc
	push hl
.col
	ld a, [de]
	inc de
	cp $ff
	jr z, .skip
	push bc
	ld b, a
	ld a, [wPikaPicCurTileOffset]
	add b
	pop bc
	ld [hl], a
.skip
	inc hl
	dec b
	jr nz, .col
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop bc
	dec c
	jr nz, .row
	ret

