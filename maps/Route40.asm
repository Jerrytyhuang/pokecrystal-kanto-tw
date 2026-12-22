	object_const_def
	const ROUTE40_OLIVINE_RIVAL1
	const ROUTE40_OLIVINE_RIVAL2
	const ROUTE40_SWIMMER_GIRL1
	const ROUTE40_SWIMMER_GIRL2
	const ROUTE40_ROCK1
	const ROUTE40_ROCK2
	const ROUTE40_ROCK3
	const ROUTE40_LASS1
	const ROUTE40_MONICA
	const ROUTE40_POKEFAN_M
	const ROUTE40_LASS2
	const ROUTE40_STANDING_YOUNGSTER

Route40_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, Route40MonicaCallback

Route40MonicaCallback:
	clearevent EVENT_BATTLE_TOWER_OPEN_CIVILIANS
	readvar VAR_WEEKDAY
	ifequal MONDAY, .MonicaAppears
	disappear ROUTE40_MONICA
	endcallback

.MonicaAppears:
	appear ROUTE40_MONICA
	endcallback

TrainerSwimmerfElaine:
	trainer SWIMMERF, ELAINE, EVENT_BEAT_SWIMMERF_ELAINE, SwimmerfElaineSeenText, SwimmerfElaineBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmerfElaineAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmerfPaula:
	trainer SWIMMERF, PAULA, EVENT_BEAT_SWIMMERF_PAULA, SwimmerfPaulaSeenText, SwimmerfPaulaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmerfPaulaAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmermSimon:
	trainer SWIMMERM, SIMON, EVENT_BEAT_SWIMMERM_SIMON, SwimmermSimonSeenText, SwimmermSimonBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmermSimonAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmermRandall:
	trainer SWIMMERM, RANDALL, EVENT_BEAT_SWIMMERM_RANDALL, SwimmermRandallSeenText, SwimmermRandallBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmermRandallAfterBattleText
	waitbutton
	closetext
	end

Route40Lass1Script:
	jumptextfaceplayer Route40Lass1Text

Route40PokefanMScript:
	special CheckMobileAdapterStatusSpecial
	iftrue .mobile
	jumptextfaceplayer Route40PokefanMText

.mobile
	jumptextfaceplayer Route40PokefanMText_Mobile

Route40Lass2Script:
	jumptextfaceplayer Route40Lass2Text

Route40StandingYoungsterScript:
	jumptextfaceplayer Route40StandingYoungsterText

MonicaScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_SHARP_BEAK_FROM_MONICA
	iftrue .Monday
	readvar VAR_WEEKDAY
	ifnotequal MONDAY, .NotMonday
	checkevent EVENT_MET_MONICA_OF_MONDAY
	iftrue .MetMonica
	writetext MeetMonicaText
	promptbutton
	setevent EVENT_MET_MONICA_OF_MONDAY
.MetMonica:
	writetext MonicaGivesGiftText
	promptbutton
	verbosegiveitem SHARP_BEAK
	iffalse .done
	setevent EVENT_GOT_SHARP_BEAK_FROM_MONICA
	writetext MonicaGaveGiftText
	waitbutton
	closetext
	end

.Monday:
	writetext MonicaMondayText
	waitbutton
.done:
	closetext
	end

.NotMonday:
	writetext MonicaNotMondayText
	waitbutton
	closetext
	end

Route40Sign:
	jumptext Route40SignText

Route40Rock:
	jumpstd SmashRockScript

Route40HiddenHyperPotion:
	hiddenitem HYPER_POTION, EVENT_ROUTE_40_HIDDEN_HYPER_POTION

Route40_StepRightUp6Movement: ; unreferenced
	step RIGHT
	step UP
	step UP
	step UP
	step UP
	step UP
	step UP
	step_end

Route40_StepUp5Movement: ; unreferenced
	step UP
	step UP
	step UP
	step UP
	step UP
	step_end

Route40_StepUp4Movement: ; unreferenced
	step UP
	step UP
	step UP
	step UP
	step_end

SwimmermSimonSeenText:
	text "水に入る前には"
	line "準備うんどう！"

	para "これはきほんだか"
	line "らな！"
	done

SwimmermSimonBeatenText:
	text "うーまい<KOUGEKI>！"
	done

SwimmermSimonAfterBattleText:
	text "ここからタンバまで"
	line "けっこうきょりが"
	cont "あるぞ！"
	done

SwimmermRandallSeenText:
	text "元気な子供なら"
	line "<POKEMON>にのらずお"
	cont "よぎなさい！"

	para "自分でおよげよ！"
	line "しま<KOUGEKI>、まけた…"
	cont "…"
	done

SwimmermRandallBeatenText:
	text "まけちゃ<KOUGEKI>"
	done

SwimmermRandallAfterBattleText:
	text "泳ぐのはぜんしんを"
	line "つかうからけんこう"
	cont "にいいことなのだ！"
	done

