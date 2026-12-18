	object_const_def
	const ECRUTEAKCITY_GRAMPS1
	const ECRUTEAKCITY_GRAMPS2
	const ECRUTEAKCITY_LASS1
	const ECRUTEAKCITY_LASS2
	const ECRUTEAKCITY_FISHER
	const ECRUTEAKCITY_YOUNGSTER
	const ECRUTEAKCITY_GRAMPS3

EcruteakCity_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, EcruteakCityFlypointCallback

EcruteakCityFlypointCallback:
	setflag ENGINE_FLYPOINT_ECRUTEAK
	endcallback

EcruteakCityGramps1Script:
	jumptextfaceplayer EcruteakCityGramps1Text

EcruteakCityGramps2Script:
	jumptextfaceplayer EcruteakCityGramps2Text

EcruteakCityGramps3Script:
	jumptextfaceplayer EcruteakCityGramps3Text

EcruteakCityLass1Script:
	jumptextfaceplayer EcruteakCityLass1Text

EcruteakCityLass2Script:
	faceplayer
	opentext
	checkevent EVENT_RELEASED_THE_BEASTS
	iftrue .ReleasedBeasts
	writetext EcruteakCityLass2Text
	waitbutton
	closetext
	end

.ReleasedBeasts:
	writetext EcruteakCityLass2Text_ReleasedBeasts
	waitbutton
	closetext
	end

EcruteakCityFisherScript:
	faceplayer
	opentext
	checkevent EVENT_JASMINE_RETURNED_TO_GYM
	iftrue .JasmineReturned
	writetext EcruteakCityFisherText
	waitbutton
	closetext
	end

.JasmineReturned:
	writetext EcruteakCityFisherText_JasmineReturned
	waitbutton
	closetext
	end

EcruteakCityYoungsterScript:
	jumptextfaceplayer EcruteakCityYoungsterText

EcruteakCitySign:
	jumptext EcruteakCitySignText

TinTowerSign:
	jumptext TinTowerSignText

EcruteakGymSign:
	jumptext EcruteakGymSignText

EcruteakDanceTheaterSign:
	jumptext EcruteakDanceTheaterSignText

BurnedTowerSign:
	jumptext BurnedTowerSignText

EcruteakCityPokecenterSign:
	jumpstd PokecenterSignScript

EcruteakCityMartSign:
	jumpstd MartSignScript

EcruteakCityHiddenHyperPotion:
	hiddenitem HYPER_POTION, EVENT_ECRUTEAK_CITY_HIDDEN_HYPER_POTION

UnusedMissingDaughterText: ; unreferenced
	text "怎麼辦、怎麼辦……"

	para "我女兒不見了。"

	para "不會吧……她應該"
	line "沒有跑去燒焦塔吧？"

	para "我明明告誡過她"
	line "不要靠近那裡……"

	para "聽說有人在那裡"
	line "失蹤了啊……"

	para "這可怎麼辦才好？"
	done

EcruteakCityGramps1Text:
	text "緣朱市從前有"
	line "兩座高塔："

	para "東邊和西邊"
	line "各有一座。"
	done

EcruteakCityGramps2Text:
	text "啊，小朋友。"
	line "你有學會像舞妓"
	cont "那樣跳舞了嗎？"

	para "聽說如果去她們的"
	line "歌舞場，有個怪老頭"

	para "會送你很不錯的"
	line "東西喔。"
	done

EcruteakCityLass1Text:
	text "我正要去歌舞場"
	line "練習呢。要不要"
	cont "一起來？"
	done

EcruteakCityLass2Text:
	text "以前在這裡的"
	line "那座塔啊……"

	para "我奶奶說它以前"
	line "比現在還要高很多。"
	done

EcruteakCityLass2Text_ReleasedBeasts:
	text "有三隻巨大的"
	line "寶可夢分別朝不同"
	cont "方向跑走了。"

	para "牠們到底是什麼呢？"
	done

EcruteakCityFisherText:
	text "我聽說了關於"
	line "淺黃燈塔的傳聞。"

	para "負責照明的那隻"
	line "寶可夢好像生病了，"
	cont "聽起來情況不妙呢。"
	done

