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
	text "安：我和安妮可是"
	line "同心協力的喔！"
	done

TwinsAnnandanne1BeatenText:
	text "安與安妮：唔……"
	line "你稍微太強了點。"
	done

TwinsAnnandanne1AfterBattleText:
	text "安：我知道妹妹和"
	line "我的寶可夢心裡"
	cont "都在想什麼喔。"
	done

TwinsAnnandanne2SeenText:
	text "安妮：我和安可是"
	line "同心協力的喔！"
	done

TwinsAnnandanne2BeatenText:
	text "安與安妮：唔……"
	line "你稍微太強了點。"
	done

TwinsAnnandanne2AfterBattleText:
	text "安妮：我們和"
	line "寶可夢的心情都是"
	cont "相通的喔。"
	done

PsychicGregSeenText:
	text "寶可夢一旦睡著，"
	line "就什麼都做不了。"

	para "就讓你見識一下"
	line "那有多可怕吧！"
	done

PsychicGregBeatenText:
	text "我輸了。真令人"
	line "難過……"
	done

PsychicGregAfterBattleText:
	text "讓寶可夢睡眠或"
	line "麻痺，都是很棒的"
	cont "對戰技巧喔。"
	done

MeetSunnyText:
	text "星琪日：嗨！"

	para "我是星期日的"
	line "星琪日，也就是說"
	cont "今天是星期日喔！"
	done

SunnyGivesGiftText1:
	text "人家交代我，只要"
	line "遇見你就要把這個"
	cont "交給你！"
	done

SunnyGivesGiftText2:
	text "人家交代我，只要"
	line "遇見你就要把這個"
	cont "交給你！"
	done

SunnyGaveGiftText:
	text "星琪日：那個東西"
	line "……"

	para "嗯……"

	para "……是什麼來著……"

	para "……"

	para "喔！我想起來了！"

	para "要讓會電屬性招式"
	line "的寶可夢帶著它。"

	para "星琪一姊姊說它能"
	line "提升電屬性招式的"
	cont "威力喔！"
	done

SunnySundayText:
	text "星琪日：我的哥哥"
	line "姊姊是星琪一、"
	cont "星琪二、水三、"
	cont "星琪四、星琪五和"
	cont "薩托斯。"

	para "他們全部都比我"
	line "大喔！"
	done

SunnyNotSundayText:
	text "星琪日：今天不是"
	line "星期日嗎？"
	cont "嗯……我忘記了！"
	done

Route37SignText:
	text "37號道路"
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
