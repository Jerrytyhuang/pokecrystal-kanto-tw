	object_const_def
	const VIRIDIANGYM_BLUE
	const VIRIDIANGYM_GYM_GUIDE

ViridianGym_MapScripts:
	def_scene_scripts

	def_callbacks

ViridianGymBlueScript:
	faceplayer
	opentext
	checkflag ENGINE_EARTHBADGE
	iftrue .FightDone
	writetext LeaderBlueBeforeText
	waitbutton
	closetext
	winlosstext LeaderBlueWinText, 0
	loadtrainer BLUE, BLUE1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_BLUE
	opentext
	writetext Text_ReceivedEarthBadge
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_EARTHBADGE
	writetext LeaderBlueAfterText
	waitbutton
	closetext
	end

.FightDone:
	writetext LeaderBlueEpilogueText
	waitbutton
	closetext
	end

ViridianGymGuideScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_BLUE
	iftrue .ViridianGymGuideWinScript
	writetext ViridianGymGuideText
	waitbutton
	closetext
	end

.ViridianGymGuideWinScript:
	writetext ViridianGymGuideWinText
	waitbutton
	closetext
	end

ViridianGymStatue:
	checkflag ENGINE_EARTHBADGE
	iftrue .Beaten
	jumpstd GymStatue1Script

.Beaten:
	gettrainername STRING_BUFFER_4, BLUE, BLUE1
	jumpstd GymStatue2Script

LeaderBlueBeforeText:
	text "青綠：呦！你終於"
	line "來到這裡了啊？"

	para "在紅蓮島的時候"
	line "我沒什麼興致，"

	para "但現在我已經準備"
	line "好跟你對戰了！"

	para "……"

	para "你說你已經征服了"
	line "城都所有的道館？"

	para "哼！看來城都的"
	line "道館也沒什麼"
	cont "了不起嘛。"

	para "別介意啊，"

	para "現在就用對戰來"
	line "看看你有沒有"
	cont "真本事！"

	para "準備好了嗎，"
	line "城都冠軍？"
	done

LeaderBlueWinText:
	text "青綠：什麼？"

	para "我怎麼可能會"
	line "輸給你……"

	para "……"

	para "嘖，好吧……"
	line "拿去吧——"
	cont "這是綠色徽章。"
	done

Text_ReceivedEarthBadge:
	text "<PLAYER>獲得了"
	line "綠色徽章！"
	done

LeaderBlueAfterText:
	text "青綠：……"

	para "好吧，是我看走眼。"
	line "你確實有真本事，"
	cont "是個好訓練家。"

	para "但總有一天我一定"
	line "會打敗你的！"

	para "可別忘了喔！"
	done

LeaderBlueEpilogueText:
	text "青綠：聽好了。"

	para "在我打敗你之前，"
	line "你可不准先輸給"
	cont "別人喔！知道嗎？"
	done

ViridianGymGuideText:
	text "呦！未來的冠軍！"

	para "最近怎麼樣？"
	line "看來你勢如破竹呢。"

	para "這裡的道館館主，"
	line "三年前可是跟冠軍"
	cont "激烈對戰過的人。"

	para "他可不是省油的燈。"

	para "拿出你全部的實力"
	line "去挑戰吧！"
	done

ViridianGymGuideWinText:
	text "哇，你真的太強了…"

	para "這是一場令人熱血"
	line "澎湃的對戰，"
	cont "我都快流淚了。"
	done

ViridianGym_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 17, VIRIDIAN_CITY, 1
	warp_event  5, 17, VIRIDIAN_CITY, 1

	def_coord_events

	def_bg_events
	bg_event  3, 13, BGEVENT_READ, ViridianGymStatue
	bg_event  6, 13, BGEVENT_READ, ViridianGymStatue

	def_object_events
	object_event  5,  3, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianGymBlueScript, EVENT_VIRIDIAN_GYM_BLUE
	object_event  7, 13, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ViridianGymGuideScript, EVENT_VIRIDIAN_GYM_BLUE
