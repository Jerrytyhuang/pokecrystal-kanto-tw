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
	text "なんかもじが"
	line "かいてある。"
	para "よんでみる？"
	done

DayOfWeekSiblingsHousePokedexText2:
	text "おとうと・いもうとたちへ"
	para "わたしたちは"
	line "トレーナーのやくにたつ"
	cont "のがほこりです。"
	para "はなしかけられたら"
	line "べんりなどうぐを"
	cont "あげてね。"
	cont "みんなのあねより"
	para "ゲツヨより"
	para "つづきをよむ？"
	done

DayOfWeekSiblingsHousePokedexText3:
	text "げつよう ゲツヨ"
	line "40ばんどうろ"
	para "かよう ヒコ"
	line "29ばんどうろ"
	para "すいよう ミズオ"
	line "いかりのみずうみ"
	para "もくよう モクコ"
	line "36ばんどうろ"
	para "きんよう カネオ"
	line "32ばんどうろ"
	para "どよう ツチオ"
	line "フスベシティ"
	para "にちよう ニチオ"
	line "37ばんどうろ"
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
