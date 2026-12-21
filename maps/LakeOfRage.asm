	object_const_def
	const LAKEOFRAGE_LANCE
	const LAKEOFRAGE_GRAMPS
	const LAKEOFRAGE_SUPER_NERD1
	const LAKEOFRAGE_COOLTRAINER_F1
	const LAKEOFRAGE_FISHER1
	const LAKEOFRAGE_FISHER2
	const LAKEOFRAGE_COOLTRAINER_M
	const LAKEOFRAGE_COOLTRAINER_F2
	const LAKEOFRAGE_GYARADOS
	const LAKEOFRAGE_WESLEY
	const LAKEOFRAGE_POKE_BALL1
	const LAKEOFRAGE_POKE_BALL2

LakeOfRage_MapScripts:
	def_scene_scripts
	scene_script LakeOfRageNoop1Scene ; unusable
	scene_script LakeOfRageNoop2Scene ; unusable

	def_callbacks
	callback MAPCALLBACK_NEWMAP, LakeOfRageFlypointCallback
	callback MAPCALLBACK_OBJECTS, LakeOfRageWesleyCallback

LakeOfRageNoop1Scene:
	end

LakeOfRageNoop2Scene:
	end

LakeOfRageFlypointCallback:
	setflag ENGINE_FLYPOINT_LAKE_OF_RAGE
	endcallback

LakeOfRageWesleyCallback:
	readvar VAR_WEEKDAY
	ifequal WEDNESDAY, .WesleyAppears
	disappear LAKEOFRAGE_WESLEY
	endcallback

.WesleyAppears:
	appear LAKEOFRAGE_WESLEY
	endcallback

LakeOfRageLanceScript:
	checkevent EVENT_REFUSED_TO_HELP_LANCE_AT_LAKE_OF_RAGE
	iftrue .AskAgainForHelp
	opentext
	writetext LakeOfRageLanceForcedToEvolveText
	promptbutton
	faceplayer
	writetext LakeOfRageLanceIntroText
	yesorno
	iffalse .RefusedToHelp
.AgreedToHelp:
	writetext LakeOfRageLanceRadioSignalText
	waitbutton
	closetext
	playsound SFX_WARP_TO
	applymovement LAKEOFRAGE_LANCE, LakeOfRageLanceTeleportIntoSkyMovement
	disappear LAKEOFRAGE_LANCE
	clearevent EVENT_MAHOGANY_MART_LANCE_AND_DRAGONITE
	setevent EVENT_DECIDED_TO_HELP_LANCE
	setmapscene MAHOGANY_MART_1F, SCENE_MAHOGANYMART1F_LANCE_UNCOVERS_STAIRS
	end

.RefusedToHelp:
	writetext LakeOfRageLanceRefusedText
	waitbutton
	closetext
	setevent EVENT_REFUSED_TO_HELP_LANCE_AT_LAKE_OF_RAGE
	end

.AskAgainForHelp:
	faceplayer
	opentext
	writetext LakeOfRageLanceAskHelpText
	yesorno
	iffalse .RefusedToHelp
	sjump .AgreedToHelp

RedGyarados:
	opentext
	writetext LakeOfRageGyaradosCryText
	pause 15
	cry GYARADOS
	closetext
	loadwildmon GYARADOS, 30
	loadvar VAR_BATTLETYPE, BATTLETYPE_FORCESHINY
	startbattle
	ifequal LOSE, .NotBeaten
	disappear LAKEOFRAGE_GYARADOS
.NotBeaten:
	reloadmapafterbattle
	opentext
	giveitem RED_SCALE
	waitsfx
	writetext LakeOfRageGotRedScaleText
	playsound SFX_ITEM
	waitsfx
	itemnotify
	closetext
	setscene 0 ; Lake of Rage does not have a scene variable
	appear LAKEOFRAGE_LANCE
	end

