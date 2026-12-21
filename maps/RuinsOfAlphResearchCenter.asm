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
	text "完成したぞ！"

	para "きみのずかんを"
	line "改造してやったぞ。"

	para "アンノーンのデータ"
	line "を"
	cont "記録するオプション"
	cont "をつけたのだ。"

	para "つかまえた順番に"
	line "記録されていくぞ。"
	done

RuinsOfAlphResearchCenterDexUpgradedText:
	text "<PLAYER>のずかんが"
	line "バージョンアップし"
	cont "た"
	done

RuinsOfAlphResearchCenterScientist3Text:
	text "つかまえたアンノー"
	line "ンが"
	cont "記録されていく。"

	para "全部で何種類いるか"
	line "調べてみよう。"
	done

RuinsOfAlphResearchCenterScientist3_PrinterAvailable:
	text "アンノーンを全部"
	line "つかまえたのか？"

	para "すごいいぎょうだぞ"
	line "！"

	para "このプリンターで"
	line "アンノーンを印刷"
	cont "できるようにした。"

	para "いつでも使っていい"
	line "ぞ"
	done

RuinsOfAlphResearchCenterScientist1Text:
	text "このいせきはおよそ"
	line "1500年前のものだ。"

	para "だれが何のために"
	line "建てたのかは今も"
	cont "なぞのままだ。"
	done

RuinsOfAlphResearchCenterScientist1Text_GotUnownDex:
	text "いせきに何種類の"
	line "ポケモンがいるのか"
	cont "な"
	done

RuinsOfAlphResearchCenterScientist1Text_UnownAppeared:
	text "いせきにポケモンが"
	line "現れたって？"

	para "おどろくべき発見だ"
	line "！"

	para "さっそく調査して"
	line "みなくては。"
	done

RuinsOfAlphResearchCenterScientist1Text_GotAllUnown:
	text "きみの協力のおかげ"
	line "で"
	cont "いせきの調査が"
	cont "ずいぶん進んだぞ。"

	para "ここはポケモンの"
	line "住処として作られた"
	cont "らしいのだ。"
	done

RuinsOfAlphResearchCenterScientist2Text:
	text "いせきのかべには"
	line "きみょうな模様があ"
	cont "る。"

	para "きっとこれがなぞを"
	line "解く"
	cont "かぎなのだ。"
	done

RuinsOfAlphResearchCenterScientist2Text_UnownAppeared:
	text "いせきで見た不思議"
	line "な"
	cont "ポケモンか？"

	para "かべの模様にそっく"
	line "りな"
	cont "姿をしてるのだ。"

	para "うーむ……"

	para "だとするとたくさん"
	line "種類がいそうだな…"
	cont "…"
	done

RuinsOfAlphResearchCenterUnusedText1: ; unreferenced
	text "何かがいせきに"
	line "なぞの模様を現せた"
	cont "と考えているのだ。"

	para "今それを重点的に"
	line "研究している。"
	done

RuinsOfAlphResearchCenterUnusedText2: ; unreferenced
	text "私の研究によると…"
	line "…"

	para "あのなぞの模様は"
	line "ポケモンセンターが"
	cont "建ったころに現れた"
	cont "。"

	para "つまり電波が関係"
	line "しているはずだ……"
	done

RuinsOfAlphResearchCenterScientist2Text_GotAllUnown:
	text "なぜ今になって"
	line "古代の模様が？"

	para "なぞは深まるばかり"
	line "だ…"
	done

RuinsOfAlphResearchCenterComputerText:
	text "アルフのいせき"

	para "調査10年目"
	done

RuinsOfAlphResearchCenterComputerText_GotAllUnown:
	text "なぞのポケモン"
	line "名:アンノーン"

	para "全{d:NUM_UNOWN}種"
	line "を確認。"
	done

RuinsOfAlphResearchCenterPrinterText_DoesntWork:
	text "まだ使えないようだ"
	line "。"
	cont "……"
	done

RuinsOfAlphResearchCenterUnownPrinterText:
	text "アンノーンを印刷可"
	line "能"
	done

RuinsOfAlphResearchCenterProfSilktreePhotoText:
	text "研究所創設者"
	line "ウツギの恩師の写真"
	cont "だ"
	done

RuinsOfAlphResearchCenterAcademicBooksText:
	text "学術書がたくさんあ"
	line "る"

	para "古代のいせき……"
	line "古代人のなぞ……"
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
