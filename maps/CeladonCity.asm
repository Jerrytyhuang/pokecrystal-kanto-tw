	object_const_def
	const CELADONCITY_FISHER
	const CELADONCITY_POLIWAG
	const CELADONCITY_TEACHER1
	const CELADONCITY_GRAMPS1
	const CELADONCITY_GRAMPS2
	const CELADONCITY_YOUNGSTER1
	const CELADONCITY_YOUNGSTER2
	const CELADONCITY_TEACHER2
	const CELADONCITY_LASS

CeladonCity_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, CeladonCityFlypointCallback

CeladonCityFlypointCallback:
	setflag ENGINE_FLYPOINT_CELADON
	endcallback

CeladonCityFisherScript:
	jumptextfaceplayer CeladonCityFisherText

CeladonCityPoliwrath:
	opentext
	writetext CeladonCityPoliwrathText
	cry POLIWRATH
	waitbutton
	closetext
	end

CeladonCityTeacher1Script:
	jumptextfaceplayer CeladonCityTeacher1Text

CeladonCityGramps1Script:
	jumptextfaceplayer CeladonCityGramps1Text

CeladonCityGramps2Script:
	jumptextfaceplayer CeladonCityGramps2Text

CeladonCityYoungster1Script:
	jumptextfaceplayer CeladonCityYoungster1Text

CeladonCityYoungster2Script:
	jumptextfaceplayer CeladonCityYoungster2Text

CeladonCityTeacher2Script:
	jumptextfaceplayer CeladonCityTeacher2Text

CeladonCityLassScript:
	jumptextfaceplayer CeladonCityLassText

CeladonCitySign:
	jumptext CeladonCitySignText

CeladonGymSign:
	jumptext CeladonGymSignText

CeladonCityDeptStoreSign:
	jumptext CeladonCityDeptStoreSignText

CeladonCityMansionSign:
	jumptext CeladonCityMansionSignText

CeladonCityGameCornerSign:
	jumptext CeladonCityGameCornerSignText

CeladonCityTrainerTips:
	jumptext CeladonCityTrainerTipsText

CeladonCityPokecenterSign:
	jumpstd PokecenterSignScript

CeladonCityHiddenPpUp:
	hiddenitem PP_UP, EVENT_CELADON_CITY_HIDDEN_PP_UP

CeladonCityFisherText:
	text "這隻蚊香泳士是"
	line "我的搭檔喔。"

	para "不知道牠會不會"
	line "進化成青蛙寶可夢。"
	done

CeladonCityPoliwrathText:
	text "蚊香泳士：呱！"
	done

CeladonCityTeacher1Text:
if DEF(_CRYSTAL_AU)
	text "我玩拉霸機"
	line "輸掉了啦。"
	done
else
	text "玩拉霸機又輸了…"

	para "現在連我們女生"
	line "也會玩拉霸機喔。"

	para "你也去試試看吧。"
	done
endc

CeladonCityGramps1Text:
	text "最近開始出現"
	line "臭泥了。"

	para "你看房子前面的"
	line "那個池塘，現在"
	cont "住滿了臭泥呢。"

	para "牠們是從哪裡來的？"
	line "這真是個大問題…"
	done

CeladonCityGramps2Text:
	text "嘻嘻嘻！這間道館"
	line "真棒！這裡只准"
	cont "女生進去喔！"
	done

CeladonCityYoungster1Text:
	text "想知道一個秘密嗎？"

	para "玉蟲大樓其實有一扇"
	line "隱藏的後門喔。"
	done

CeladonCityYoungster2Text:
	text "餐廳正在舉辦"
	line "大胃王比賽呢。"

	para "光是在旁邊看他們"
	line "狂吃，我都覺得"
	cont "肚子好脹喔……"
	done

