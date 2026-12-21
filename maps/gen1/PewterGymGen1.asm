; Pewter Gym, Gen 1 layout and Brock (round 1).  Scripts: PewterGym_MapScripts.
; Rematch: after the first win (and the TM), talking to Brock offers a
; rematch whose party is picked by badge count (BROCK_REMATCH1..8, generated
; by tools-tw/gen_rematch.py).  Rematches pay prize money only.
	object_const_def
	const PEWTERGYMG1_BROCK
	const PEWTERGYMG1_CAMPER
	const PEWTERGYMG1_GYM_GUIDE

PewterGymG1BrockScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_BROCK_GEN1
	iftrue .Beaten
	writetext PewterGymG1BrockIntroText
	waitbutton
	closetext
	winlosstext PewterGymG1BrockWinText, 0
	loadtrainer BROCK, BROCK_GEN1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_BROCK_GEN1
	setevent EVENT_BEAT_PEWTER_GYM_JR_TRAINER
	opentext
	writetext PewterGymG1ReceivedBadgeText
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_BOULDERBADGE
	setevent EVENT_GYM_LEADER_JUST_BEATEN_G1
	writetext PewterGymG1BadgeInfoText
	waitbutton
	sjump .GiveTM

.Beaten:
	checkevent EVENT_GOT_TM34_PEWTER
	iffalse .GiveTM
	checkevent EVENT_GYM_LEADER_JUST_BEATEN_G1 ; rematch only on a later visit
	iftrue .NoRematch
	writetext PewterGymG1RematchAskText
	yesorno
	iffalse .NoRematch
	writetext PewterGymG1RematchAcceptText
	waitbutton
	closetext
	winlosstext PewterGymG1RematchWinText, 0
	readvar VAR_BADGES
	ifgreater 7, .Tier8
	ifequal 7, .Tier7
	ifequal 6, .Tier6
	ifequal 5, .Tier5
	ifequal 4, .Tier4
	ifequal 3, .Tier3
	ifequal 2, .Tier2
	loadtrainer BROCK, BROCK_REMATCH1
	sjump .Fight
.Tier2:
	loadtrainer BROCK, BROCK_REMATCH2
	sjump .Fight
.Tier3:
	loadtrainer BROCK, BROCK_REMATCH3
	sjump .Fight
.Tier4:
	loadtrainer BROCK, BROCK_REMATCH4
	sjump .Fight
.Tier5:
	loadtrainer BROCK, BROCK_REMATCH5
	sjump .Fight
.Tier6:
	loadtrainer BROCK, BROCK_REMATCH6
	sjump .Fight
.Tier7:
	loadtrainer BROCK, BROCK_REMATCH7
	sjump .Fight
.Tier8:
	loadtrainer BROCK, BROCK_REMATCH8
.Fight:
	startbattle
	reloadmapafterbattle
	opentext
	writetext PewterGymG1RematchAfterText
	waitbutton
	closetext
	end

.NoRematch:
	writetext PewterGymG1BrockAdviceText
	waitbutton
	closetext
	end

.GiveTM:
	writetext PewterGymG1TakeThisText
	promptbutton
	verbosegiveitem TM_SWAGGER
	iffalse .NoRoom
	setevent EVENT_GOT_TM34_PEWTER
	writetext PewterGymG1TMExplanationText
	waitbutton
	closetext
	end
.NoRoom:
	writetext PewterGymG1NoRoomText
	waitbutton
	closetext
	end

TrainerCamperPewterGym:
	trainer CAMPER, CAMPER_PEWTER_GYM, EVENT_BEAT_PEWTER_GYM_JR_TRAINER, PewterGymG1CamperSeenText, PewterGymG1CamperBeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer PewterGymG1CamperAfterText

PewterGymG1GuideScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_BROCK_GEN1
	iftrue .Won
	writetext PewterGymG1GuideText
	waitbutton
	closetext
	end
