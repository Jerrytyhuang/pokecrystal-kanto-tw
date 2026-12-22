	object_const_def
	const ROUTE2GATE_SCIENTIST
	const ROUTE2GATE_PIKACHU

Route2Gate_MapScripts:
	def_scene_scripts

	def_callbacks

Route2GateScientistScript:
	jumptextfaceplayer Route2GateScientistText

Route2GateScientistText:
	text "あなたが"
	line "<PLAY_G>？"

	para "オーキド博士のじょ"
	line "しゅをし<WATASHI>も"
	cont "のです"

	para "もうここまで"
	line "きていたんですね！"
	cont "オーキド博士の"
	cont "研究所はこの近くの"
	cont "マサラタウンですよ"

	para "博士の研究所は"
	line "すぐ近くの"
	cont "マサラタウンだよ。"
	done

Route2Gate_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4,  0, ROUTE_2, 3
	warp_event  5,  0, ROUTE_2, 4
	warp_event  4,  7, ROUTE_2, 2
	warp_event  5,  7, ROUTE_2, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  6,  4, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 2, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, Route2GateScientistScript, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
