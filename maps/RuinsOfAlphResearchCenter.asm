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

	para "きみのずかんをかい"
	line "ぞうしてや<KOUGEKI>ぞ。"

	para "アンノーンの"
	line "データを記録する"
	cont "オプションをつけた"
	cont "のだ。"

	para "つかまえたじゅん"
	line "ばんに記録されてい"
	cont "くぞ。"
	done

RuinsOfAlphResearchCenterDexUpgradedText:
	text "<PLAYER>のずかん"
	line "がバージョンアップ"
	cont "した"
	done

RuinsOfAlphResearchCenterScientist3Text:
	text "つかまえた"
	line "アンノーンが記録さ"
	cont "れていく。"

	para "全部でなん種類いる"
	line "かしらべてみよう。"
	done

RuinsOfAlphResearchCenterScientist3_PrinterAvailable:
	text "アンノーンを全部つ"
	line "かまえたのか？"

	para "すごいいぎょう"
	line "だぞ！"

	para "このプリンターで"
	line "アンノーンをいん"
	cont "さつできるように"
	cont "した。"

	para "いつでもつか<TM>"
	line "いいぞ"
	done

RuinsOfAlphResearchCenterScientist1Text:
	text "このいせきはおよそ"
	line "1500ねんまえのも"
	cont "のだ。"

	para "だれがなんのために"
	line "たてたのかはいまも"
	cont "なぞのままだ。"
	done

RuinsOfAlphResearchCenterScientist1Text_GotUnownDex:
	text "いせきになん種類の"
	line "<POKEMON>がいる"
	cont "のかな"
	done

RuinsOfAlphResearchCenterScientist1Text_UnownAppeared:
	text "いせきに<POKEMON>が"
	line "あらわれた<TM>？"

	para "おどろくべき"
	line "発見だ！"

	para "さっそくちょうさ"
	line "してみなくては。"
	done

RuinsOfAlphResearchCenterScientist1Text_GotAllUnown:
	text "きみの協力のおか"
	line "げでいせきのちょう"
	cont "さがずいぶんすすん"
	cont "だぞ。"

	para "<KOKO_WA><POKEMON>の"
	line "すみかとしてつくら"
	cont "れたらしいのだ。"
	done

RuinsOfAlphResearchCenterScientist2Text:
	text "いせきのかべには"
	line "きみょうなもようが"
	cont "ある。"

	para "きっとこれがなぞを"
	line "とくかぎなのだ。"
	done

RuinsOfAlphResearchCenterScientist2Text_UnownAppeared:
	text "いせきで"
	line "みた不思議な"
	cont "<POKEMON>か？"

	para "かべのもように"
	line "そっくりなすがたを"
	cont "してるのだ。"

	para "うーむ<……>"

	para "だとするとたくさん"
	line "種類がいそうだ"
	cont "な<……>"
	done

RuinsOfAlphResearchCenterUnusedText1: ; unreferenced
	text "なんかがいせきに"
	line "なぞのもようを"
	cont "あらわせたと考えて"
	cont "いるのだ。"

	para "いまそれをじゅう"
	line "てんてきに研究して"
	cont "いる。"
	done

RuinsOfAlphResearchCenterUnusedText2: ; unreferenced
	text "わたくしの研究に"
	line "よると<……>"

	para "あのなぞのもようは"
	line "<POKEMON>センターが"
	cont "た<KOUGEKI>ころにあらわ"
	cont "れた。"

	para "つまりでんぱがか"
	line "んけいし<WATASHI>は"
	cont "ずだ<……>"
	done

RuinsOfAlphResearchCenterScientist2Text_GotAllUnown:
	text "なぜいまにな<TM>こ"
	line "だいのもようが？"

	para "なぞはふかまるばか"
	line "りだ…"
	done

RuinsOfAlphResearchCenterComputerText:
	text "アルフのいせき"

	para "ちょうさ10ねんめ"
	done

RuinsOfAlphResearchCenterComputerText_GotAllUnown:
	text "なぞの<POKEMON>め"
	line "い：アンノーン"

	para "ぜん{d:NUM_UNOWN}しゅをか"
	line "くにん。"
	done

RuinsOfAlphResearchCenterPrinterText_DoesntWork:
	text "まだつかえないよう"
	line "だ。<……>"
	done

RuinsOfAlphResearchCenterUnownPrinterText:
	text "アンノーンをいんさ"
	line "つかのう"
	done

RuinsOfAlphResearchCenterProfSilktreePhotoText:
	text "研究所そうせつしゃ"
	line "ウツギのおんしの"
	cont "写真だ"
	done

RuinsOfAlphResearchCenterAcademicBooksText:
	text "がくじゅつしょが"
	line "たくさんある"

	para "こだいのいせき<……>"
	line "こだいにんの"
	cont "なぞ<……>"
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
