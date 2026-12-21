	object_const_def
	const ELMSHOUSE_ELMS_WIFE
	const ELMSHOUSE_ELMS_SON

ElmsHouse_MapScripts:
	def_scene_scripts

	def_callbacks

ElmsWife:
	jumptextfaceplayer ElmsWifeText

ElmsSon:
	jumptextfaceplayer ElmsSonText

ElmsHousePC:
	jumptext ElmsHousePCText

ElmsHouseBookshelf:
	jumpstd DifficultBookshelfScript

ElmsWifeText:
	text "あら、<PLAY_G>！"
	line "主人はいつも"
	cont "いそがしそうで"
	cont "心配なのよ。"
	para "研究に夢中になると"
	line "食事も忘れちゃう"
	cont "んだから。"
	done

ElmsSonText:
	text "大きくなったら"
	line "パパのお手伝いする"
	cont "！"
	para "すごいポケモン博士"
	line "に"
	cont "なるんだ！"
	done

ElmsHouseLabFoodText: ; unreferenced
	text "食べ物が置いてある"
	line "。"
	cont "研究所の備品"
	cont "みたいだ。"
	done

ElmsHousePokemonFoodText: ; unreferenced
	text "食べ物が置いてある"
	line "。"
	cont "ポケモンのエサ"
	cont "みたいだ。"
	done

ElmsHousePCText:
	text "ポケモン。"
	line "どこから来たのか？"
	para "どこへ行くのか？"
	para "なぜ生まれたしゅん"
	line "かんを"
	cont "だれも見たことがな"
	cont "い？"
	para "知りたい！"
	line "人生をかけて"
	cont "研究するのだ！"
	para "……"
	para "ウツギ博士の論文の"
	line "一部みたいだ。"
	done

ElmsHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, NEW_BARK_TOWN, 4
	warp_event  3,  7, NEW_BARK_TOWN, 4

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_READ, ElmsHousePC
	bg_event  6,  1, BGEVENT_READ, ElmsHouseBookshelf
	bg_event  7,  1, BGEVENT_READ, ElmsHouseBookshelf

	def_object_events
	object_event  1,  5, SPRITE_TEACHER, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, ElmsWife, -1
	object_event  5,  4, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ElmsSon, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
