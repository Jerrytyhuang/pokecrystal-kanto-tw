	object_const_def
	const OLIVINEGYM_JASMINE
	const OLIVINEGYM_GYM_GUIDE

OlivineGym_MapScripts:
	def_scene_scripts

	def_callbacks

OlivineGymJasmineScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_JASMINE
	iftrue .FightDone
	writetext Jasmine_SteelTypeIntro
	waitbutton
	closetext
	winlosstext Jasmine_BetterTrainer, 0
	loadtrainer JASMINE, JASMINE1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_JASMINE
	opentext
	writetext Text_ReceivedMineralBadge
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_MINERALBADGE
	readvar VAR_BADGES
	scall OlivineGymActivateRockets
.FightDone:
	checkevent EVENT_GOT_TM23_IRON_TAIL
	iftrue .GotIronTail
	writetext Jasmine_BadgeSpeech
	promptbutton
	verbosegiveitem TM_IRON_TAIL
	iffalse .NoRoomForIronTail
	setevent EVENT_GOT_TM23_IRON_TAIL
	writetext Jasmine_IronTailSpeech
	waitbutton
	closetext
	end

.GotIronTail:
	writetext Jasmine_GoodLuck
	waitbutton
.NoRoomForIronTail:
	closetext
	end

OlivineGymActivateRockets:
	ifequal 7, .RadioTowerRockets
	ifequal 6, .GoldenrodRockets
	end

.GoldenrodRockets:
	jumpstd GoldenrodRocketsScript

.RadioTowerRockets:
	jumpstd RadioTowerRocketsScript

OlivineGymGuideScript:
	faceplayer
	checkevent EVENT_BEAT_JASMINE
	iftrue .OlivineGymGuideWinScript
	checkevent EVENT_JASMINE_RETURNED_TO_GYM
	iffalse .OlivineGymGuidePreScript
	opentext
	writetext OlivineGymGuideText
	waitbutton
	closetext
	end

.OlivineGymGuideWinScript:
	opentext
	writetext OlivineGymGuideWinText
	waitbutton
	closetext
	end

.OlivineGymGuidePreScript:
	opentext
	writetext OlivineGymGuidePreText
	waitbutton
	closetext
	end

OlivineGymStatue:
	checkflag ENGINE_MINERALBADGE
	iftrue .Beaten
	jumpstd GymStatue1Script
.Beaten:
	gettrainername STRING_BUFFER_4, JASMINE, JASMINE1
	jumpstd GymStatue2Script

Jasmine_SteelTypeIntro:
	text "……謝謝你在燈塔"
	line "幫了我大忙……"

	para "不過現在情況不同"
	line "了，請容我重新"
	cont "自我介紹。"

	para "我是道館館主阿蜜"
	line "擅長鋼屬性。"

	para "……你知道鋼屬性"
	line "嗎？"

	para "那是最近才剛被"
	line "發現的新屬性。"

	para "……那個……"
	line "可以開始了嗎？"
	done

Jasmine_BetterTrainer:
	text "……無論是實力"
	line "還是溫柔的心，"
	cont "你都比我更優秀。"

	para "依照聯盟的規定，"
	line "我要把這枚徽章"
	cont "頒發給你。"
	done

Text_ReceivedMineralBadge:
	text "<PLAYER>獲得了"
	line "鋼鐵徽章！"
	done

Jasmine_BadgeSpeech:
	text "鋼鐵徽章能提升"
	line "寶可夢的防禦力。"

	para "……那個……"
	line "這個也請你收下……"
	done

Text_ReceivedTM09: ; unreferenced
	text "<PLAYER>獲得了"
	line "招式學習器09！"
	done

Jasmine_IronTailSpeech:
	text "……用那個招式"
	line "學習器，可以教"
	cont "寶可夢學會鐵尾。"
	done

Jasmine_GoodLuck:
	text "那個……我不太會"
	line "表達，總之……"
	cont "祝你順利……"
	done

OlivineGymGuideText:
	text "阿蜜擅長的是最新"
	line "發現的鋼屬性。"

	para "老實說我對這個"
	line "屬性也不太熟呢。"
	done

OlivineGymGuideWinText:
	text "真是太精彩了！"

	para "鋼屬性啊……"

	para "這可真是與未知"
	line "屬性的近距離接觸"
	cont "呢！"
	done

OlivineGymGuidePreText:
	text "道館館主阿蜜"
	line "現在在燈塔那裡。"

	para "她一直在照顧"
	line "生病的寶可夢。"

	para "強大的訓練家也"
	line "必須擁有一顆溫柔"
	cont "的心啊。"
	done

OlivineGym_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 15, OLIVINE_CITY, 2
	warp_event  5, 15, OLIVINE_CITY, 2

	def_coord_events

	def_bg_events
	bg_event  3, 13, BGEVENT_READ, OlivineGymStatue
	bg_event  6, 13, BGEVENT_READ, OlivineGymStatue

	def_object_events
	object_event  5,  3, SPRITE_JASMINE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, OlivineGymJasmineScript, EVENT_OLIVINE_GYM_JASMINE
	object_event  7, 13, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, OlivineGymGuideScript, -1
