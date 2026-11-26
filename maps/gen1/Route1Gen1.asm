; Route 1, Gen 1 layout (round 1). Scripts are Route1_MapScripts
; (maps/Route1.asm); object order must match its ROUTE1_* consts.

Route1Gen1_MapEvents:
	db 0, 0 ; filler

	def_warp_events

	def_coord_events
	coord_event 10, 35, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event 11, 35, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event 10, 34, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event 11, 34, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event 10, 33, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event 11, 33, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript

	def_bg_events
	bg_event  9, 27, BGEVENT_READ, Route1Sign

	def_object_events
	object_event  5, 24, SPRITE_CLERK, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, Route1ClerkScript, -1
	object_event 15, 13, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, Route1YoungsterScript, -1
	object_event  0,  0, SPRITE_FRUIT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_INITIALIZED_EVENTS ; no fruit tree in Gen 1
	object_event 10, 35, SPRITE_OAK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_HIDE_PALLET_OAK
	object_event  5, 16, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_HIDE_FOLLOWER_PIKACHU
