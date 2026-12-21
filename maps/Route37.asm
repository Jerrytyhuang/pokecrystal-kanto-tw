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
	text "アン「アンと"
	line "わたしは"
	cont "いき ぴったり"
	cont "なの！"
	done

TwinsAnnandanne1BeatenText:
	text "二人「うーん…"
	line "ちょっと"
	cont "強いわね。"
	done

TwinsAnnandanne1AfterBattleText:
	text "アン「いもうとの"
	line "こともポケモンのこ"
	cont "とも"
	cont "ぜんぶ わかるの。"
	done

TwinsAnnandanne2SeenText:
	text "アニ「アンと"
	line "わたしは"
	cont "いき ぴったり"
	cont "なの！"
	done

TwinsAnnandanne2BeatenText:
	text "二人「うーん…"
	line "ちょっと"
	cont "強いわね。"
	done

TwinsAnnandanne2AfterBattleText:
	text "アニ「わたしたちと"
	line "ポケモンの"
	cont "気持ちは"
	cont "ひとつ なの。"
	done

PsychicGregSeenText:
	text "ポケモンは"
	line "ねむると"
	cont "なにも できないぞ"
	cont "。"

	para "その こわさを"
	line "みせて やる！"
	done

PsychicGregBeatenText:
	text "まけた。悲しい"
	line "な…"
	done

PsychicGregAfterBattleText:
	text "ねむり や まひは"
	line "勝負の いい"
	cont "テクニック だぞ。"
	done

MeetSunnyText:
	text "ニチコ「やあ！"

	para "にち曜日の"
	line "ニチコ だよ。"
	cont "つまり"
	cont "今日は にち曜日！"
	done

SunnyGivesGiftText1:
	text "きみに あったら"
	line "これを わたせって"
	cont "いわれた んだ！"
	done

SunnyGivesGiftText2:
	text "きみに あったら"
	line "これを わたせって"
	cont "いわれた んだ！"
	done

SunnyGaveGiftText:
	text "ニチコ「それはね…"
	line "……"

	para "えーっと…"

	para "…なんだったっけ…"

	para "……"

	para "あっ！ おもいだし"
	line "た！"

	para "電気 タイプの"
	line "ポケモンに"
	cont "もたせて。"

	para "ツキコねえちゃんが"
	line "電気 わざが"
	cont "つよくなる って！"
	done

SunnySundayText:
	text "ニチコ「今日だいは"
	line "ツキコ、ヒコ、"
	cont "ミズオ、モクオ、"
	cont "カネオ、そして"
	cont "ドヨウ だ。"

	para "みんな わたしより"
	line "おっきい んだよ！"
	done

SunnyNotSundayText:
	text "ニチコ「今日は"
	line "にち曜日"
	cont "じゃない？"
	cont "あれ… 忘れた！"
	done

Route37SignText:
	text "37ばん 道路"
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
