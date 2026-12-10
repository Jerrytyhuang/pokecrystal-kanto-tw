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
	text "這裡寫著"
	line "一些字。"
	para "要讀嗎？"
	done

DayOfWeekSiblingsHousePokedexText2:
	text "給弟弟妹妹們："
	para "我們以服務"
	line "寶可夢訓練家"
	cont "為榮。"
	para "訓練家跟你們"
	line "說話時，"
	cont "要送他們有用的"
	cont "東西喔。"
	para "愛你們的星琪一"
	para "要繼續讀嗎？"
	done

DayOfWeekSiblingsHousePokedexText3:
	text "星期一 星琪一"
	line "40號道路"
	para "星期二 星琪二"
	line "29號道路"
	para "星期三 星琪三"
	line "憤怒之湖"
	para "星期四 星琪四"
	line "36號道路"
	para "星期五 星琪五"
	line "32號道路"
	para "星期六 星琪六"
	line "煙墨市"
	para "星期日 星琪日"
	line "37號道路"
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
