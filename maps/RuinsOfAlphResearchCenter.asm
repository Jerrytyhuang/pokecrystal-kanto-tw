	object_const_def
	const RUINSOFALPHRESEARCHCENTER_SCIENTIST1
	const RUINSOFALPHRESEARCHCENTER_SCIENTIST2
	const RUINSOFALPHRESEARCHCENTER_SCIENTIST3

RuinsOfAlphResearchCenter_MapScripts:
	def_scene_scripts
	scene_script RuinsOfAlphResearchCenterNoopScene,        SCENE_RUINSOFALPHRESEARCHCENTER_NOOP
	scene_script RuinsOfAlphResearchCenterGetUnownDexScene, SCENE_RUINSOFALPHRESEARCHCENTER_GET_UNOWN_DEX

	def_callbacks
	callback MAPCALLBACK_OBJECTS, RuinsOfAlphResearchCenterScientistCallback

RuinsOfAlphResearchCenterNoopScene:
	end

RuinsOfAlphResearchCenterGetUnownDexScene:
	sdefer RuinsOfAlphResearchCenterGetUnownDexScript
	end

RuinsOfAlphResearchCenterScientistCallback:
	checkscene
	ifequal SCENE_RUINSOFALPHRESEARCHCENTER_GET_UNOWN_DEX, .ShowScientist
	endcallback

.ShowScientist:
	moveobject RUINSOFALPHRESEARCHCENTER_SCIENTIST3, 3, 7
	appear RUINSOFALPHRESEARCHCENTER_SCIENTIST3
	endcallback

RuinsOfAlphResearchCenterGetUnownDexScript:
	applymovement RUINSOFALPHRESEARCHCENTER_SCIENTIST3, RuinsOfAlphResearchCenterApproachesComputerMovement
	playsound SFX_BOOT_PC
	pause 60
	playsound SFX_SWITCH_POKEMON
	pause 30
	playsound SFX_TALLY
	pause 30
	playsound SFX_TRANSACTION
	pause 30
	turnobject RUINSOFALPHRESEARCHCENTER_SCIENTIST3, DOWN
	opentext
	writetext RuinsOfAlphResearchCenterModifiedDexText
	waitbutton
	closetext
	applymovement RUINSOFALPHRESEARCHCENTER_SCIENTIST3, RuinsOfAlphResearchCenterApproachesPlayerMovement
	opentext
	writetext RuinsOfAlphResearchCenterDexUpgradedText
	playsound SFX_ITEM
	waitsfx
	setflag ENGINE_UNOWN_DEX
	writetext RuinsOfAlphResearchCenterScientist3Text
	waitbutton
	closetext
	applymovement RUINSOFALPHRESEARCHCENTER_SCIENTIST3, RuinsOfAlphResearchCenterLeavesPlayerMovement
	setscene SCENE_RUINSOFALPHRESEARCHCENTER_NOOP
	special RestartMapMusic
	end

RuinsOfAlphResearchCenterScientist3Script:
	faceplayer
	opentext
	readvar VAR_UNOWNCOUNT
	ifequal NUM_UNOWN, .PrinterAvailable
	writetext RuinsOfAlphResearchCenterScientist3Text
	waitbutton
	closetext
	end

.PrinterAvailable:
	writetext RuinsOfAlphResearchCenterScientist3_PrinterAvailable
	waitbutton
	closetext
	end

RuinsOfAlphResearchCenterScientist1Script:
	faceplayer
	opentext
	readvar VAR_UNOWNCOUNT
	ifequal NUM_UNOWN, .GotAllUnown
	checkflag ENGINE_UNOWN_DEX
	iftrue .GotUnownDex
	checkevent EVENT_MADE_UNOWN_APPEAR_IN_RUINS
	iftrue .UnownAppeared
	writetext RuinsOfAlphResearchCenterScientist1Text
	waitbutton
	closetext
	end

.UnownAppeared:
	writetext RuinsOfAlphResearchCenterScientist1Text_UnownAppeared
	waitbutton
	closetext
	end

