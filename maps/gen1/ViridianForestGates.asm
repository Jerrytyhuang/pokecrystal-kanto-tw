; Viridian Forest south/north gates (Gen 1, era-invariant).
	object_const_def
	const VIRIDIANFORESTSOUTHGATE_GIRL
	const VIRIDIANFORESTSOUTHGATE_TWIN
	const VIRIDIANFORESTSOUTHGATE_PIKACHU

ViridianForestSouthGate_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, ViridianForestGatePikachuCallback

ViridianForestGatePikachuCallback:
	special InitFollowerPikachu
	endcallback

VFSouthGateGirlScript:
	jumptextfaceplayer VFSouthGateGirlText

VFSouthGateTwinScript:
	jumptextfaceplayer VFSouthGateTwinText

VFSouthGateGirlText:
	text "トキワのもりへいく"
	line "のかきをつけろよ"
	para "あそこは自然のめい"
	line "ろなんだからな！"
	done

VFSouthGateTwinText:
	text "新しい<POKEMON>を"
	line "つかまえるならあち"
	cont "こち歩くことだ。"
	para "トキワのもりのそと"
	line "にもべつの<POKEMON>"
	cont "がいるんだぞ！"
	done

ViridianForestSouthGate_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4,  0, VIRIDIAN_FOREST, 4
	warp_event  5,  0, VIRIDIAN_FOREST, 4
	warp_event  4,  7, ROUTE_2, 7
	warp_event  5,  7, ROUTE_2, 7

	def_coord_events

	def_bg_events

	def_object_events
	object_event  8,  4, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, VFSouthGateGirlScript, -1
	object_event  2,  4, SPRITE_TWIN, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, VFSouthGateTwinScript, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU

	object_const_def
	const VIRIDIANFORESTNORTHGATE_SUPER_NERD
	const VIRIDIANFORESTNORTHGATE_GRAMPS
	const VIRIDIANFORESTNORTHGATE_PIKACHU

ViridianForestNorthGate_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, ViridianForestGatePikachuCallback

VFNorthGateSuperNerdScript:
	jumptextfaceplayer VFNorthGateSuperNerdText

VFNorthGateGrampsScript:
	jumptextfaceplayer VFNorthGateGrampsText

VFNorthGateSuperNerdText:
	text "もりやどうくつに"
	line "しかいない<POKEMON>"
	cont "もおおい"
	para "いろいろさがせばい"
	line "ろんな種類にあえる"
	done

VFNorthGateGrampsText:
	text "みちばたの小さなき"
	line "にきづいたかい？"
	para "特別なわざをつか"
	line "えばきりたおすこと"
	cont "ができるんだぜ。"
	done

ViridianForestNorthGate_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4,  0, ROUTE_2, 6
	warp_event  5,  0, ROUTE_2, 6
	warp_event  4,  7, VIRIDIAN_FOREST, 1
	warp_event  5,  7, VIRIDIAN_FOREST, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  2, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, VFNorthGateSuperNerdScript, -1
	object_event  2,  5, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, VFNorthGateGrampsScript, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
