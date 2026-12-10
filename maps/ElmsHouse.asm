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
	text "嗨，<PLAY_G>！"
	line "我先生總是"
	cont "那麼忙，"
	cont "真希望他沒事。"
	para "他一投入寶可夢"
	line "的研究，"
	cont "連吃飯都會忘記。"
	done

ElmsSonText:
	text "等我長大了，"
	line "我要幫爸爸的忙！"
	para "我要成為很厲害的"
	line "寶可夢博士！"
	done

ElmsHouseLabFoodText: ; unreferenced
	text "這裡有一些食物。"
	line "應該是研究所"
	cont "要用的吧。"
	done

ElmsHousePokemonFoodText: ; unreferenced
	text "這裡有一些食物。"
	line "應該是給寶可夢"
	cont "吃的吧。"
	done

ElmsHousePCText:
	text "寶可夢。"
	line "牠們從哪裡來？"
	para "又要往哪裡去？"
	para "為什麼從來沒有人"
	line "見過寶可夢出生？"
	para "我想知道！"
	line "我要把一生奉獻給"
	cont "寶可夢的研究！"
	para "……"
	para "這是空木博士的"
	line "研究論文的一部分。"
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