.GotUnownDex:
	writetext RuinsOfAlphResearchCenterScientist1Text_GotUnownDex
	waitbutton
	closetext
	end

.GotAllUnown:
	writetext RuinsOfAlphResearchCenterScientist1Text_GotAllUnown
	waitbutton
	closetext
	clearevent EVENT_RUINS_OF_ALPH_OUTSIDE_TOURIST_YOUNGSTERS
	end

RuinsOfAlphResearchCenterScientist2Script:
	faceplayer
	opentext
	readvar VAR_UNOWNCOUNT
	ifequal NUM_UNOWN, .GotAllUnown
	checkevent EVENT_MADE_UNOWN_APPEAR_IN_RUINS
	iftrue .UnownAppeared
	writetext RuinsOfAlphResearchCenterScientist2Text
	waitbutton
	closetext
	end

.UnownAppeared:
	writetext RuinsOfAlphResearchCenterScientist2Text_UnownAppeared
	waitbutton
	closetext
	end

.GotAllUnown:
	writetext RuinsOfAlphResearchCenterScientist2Text_GotAllUnown
	waitbutton
	closetext
	end

RuinsOfAlphResearchCenterComputer:
	opentext
	checkevent EVENT_RUINS_OF_ALPH_RESEARCH_CENTER_SCIENTIST
	iftrue .SkipChecking
	readvar VAR_UNOWNCOUNT
	ifequal NUM_UNOWN, .GotAllUnown
.SkipChecking:
	writetext RuinsOfAlphResearchCenterComputerText
	waitbutton
	closetext
	end

.GotAllUnown:
	writetext RuinsOfAlphResearchCenterComputerText_GotAllUnown
	waitbutton
	closetext
	end

RuinsOfAlphResearchCenterPrinter:
	opentext
	checkevent EVENT_RUINS_OF_ALPH_RESEARCH_CENTER_SCIENTIST
	iftrue .SkipChecking
	readvar VAR_UNOWNCOUNT
	ifequal NUM_UNOWN, .PrinterAvailable
.SkipChecking:
	writetext RuinsOfAlphResearchCenterPrinterText_DoesntWork
	waitbutton
	closetext
	end

.PrinterAvailable:
	writetext RuinsOfAlphResearchCenterUnownPrinterText
	waitbutton
	special UnownPrinter
	closetext
	end

RuinsOfAlphResearchCenterPhoto: ; unreferenced
	jumptext RuinsOfAlphResearchCenterProfSilktreePhotoText

RuinsOfAlphResearchCenterBookshelf:
	jumptext RuinsOfAlphResearchCenterAcademicBooksText

RuinsOfAlphResearchCenterApproachesComputerMovement:
	step UP
	step UP
	step LEFT
	turn_head UP
	step_end

RuinsOfAlphResearchCenterApproachesPlayerMovement:
	step DOWN
	step_end

RuinsOfAlphResearchCenterLeavesPlayerMovement:
	step UP
	step_end

RuinsOfAlphResearchCenterModifiedDexText:
	text "完成了！"

	para "我已經幫你的"
	line "寶可夢圖鑑改造好。"

	para "我加裝了能記錄"
	line "未知圖騰資料的"
	cont "選配圖鑑。"

	para "它會照你收服的"
	line "順序記錄下來。"
	done

RuinsOfAlphResearchCenterDexUpgradedText:
	text "<PLAYER>的圖鑑"
	line "升級了！"
	done

RuinsOfAlphResearchCenterScientist3Text:
	text "你收服的未知圖騰"
	line "都會被記錄下來。"

	para "去看看總共有"
	line "幾種吧。"
	done

RuinsOfAlphResearchCenterScientist3_PrinterAvailable:
	text "你把所有未知圖騰"
	line "都收服了嗎？"

	para "真是了不起的成就！"

	para "我已經把這台"
	line "印表機設定成能"
	cont "列印未知圖騰了。"

	para "隨時都可以用喔。"
	done

