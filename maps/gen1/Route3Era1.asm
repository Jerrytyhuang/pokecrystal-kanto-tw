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
	text "ふぅ… ちょっと"
	line "やすませてくれ…"
	cont "はぁ…"

	para "ハナダからのトンネ"
	line "ルはほんとに"
	cont "つかれたよ！"
	done

Route3Era1SignText:
	text "3ばん道路このさき"
	line "おつきみやま"
	done

R3BugCatcher1SeenText:
	text "やあ！"
	line "トキワのもりであっ"
	cont "たよな！"
	done

R3BugCatcher1BeatenText:
	text "また まけて"
	line "しまった！"
	done

R3BugCatcher1AfterText:
	text "もりには"
	line "いないポケモンもた"
	cont "くさん"
	cont "いるんだぜ！"
	done

R3Youngster1SeenText:
	text "やあ！"
	line "たんパンがうごきや"
	cont "すくて すきさ"
	done

R3Youngster1BeatenText:
	text "しんじられない！"
	done

R3Youngster1AfterText:
	text "パソコンに"
	line "ポケモンをあずけて"
	cont "るかい？1つの"
	cont "ボックスに20ぴき"
	cont "はいるんだぜ"
	done

R3Lass1SeenText:
	text "いま あたしを"
	line "みたでしょ？"
	done

R3Lass1BeatenText:
	text "ひどいわ！"
	done

R3Lass1AfterText:
	text "勝負が いやなら"
	line "じっと みつめちゃ"
	cont "ダメよ！"
	done

R3BugCatcher2SeenText:
	text "トレーナーかい？"
	line "勝負 しようぜ！"
	done

R3BugCatcher2BeatenText:
	text "新しい"
	line "ポケモンがいれば"
	cont "かてたのにな！"
	done

R3BugCatcher2AfterText:
	text "パソコンの"
	line "ボックスがいっぱい"
	cont "に なったらかえれ"
	cont "ば いいのさ！"
	done

R3Lass2SeenText:
	text "いまの めせん、"
	line "きに なったわ！"
	done

R3Lass2BeatenText:
	text "もうすこし"
	line "やさしくしてよ！"
	done

R3Lass2AfterText:
	text "たたかいたくないな"
	line "らみつからないよう"
	cont "にするのね！"
	done

R3Youngster2SeenText:
	text "あれっ！"
	line "きみはたんパンじゃ"
	cont "ないのか！"
	done

R3Youngster2BeatenText:
	text "まけた！"
	line "まけた！ まけた！"
	done

R3Youngster2AfterText:
	text "オレは"
	line "いちねんじゅうふゆ"
	cont "でも たんパンなん"
	cont "だぜ！"
	done

R3BugCatcher3SeenText:
	text "新しい ポケモンと"
	line "勝負 しようぜ！"
	done

R3BugCatcher3BeatenText:
	text "ぼろぼろに"
	line "やられちまった！"
	done

R3BugCatcher3AfterText:
	text "そだてた"
	line "ポケモンは野生より"
	cont "つよく"
	cont "なるんだぜ！"
	done

R3Lass3SeenText:
	text "きゃっ！ いま"
	line "あたったでしょ？"
	done

R3Lass3BeatenText:
	text "これだけなの？"
	done

R3Lass3AfterText:
	text "4ばん道路はおつき"
	line "みやまの ふもと"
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
