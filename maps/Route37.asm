	object_const_def
	const ROUTE37_WEIRD_TREE1
	const ROUTE37_WEIRD_TREE2
	const ROUTE37_YOUNGSTER
	const ROUTE37_FRUIT_TREE1
	const ROUTE37_SUNNY
	const ROUTE37_FRUIT_TREE2
	const ROUTE37_FRUIT_TREE3

Route37_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, Route37SunnyCallback

Route37SunnyCallback:
	readvar VAR_WEEKDAY
	ifequal SUNDAY, .SunnyAppears
	disappear ROUTE37_SUNNY
	endcallback

.SunnyAppears:
	appear ROUTE37_SUNNY
	endcallback

TrainerTwinsAnnandanne1:
	trainer TWINS, ANNANDANNE1, EVENT_BEAT_TWINS_ANN_AND_ANNE, TwinsAnnandanne1SeenText, TwinsAnnandanne1BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext TwinsAnnandanne1AfterBattleText
	waitbutton
	closetext
	end

TrainerTwinsAnnandanne2:
	trainer TWINS, ANNANDANNE2, EVENT_BEAT_TWINS_ANN_AND_ANNE, TwinsAnnandanne2SeenText, TwinsAnnandanne2BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext TwinsAnnandanne2AfterBattleText
	waitbutton
	closetext
	end

TrainerPsychicGreg:
	trainer PSYCHIC_T, GREG, EVENT_BEAT_PSYCHIC_GREG, PsychicGregSeenText, PsychicGregBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PsychicGregAfterBattleText
	waitbutton
	closetext
	end

SunnyScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_MAGNET_FROM_SUNNY
	iftrue SunnySundayScript
	readvar VAR_WEEKDAY
	ifnotequal SUNDAY, SunnyNotSundayScript
	checkevent EVENT_MET_SUNNY_OF_SUNDAY
	iftrue .MetSunny
	writetext MeetSunnyText
	promptbutton
	setevent EVENT_MET_SUNNY_OF_SUNDAY
.MetSunny:
	checkflag ENGINE_PLAYER_IS_FEMALE
	iftrue .Kris
	writetext SunnyGivesGiftText1
	promptbutton
	sjump .next
.Kris:
	writetext SunnyGivesGiftText2
	promptbutton
.next
	verbosegiveitem MAGNET
	iffalse SunnyDoneScript
	setevent EVENT_GOT_MAGNET_FROM_SUNNY
	writetext SunnyGaveGiftText
	waitbutton
	closetext
	end

SunnySundayScript:
	writetext SunnySundayText
	waitbutton
SunnyDoneScript:
	closetext
	end

SunnyNotSundayScript:
	writetext SunnyNotSundayText
	waitbutton
	closetext
	end

Route37Sign:
	jumptext Route37SignText

Route37FruitTree1:
	fruittree FRUITTREE_ROUTE_37_1

Route37FruitTree2:
	fruittree FRUITTREE_ROUTE_37_2

Route37FruitTree3:
	fruittree FRUITTREE_ROUTE_37_3

Route37HiddenEther:
	hiddenitem ETHER, EVENT_ROUTE_37_HIDDEN_ETHER

TwinsAnnandanne1SeenText:
	text "マナ「カナと"
	line "二人力あわせてが"
	cont "んばるです！"
	done

TwinsAnnandanne1BeatenText:
	text "マナとカナ「む"
	line "うちょっとつよす"
	cont "ぎです"
	done

TwinsAnnandanne1AfterBattleText:
	text "マナ「おねえちゃん"
	line "と<POKEMON>の考えて"
	cont "ることわかるですの"
	done

TwinsAnnandanne2SeenText:
	text "カナ「マナと"
	line "二人力あわせてが"
	cont "んばるです！"
	done

TwinsAnnandanne2BeatenText:
	text "マナとカナ「む"
	line "うちょっとつよす"
	cont "ぎです"
	done

TwinsAnnandanne2AfterBattleText:
	text "カナ「あたしたち"
	line "二人と<POKEMON>は"
	cont "おなじ気持ちなの"
	done

PsychicGregSeenText:
	text "<POKEMON>ねむら"
	line "されるとなにも"
	cont "できなくなるその"
	cont "こわさ教えてやる！"

	para "その こわさを"
	line "みせて やる！"
	done

PsychicGregBeatenText:
	text "負けた<……>かなり"
	line "悲しいなあ"
	done

PsychicGregAfterBattleText:
	text "ねむらせたりま"
	line "ひさせたり相手の"
	cont "じゆうをうばうの"
	cont "はじゅうような"
	cont "テクニックだね"
	done

MeetSunnyText:
	text "ニチオ「ぼくねー"
	line "日曜日のニチオ"
	cont "だよ！"

	para "にち曜日の"
	line "ニチコ だよ。"
	cont "つまり"
	cont "今日は にち曜日！"
	done

SunnyGivesGiftText1:
	text "おにいちゃんに"
	line "あ<KOUGEKI>らねこれわ"
	cont "たせ<TM>いわれて"
	cont "んの！"
	done

SunnyGivesGiftText2:
	text "おねえちゃんに"
	line "あ<KOUGEKI>らねこれわ"
	cont "たせ<TM>いわれて"
	cont "んの！"
	done

SunnyGaveGiftText:
	text "ニチオ「それはねー"

	para "えっとねー"

	para "<……>なんだ<KOUGEKI>か"
	line "なあ？"

	para "<……><……><……>"

	para "あ！おもいだ"
	line "したあ！"

	para "電気タイプのわざを"
	line "覚えた<POKEMON>に"
	cont "もたせるとわざの"
	cont "いりょくが強く"
	cont "なる<TM>！ツキコ"
	cont "おねえちゃんが"
	cont "い<TM>たよ！"

	para "ツキコねえちゃんが"
	line "電気 わざが"
	cont "つよくなる <TM>！"
	done

SunnySundayText:
	text "ニチオ「ツキコ"
	line "おねえちゃん"
	cont "とーヒコおねえちゃ"
	cont "んとーミズオおに"
	cont "いちゃんとーモクオ"
	cont "おにいちゃん"
	cont "とーカネコおねえ"
	cont "ちゃんとーツチオ"
	cont "おにいちゃん！"

	para "ぼくすえっこな"
	line "んだ！"
	done

SunnyNotSundayText:
	text "ニチオ「今日は"
	line "日曜日じゃない"
	cont "のー？えっとねー"
	cont "わすれちゃ<KOUGEKI>！"
	done

Route37SignText:
	text "<KOKO_WA>37ばん道路"
	done

Route37_MapEvents:
	db 0, 0 ; filler

	def_warp_events

	def_coord_events

	def_bg_events
	bg_event  5,  3, BGEVENT_READ, Route37Sign
	bg_event  4,  2, BGEVENT_ITEM, Route37HiddenEther

	def_object_events
	object_event  6, 12, SPRITE_WEIRD_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerTwinsAnnandanne1, -1
	object_event  7, 12, SPRITE_WEIRD_TREE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerTwinsAnnandanne2, -1
	object_event  6,  6, SPRITE_YOUNGSTER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerPsychicGreg, -1
	object_event 13,  5, SPRITE_FRUIT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route37FruitTree1, -1
	object_event 16,  8, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SunnyScript, EVENT_ROUTE_37_SUNNY_OF_SUNDAY
	object_event 16,  5, SPRITE_FRUIT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route37FruitTree2, -1
	object_event 15,  7, SPRITE_FRUIT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route37FruitTree3, -1