LakeOfRageGrampsScript:
	faceplayer
	opentext
	checkevent EVENT_CLEARED_ROCKET_HIDEOUT
	iftrue .ClearedRocketHideout
	writetext LakeOfRageGrampsText
	waitbutton
	closetext
	end

.ClearedRocketHideout:
	writetext LakeOfRageGrampsText_ClearedRocketHideout
	waitbutton
	closetext
	end

LakeOfRageSuperNerdScript:
	jumptextfaceplayer LakeOfRageSuperNerdText

LakeOfRageCooltrainerFScript:
	jumptextfaceplayer LakeOfRageCooltrainerFText

LakeOfRageSign:
	jumptext LakeOfRageSignText

MagikarpHouseSignScript:
	opentext
	writetext FishingGurusHouseSignText
	checkevent EVENT_CLEARED_ROCKET_HIDEOUT
	iftrue .MagikarpLengthRecord
	waitbutton
	closetext
	end

.MagikarpLengthRecord:
	promptbutton
	special MagikarpHouseSign
	closetext
	end

TrainerFisherAndre:
	trainer FISHER, ANDRE, EVENT_BEAT_FISHER_ANDRE, FisherAndreSeenText, FisherAndreBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext FisherAndreAfterBattleText
	waitbutton
	closetext
	end

TrainerFisherRaymond:
	trainer FISHER, RAYMOND, EVENT_BEAT_FISHER_RAYMOND, FisherRaymondSeenText, FisherRaymondBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext FisherRaymondAfterBattleText
	waitbutton
	closetext
	end

TrainerCooltrainermAaron:
	trainer COOLTRAINERM, AARON, EVENT_BEAT_COOLTRAINERM_AARON, CooltrainermAaronSeenText, CooltrainermAaronBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CooltrainermAaronAfterBattleText
	waitbutton
	closetext
	end

TrainerCooltrainerfLois:
	trainer COOLTRAINERF, LOIS, EVENT_BEAT_COOLTRAINERF_LOIS, CooltrainerfLoisSeenText, CooltrainerfLoisBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CooltrainerfLoisAfterBattleText
	waitbutton
	closetext
	end

WesleyScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_BLACKBELT_FROM_WESLEY
	iftrue WesleyWednesdayScript
	readvar VAR_WEEKDAY
	ifnotequal WEDNESDAY, WesleyNotWednesdayScript
	checkevent EVENT_MET_WESLEY_OF_WEDNESDAY
	iftrue .MetWesley
	writetext MeetWesleyText
	promptbutton
	setevent EVENT_MET_WESLEY_OF_WEDNESDAY
.MetWesley:
	writetext WesleyGivesGiftText
	promptbutton
	verbosegiveitem BLACKBELT_I
	iffalse WesleyDoneScript
	setevent EVENT_GOT_BLACKBELT_FROM_WESLEY
	writetext WesleyGaveGiftText
	waitbutton
	closetext
	end

WesleyWednesdayScript:
	writetext WesleyWednesdayText
	waitbutton
WesleyDoneScript:
	closetext
	end

WesleyNotWednesdayScript:
	writetext WesleyNotWednesdayText
	waitbutton
	closetext
	end

LakeOfRageElixer:
	itemball ELIXER

LakeOfRageTMDetect:
	itemball TM_DETECT

LakeOfRageHiddenFullRestore:
	hiddenitem FULL_RESTORE, EVENT_LAKE_OF_RAGE_HIDDEN_FULL_RESTORE

LakeOfRageHiddenRareCandy:
	hiddenitem RARE_CANDY, EVENT_LAKE_OF_RAGE_HIDDEN_RARE_CANDY

LakeOfRageHiddenMaxPotion:
	hiddenitem MAX_POTION, EVENT_LAKE_OF_RAGE_HIDDEN_MAX_POTION

LakeOfRageLanceTeleportIntoSkyMovement:
	teleport_from
	step_end

