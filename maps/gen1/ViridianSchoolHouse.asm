; Viridian school (Gen 1), reusing the nickname-house blocks.
	object_const_def
	const VIRIDIANSCHOOLHOUSE_TEACHER
	const VIRIDIANSCHOOLHOUSE_COOLTRAINER_F
	const VIRIDIANSCHOOLHOUSE_TWIN
	const VIRIDIANSCHOOLHOUSE_PIKACHU

ViridianSchoolHouse_MapScripts:
	def_scene_scripts

	def_callbacks

ViridianSchoolHouseTeacherScript:
	jumptextfaceplayer ViridianSchoolHouseTeacherText

ViridianSchoolHouseCooltrainerFScript:
	jumptextfaceplayer ViridianSchoolHouseCooltrainerFText

ViridianSchoolHouseTwinScript:
	jumptextfaceplayer ViridianSchoolHouseTwinText

ViridianSchoolHouseTeacherText:
	text "ふう！"
	line "ノートをあんきして"
	cont "るところよ"
	done

ViridianSchoolHouseCooltrainerFText:
	text "よし！"
	para "こくばんに"
	line "かいてあること"
	cont "よくよんでね！"
	done

ViridianSchoolHouseTwinText:
	text "お姉ちゃんが"
	line "ポケモンやさしく"
	cont "すればなついて"
	cont "くれるっていってた"
	cont "よ。"
	done

ViridianSchoolHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, VIRIDIAN_CITY, 3
	warp_event  3,  7, VIRIDIAN_CITY, 3

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  5, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ViridianSchoolHouseTeacherScript, -1
	object_event  4,  1, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ViridianSchoolHouseCooltrainerFScript, -1
	object_event  4,  5, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, ViridianSchoolHouseTwinScript, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