EcruteakCityFisherText_JasmineReturned:
	text "淺黃燈塔的寶可夢"
	line "已經康復了。"

	para "船隻又可以安心地"
	line "在夜晚出海囉。"
	done

EcruteakCityYoungsterText:
	text "聽說憤怒之湖有"
	line "寶可夢在大鬧。"

	para "真想去親眼看看呢。"
	done

EcruteakCityGramps3Text:
	text "在遙遠的過去……"

	para "這座塔遭遇了一場"
	line "大火，有三隻無名的"

	para "寶可夢不幸喪生。"

	para "後來，一隻彩虹色"
	line "的寶可夢從天而降，"

	para "讓牠們復活了……"

	para "這是緣朱道館歷代"
	line "館主流傳下來的"
	cont "傳說。"

	para "我嗎？"

	para "我以前也是個"
	line "訓練家喔。呵呵呵！"
	done

EcruteakCitySignText:
	text "緣朱市"
	line "歷史悠久的古都"

	para "過去與現在交會"
	line "之城"
	done

TinTowerSignText:
	text "鈴鐺塔"

	para "據說有傳說中的"
	line "寶可夢棲息於此。"
	done

EcruteakGymSignText:
	text "緣朱市"
	line "寶可夢道館"
	cont "館主：松葉"

	para "能看見未來的"
	line "千里眼修行者"
	done

EcruteakDanceTheaterSignText:
	text "緣朱歌舞場"
	done

BurnedTowerSignText:
	text "燒焦塔"

	para "因為一場神秘的"
	line "大火而燒毀。"

	para "內部相當危險，"
	line "請勿隨意靠近。"
	done

EcruteakCity_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 35, 26, ROUTE_42_ECRUTEAK_GATE, 1
	warp_event 35, 27, ROUTE_42_ECRUTEAK_GATE, 2
	warp_event 18, 11, ECRUTEAK_TIN_TOWER_ENTRANCE, 1
	warp_event 20,  2, WISE_TRIOS_ROOM, 1
	warp_event 20,  3, WISE_TRIOS_ROOM, 2
	warp_event 23, 27, ECRUTEAK_POKECENTER_1F, 1
	warp_event  5, 21, ECRUTEAK_LUGIA_SPEECH_HOUSE, 1
	warp_event 23, 21, DANCE_THEATER, 1
	warp_event 29, 21, ECRUTEAK_MART, 2
	warp_event  6, 27, ECRUTEAK_GYM, 1
	warp_event 13, 27, ECRUTEAK_ITEMFINDER_HOUSE, 1
	warp_event 37,  7, TIN_TOWER_1F, 1
	warp_event  5,  5, BURNED_TOWER_1F, 1
	warp_event  0, 18, ROUTE_38_ECRUTEAK_GATE, 3
	warp_event  0, 19, ROUTE_38_ECRUTEAK_GATE, 4

	def_coord_events

	def_bg_events
	bg_event 15, 21, BGEVENT_READ, EcruteakCitySign
	bg_event 38, 10, BGEVENT_READ, TinTowerSign
	bg_event  8, 28, BGEVENT_READ, EcruteakGymSign
	bg_event 21, 21, BGEVENT_READ, EcruteakDanceTheaterSign
	bg_event  2, 10, BGEVENT_READ, BurnedTowerSign
	bg_event 24, 27, BGEVENT_READ, EcruteakCityPokecenterSign
	bg_event 30, 21, BGEVENT_READ, EcruteakCityMartSign
	bg_event 23, 14, BGEVENT_ITEM, EcruteakCityHiddenHyperPotion

	def_object_events
	object_event 18, 15, SPRITE_GRAMPS, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, EcruteakCityGramps1Script, -1
	object_event 20, 21, SPRITE_GRAMPS, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, EcruteakCityGramps2Script, -1
	object_event 21, 29, SPRITE_LASS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 2, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, EcruteakCityLass1Script, -1
	object_event  3,  9, SPRITE_LASS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, EcruteakCityLass2Script, -1
	object_event  9, 22, SPRITE_FISHER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, EcruteakCityFisherScript, -1
	object_event 10, 14, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, EcruteakCityYoungsterScript, -1
	object_event  3,  7, SPRITE_GRAMPS, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, EcruteakCityGramps3Script, EVENT_ECRUTEAK_CITY_GRAMPS