LakeOfRageLanceForcedToEvolveText:
	text "この湖はギャラドス"
	line "ばかりだ……"

	para "コイキングがむりや"
	line "り"
	cont "進化させられたのか"
	cont "……"
	done

LakeOfRageLanceIntroText:
	text "きみもうわさをきい"
	line "て"
	cont "ここにきたのかい？"

	para "きみは<PLAYER>か？"
	line "オレはワタル。"
	cont "きみと"
	cont "おなじトレーナーだ"
	cont "。"

	para "へんなうわさをきい"
	line "て"
	cont "しらべにきたんだ…"
	cont "…"

	para "さっきのたたかい、"
	line "みさせてもらったよ"
	cont "<PLAY_G>"

	para "きみはかなりのうで"
	line "の"
	cont "トレーナーだと"
	cont "みうけた。"

	para "よかったらちょうさ"
	line "を"
	cont "てつだってくれない"
	cont "か？"
	done

LakeOfRageLanceRadioSignalText:
	text "ワタル「よし、感謝"

	para "どうやらコイキング"
	line "が"
	cont "無理やり進化してい"
	cont "る。"

	para "チョウジタウンから"
	line "の"
	cont "あやしい電波が原因"
	cont "だ。"

	para "チョウジで待つぞ。"
	line "<PLAY_G>。"
	done

LakeOfRageLanceRefusedText:
	text "そうか…きがかわっ"
	line "たら"
	cont "またてつだってくれ"
	cont "。"
	cont "……"
	done

LakeOfRageLanceAskHelpText:
	text "よお。"
	line "ワタル「ん？"
	cont "てつだって"
	done

LakeOfRageGyaradosCryText:
	text "くれる気になったか"
	line "い？"
	done

LakeOfRageGotRedScaleText:
	text "<PLAYER>は"
	line "赤いウロコを手に入"
	cont "れた"
	done

LakeOfRageGrampsText:
	text "ギャラドスがおこっ"
	line "てる！"

	para "ふきつな前ぶれだ！"
	done

LakeOfRageGrampsText_ClearedRocketHideout:
	text "ふきつ名前ぶれだ！"
	line "ははっ！コイキング"
	cont "が"
	done

LakeOfRageSuperNerdText:
	text "つれはじめたぞ！"
	line "あばれたギャラドス"
	cont "が"
	cont "つくったみずうみだ"
	cont "と"

	para "きいたことがある。"
	line "こんかいのことと"
	done

LakeOfRageCooltrainerFText:
	text "かんけいあるのかな"
	line "？"
	cont "みまちがいか？"
	cont "みずうみにあかい"

	para "ギャラドスがいたぞ"
	line "……"
	cont "ふつうギャラドスは"
	done

FisherAndreSeenText:
	text "あおいんじゃないの"
	line "か？"
	cont "つりたてのポケモン"
	cont "で"
	done

FisherAndreBeatenText:
	text "勝負だ！"
	line "つりはじょうずだが"
	cont "ポケモン勝負は"
	done

FisherAndreAfterBattleText:
	text "にがてなんだよなあ"
	line "……"
	cont "つりならまけないぜ"
	cont "。"
	cont "1日中ポケモンを"
	done

FisherRaymondSeenText:
	text "つってるからな。"
	line "なんどつっても"
	cont "おなじポケモンばか"
	cont "り"
	done

FisherRaymondBeatenText:
	text "つれるんだ……"
	done

FisherRaymondAfterBattleText:
	text "糸がからまっちまっ"
	line "た！"
	cont "なんでいいポケモン"
	cont "が"
	done

CooltrainermAaronSeenText:
	text "つれないんだ？"
	line "トレーナーと目が合"
	cont "えば"
	cont "勝負しなくては"

	para "ならない。"
	done

CooltrainermAaronBeatenText:
	text "それがうんめいなの"
	line "だ！"
	cont "ふう……"
	done