SwimmerfElaineSeenText:
	text "タンバまでおよぎき"
	line "るつもり？"

	para "そのまえにちょっと"
	line "ひと勝負しない？"
	done

SwimmerfElaineBeatenText:
	text "私のまけね"
	done

SwimmerfElaineAfterBattleText:
	text "およぎじゃ私の"
	line "ほうがうえだと"
	cont "思うんだけどな"
	done

SwimmerfPaulaSeenText:
	text "うきわのかわりに"
	line "うみの<POKEMON>に"
	cont "つかま<TM>るの"

	para "いらないわ。"
	line "うみの<POKEMON>に"
	done

SwimmerfPaulaBeatenText:
	text "うーんくらくらし"
	line "ちゃう"
	done

SwimmerfPaulaAfterBattleText:
	text "こうや<TM>ぷかぷか"
	line "うかんでるとなみに"
	cont "ながされちゃうのよ"
	done

Route40Lass1Text:
	text "ここからじゃみ"
	line "えないけど大きな"
	cont "海をこえていくと"
	cont "タンバ<TM>町が"
	cont "あるのよ"
	done

Route40PokefanMText:
	text "む！このさきに"
	line "いくとなにやらでっ"
	cont "かいたてものが！"
	cont "なんだなんだ？"

	para "たてものがあるぞ！"
	done

Route40PokefanMText_Mobile:
	text "む！つよそうな"
	line "<TRAINER>がいっぱ"
	cont "い入<TM>くぞ！"
	cont "なんだなんだ？"

	para "はい<TM>いくぜ。"
	line "どうしたんだ？"
	done

Route40Lass2Text:
	text "船でアサギにか"
	line "んこうにきたの！"

	para "とかいとはちが<KOUGEKI>"
	line "港まち<TM>ムードが"
	cont "いいわねえ"
	done

Route40StandingYoungsterText:
	text "バトルタワーはも"
	line "うい<KOUGEKI>？"

	para "かなり強い"
	line "<TRAINER>が"
	cont "あつま<TM>るらしい"
	cont "けど…"

	para "それだけバッジを"
	line "持っ<WATASHI>んならか"
	cont "なりいいせんいける"
	cont "んじゃない？"
	done

MeetMonicaText:
	text "ツキコ「はじめ"
	line "まして！私月曜日の"
	cont "ツキコです"

	para "わたしは"
	done

MonicaGivesGiftText:
	text "おちかづきのしるし"
	line "にはいこれ！"
	done

MonicaGaveGiftText:
	text "ツキコ「それはひこ"
	line "うタイプのこうげき"
	cont "りょくをあげる道具"

	para "あなたのとり"
	line "<POKEMON>にもたせる"
	cont "といいわよ！"
	done

MonicaMondayText:
	text "ツキコ「私のおと"
	line "うとやいもうとた"
	cont "ちがいろんな場所に"
	cont "いるわ"

	para "探して見てね！"
	done

MonicaNotMondayText:
	text "ツキコ「今日は"
	line "月曜日じゃないみた"
	cont "いね<……>残念だわ"
	done

Route40SignText:
	text "<KOKO_WA>40ばんすいど"
	line "うタンバシティ<……>"
	cont "アサギシティ"

	para "タンバ - アサギ"
	done

Route40_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  9,  5, ROUTE_40_BATTLE_TOWER_GATE, 1

	def_coord_events

	def_bg_events
	bg_event 14, 10, BGEVENT_READ, Route40Sign
	bg_event  7,  8, BGEVENT_ITEM, Route40HiddenHyperPotion

	def_object_events
	object_event 14, 15, SPRITE_OLIVINE_RIVAL, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 4, TrainerSwimmermSimon, -1
	object_event 18, 30, SPRITE_OLIVINE_RIVAL, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 5, TrainerSwimmermRandall, -1
	object_event  3, 19, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 4, TrainerSwimmerfElaine, -1
	object_event 10, 25, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 3, TrainerSwimmerfPaula, -1
	object_event  7, 11, SPRITE_ROCK, SPRITEMOVEDATA_SMASHABLE_ROCK, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route40Rock, -1
	object_event  6,  9, SPRITE_ROCK, SPRITEMOVEDATA_SMASHABLE_ROCK, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route40Rock, -1
	object_event  7,  8, SPRITE_ROCK, SPRITEMOVEDATA_SMASHABLE_ROCK, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route40Rock, -1
	object_event 11, 13, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route40Lass1Script, -1
	object_event  8, 10, SPRITE_BEAUTY, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MonicaScript, EVENT_ROUTE_40_MONICA_OF_MONDAY
	object_event  7,  6, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route40PokefanMScript, -1
	object_event 13,  4, SPRITE_LASS, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, Route40Lass2Script, -1
	object_event 16,  9, SPRITE_STANDING_YOUNGSTER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, Route40StandingYoungsterScript, EVENT_BATTLE_TOWER_OPEN_CIVILIANS
