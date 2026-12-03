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
	text "<PLAYER>玩了一下"
	line "超級任天堂。"

	para "還是先出門吧，"
	line "沒時間再玩了！"
	done

RedsHouse2FPCText:
	text "電腦還沒開始用，"
	line "螢幕是黑的。"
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
