	object_const_def
	const ECRUTEAKITEMFINDERHOUSE_COOLTRAINER_M
	const ECRUTEAKITEMFINDERHOUSE_POKEDEX

EcruteakItemfinderHouse_MapScripts:
	def_scene_scripts

	def_callbacks

EcruteakItemfinderGuy:
	faceplayer
	opentext
	checkevent EVENT_GOT_ITEMFINDER
	iftrue .itemfinder
	writetext EcruteakItemfinderAdventureText
	yesorno
	iffalse .no
	writetext EcruteakItemfinderTrueSpiritText
	promptbutton
	verbosegiveitem ITEMFINDER
	setevent EVENT_GOT_ITEMFINDER
.itemfinder:
	writetext ItemfinderExplanationText
	waitbutton
	closetext
	end

.no:
	writetext EcruteakItemfinderToEachHisOwnText
	waitbutton
	closetext
	end

EcruteakHistoryBook:
	opentext
	writetext EcruteakHistoryBookText
	yesorno
	iftrue .ReadBook
	closetext
	end

.ReadBook:
	writetext EcruteakTwoTowersText
	yesorno
	iftrue .KeepReading
	closetext
	end

.KeepReading:
	writetext EcruteakThreeMonText
	waitbutton
	closetext
	end

ItemFinderHouseRadio:
	jumpstd Radio2Script

EcruteakItemfinderAdventureText:
	text "啊，你正和寶可夢"
	line "一起冒險嗎？"

	para "說到冒險，怎麼能"
	line "少了尋寶呢？"

	para "你說對吧？"
	done

EcruteakItemfinderTrueSpiritText:
	text "很好！你很懂"
	line "冒險的真諦呢。"

	para "我喜歡！這個"
	line "就送給你吧。"
	done

ItemfinderExplanationText:
	text "這世界上有許多"
	line "肉眼看不見的道具"
	cont "掉在地上。"

	para "用探寶器就能檢查"
	line "你附近的地面上"
	cont "有沒有道具。"

	para "不過它不會標出"
	line "確切的位置，"
	cont "得靠你自己找喔。"

	para "對了，聽說緣朱市"
	line "的燒焦塔裡也藏著"
	cont "不少道具呢。"
	done

EcruteakItemfinderToEachHisOwnText:
	text "喔……人各有志，"
	line "那也沒辦法呢……"
	done

EcruteakHistoryBookText:
	text "「緣朱市的歷史」"

	para "要讀讀看嗎？"
	done

EcruteakTwoTowersText:
	text "從前，緣朱市裡"
	line "有兩座高塔。"

	para "兩座塔各自棲息著"
	line "強大的飛行寶可夢。"

	para "然而其中一座塔"
	line "卻被大火燒毀了。"

	para "從那之後，那兩隻"
	line "寶可夢就再也沒有"
	cont "出現過了……"

	para "要繼續讀下去嗎？"
	done

EcruteakThreeMonText:
	text "緣朱市還曾有三隻"
	line "在鎮上奔馳的"
	cont "寶可夢。"

	para "傳說牠們分別誕生"
	line "自水、雷電與火焰。"

	para "但牠們無法控制"
	line "體內過於強大的"
	cont "力量。"

	para "於是三隻寶可夢"
	line "便如疾風般奔向"
	cont "遠方的草原了。"
	done

EcruteakItemfinderHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  3,  7, ECRUTEAK_CITY, 11
	warp_event  4,  7, ECRUTEAK_CITY, 11

	def_coord_events

	def_bg_events
	bg_event  2,  1, BGEVENT_READ, ItemFinderHouseRadio

	def_object_events
	object_event  2,  3, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, EcruteakItemfinderGuy, -1
	object_event  3,  3, SPRITE_POKEDEX, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, EcruteakHistoryBook, -1
