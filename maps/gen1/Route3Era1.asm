; Route 3, round 1 (Pokemon Yellow trainers on the GSC layout; see docs/kanto_eras.md).
; Parties/levels come from Yellow's Route 3 (tools-tw/check_era1_trainers.py checks them);
; the Crystal Route 3 trainers (L29-35) only exist in round 3 (maps/Route3.asm).
	object_const_def
	const ROUTE3ERA1_BUG_CATCHER1
	const ROUTE3ERA1_YOUNGSTER1
	const ROUTE3ERA1_LASS1
	const ROUTE3ERA1_BUG_CATCHER2
	const ROUTE3ERA1_YOUNGSTER2
	const ROUTE3ERA1_LASS2
	const ROUTE3ERA1_BUG_CATCHER3
	const ROUTE3ERA1_LASS3
	const ROUTE3ERA1_SUPER_NERD
	const ROUTE3ERA1_PIKACHU

Route3Era1_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, Route3Era1PikachuCallback

Route3Era1PikachuCallback:
	special InitFollowerPikachu
	endcallback

TrainerR3BugCatcher1:
	trainer BUG_CATCHER, BUG_CATCHER_R3A, EVENT_BEAT_R3_TRAINER_0, R3BugCatcher1SeenText, R3BugCatcher1BeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer R3BugCatcher1AfterText

TrainerR3Youngster1:
	trainer YOUNGSTER, YOUNGSTER_R3A, EVENT_BEAT_R3_TRAINER_1, R3Youngster1SeenText, R3Youngster1BeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer R3Youngster1AfterText

TrainerR3Lass1:
	trainer LASS, LASS_R3A, EVENT_BEAT_R3_TRAINER_2, R3Lass1SeenText, R3Lass1BeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer R3Lass1AfterText

TrainerR3BugCatcher2:
	trainer BUG_CATCHER, BUG_CATCHER_R3B, EVENT_BEAT_R3_TRAINER_3, R3BugCatcher2SeenText, R3BugCatcher2BeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer R3BugCatcher2AfterText

TrainerR3Youngster2:
	trainer YOUNGSTER, YOUNGSTER_R3B, EVENT_BEAT_R3_TRAINER_4, R3Youngster2SeenText, R3Youngster2BeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer R3Youngster2AfterText

TrainerR3Lass2:
	trainer LASS, LASS_R3B, EVENT_BEAT_R3_TRAINER_5, R3Lass2SeenText, R3Lass2BeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer R3Lass2AfterText

TrainerR3BugCatcher3:
	trainer BUG_CATCHER, BUG_CATCHER_R3C, EVENT_BEAT_R3_TRAINER_6, R3BugCatcher3SeenText, R3BugCatcher3BeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer R3BugCatcher3AfterText

TrainerR3Lass3:
	trainer LASS, LASS_R3C, EVENT_BEAT_R3_TRAINER_7, R3Lass3SeenText, R3Lass3BeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer R3Lass3AfterText

Route3Era1SuperNerdScript:
	jumptextfaceplayer Route3Era1SuperNerdText

Route3Era1Sign:
	jumptext Route3Era1SignText

Route3Era1SuperNerdText:
	text "ふう…ちょっとやす"
	line "ませてくれ…はぁ…"

	para "ハナダからの"
	line "トンネルはほんとに"
	cont "つかれたよ！"
	done

Route3Era1SignText:
	text "3<ROUTE>このさきお"
	line "つきみやま"
	done

R3BugCatcher1SeenText:
	text "やあ！トキワのも"
	line "りであ<KOUGEKI>よな！"
	done

R3BugCatcher1BeatenText:
	text "また負けてし"
	line "ま<KOUGEKI>！"
	done

R3BugCatcher1AfterText:
	text "森にはいない"
	line "<POKEMON>もたくさん"
	cont "いるんだぜ！"
	done

R3Youngster1SeenText:
	text "やあ！たんパンがう"
	line "ごきやすくてすきさ"
	done

R3Youngster1BeatenText:
	text "しんじられない！"
	done

R3Youngster1AfterText:
	text "<PC>に<POKEMON>"
	line "をあずけてるかい？"
	cont "1つのボックスに"
	cont "20ぴき入るんだぜ"
	done

R3Lass1SeenText:
	text "今あたしをみた"
	line "でしょ？"
	done

R3Lass1BeatenText:
	text "ひどいわ！"
	done

R3Lass1AfterText:
	text "勝負がいやなら"
	line "じっとみつめちゃ"
	cont "ダメよ！"
	done

R3BugCatcher2SeenText:
	text "<TRAINER>かい？"
	line "勝負しようぜ！"
	done

R3BugCatcher2BeatenText:
	text "新しい<POKEMON>がい"
	line "ればかてたのにな！"
	done

R3BugCatcher2AfterText:
	text "<PC>のボックス"
	line "がいっぱいに"
	cont "な<KOUGEKI>らかえればい"
	cont "いのさ！"
	done

R3Lass2SeenText:
	text "今のめせんきに"
	line "な<KOUGEKI>わ！"
	done

R3Lass2BeatenText:
	text "もうすこしやさしく"
	line "してよ！"
	done

R3Lass2AfterText:
	text "た高いたくないなら"
	line "みつからないように"
	cont "するのね！"
	done

R3Youngster2SeenText:
	text "あれっ！きみはたん"
	line "パンじゃないのか！"
	done

R3Youngster2BeatenText:
	text "負けた！負けた！"
	line "負けた！"
	done

R3Youngster2AfterText:
	text "オレはいちねんじゅ"
	line "うふゆでもたんパン"
	cont "なんだぜ！"
	done

R3BugCatcher3SeenText:
	text "新しい<POKEMON>と"
	line "勝負しようぜ！"
	done

R3BugCatcher3BeatenText:
	text "ぼろぼろにやられち"
	line "ま<KOUGEKI>！"
	done

R3BugCatcher3AfterText:
	text "育てた<POKEMON>は"
	line "野生より強くなるん"
	cont "だぜ！"
	done

R3Lass3SeenText:
	text "きゃっ！いまあ"
	line "た<KOUGEKI>でしょ？"
	done

R3Lass3BeatenText:
	text "これだけなの？"
	done

R3Lass3AfterText:
	text "4<ROUTE>はおつきみ"
	line "やまのふもと"
	done

Route3Era1_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 52,  1, MOUNT_MOON, 1

	def_coord_events

	def_bg_events
	bg_event 49, 13, BGEVENT_READ, Route3Era1Sign

	def_object_events
	object_event  6,  7, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 3, TrainerR3BugCatcher1, -1
	object_event 13,  2, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 2, TrainerR3Youngster1, -1
	object_event 19,  2, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 2, TrainerR3Lass1, -1
	object_event 22,  7, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 1, TrainerR3BugCatcher2, -1
	object_event 27, 11, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerR3Youngster2, -1
	object_event 35,  6, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerR3Lass2, -1
	object_event 37, 12, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 1, TrainerR3BugCatcher3, -1
	object_event 51,  6, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerR3Lass3, -1
	object_event 53,  3, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, Route3Era1SuperNerdScript, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
