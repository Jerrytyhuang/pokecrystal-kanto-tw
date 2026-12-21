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
	text "かんせいしたぞ！"

	para "きみのずかんを"
	line "かいぞうしてやったぞ。"

	para "アンノーンのデータを"
	line "きろくするオプション"
	cont "をつけたのだ。"

	para "つかまえたじゅんばんに"
	line "きろくされていくぞ。"
	done

RuinsOfAlphResearchCenterDexUpgradedText:
	text "<PLAYER>のずかんが"
	line "バージョンアップした"
	done

RuinsOfAlphResearchCenterScientist3Text:
	text "つかまえたアンノーンが"
	line "きろくされていく。"

	para "ぜんぶでなんしゅるいいるか"
	line "しらべてみよう。"
	done

RuinsOfAlphResearchCenterScientist3_PrinterAvailable:
	text "アンノーンをぜんぶ"
	line "つかまえたのか？"

	para "すごいいぎょうだぞ！"

	para "このプリンターで"
	line "アンノーンをいんさつ"
	cont "できるようにした。"

	para "いつでもつかっていいぞ"
	done

RuinsOfAlphResearchCenterScientist1Text:
	text "このいせきはおよそ"
	line "1500ねんまえのものだ。"

	para "だれがなんのために"
	line "たてたのかはいまも"
	cont "なぞのままだ。"
	done

RuinsOfAlphResearchCenterScientist1Text_GotUnownDex:
	text "いせきになんしゅるいの"
	line "ポケモンがいるのかな"
	done

RuinsOfAlphResearchCenterScientist1Text_UnownAppeared:
	text "いせきにポケモンが"
	line "あらわれたって？"

	para "おどろくべきはっけんだ！"

	para "さっそくちょうさして"
	line "みなくては。"
	done

RuinsOfAlphResearchCenterScientist1Text_GotAllUnown:
	text "きみのきょうちからのおかげで"
	line "いせきのちょうさが"
	cont "ずいぶんすすんだぞ。"

	para "ここはポケモンの"
	line "すみかとしてつくられた"
	cont "らしいのだ。"
	done

RuinsOfAlphResearchCenterScientist2Text:
	text "いせきのかべには"
	line "きみょうなもようがある。"

	para "きっとこれがなぞをとく"
	line "かぎなのだ。"
	done

RuinsOfAlphResearchCenterScientist2Text_UnownAppeared:
	text "いせきでみたふしぎな"
	line "ポケモンか？"

	para "かべのもようにそっくりな"
	line "すがたをしてるのだ。"

	para "うーむ……"

	para "だとするとたくさん"
	line "しゅるいがいそうだな……"
	done

RuinsOfAlphResearchCenterUnusedText1: ; unreferenced
	text "なんかがいせきに"
	line "なぞのもようをあらわせた"
	cont "とかんがえているのだ。"

	para "いまそれをじゅうてんてきに"
	line "けんきゅうしている。"
	done

RuinsOfAlphResearchCenterUnusedText2: ; unreferenced
	text "わたくしのけんきゅうによると……"

	para "あのなぞのもようは"
	line "ポケモンセンターが"
	cont "たったころにあらわれた。"

	para "つまりでんぱがかんけい"
	line "しているはずだ……"
	done

RuinsOfAlphResearchCenterScientist2Text_GotAllUnown:
	text "なぜいまになって"
	line "こだいのもようが？"

	para "なぞはふかまるばかりだ…"
	done

RuinsOfAlphResearchCenterComputerText:
	text "アルフのいせき"

	para "ちょうさ10ねんめ"
	done

RuinsOfAlphResearchCenterComputerText_GotAllUnown:
	text "なぞのポケモン"
	line "めい：アンノーン"

	para "ぜんディー:エヌユーエムユーエヌオー"
	line "ダブリューエヌしゅをかくにん。"
	done

RuinsOfAlphResearchCenterPrinterText_DoesntWork:
	text "まだつかえないようだ。"
	line "……"
	done

RuinsOfAlphResearchCenterUnownPrinterText:
	text "アンノーンをいんさつかのう"
	done

RuinsOfAlphResearchCenterProfSilktreePhotoText:
	text "けんきゅうじょそうせつしゃ"
	line "ウツギのおんしのしゃしんだ"
	done

RuinsOfAlphResearchCenterAcademicBooksText:
	text "がくじゅつしょがたくさんある"

	para "こだいのいせき……"
	line "こだいにんのなぞ……"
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
