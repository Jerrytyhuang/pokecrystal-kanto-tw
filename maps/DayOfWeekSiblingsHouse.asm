	object_const_def
	const DAYOFWEEKSIBLINGSHOUSE_POKEDEX

DayOfWeekSiblingsHouse_MapScripts:
	def_scene_scripts

	def_callbacks

DayOfWeekSiblingsHousePokedexScript:
	opentext
	writetext DayOfWeekSiblingsHousePokedexText1
	yesorno
	iffalse .End
	writetext DayOfWeekSiblingsHousePokedexText2
	yesorno
	iffalse .End
	writetext DayOfWeekSiblingsHousePokedexText3
	waitbutton
.End:
	closetext
	end

DayOfWeekSiblingsHousePokedexText1:
	text "何か文字が"
	line "書いてある。"
	para "読んで見る？"
	done

DayOfWeekSiblingsHousePokedexText2:
	text "弟・妹たちへ"
	para "わたしたちは"
	line "トレーナーの役に立"
	cont "つ"
	cont "のがほこりです。"
	para "話しかけられたら"
	line "便利な道具を"
	cont "あげてね。"
	cont "みんなの姉より"
	para "ゲツヨより"
	para "続きを読む？"
	done

DayOfWeekSiblingsHousePokedexText3:
	text "月曜 ゲツヨ"
	line "40番道路"
	para "火曜 ヒコ"
	line "29番道路"
	para "水曜 ミズオ"
	line "いかりの湖"
	para "木曜 モクコ"
	line "36番道路"
	para "金曜 カネオ"
	line "32番道路"
	para "土曜 ツチオ"
	line "フスベシティ"
	para "日曜 ニチオ"
	line "37番道路"
	done

DayOfWeekSiblingsHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, ROUTE_26, 3
	warp_event  3,  7, ROUTE_26, 3

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  3, SPRITE_POKEDEX, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, DayOfWeekSiblingsHousePokedexScript, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
