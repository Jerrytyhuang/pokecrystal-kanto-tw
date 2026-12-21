; Route 4, round 1 (Pokemon Yellow's Route 4 lass on the GSC layout). The Crystal trainers
; (Bird Keeper Hank, Picnickers; L28-35) and the HP Up / Ultra Ball only exist in round 3.
	object_const_def
	const ROUTE4ERA1_LASS
	const ROUTE4ERA1_PIKACHU

Route4Era1_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, Route4Era1PikachuCallback

Route4Era1PikachuCallback:
	special InitFollowerPikachu
	endcallback

TrainerR4Lass:
	trainer LASS, LASS_R4, EVENT_BEAT_R4_LASS, R4LassSeenText, R4LassBeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer R4LassAfterText

Route4Era1MtMoonSign:
	jumptext Route4Era1MtMoonSignText

R4LassSeenText:
	text "I came to get my"
	line "mushroom #MON!"
	done

R4LassBeatenText:
	text "Oh! My cute"
	line "mushroom #MON!"
	done

R4LassAfterText:
	text "There might not"
	line "be any more"
	cont "mushrooms here."
	para "I think I got"
	line "them all."
	done

Route4Era1MtMoonSignText:
	text "MT.MOON"
	line "Tunnel Entrance"
	done

Route4Era1_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  5, MOUNT_MOON_B1F_GEN1, 8

	def_coord_events

	def_bg_events
	bg_event  3,  7, BGEVENT_READ, Route4Era1MtMoonSign

	def_object_events
	object_event 30,  2, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 3, TrainerR4Lass, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
