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
	text "なんかもじがか"
	line "いてある。"
	para "よんでみる？"
	done

DayOfWeekSiblingsHousePokedexText2:
	text "おとうと・いもうと"
	line "たちへ"
	para "私たちは<TRAINER>"
	line "のやくにたつのが"
	cont "ほこりです。"
	para "はなしかけられたら"
	line "便利な道具を"
	cont "あげてね。みんなの"
	cont "あねより"
	para "ゲツヨより"
	para "つづきをよむ？"
	done

DayOfWeekSiblingsHousePokedexText3:
	text "げつようゲツヨ40"
	line "<ROUTE>"
	para "かようヒコ29<ROUTE>"
	para "すいようミズオいか"
	line "りのみずうみ"
	para "もくようモクコ36"
	line "<ROUTE>"
	para "きんようカネオ32"
	line "<ROUTE>"
	para "どよう"
	line "ツチオフスベシティ"
	para "にちようニチオ37"
	line "<ROUTE>"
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