CooltrainermAaronAfterBattleText:
	text "いい勝負だった。"
	line "ポケモンもトレーナ"
	cont "ーも"
	cont "たたかいをとおして"
	done

CooltrainerfLoisSeenText:
	text "つよくなるのだ。"
	line "あかいギャラドスが"

	para "いなくなってる？"

	para "にげたのか？"
	line "むだあしだったのか"
	cont "？"

	para "そういえば、勝負"
	line "しようぜ！"
	done

CooltrainerfLoisBeatenText:
	text "みごとだ！"
	done

CooltrainerfLoisAfterBattleText:
	text "そういえば昔"
	line "ピンクのバタフリー"
	cont "を"
	cont "みたことがあるぞ。"
	done

MeetWesleyText:
	text "ミズオ「やあ！"

	para "今日はすい曜日。"
	line "水曜のミズオだよ！"
	done

WesleyGivesGiftText:
	text "よろしくね。"
	line "記念にこれをどうぞ"
	cont "！"
	done

WesleyGaveGiftText:
	text "ミズオ「くろおびは"
	line "かくとうタイプのわ"
	cont "ざの"
	cont "いりょくをあげるよ"
	cont "。"
	done

WesleyWednesdayText:
	text "ミズオ「ボクを見つ"
	line "けた"
	cont "なんて、もしかして"

	para "ほかの今日だいにも"
	line "あったのかな。"

	para "それともぐうぜんか"
	line "な？"
	done

WesleyNotWednesdayText:
	text "ミズオ「今日はすい"
	line "よう"
	cont "じゃないから残念だ"
	cont "。"
	done

LakeOfRageSignText:
	text "いかりのみずうみ"
	line "べつめいギャラドス"
	cont "こ。"
	done

FishingGurusHouseSignText:
	text "つりめいじんのいえ"
	done

LakeOfRage_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  7,  3, LAKE_OF_RAGE_HIDDEN_POWER_HOUSE, 1
	warp_event 27, 31, LAKE_OF_RAGE_MAGIKARP_HOUSE, 1

	def_coord_events

	def_bg_events
	bg_event 21, 27, BGEVENT_READ, LakeOfRageSign
	bg_event 25, 31, BGEVENT_READ, MagikarpHouseSignScript
	bg_event 11, 28, BGEVENT_ITEM, LakeOfRageHiddenFullRestore
	bg_event  4,  4, BGEVENT_ITEM, LakeOfRageHiddenRareCandy
	bg_event 35,  5, BGEVENT_ITEM, LakeOfRageHiddenMaxPotion

	def_object_events
	object_event 21, 28, SPRITE_LANCE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, LakeOfRageLanceScript, EVENT_LAKE_OF_RAGE_LANCE
	object_event 20, 26, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, LakeOfRageGrampsScript, -1
	object_event 36, 13, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, LakeOfRageSuperNerdScript, -1
	object_event 25, 29, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, LakeOfRageCooltrainerFScript, -1
	object_event 30, 23, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerFisherAndre, EVENT_LAKE_OF_RAGE_CIVILIANS
	object_event 24, 26, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerFisherRaymond, EVENT_LAKE_OF_RAGE_CIVILIANS
	object_event  4, 15, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerCooltrainermAaron, EVENT_LAKE_OF_RAGE_CIVILIANS
	object_event 36,  7, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 0, TrainerCooltrainerfLois, EVENT_LAKE_OF_RAGE_CIVILIANS
	object_event 18, 22, SPRITE_GYARADOS, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, RedGyarados, EVENT_LAKE_OF_RAGE_RED_GYARADOS
	object_event  4,  4, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, WesleyScript, EVENT_LAKE_OF_RAGE_WESLEY_OF_WEDNESDAY
	object_event  7, 10, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, LakeOfRageElixer, EVENT_LAKE_OF_RAGE_ELIXER
	object_event 35,  2, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, LakeOfRageTMDetect, EVENT_LAKE_OF_RAGE_TM_DETECT