.Won:
	writetext PewterGymG1GuideWonText
	waitbutton
	closetext
	end

PewterGymG1BrockIntroText:
	text "オレは タケシ！"
	line "ニビジムの リーダー！"
	para "かたい まもりと"
	line "こんじょうを しんじてる！"
	para "だから オレの ポケモン"
	line "みんな いわタイプだ！"
	para "それでも いどむのか？"
	line "いいぜ！ きみの"
	cont "じつちからを みせてみろ！"
	done

PewterGymG1BrockWinText:
	text "みくびっていたよ。"
	done

PewterGymG1ReceivedBadgeText:
	text "しょうりの あかし"
	line "グレーバッジだ！"
	para "<PLAYER>は"
	line "グレーバッジを いるて！"
	done

PewterGymG1BadgeInfoText:
	text "それは ポケモンリーグ"
	line "こうしきの バッジだ！"
	para "もつ トレーナーの"
	line "ポケモンは"
	cont "つよく なるんだ！"
	done

PewterGymG1TakeThisText:
	text "まってくれ！"
	line "これも もっていけ！"
	done

PewterGymG1TMExplanationText:
	text "わざマシンの なかに"
	line "わざが はいっていて"
	cont "ポケモンに おぼえさせる"
	para "わざマシン34は"
	line "いばる だ！"
	para "あいてを こんらんさせる"
	line "かわりに こうげきが"
	cont "あがってしまうぞ！"
	done

PewterGymG1NoRoomText:
	text "にもつが いっぱいで"
	line "もてないぞ！"
	done

PewterGymG1BrockAdviceText:
	text "せかいには いろんな"
	line "トレーナーが いる！"
	para "しょうぶが すきなひと"
	line "ペットに するひと。"
	para "オレは ポケモン"
	line "ブリーダーを めさす。"
	para "ほんげで きたえるなら"
	line "ハナダシティの ジムで"
	cont "うでだめしを しろよ！"
	done

PewterGymG1RematchAskText:
	text "おお きみか！"
	para "オレの ポケモンも"
	line "つよく なったぜ。"
	para "もういちど やるか？"
	done

PewterGymG1RematchAcceptText:
	text "よし！ こんどは"
	line "まけないぜ！"
	done

PewterGymG1RematchWinText:
	text "やっぱり つよいな！"
	done

PewterGymG1RematchAfterText:
	text "いい しょうぶだった！"
	line "いつでも また こいよ！"
	done

PewterGymG1CamperSeenText:
	text "まてよ こぞう！"
	para "タケシに いどむには"
	line "なんひかりねんも はやいぜ！"
	done

PewterGymG1CamperBeatenText:
	text "ちくしょう！"
	para "こうねんは じかんじゃ"
	line "なくって きょりだぞ！"
	done

PewterGymG1CamperAfterText:
	text "つよいけど タケシには"
	line "かなわないぜ！"
	done

PewterGymG1GuideText:
	text "おっ！ チャンピオンに"
	line "なれる そしつが"
	cont "あると みたぞ！"
	para "オレは トレーナーじゃ"
	line "ないけど かちかたを"
	cont "おしえて やろう！"
	para "さいしょに でるのは"
	line "てもちの いちばん"
	cont "うえの ポケモンだ！"
	para "じゅんばんを かえれば"
	line "しょうぶが ぐっと"
	cont "らくに なるぞ！"
	para "でんきわざは タケシの"
	line "じめんタイプには"
	cont "きかないぞ！"
	done

PewterGymG1GuideWonText:
	text "やっぱり そうだ！"
	line "きみは チャンピオンだ！"
	done

PewterGymGen1_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 13, PEWTER_CITY, 2
	warp_event  5, 13, PEWTER_CITY, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  4,  1, SPRITE_BROCK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, PewterGymG1BrockScript, -1
	object_event  3,  6, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 5, TrainerCamperPewterGym, -1
	object_event  7, 10, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, PewterGymG1GuideScript, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
