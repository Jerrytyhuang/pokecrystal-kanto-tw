	object_const_def
	const SOULHOUSE_MRFUJI
	const SOULHOUSE_TEACHER
	const SOULHOUSE_LASS
	const SOULHOUSE_GRANNY

SoulHouse_MapScripts:
	def_scene_scripts

	def_callbacks

MrFuji:
	jumptextfaceplayer MrFujiText

SoulHouseTeacherScript:
	jumptextfaceplayer SoulHouseTeacherText

SoulHouseLassScript:
	jumptextfaceplayer SoulHouseLassText

SoulHouseGrannyScript:
	jumptextfaceplayer SoulHouseGrannyText

MrFujiText:
	text "フジ「やあよく"
	line "きたね"

	para "ふむふむ<……>"
	line "きみは<POKEMON>を"
	cont "だいじに育て<WATASHI>"
	cont "ようじゃね"

	para "<KOKO_WA><POKEMON>を"
	line "あいする人があつま"
	cont "る場所"

	para "どうかきみも"
	line "いの<TM>くれんか"
	cont "<POKEMON>たちは"
	cont "よろこぶじゃろう"
	done

SoulHouseTeacherText:
	text "<POKEMON>のおはかは"
	line "これだけじゃないみ"
	cont "たいよ"

	para "フジろうじんしかは"
	line "いれないへやにたく"
	cont "さんあるらしいわ"
	done

SoulHouseLassText:
	text "お母さんといっしょ"
	line "におはかまいりに"
	cont "きたの<……>"
	done

SoulHouseGrannyText:
	text "いっしょに暮らして"
	line "た<POKEMON>はまごみ"
	cont "たいなもんじゃ<……>"

	para "<POKEMON>たち<……>"
	line "まごのように大事に"
	done

SoulHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4,  7, LAVENDER_TOWN, 6
	warp_event  5,  7, LAVENDER_TOWN, 6

	def_coord_events

	def_bg_events

	def_object_events
	object_event  4,  2, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, MrFuji, -1
	object_event  7,  3, SPRITE_TEACHER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, SoulHouseTeacherScript, -1
	object_event  2,  5, SPRITE_LASS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, SoulHouseLassScript, -1
	object_event  1,  3, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, SoulHouseGrannyScript, -1