CeladonCityTeacher2Text:
	text "玉蟲百貨公司的規模"
	line "最大，商品種類也"
	cont "最齊全喔。"

	para "這裡都買不到的話，"
	line "別處也買不到啦。"

	para "哎呀…我聽起來"
	line "真像個店員呢。"
	done

CeladonCityLassText_Mobile: ; unreferenced
	text "我喜歡被高樓大廈"
	line "圍繞的感覺！"

	para "聽說滿金市的"
	line "寶可夢中心變大"
	cont "非常多，是真的嗎？"

	para "真是太棒了！"
	line "真希望關都也有"
	cont "那樣的地方呢……"
	done

CeladonCityLassText:
	text "邊走路邊看地面，"
	line "害我頭好暈喔。"
	done

CeladonCitySignText:
	text "玉蟲市"

	para "彩虹夢境的"
	line "美麗城市"
	done

CeladonGymSignText:
	text "玉蟲市 寶可夢道館"
	line "館主：莉佳"

	para "熱愛自然的公主"
	done

CeladonCityDeptStoreSignText:
	text "想找什麼東西，"
	line "來玉蟲百貨公司"
	cont "就對了！"
	done

CeladonCityMansionSignText:
	text "玉蟲大樓"
	done

CeladonCityGameCornerSignText:
if DEF(_CRYSTAL_AU)
	text "大人的遊戲天地"
	line "玉蟲遊戲城"
	done
else
	text "大家的歡樂廣場"
	line "玉蟲遊戲城"
	done
endc

CeladonCityTrainerTipsText:
	text "訓練家小知識！"

	para "能力防守可以保護"
	line "寶可夢能力不下降。"

	para "想買道具的話，"
	line "歡迎前往玉蟲"
	cont "百貨公司！"
	done

CeladonCity_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4,  9, CELADON_DEPT_STORE_1F, 1
	warp_event 16,  9, CELADON_MANSION_1F, 1
	warp_event 16,  3, CELADON_MANSION_1F, 3
	warp_event 17,  3, CELADON_MANSION_1F, 3
	warp_event 29,  9, CELADON_POKECENTER_1F, 1
	warp_event 18, 19, CELADON_GAME_CORNER, 1
	warp_event 23, 19, CELADON_GAME_CORNER_PRIZE_ROOM, 1
	warp_event 10, 29, CELADON_GYM, 1
	warp_event 25, 29, CELADON_CAFE, 1

	def_coord_events

	def_bg_events
	bg_event 23, 21, BGEVENT_READ, CeladonCitySign
	bg_event 11, 31, BGEVENT_READ, CeladonGymSign
	bg_event  6,  9, BGEVENT_READ, CeladonCityDeptStoreSign
	bg_event 13,  9, BGEVENT_READ, CeladonCityMansionSign
	bg_event 19, 21, BGEVENT_READ, CeladonCityGameCornerSign
	bg_event 29, 21, BGEVENT_READ, CeladonCityTrainerTips
	bg_event 30,  9, BGEVENT_READ, CeladonCityPokecenterSign
	bg_event 37, 21, BGEVENT_ITEM, CeladonCityHiddenPpUp

	def_object_events
	object_event 26, 11, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, CeladonCityFisherScript, -1
	object_event 27, 11, SPRITE_POLIWAG, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, CeladonCityPoliwrath, -1
	object_event 20, 24, SPRITE_TEACHER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 2, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, CeladonCityTeacher1Script, -1
	object_event 14, 16, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, CeladonCityGramps1Script, -1
	object_event  8, 31, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, CeladonCityGramps2Script, -1
	object_event 18, 13, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 2, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, CeladonCityYoungster1Script, -1
	object_event 24, 33, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, CeladonCityYoungster2Script, -1
	object_event  6, 14, SPRITE_TEACHER, SPRITEMOVEDATA_WANDER, 2, 2, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, CeladonCityTeacher2Script, -1
	object_event  7, 22, SPRITE_LASS, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 2, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, CeladonCityLassScript, -1
