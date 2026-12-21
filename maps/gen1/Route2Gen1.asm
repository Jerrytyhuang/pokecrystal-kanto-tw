; Route 2, Gen 1 layout (round 1): Viridian Forest gates, no trainers.
	object_const_def
	const ROUTE2G1_POKE_BALL1
	const ROUTE2G1_POKE_BALL2
	const ROUTE2G1_PIKACHU

Route2Gen1_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, Route2FollowPikachuCallback

Route2G1Sign:
	jumptext Route2G1SignText

Route2G1DiglettsCaveSign:
	jumptext Route2G1DiglettsCaveSignText

Route2G1MoonStone:
	itemball MOON_STONE

Route2G1HPUp:
	itemball HP_UP

Route2G1SignText:
	text "ROUTE 2"
	line "VIRIDIAN CITY -"
	cont "PEWTER CITY"
	done

Route2G1DiglettsCaveSignText:
	text "DIGLETT's CAVE"
	done

Route2Gen1_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	; 1-5 match the vanilla interiors' return warps
	warp_event 15, 19, ROUTE_2_NUGGET_HOUSE, 1
	warp_event 15, 39, ROUTE_2_GATE, 3
	warp_event 16, 35, ROUTE_2_GATE, 1
	warp_event 17, 35, ROUTE_2_GATE, 2
	warp_event 12,  9, DIGLETTS_CAVE, 3
	warp_event  3, 11, VIRIDIAN_FOREST_NORTH_GATE, 2
	warp_event  3, 43, VIRIDIAN_FOREST_SOUTH_GATE, 3

	def_coord_events

	def_bg_events
	bg_event  5, 65, BGEVENT_READ, Route2G1Sign
	bg_event 11, 11, BGEVENT_READ, Route2G1DiglettsCaveSign

	def_object_events
	object_event 13, 54, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Route2G1MoonStone, EVENT_ROUTE2_G1_MOON_STONE
	object_event 13, 45, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Route2G1HPUp, EVENT_ROUTE2_G1_HP_UP
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
