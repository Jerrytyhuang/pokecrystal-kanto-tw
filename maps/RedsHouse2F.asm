	object_const_def
	const REDSHOUSE2F_PIKACHU

RedsHouse2F_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, RedsHouse2FInitializeEventsCallback
	callback MAPCALLBACK_OBJECTS, RedsHouse2FFollowPikachuCallback

RedsHouse2FInitializeEventsCallback:
	checkevent EVENT_INITIALIZED_EVENTS
	iftrue .Skip
	jumpstd InitializeEventsScript
	endcallback

.Skip:
	endcallback

RedsHouse2FFollowPikachuCallback:
	special InitFollowerPikachu
	endcallback

RedsHouse2FN64Script:
	jumptext RedsHouse2FN64Text

RedsHouse2FPCScript:
	jumptext RedsHouse2FPCText

RedsHouse2FN64Text:
	text "<PLAYER>は"
	line "ロクヨンを"
	cont "してる！<……><……>"
	cont "よし！そろそろでか"
	cont "けよう！"

	para "そろそろでかけよ"
	line "う。遊んでるひまは"
	cont "ない！"
	done

RedsHouse2FPCText:
	text "<……>長いあいだつか"
	line "われていないみたい"
	done

RedsHouse2F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  7,  0, REDS_HOUSE_1F, 3

	def_coord_events

	def_bg_events
	bg_event  3,  5, BGEVENT_READ, RedsHouse2FN64Script
	bg_event  0,  1, BGEVENT_READ, RedsHouse2FPCScript

	def_object_events
	object_event  4,  4, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
