; Converted from pret/pokeyellow data/pikachu/*.asm by tools-tw/import_pikachu_yellow.py.
; Interpreted by engine/kanto_tw/pikachu_talk.asm.

MACRO pikapicgfx
	IF STRCMP("\2", "NULL") == 0
		db 0, 0
		dw 0
	ELSE
\2_id::
		db \1
		dba \2
	ENDC
ENDM

MACRO dpikapic
	db (\1_id - PikaPicAnimPointers) / 2
ENDM

	const_def
	const pikapic_nop_command
	const pikapic_writebyte_command
	const pikapic_loadgfx_command
	const pikapic_animation_command
	const pikapic_nop4_command
	const pikapic_nop5_command
	const pikapic_deleteobject_command
	const pikapic_nop7_command
	const pikapic_nop8_command
	const pikapic_jump_command
	const pikapic_setduration_command
	const pikapic_cry_command
	const pikapic_thunderbolt_command
	const pikapic_waitbgmap_command
	const pikapic_ret_command
DEF NUM_PIKAPIC_COMMANDS EQU const_value

MACRO pikapic_writebyte
	db pikapic_writebyte_command, \1
ENDM
MACRO pikapic_loadgfx
	db pikapic_loadgfx_command
	db (\1_id - PikaPicAnimGFXHeaders) / 4
ENDM
MACRO pikapic_animation
	db pikapic_animation_command
	db (\1_id - PikaPicAnimBGFramesPointers) / 2
	db 0, \2, \3, \4
ENDM
MACRO pikapic_jump
	db pikapic_jump_command
	dw \1
ENDM
MACRO pikapic_setduration
	db pikapic_setduration_command
	dw \1
ENDM
MACRO pikapic_cry
	db pikapic_cry_command
	IF _NARG == 0
		db $ff
	ELSE
		db \1
	ENDC
ENDM
MACRO pikapic_thunderbolt
	db pikapic_thunderbolt_command
ENDM
MACRO pikapic_waitbgmap
	db pikapic_waitbgmap_command
ENDM
MACRO pikapic_ret
	db pikapic_ret_command
ENDM
MACRO pikapic_looptofinish
.loop\@
	pikapic_waitbgmap
	pikapic_jump .loop\@
ENDM

MACRO pikapic_def
\1_id:
	dw \1
ENDM

PikaPicAnimPointers:
	pikapic_def PikaPicAnimScript_Blink1        ; 00, unused
	pikapic_def PikaPicAnimScript_Blink2        ; 01
	pikapic_def PikaPicAnimScript_Excited       ; 02
	pikapic_def PikaPicAnimScript_EarTwitch     ; 03
	pikapic_def PikaPicAnimScript_Happy         ; 04
	pikapic_def PikaPicAnimScript_Sad           ; 05
	pikapic_def PikaPicAnimScript_SideBlink     ; 06
	pikapic_def PikaPicAnimScript_Jump          ; 07
	pikapic_def PikaPicAnimScript_Smile         ; 08
	pikapic_def PikaPicAnimScript_BackTurn      ; 09
	pikapic_def PikaPicAnimScript_Joy           ; 0a
	pikapic_def PikaPicAnimScript_Sleep         ; 0b
	pikapic_def PikaPicAnimScript_Bored         ; 0c
	pikapic_def PikaPicAnimScript_Side          ; 0d
	pikapic_def PikaPicAnimScript_AngryBolt     ; 0e
	pikapic_def PikaPicAnimScript_FistPump      ; 0f
	pikapic_def PikaPicAnimScript_Heart         ; 10
	pikapic_def PikaPicAnimScript_Mad           ; 11
	pikapic_def PikaPicAnimScript_Wink          ; 12
	pikapic_def PikaPicAnimScript_2Hearts       ; 13
	pikapic_def PikaPicAnimScript_Love          ; 14
	pikapic_def PikaPicAnimScript_Bucket        ; 15
	pikapic_def PikaPicAnimScript_Scared        ; 16
	pikapic_def PikaPicAnimScript_Confused      ; 17
	pikapic_def PikaPicAnimScript_HeadShake     ; 18
	pikapic_def PikaPicAnimScript_Lightning     ; 19
	pikapic_def PikaPicAnimScript_WakeUp        ; 1a
	pikapic_def PikaPicAnimScript_Surprised     ; 1b
	pikapic_def PikaPicAnimScript_Cry           ; 1c
	pikapic_def PikaPicAnimScript_Blink3        ; 1d, unused

PikachuMoodLookupTable:
; First byte: mood threshold
; Second byte: column index in PikaPicAnimationScriptPointerLookupTable
	db  40, 1
	db 127, 2
	db 128, 3
	db 210, 4
	db 255, 5

PikaPicAnimationScriptPointerLookupTable:
; First byte: happiness threshold
; Remaining bytes: loaded based on Pikachu's mood
	db 50
	dpikapic PikaPicAnimScript_AngryBolt
	dpikapic PikaPicAnimScript_AngryBolt
	dpikapic PikaPicAnimScript_SideBlink
	dpikapic PikaPicAnimScript_Side
	dpikapic PikaPicAnimScript_Side

	db 100
	dpikapic PikaPicAnimScript_BackTurn
	dpikapic PikaPicAnimScript_BackTurn
	dpikapic PikaPicAnimScript_Sad
	dpikapic PikaPicAnimScript_Bored
	dpikapic PikaPicAnimScript_Bored

	db 130
	dpikapic PikaPicAnimScript_EarTwitch
	dpikapic PikaPicAnimScript_EarTwitch
	dpikapic PikaPicAnimScript_Blink2
	dpikapic PikaPicAnimScript_Smile
	dpikapic PikaPicAnimScript_Smile

	db 160
	dpikapic PikaPicAnimScript_EarTwitch
	dpikapic PikaPicAnimScript_EarTwitch
	dpikapic PikaPicAnimScript_Happy
	dpikapic PikaPicAnimScript_FistPump
	dpikapic PikaPicAnimScript_FistPump

	db 200
	dpikapic PikaPicAnimScript_Mad
	dpikapic PikaPicAnimScript_Mad
	dpikapic PikaPicAnimScript_Jump
	dpikapic PikaPicAnimScript_Excited
	dpikapic PikaPicAnimScript_Excited

	db 250
	dpikapic PikaPicAnimScript_Mad
	dpikapic PikaPicAnimScript_Mad
	dpikapic PikaPicAnimScript_Heart
	dpikapic PikaPicAnimScript_Joy
	dpikapic PikaPicAnimScript_Joy

	db 255
	dpikapic PikaPicAnimScript_Mad
	dpikapic PikaPicAnimScript_Mad
	dpikapic PikaPicAnimScript_2Hearts
	dpikapic PikaPicAnimScript_Love
	dpikapic PikaPicAnimScript_Love

PikaPicAnimThunderboltPals:
	db 4, %11000000
	db 4, %11100100
	db 4, %11000000
	db 4, %11100100
	db 4, %11000000
	db 4, %11100100
	db 4, %11000000
	db 4, %11100100
	db 4, %11000000
	db 4, %11100100
	db 4, %11000000
	db 4, %11100100
	db 4, %11000000
	db 4, %11100100
	db 4, %11000000
	db 4, %11100100
	db 4, %11000000
	db 4, %11100100
	db 4, %11000000
	db 4, %11100100
	db -1 ; end


PikaPicAnimScript_Blink1:
PikaPicAnimScript_Blink2:
PikaPicAnimScript_Blink3:
	pikapic_setduration 40
	pikapic_loadgfx PikachuBlink1Pic
	pikapic_loadgfx PikachuBlink2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_6, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry 3
	pikapic_looptofinish

PikaPicAnimScript_Excited:
	pikapic_setduration 44
	pikapic_loadgfx PikachuExcited1Pic
	pikapic_loadgfx PikachuExcited2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_7, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_EarTwitch:
	pikapic_setduration 80
	pikapic_loadgfx PikachuEarTwitch1Pic
	pikapic_loadgfx PikachuEarTwitch2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_8, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Happy:
	pikapic_setduration 70
	pikapic_loadgfx PikachuHappy1Pic
	pikapic_loadgfx PikachuHappy2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_9, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Sad:
	pikapic_setduration 32
	pikapic_loadgfx PikachuSad1Pic
	pikapic_loadgfx PikachuSad2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_10, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_SideBlink:
	pikapic_setduration 50
	pikapic_loadgfx PikachuSideBlink1Pic
	pikapic_loadgfx PikachuSideBlink2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_11, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry 38
	pikapic_looptofinish

PikaPicAnimScript_Jump:
	pikapic_setduration 58
	pikapic_loadgfx PikachuJump1Pic
	pikapic_loadgfx PikachuJump2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_12, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Smile:
	pikapic_setduration 44
	pikapic_loadgfx PikachuSmile1Pic
	pikapic_loadgfx PikachuSmile2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_13, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_BackTurn:
	pikapic_setduration 56
	pikapic_loadgfx PikachuBackTurn1Pic
	pikapic_loadgfx PikachuBackTurn2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_14, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Joy:
	pikapic_setduration 56
	pikapic_loadgfx PikachuJoy1Pic
	pikapic_loadgfx PikachuJoy2GFX
	pikapic_loadgfx PikachuJoy3GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_16, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Sleep:
	pikapic_setduration 100
	pikapic_loadgfx PikachuSleep1Pic
	pikapic_loadgfx PikachuSleep2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_17, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Bored:
	pikapic_setduration 50
	pikapic_loadgfx PikachuBored1Pic
	pikapic_loadgfx PikachuBored2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_18, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry 25
	pikapic_looptofinish

PikaPicAnimScript_Side:
	pikapic_setduration 50
	pikapic_loadgfx PikachuSide1Pic
	pikapic_loadgfx PikachuSide2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_19, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_AngryBolt:
	pikapic_setduration 40
	pikapic_loadgfx PikachuAngryBolt1Pic
	pikapic_loadgfx PikachuAngryBolt2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_20, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_FistPump:
	pikapic_setduration 50
	pikapic_loadgfx PikachuFistPump1Pic
	pikapic_loadgfx PikachuFistPump2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_21, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Heart:
	pikapic_setduration 32
	pikapic_loadgfx PikachuHeart1Pic
	pikapic_loadgfx PikachuHeart2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_22, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Mad:
	pikapic_setduration 100
	pikapic_loadgfx PikachuMad1Pic
	pikapic_loadgfx PikachuMad2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_23, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Wink:
	pikapic_setduration 32
	pikapic_loadgfx PikachuWink1GFX
	pikapic_loadgfx PikachuWink2GFX
	pikapic_animation PikaPicAnimBGFrames_5, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_24, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry 18
	pikapic_looptofinish

PikaPicAnimScript_2Hearts:
	pikapic_setduration 44
	pikapic_loadgfx Pikachu2Hearts1Pic
	pikapic_loadgfx Pikachu2Hearts2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_25, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Love:
	pikapic_setduration 50
	pikapic_loadgfx PikachuLove1Pic
	pikapic_loadgfx PikachuLove2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_26, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Bucket:
	pikapic_setduration 40
	pikapic_loadgfx PikachuBucket1Pic
	pikapic_loadgfx PikachuBucket2GFX
	pikapic_loadgfx PikachuBucket3GFX
	pikapic_loadgfx PikachuBucket4GFX
	pikapic_loadgfx PikachuBucket5GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_27, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry 20
	pikapic_looptofinish

PikaPicAnimScript_Scared:
	pikapic_setduration 40
	pikapic_loadgfx PikachuScared1GFX
	pikapic_loadgfx PikachuScared2GFX
	pikapic_animation PikaPicAnimBGFrames_5, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_28, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Confused:
	pikapic_setduration 70
	pikapic_loadgfx PikachuConfused1GFX
	pikapic_loadgfx PikachuConfused2GFX
	pikapic_animation PikaPicAnimBGFrames_5, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_29, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_HeadShake:
	pikapic_setduration 60
	pikapic_loadgfx PikachuHeadShake1GFX
	pikapic_loadgfx PikachuHeadShake2GFX
	pikapic_animation PikaPicAnimBGFrames_5, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_30, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Lightning:
	pikapic_setduration 50
	pikapic_loadgfx PikachuLightning1Pic
	pikapic_loadgfx PikachuLightning2GFX
	pikapic_loadgfx PikachuLightning3GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_31, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_writebyte 13
	pikapic_waitbgmap
	pikapic_thunderbolt
	pikapic_ret

PikaPicAnimScript_Unused2: ; unreferenced
	pikapic_waitbgmap
PikaPicAnimScript_WakeUp:
	pikapic_setduration 100
	pikapic_loadgfx PikachuSleep1Pic
	pikapic_loadgfx PikachuSleep2GFX
	pikapic_loadgfx PikachuWakeUp1GFX
	pikapic_loadgfx PikachuWakeUp2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_32, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Surprised:
	pikapic_setduration 30
	pikapic_loadgfx PikachuSurprised1Pic
	pikapic_loadgfx PikachuSurprised2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_33, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimScript_Cry:
	pikapic_setduration 64
	pikapic_loadgfx PikachuCry1Pic
	pikapic_loadgfx PikachuCry2GFX
	pikapic_animation PikaPicAnimBGFrames_4, $80, $0, $0
	pikapic_animation PikaPicAnimBGFrames_34, $99, $0, $0
	pikapic_waitbgmap
	pikapic_cry
	pikapic_looptofinish

PikaPicAnimGFXHeaders:
	pikapicgfx 0, NULL
	pikapicgfx 25, PikachuBlink1Pic
	pikapicgfx 5, PikachuBlink2GFX
	pikapicgfx 25, PikachuExcited1Pic
	pikapicgfx 10, PikachuExcited2GFX
	pikapicgfx 25, PikachuEarTwitch1Pic
	pikapicgfx 6, PikachuEarTwitch2GFX
	pikapicgfx 25, PikachuHappy1Pic
	pikapicgfx 20, PikachuHappy2GFX
	pikapicgfx 25, PikachuSad1Pic
	pikapicgfx 4, PikachuSad2GFX
	pikapicgfx 25, PikachuSideBlink1Pic
	pikapicgfx 4, PikachuSideBlink2GFX
	pikapicgfx 25, PikachuJump1Pic
	pikapicgfx 25, PikachuJump2GFX
	pikapicgfx 25, PikachuSmile1Pic
	pikapicgfx 10, PikachuSmile2GFX
	pikapicgfx 25, PikachuBackTurn1Pic
	pikapicgfx 6, PikachuBackTurn2GFX
	pikapicgfx 25, PikachuJoy1Pic
	pikapicgfx 25, PikachuJoy2GFX
	pikapicgfx 25, PikachuJoy3GFX
	pikapicgfx 25, PikachuSleep1Pic
	pikapicgfx 25, PikachuSleep2GFX
	pikapicgfx 25, PikachuBored1Pic
	pikapicgfx 25, PikachuBored2GFX
	pikapicgfx 25, PikachuSide1Pic
	pikapicgfx 25, PikachuSide2GFX
	pikapicgfx 25, PikachuAngryBolt1Pic
	pikapicgfx 25, PikachuAngryBolt2GFX
	pikapicgfx 25, PikachuFistPump1Pic
	pikapicgfx 25, PikachuFistPump2GFX
	pikapicgfx 25, PikachuHeart1Pic
	pikapicgfx 25, PikachuHeart2GFX
	pikapicgfx 25, PikachuMad1Pic
	pikapicgfx 25, PikachuMad2GFX
	pikapicgfx 25, PikachuWink1GFX
	pikapicgfx 25, PikachuWink2GFX
	pikapicgfx 25, Pikachu2Hearts1Pic
	pikapicgfx 25, Pikachu2Hearts2GFX
	pikapicgfx 25, PikachuLove1Pic
	pikapicgfx 25, PikachuLove2GFX
	pikapicgfx 25, PikachuBucket1Pic
	pikapicgfx 25, PikachuBucket2GFX
	pikapicgfx 25, PikachuBucket3GFX
	pikapicgfx 25, PikachuBucket4GFX
	pikapicgfx 25, PikachuBucket5GFX
	pikapicgfx 25, PikachuScared1GFX
	pikapicgfx 25, PikachuScared2GFX
	pikapicgfx 25, PikachuConfused1GFX
	pikapicgfx 25, PikachuConfused2GFX
	pikapicgfx 25, PikachuHeadShake1GFX
	pikapicgfx 25, PikachuHeadShake2GFX
	pikapicgfx 25, PikachuLightning1Pic
	pikapicgfx 25, PikachuLightning2GFX
	pikapicgfx 25, PikachuLightning3GFX
	pikapicgfx 25, PikachuWakeUp1GFX
	pikapicgfx 25, PikachuWakeUp2GFX
	pikapicgfx 25, PikachuSurprised1Pic
	pikapicgfx 25, PikachuSurprised2GFX
	pikapicgfx 25, PikachuCry1Pic
	pikapicgfx 25, PikachuCry2GFX
	pikapicgfx 0, NULL

MACRO pikaanim_def
\1_id:
	dw \1
ENDM

PikaPicAnimBGFramesPointers:
	pikaanim_def PikaPicAnimBGFrames_0 ; 00
	pikaanim_def PikaPicAnimBGFrames_1 ; 01
	pikaanim_def PikaPicAnimBGFrames_2 ; 02
	pikaanim_def PikaPicAnimBGFrames_3 ; 03
	pikaanim_def PikaPicAnimBGFrames_4 ; 04
	pikaanim_def PikaPicAnimBGFrames_5 ; 05
	pikaanim_def PikaPicAnimBGFrames_6 ; 06
	pikaanim_def PikaPicAnimBGFrames_7 ; 07
	pikaanim_def PikaPicAnimBGFrames_8 ; 08
	pikaanim_def PikaPicAnimBGFrames_9 ; 09
	pikaanim_def PikaPicAnimBGFrames_10 ; 0a
	pikaanim_def PikaPicAnimBGFrames_11 ; 0b
	pikaanim_def PikaPicAnimBGFrames_12 ; 0c
	pikaanim_def PikaPicAnimBGFrames_13 ; 0d
	pikaanim_def PikaPicAnimBGFrames_14 ; 0e
	pikaanim_def PikaPicAnimBGFrames_15 ; 0f
	pikaanim_def PikaPicAnimBGFrames_16 ; 10
	pikaanim_def PikaPicAnimBGFrames_17 ; 11
	pikaanim_def PikaPicAnimBGFrames_18 ; 12
	pikaanim_def PikaPicAnimBGFrames_19 ; 13
	pikaanim_def PikaPicAnimBGFrames_20 ; 14
	pikaanim_def PikaPicAnimBGFrames_21 ; 15
	pikaanim_def PikaPicAnimBGFrames_22 ; 16
	pikaanim_def PikaPicAnimBGFrames_23 ; 17
	pikaanim_def PikaPicAnimBGFrames_24 ; 18
	pikaanim_def PikaPicAnimBGFrames_25 ; 19
	pikaanim_def PikaPicAnimBGFrames_26 ; 1a
	pikaanim_def PikaPicAnimBGFrames_27 ; 1b
	pikaanim_def PikaPicAnimBGFrames_28 ; 1c
	pikaanim_def PikaPicAnimBGFrames_29 ; 1d
	pikaanim_def PikaPicAnimBGFrames_30 ; 1e
	pikaanim_def PikaPicAnimBGFrames_31 ; 1f
	pikaanim_def PikaPicAnimBGFrames_32 ; 20
	pikaanim_def PikaPicAnimBGFrames_33 ; 21
	pikaanim_def PikaPicAnimBGFrames_34 ; 22
	pikaanim_def PikaPicAnimBGFrames_35 ; 23

MACRO pikaframe
	db (\1_id - PikaPicTilemapPointers) / 2, \2
ENDM

DEF pikaframedelay EQUS "db 0,"
DEF pikaframeend EQUS "db $e0"

PikaPicAnimBGFrames_0:
PikaPicAnimBGFrames_1:
	; Tilemap idx, duration
	pikaframe PikaAnimTilemap_1,   20
	pikaframe PikaAnimTilemap_7,    2
	pikaframe PikaAnimTilemap_1,    1
	pikaframe PikaAnimTilemap_7,    2
	pikaframe PikaAnimTilemap_1,    1
	pikaframe PikaAnimTilemap_7,    8
	pikaframeend

PikaPicAnimBGFrames_Unused: ; unreferenced
	pikaframe PikaAnimTilemap_2,    2
	pikaframe PikaAnimTilemap_1,    1
	pikaframe PikaAnimTilemap_2,    2
	pikaframe PikaAnimTilemap_1,    1
	pikaframe PikaAnimTilemap_2,    8
	pikaframeend

PikaPicAnimBGFrames_2:
	pikaframedelay                  8
	pikaframe PikaAnimTilemap_8,    8
	pikaframedelay                  8
	pikaframe PikaAnimTilemap_8,    8
	pikaframeend

PikaPicAnimBGFrames_3:
	pikaframe PikaAnimTilemap_8,    8
	pikaframedelay                  8
	pikaframe PikaAnimTilemap_8,    8
	pikaframedelay                  8
	pikaframeend

PikaPicAnimBGFrames_4:
PikaPicAnimBGFrames_35:
	pikaframe PikaAnimTilemap_1,    0
	pikaframeend

PikaPicAnimBGFrames_5:
	pikaframe PikaAnimTilemap_9,    0
	pikaframeend

PikaPicAnimBGFrames_6:
	pikaframedelay                  2
	pikaframe PikaAnimTilemap_14,   4
	pikaframedelay                  8
	pikaframe PikaAnimTilemap_14,   4
	pikaframedelay                 64
	pikaframe PikaAnimTilemap_14,   4
	pikaframedelay                 64
	pikaframeend

PikaPicAnimBGFrames_7:
	pikaframedelay                  4
	pikaframe PikaAnimTilemap_15,   4
	pikaframedelay                  4
	pikaframe PikaAnimTilemap_15,   4
	pikaframedelay                  8
	pikaframe PikaAnimTilemap_15,   4
	pikaframedelay                  8
	pikaframe PikaAnimTilemap_15,   4
	pikaframeend

PikaPicAnimBGFrames_8:
	pikaframe PikaAnimTilemap_16,   1
	pikaframedelay                  1
	pikaframe PikaAnimTilemap_16,   1
	pikaframedelay                 64
	pikaframe PikaAnimTilemap_16,   1
	pikaframedelay                 64
	pikaframeend

PikaPicAnimBGFrames_9:
	pikaframedelay                  8
	pikaframe PikaAnimTilemap_17,   8
	pikaframedelay                 20
	pikaframe PikaAnimTilemap_17,   8
	pikaframeend

PikaPicAnimBGFrames_10:
	pikaframedelay                  2
	pikaframe PikaAnimTilemap_18,   2
	pikaframedelay                  2
	pikaframe PikaAnimTilemap_18,  64
	pikaframedelay                  3
	pikaframe PikaAnimTilemap_18,  64
	pikaframeend

PikaPicAnimBGFrames_11:
	pikaframedelay                  8
	pikaframe PikaAnimTilemap_19,  64
	pikaframedelay                  4
	pikaframe PikaAnimTilemap_19,  64
	pikaframeend

PikaPicAnimBGFrames_12:
	pikaframe PikaAnimTilemap_20,   8
	pikaframedelay                  2
	pikaframe PikaAnimTilemap_20,   8
	pikaframedelay                  2
	pikaframe PikaAnimTilemap_20,   8
	pikaframeend

PikaPicAnimBGFrames_13:
	pikaframe PikaAnimTilemap_21,   4
	pikaframedelay                  8
	pikaframe PikaAnimTilemap_21,   4
	pikaframedelay                 64
	pikaframe PikaAnimTilemap_21,   4
	pikaframedelay                 64
	pikaframeend

PikaPicAnimBGFrames_14:
	pikaframedelay                  2
	pikaframe PikaAnimTilemap_22,   2
	pikaframedelay                  2
	pikaframe PikaAnimTilemap_22,   2
	pikaframedelay                 20
	pikaframe PikaAnimTilemap_22,   2
	pikaframeend

PikaPicAnimBGFrames_15:
	pikaframedelay                  8
	pikaframe PikaAnimTilemap_23,   8
	pikaframeend

PikaPicAnimBGFrames_16:
	pikaframedelay                  8
	pikaframe PikaAnimTilemap_23,   3
	pikaframe PikaAnimTilemap_24,   5
	pikaframe PikaAnimTilemap_23,   3
	pikaframedelay                  5
	pikaframeend

PikaPicAnimBGFrames_17:
	pikaframedelay                 20
	pikaframe PikaAnimTilemap_25,   8
	pikaframedelay                 20
	pikaframe PikaAnimTilemap_25,   8
	pikaframeend

PikaPicAnimBGFrames_18:
	pikaframedelay                 13
	pikaframe PikaAnimTilemap_26,  12
	pikaframedelay                100
	pikaframe PikaAnimTilemap_26,   8
	pikaframeend

PikaPicAnimBGFrames_19:
	pikaframedelay                  5
	pikaframe PikaAnimTilemap_27,   5
	pikaframedelay                  5
	pikaframe PikaAnimTilemap_27,   5
	pikaframedelay                100
	pikaframeend

PikaPicAnimBGFrames_20:
	pikaframedelay                  2
	pikaframe PikaAnimTilemap_28,   2
	pikaframedelay                  2
	pikaframe PikaAnimTilemap_28,   2
	pikaframeend

PikaPicAnimBGFrames_21:
	pikaframedelay                  5
	pikaframe PikaAnimTilemap_29,   5
	pikaframedelay                  5
	pikaframe PikaAnimTilemap_29,   5
	pikaframeend

PikaPicAnimBGFrames_22:
	pikaframe PikaAnimTilemap_30,   8
	pikaframedelay                100
	pikaframeend

PikaPicAnimBGFrames_23:
	pikaframedelay                 10
	pikaframe PikaAnimTilemap_31,   3
	pikaframedelay                  3
	pikaframe PikaAnimTilemap_31,   3
	pikaframedelay                100
	pikaframeend

PikaPicAnimBGFrames_24:
	pikaframedelay                  3
	pikaframe PikaAnimTilemap_32, 100
	pikaframedelay                  8
	pikaframe PikaAnimTilemap_32,   8
	pikaframeend

PikaPicAnimBGFrames_25:
	pikaframe PikaAnimTilemap_33,   6
	pikaframedelay                  6
	pikaframe PikaAnimTilemap_33,   6
	pikaframedelay                  6
	pikaframeend

PikaPicAnimBGFrames_26:
	pikaframedelay                  8
	pikaframe PikaAnimTilemap_34,  12
	pikaframedelay                  8
	pikaframe PikaAnimTilemap_34,  12
	pikaframeend

PikaPicAnimBGFrames_27:
	pikaframedelay                  8
	pikaframe PikaAnimTilemap_9,    2
	pikaframe PikaAnimTilemap_10,   1
	pikaframe PikaAnimTilemap_11,   1
	pikaframe PikaAnimTilemap_12, 100
	pikaframeend

PikaPicAnimBGFrames_28:
	pikaframedelay                  8
	pikaframe PikaAnimTilemap_36, 100
	pikaframeend

PikaPicAnimBGFrames_29:
	pikaframedelay                 16
	pikaframe PikaAnimTilemap_37,  16
	pikaframedelay                 16
	pikaframe PikaAnimTilemap_37,  16
	pikaframeend

PikaPicAnimBGFrames_30:
	pikaframedelay                  6
	pikaframe PikaAnimTilemap_38,   6
	pikaframedelay                  6
	pikaframe PikaAnimTilemap_38,   6
	pikaframedelay                100
	pikaframeend

PikaPicAnimBGFrames_31:
	pikaframedelay                  6
	pikaframe PikaAnimTilemap_9,    6
	pikaframe PikaAnimTilemap_10, 100
	pikaframeend

PikaPicAnimBGFrames_32:
	pikaframedelay                 20
	pikaframe PikaAnimTilemap_9,    8
	pikaframedelay                 20
	pikaframe PikaAnimTilemap_9,    8
	pikaframe PikaAnimTilemap_10,   8
	pikaframe PikaAnimTilemap_11, 100
	pikaframeend

PikaPicAnimBGFrames_33:
	pikaframedelay                  4
	pikaframe PikaAnimTilemap_9,  100
	pikaframeend

PikaPicAnimBGFrames_34:
	pikaframedelay                 12
	pikaframe PikaAnimTilemap_9,   12
	pikaframedelay                 12
	pikaframe PikaAnimTilemap_9,  100
	pikaframeend

MACRO pikatilemap_def
\1_id:
	dw \1
ENDM

PikaPicTilemapPointers:
	pikatilemap_def PikaAnimTilemap_0
	pikatilemap_def PikaAnimTilemap_1
	pikatilemap_def PikaAnimTilemap_2
	pikatilemap_def PikaAnimTilemap_3
	pikatilemap_def PikaAnimTilemap_4
	pikatilemap_def PikaAnimTilemap_5
	pikatilemap_def PikaAnimTilemap_6
	pikatilemap_def PikaAnimTilemap_7
	pikatilemap_def PikaAnimTilemap_8
	pikatilemap_def PikaAnimTilemap_9
	pikatilemap_def PikaAnimTilemap_10
	pikatilemap_def PikaAnimTilemap_11
	pikatilemap_def PikaAnimTilemap_12
	pikatilemap_def PikaAnimTilemap_13
	pikatilemap_def PikaAnimTilemap_14
	pikatilemap_def PikaAnimTilemap_15
	pikatilemap_def PikaAnimTilemap_16
	pikatilemap_def PikaAnimTilemap_17
	pikatilemap_def PikaAnimTilemap_18
	pikatilemap_def PikaAnimTilemap_19
	pikatilemap_def PikaAnimTilemap_20
	pikatilemap_def PikaAnimTilemap_21
	pikatilemap_def PikaAnimTilemap_22
	pikatilemap_def PikaAnimTilemap_23
	pikatilemap_def PikaAnimTilemap_24
	pikatilemap_def PikaAnimTilemap_25
	pikatilemap_def PikaAnimTilemap_26
	pikatilemap_def PikaAnimTilemap_27
	pikatilemap_def PikaAnimTilemap_28
	pikatilemap_def PikaAnimTilemap_29
	pikatilemap_def PikaAnimTilemap_30
	pikatilemap_def PikaAnimTilemap_31
	pikatilemap_def PikaAnimTilemap_32
	pikatilemap_def PikaAnimTilemap_33
	pikatilemap_def PikaAnimTilemap_34
	pikatilemap_def PikaAnimTilemap_35
	pikatilemap_def PikaAnimTilemap_36
	pikatilemap_def PikaAnimTilemap_37
	pikatilemap_def PikaAnimTilemap_38
	pikatilemap_def PikaAnimTilemap_39
	pikatilemap_def PikaAnimTilemap_40
	pikatilemap_def PikaAnimTilemap_41
	pikatilemap_def PikaAnimTilemap_42

PikaAnimTilemap_0:
	db -1 ; unused

; $ff inhibits overwriting that tile

PikaAnimTilemap_1:
PikaAnimTilemap_42:
	db 5, 5
	db $00, $05, $0a, $0f, $14
	db $01, $06, $0b, $10, $15
	db $02, $07, $0c, $11, $16
	db $03, $08, $0d, $12, $17
	db $04, $09, $0e, $13, $18

PikaAnimTilemap_2:
	db 5, 5
	db $19, $1e, $23, $28, $2d
	db $1a, $1f, $24, $29, $2e
	db $1b, $20, $25, $2a, $2f
	db $1c, $21, $26, $2b, $30
	db $1d, $22, $27, $2c, $31

PikaAnimTilemap_7:
	db 5, 5
	db $ff, $ff, $ff, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff
	db $ff, $20, $25, $ff, $ff
	db $ff, $21, $26, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff

PikaAnimTilemap_3:
	db 1, 1
	db $00

PikaAnimTilemap_4:
	db 2, 1
	db $00
	db $01

PikaAnimTilemap_5:
	db 1, 2
	db $00, $01

PikaAnimTilemap_6:
PikaAnimTilemap_8:
	db 2, 2
	db $00, $01
	db $02, $03

PikaAnimTilemap_Unused1: ; unreferenced
	db 3, 2
	db $00, $01
	db $02, $03
	db $04, $05

PikaAnimTilemap_Unused2: ; unreferenced
	db 2, 3
	db $00, $01, $02
	db $03, $04, $05

PikaAnimTilemap_14:
	db 5, 5
	db $ff, $ff, $ff, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff
	db $00, $01, $02, $03, $04
	db $ff, $ff, $ff, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff

PikaAnimTilemap_15:
	db 5, 5
	db $ff, $ff, $ff, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff
	db $00, $01, $02, $03, $04
	db $05, $06, $07, $08, $09

PikaAnimTilemap_16:
	db 5, 5
	db $00, $01, $ff, $ff, $ff
	db $02, $03, $ff, $ff, $ff
	db $04, $05, $ff, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff

PikaAnimTilemap_17:
	db 5, 5
	db $ff, $ff, $ff, $ff, $ff
	db $00, $01, $02, $03, $04
	db $05, $06, $07, $08, $09
	db $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13

PikaAnimTilemap_18:
	db 5, 5
	db $ff, $ff, $ff, $ff, $ff
	db $ff, $ff, $ff, $00, $01
	db $ff, $ff, $ff, $02, $03
	db $ff, $ff, $ff, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff

PikaAnimTilemap_19:
	db 5, 5
	db $ff, $ff, $ff, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff
	db $00, $01, $ff, $ff, $ff
	db $02, $03, $ff, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff

PikaAnimTilemap_20:
	db 5, 5
	db $00, $01, $02, $03, $04
	db $05, $06, $07, $08, $09
	db $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13
	db $14, $15, $16, $17, $18

PikaAnimTilemap_21:
	db 5, 5
	db $ff, $ff, $ff, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff
	db $00, $01, $02, $03, $04
	db $05, $06, $07, $08, $09
	db $ff, $ff, $ff, $ff, $ff

PikaAnimTilemap_22:
	db 5, 5
	db $ff, $ff, $ff, $ff, $ff
	db $ff, $ff, $ff, $ff, $ff
	db $00, $01, $ff, $ff, $ff
	db $02, $03, $ff, $ff, $ff
	db $04, $05, $ff, $ff, $ff

PikaAnimTilemap_23:
	db 5, 5
	db $00, $01, $02, $03, $04
	db $05, $06, $07, $08, $09
	db $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13
	db $14, $15, $16, $17, $18

PikaAnimTilemap_24:
	db 5, 5
	db $19, $1a, $1b, $1c, $1d
	db $1e, $1f, $20, $21, $22
	db $23, $24, $25, $26, $27
	db $28, $29, $2a, $2b, $2c
	db $2d, $2e, $2f, $30, $31

PikaAnimTilemap_9:
PikaAnimTilemap_25:
PikaAnimTilemap_26:
PikaAnimTilemap_27:
PikaAnimTilemap_28:
PikaAnimTilemap_29:
PikaAnimTilemap_30:
PikaAnimTilemap_31:
PikaAnimTilemap_32:
PikaAnimTilemap_33:
PikaAnimTilemap_34:
PikaAnimTilemap_35:
PikaAnimTilemap_36:
PikaAnimTilemap_37:
PikaAnimTilemap_38:
PikaAnimTilemap_39:
	db 5, 5
	db $00, $01, $02, $03, $04
	db $05, $06, $07, $08, $09
	db $0a, $0b, $0c, $0d, $0e
	db $0f, $10, $11, $12, $13
	db $14, $15, $16, $17, $18

PikaAnimTilemap_10:
PikaAnimTilemap_40:
	db 5, 5
	db $19, $1a, $1b, $1c, $1d
	db $1e, $1f, $20, $21, $22
	db $23, $24, $25, $26, $27
	db $28, $29, $2a, $2b, $2c
	db $2d, $2e, $2f, $30, $31

PikaAnimTilemap_11:
PikaAnimTilemap_41:
	db 5, 5
	db $32, $33, $34, $35, $36
	db $37, $38, $39, $3a, $3b
	db $3c, $3d, $3e, $3f, $40
	db $41, $42, $43, $44, $45
	db $46, $47, $48, $49, $4a

PikaAnimTilemap_12:
	db 5, 5
	db $4b, $4c, $4d, $4e, $4f
	db $50, $51, $52, $53, $54
	db $55, $56, $57, $58, $59
	db $5a, $5b, $5c, $5d, $5e
	db $5f, $60, $61, $62, $63

PikaAnimTilemap_13:
	db 5, 5
	db $64, $65, $66, $67, $68
	db $69, $6a, $6b, $6c, $6d
	db $6e, $6f, $70, $71, $72
	db $73, $74, $75, $76, $77
	db $78, $79, $7a, $7b, $7c
