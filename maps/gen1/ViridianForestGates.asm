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
	text "Many #MON live"
	line "only in forests "
	cont "and caves."
	para "You need to look"
	line "everywhere to get"
	cont "different kinds!"
	done

VFSouthGateTwinText:
	text "Have you noticed"
	line "the bushes on the"
	cont "roadside?"
	para "They can be cut"
	line "down by a special"
	cont "#MON move."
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
	text "Are you going to"
	line "VIRIDIAN FOREST?"
	cont "Be careful, it's"
	cont "a natural maze!"
	done

VFNorthGateGrampsText:
	text "You have to roam"
	line "far to get new"
	cont "kinds of #MON."
	para "Look for other"
	line "types outside of"
	cont "VIRIDIAN FOREST."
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
