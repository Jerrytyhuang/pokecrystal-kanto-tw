	object_const_def
	const VIRIDIANCITY_GRAMPS1
	const VIRIDIANCITY_GRAMPS2
	const VIRIDIANCITY_FISHER
	const VIRIDIANCITY_YOUNGSTER
	const VIRIDIANCITY_PIKACHU

ViridianCity_MapScripts:
	def_scene_scripts
	scene_script ViridianCityNoopScene, SCENE_VIRIDIANCITY_NORTH_BLOCKED
	scene_script ViridianCityNoopScene, SCENE_VIRIDIANCITY_NOOP

	def_callbacks
	callback MAPCALLBACK_NEWMAP, ViridianCityFlypointCallback
	callback MAPCALLBACK_OBJECTS, ViridianCityFollowPikachuCallback

ViridianCityNoopScene:
	end

ViridianCityFlypointCallback:
	setflag ENGINE_FLYPOINT_VIRIDIAN
	endcallback

ViridianCityFollowPikachuCallback:
	special InitFollowerPikachu
	endcallback

ViridianCityNorthBlockedScript:
	checkevent EVENT_DELIVERED_OAKS_PARCEL
	iftrue .Open
	opentext
	writetext ViridianCityNorthBlockedText
	waitbutton
	closetext
	applymovement PLAYER, ViridianCityBlockedStepDownMovement
	end
.Open:
	setscene SCENE_VIRIDIANCITY_NOOP
	end

ViridianCityBlockedStepDownMovement:
	step DOWN
	step_end

ViridianCityCoffeeGramps:
	faceplayer
	opentext
	writetext ViridianCityCoffeeGrampsQuestionText
	yesorno
	iffalse .no
	writetext ViridianCityCoffeeGrampsBelievedText
	waitbutton
	closetext
	end

.no:
	writetext ViridianCityCoffeeGrampsDoubtedText
	waitbutton
	closetext
	end

ViridianCityGrampsNearGym:
	faceplayer
	opentext
	checkevent EVENT_BLUE_IN_CINNABAR
	iftrue .BlueReturned
	writetext ViridianCityGrampsNearGymText
	waitbutton
	closetext
	end

.BlueReturned:
	writetext ViridianCityGrampsNearGymBlueReturnedText
	waitbutton
	closetext
	end

ViridianCityDreamEaterFisher:
	faceplayer
	opentext
	checkevent EVENT_GOT_TM42_DREAM_EATER
	iftrue .GotDreamEater
	writetext ViridianCityDreamEaterFisherText
	promptbutton
	verbosegiveitem TM_DREAM_EATER
	iffalse .NoRoomForDreamEater
	setevent EVENT_GOT_TM42_DREAM_EATER
.GotDreamEater:
	writetext ViridianCityDreamEaterFisherGotDreamEaterText
	waitbutton
.NoRoomForDreamEater:
	closetext
	end

ViridianCityYoungsterScript:
	jumptextfaceplayer ViridianCityYoungsterText

ViridianCitySign:
	jumptext ViridianCitySignText

ViridianGymSign:
	jumptext ViridianGymSignText

ViridianCityWelcomeSign:
	jumptext ViridianCityWelcomeSignText

TrainerHouseSign:
	jumptext TrainerHouseSignText

ViridianCityPokecenterSign:
	jumpstd PokecenterSignScript

ViridianCityMartSign:
	jumpstd MartSignScript

ViridianCityCoffeeGrampsQuestionText:
	text "嘿，年輕人！我剛喝"
	line "了兩杯咖啡，"

	para "現在精神好得很！"

	para "我得找人說話，"
	line "就拿你來湊數吧！"

	para "別看我現在這樣，"
	line "以前可是捕捉寶可夢"
	cont "的高手。"

	para "你相信嗎？"
	done

ViridianCityCoffeeGrampsBelievedText:
	text "好好好。是啊，"
	line "我當年可不是"
	para "普通人物！"
	done

