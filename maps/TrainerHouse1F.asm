	object_const_def
	const TRAINERHOUSE1F_RECEPTIONIST
	const TRAINERHOUSE1F_COOLTRAINER_M
	const TRAINERHOUSE1F_COOLTRAINER_F
	const TRAINERHOUSE1F_YOUNGSTER
	const TRAINERHOUSE1F_GENTLEMAN

TrainerHouse1F_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerHouse1FReceptionistScript:
	jumptextfaceplayer TrainerHouse1FReceptionistText

TrainerHouse1FCooltrainerMScript:
	jumptextfaceplayer TrainerHouse1FCooltrainerMText

TrainerHouse1FCooltrainerFScript:
	jumptextfaceplayer TrainerHouse1FCooltrainerFText

TrainerHouse1FYoungsterScript:
	jumptextfaceplayer TrainerHouse1FYoungsterText

TrainerHouse1FGentlemanScript:
	jumptextfaceplayer TrainerHouse1FGentlemanText

TrainerHouseSign1:
	jumptext TrainerHouseSign1Text

TrainerHouseSign2:
	jumptext TrainerHouseSign2Text

TrainerHouseIllegibleBook:
	jumptext TrainerHouseIllegibleText

TrainerHouse1FReceptionistText:
	text "歡迎來到訓練家"
	line "之屋，常磐市最新"
	cont "、最熱門的地方。"

	para "這裡僅對訓練家"
	line "開放。"

	para "您可以在樓下與"
	line "頂尖好手切磋對戰"
	cont "。"
	done

TrainerHouse1FCooltrainerMText:
	text "常磐市是距離石英"
	line "高原最近的城鎮。"

	para "因為有許多訓練家"
	line "前往石英高原時會"
	cont "經過這裡，所以才"
	cont "蓋了這座設施。"
	done

TrainerHouse1FCooltrainerFText:
	text "樓下會舉辦練習賽"
	line "喔。"

	para "我真想見識一下"
	line "來自城都的訓練家"
	cont "有多厲害呢。"
	done

TrainerHouse1FYoungsterText:
	text "如果不走遍各地、"
	line "和形形色色的人"
	cont "對戰，大概就無法"
	cont "成為冠軍吧。"

	para "來自真新鎮的冠軍"
	line "就曾走遍關都的"
	cont "每一座城鎮呢。"
	done

TrainerHouse1FGentlemanText:
	text "呼……我正在從"
	line "寶可夢對戰中稍作"
	cont "休息。"
	done

TrainerHouseSign1Text:
	text "樓下的對戰場會"
	line "舉辦練習賽。"

	para "歡迎實力堅強的"
	line "訓練家前來參加。"
	done

TrainerHouseSign2Text:
	text "練習賽沒有任何"
	line "規則限制。"

	para "就像在野外對戰"
	line "一樣，百無禁忌！"
	done

TrainerHouseIllegibleText:
	text "……這是什麼？"
	line "戰術筆記嗎？"

	para "這字跡簡直像"
	line "大岩蛇爬過一樣……"

	para "完全看不懂寫了"
	line "什麼……"
	done

TrainerHouse1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2, 13, VIRIDIAN_CITY, 3
	warp_event  3, 13, VIRIDIAN_CITY, 3
	warp_event  8,  2, TRAINER_HOUSE_B1F, 1

	def_coord_events

	def_bg_events
	bg_event  5,  0, BGEVENT_READ, TrainerHouseSign1
	bg_event  7,  0, BGEVENT_READ, TrainerHouseSign2
	bg_event  7, 10, BGEVENT_READ, TrainerHouseIllegibleBook

	def_object_events
	object_event  0, 11, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, TrainerHouse1FReceptionistScript, -1
	object_event  7, 11, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TrainerHouse1FCooltrainerMScript, -1
	object_event  6,  2, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 2, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, TrainerHouse1FCooltrainerFScript, -1
	object_event  4,  8, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 2, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, TrainerHouse1FYoungsterScript, -1
	object_event  2,  4, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TrainerHouse1FGentlemanScript, -1