RuinsOfAlphResearchCenterScientist1Text:
	text "這座遺跡大約有"
	line "1500年的歷史了。"

	para "但至今沒人知道"
	line "是誰建造的，"
	cont "又是為了什麼。"
	done

RuinsOfAlphResearchCenterScientist1Text_GotUnownDex:
	text "遺跡裡究竟住著"
	line "幾種寶可夢呢？"
	done

RuinsOfAlphResearchCenterScientist1Text_UnownAppeared:
	text "遺跡裡出現了"
	line "寶可夢？"

	para "這真是驚人的消息！"

	para "我們得好好調查"
	line "一下才行。"
	done

RuinsOfAlphResearchCenterScientist1Text_GotAllUnown:
	text "多虧有你的協助，"
	line "我們的調查對遺跡"
	cont "有了更深的認識。"

	para "這座遺跡似乎是"
	line "為了當作寶可夢的"
	cont "棲息地而建造的。"
	done

RuinsOfAlphResearchCenterScientist2Text:
	text "遺跡的牆壁上"
	line "畫著奇怪的圖案。"

	para "那一定是解開"
	line "遺跡之謎的關鍵。"
	done

RuinsOfAlphResearchCenterScientist2Text_UnownAppeared:
	text "你在遺跡看到的"
	line "奇怪寶可夢？"

	para "牠們長得很像"
	line "牆壁上的圖案。"

	para "唔……"

	para "那表示牠們應該"
	line "有很多種吧……"
	done

RuinsOfAlphResearchCenterUnusedText1: ; unreferenced
	text "我們認為有什麼東西"
	line "讓遺跡出現了"
	cont "神秘的圖案。"

	para "我們正專注在"
	line "這個研究上。"
	done

RuinsOfAlphResearchCenterUnusedText2: ; unreferenced
	text "根據我的研究……"

	para "那些神秘圖案是在"
	line "寶可夢通訊中心"
	cont "蓋好時出現的。"

	para "這表示電波應該跟"
	line "牠們有所關聯……"
	done

RuinsOfAlphResearchCenterScientist2Text_GotAllUnown:
	text "為什麼那些古代圖案"
	line "會在現在出現呢？"

	para "謎團越來越深了……"
	done

RuinsOfAlphResearchCenterComputerText:
	text "阿魯夫遺跡"

	para "調查第10年"
	done

RuinsOfAlphResearchCenterComputerText_GotAllUnown:
	text "神秘寶可夢"
	line "名稱：未知圖騰"

	para "共發現{d:NUM_UNOWN}種。"
	done

RuinsOfAlphResearchCenterPrinterText_DoesntWork:
	text "這台好像還"
	line "不能使用。"
	done

RuinsOfAlphResearchCenterUnownPrinterText:
	text "可以列印未知圖騰。"
	done

RuinsOfAlphResearchCenterProfSilktreePhotoText:
	text "這是研究所創辦人"
	line "絲樹博士的照片。"
	done

RuinsOfAlphResearchCenterAcademicBooksText:
	text "有很多學術書籍。"

	para "古代遺跡……"
	line "古人之謎……"
	done

RuinsOfAlphResearchCenter_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, RUINS_OF_ALPH_OUTSIDE, 6
	warp_event  3,  7, RUINS_OF_ALPH_OUTSIDE, 6

	def_coord_events

	def_bg_events
	bg_event  6,  5, BGEVENT_READ, RuinsOfAlphResearchCenterBookshelf
	bg_event  3,  4, BGEVENT_READ, RuinsOfAlphResearchCenterComputer
	bg_event  7,  1, BGEVENT_READ, RuinsOfAlphResearchCenterPrinter

	def_object_events
	object_event  4,  5, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, RuinsOfAlphResearchCenterScientist1Script, -1
	object_event  5,  2, SPRITE_SCIENTIST, SPRITEMOVEDATA_WANDER, 2, 1, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, RuinsOfAlphResearchCenterScientist2Script, -1
	object_event  2,  5, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, RuinsOfAlphResearchCenterScientist3Script, EVENT_RUINS_OF_ALPH_RESEARCH_CENTER_SCIENTIST