ViridianCityCoffeeGrampsDoubtedText:
	text "什麼？你這小鬼！"

	para "要是我再年輕一點，"
	line "一定給你點顏色"
	cont "瞧瞧。哼！"
	done

ViridianCityGrampsNearGymText:
	text "這間道館直到最近"
	line "才有館主。"

	para "真新鎮來的年輕人"
	line "當上了館主，"

	para "但他常常不在。"
	done

ViridianCityGrampsNearGymBlueReturnedText:
	text "你要去挑戰館主嗎？"

	para "祝你好運。"
	line "你會需要的。"
	done

ViridianCityDreamEaterFisherText:
	text "呼啊……"

	para "一定是在太陽底下"
	line "睡著了。"

	para "……我夢見催眠貘"
	line "把我的夢吃掉了。"
	cont "很奇怪吧？"

	para "咦？"
	line "這是什麼？"

	para "這張招式學習器是"
	line "從哪裡來的？"

	para "真嚇人！這張就給"
	line "你吧。"
	done

ViridianCityDreamEaterFisherGotDreamEaterText:
	text "招式學習器42是"
	line "食夢……"

	para "……呼嚕……"
	done

ViridianCityYoungsterText:
	text "聽說常磐森林的地上"
	line "有很多道具。"
	done

ViridianCitySignText:
	text "常磐市"

	para "永遠翠綠的樂園"
	done

ViridianGymSignText:
	text "常磐市寶可夢道館"
	line "館主：……"

	para "後面的字看不清楚"
	line "了……"
	done

ViridianCityWelcomeSignText:
	text "歡迎來到常磐市"

	para "通往石英高原的"
	line "大門"
	done

TrainerHouseSignText:
	text "訓練家之家"

	para "頂尖訓練家的對戰"
	line "俱樂部"
	done

ViridianCityNorthBlockedText:
	text "老爺爺正在施展絕招"
	line "……還沒醒過來。"

	para "暫時沒辦法從北邊"
	line "離開。"
	done

ViridianCity_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 32,  7, VIRIDIAN_GYM, 1
	warp_event 21,  9, VIRIDIAN_NICKNAME_SPEECH_HOUSE, 1
	warp_event 23, 15, TRAINER_HOUSE_1F, 1
	warp_event 29, 19, VIRIDIAN_MART, 2
	warp_event 23, 25, VIRIDIAN_POKECENTER_1F, 1

	def_coord_events
	coord_event 16,  0, SCENE_VIRIDIANCITY_NORTH_BLOCKED, ViridianCityNorthBlockedScript
	coord_event 17,  0, SCENE_VIRIDIANCITY_NORTH_BLOCKED, ViridianCityNorthBlockedScript
	coord_event 18,  0, SCENE_VIRIDIANCITY_NORTH_BLOCKED, ViridianCityNorthBlockedScript
	coord_event 19,  0, SCENE_VIRIDIANCITY_NORTH_BLOCKED, ViridianCityNorthBlockedScript

	def_bg_events
	bg_event 17, 17, BGEVENT_READ, ViridianCitySign
	bg_event 27,  7, BGEVENT_READ, ViridianGymSign
	bg_event 19,  1, BGEVENT_READ, ViridianCityWelcomeSign
	bg_event 21, 15, BGEVENT_READ, TrainerHouseSign
	bg_event 24, 25, BGEVENT_READ, ViridianCityPokecenterSign
	bg_event 30, 19, BGEVENT_READ, ViridianCityMartSign

	def_object_events
	object_event 18,  5, SPRITE_GRAMPS, SPRITEMOVEDATA_WANDER, 2, 2, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianCityCoffeeGramps, -1
	object_event 30,  8, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ViridianCityGrampsNearGym, -1
	object_event  6, 23, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ViridianCityDreamEaterFisher, -1
	object_event 17, 21, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WANDER, 3, 3, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, ViridianCityYoungsterScript, -1
	object_event 23, 26, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
