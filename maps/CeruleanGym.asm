	object_const_def
	const CERULEANGYM_ROCKET
	const CERULEANGYM_MISTY
	const CERULEANGYM_SWIMMER_GIRL1
	const CERULEANGYM_SWIMMER_GIRL2
	const CERULEANGYM_SWIMMER_GUY
	const CERULEANGYM_GYM_GUIDE

CeruleanGym_MapScripts:
	def_scene_scripts
	scene_script CeruleanGymNoopScene,         SCENE_CERULEANGYM_NOOP
	scene_script CeruleanGymGruntRunsOutScene, SCENE_CERULEANGYM_GRUNT_RUNS_OUT

	def_callbacks

CeruleanGymNoopScene:
	end

CeruleanGymGruntRunsOutScene:
	sdefer CeruleanGymGruntRunsOutScript
	end

CeruleanGymGruntRunsOutScript:
	applymovement CERULEANGYM_ROCKET, CeruleanGymGruntRunsDownMovement
	playsound SFX_TACKLE
	applymovement CERULEANGYM_ROCKET, CeruleanGymGruntRunsIntoYouMovement
	playmusic MUSIC_ROCKET_ENCOUNTER
	opentext
	writetext CeruleanGymGruntIntroText
	waitbutton
	closetext
	showemote EMOTE_SHOCK, CERULEANGYM_ROCKET, 15
	applymovement CERULEANGYM_ROCKET, CeruleanGymGruntBacksAwayMovement
	opentext
	writetext CeruleanGymGruntBigMistakeText
	waitbutton
	closetext
	applymovement CERULEANGYM_ROCKET, CeruleanGymGruntMovesCloseMovement
	opentext
	writetext CeruleanGymGruntByeText
	waitbutton
	closetext
	applymovement CERULEANGYM_ROCKET, CeruleanGymGruntRunsOutMovement
	playsound SFX_EXIT_BUILDING
	disappear CERULEANGYM_ROCKET
	setevent EVENT_MET_ROCKET_GRUNT_AT_CERULEAN_GYM
	clearevent EVENT_ROUTE_24_ROCKET
	clearevent EVENT_ROUTE_25_MISTY_BOYFRIEND
	setscene SCENE_CERULEANGYM_NOOP
	setmapscene ROUTE_25, SCENE_ROUTE25_MISTYS_DATE
	setmapscene POWER_PLANT, SCENE_POWERPLANT_NOOP
	waitsfx
	special RestartMapMusic
	pause 15
	turnobject PLAYER, DOWN
	pause 15
	end

CeruleanGymMistyScript:
	faceplayer
	opentext
	checkflag ENGINE_CASCADEBADGE
	iftrue .FightDone
	writetext MistyIntroText
	waitbutton
	closetext
	winlosstext MistyWinLossText, 0
	loadtrainer MISTY, MISTY1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_MISTY
	setevent EVENT_BEAT_SWIMMERF_DIANA
	setevent EVENT_BEAT_SWIMMERF_BRIANA
	setevent EVENT_BEAT_SWIMMERM_PARKER
	opentext
	writetext ReceivedCascadeBadgeText
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_CASCADEBADGE
.FightDone:
	writetext MistyFightDoneText
	waitbutton
	closetext
	end

TrainerSwimmerfDiana:
	trainer SWIMMERF, DIANA, EVENT_BEAT_SWIMMERF_DIANA, SwimmerfDianaSeenText, SwimmerfDianaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmerfDianaAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmerfBriana:
	trainer SWIMMERF, BRIANA, EVENT_BEAT_SWIMMERF_BRIANA, SwimmerfBrianaSeenText, SwimmerfBrianaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmerfBrianaAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmermParker:
	trainer SWIMMERM, PARKER, EVENT_BEAT_SWIMMERM_PARKER, SwimmermParkerSeenText, SwimmermParkerBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmermParkerAfterBattleText
	waitbutton
	closetext
	end

CeruleanGymGuideScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_MISTY
	iftrue .CeruleanGymGuideWinScript
	writetext CeruleanGymGuideText
	waitbutton
	closetext
	end

.CeruleanGymGuideWinScript:
	writetext CeruleanGymGuideWinText
	waitbutton
	closetext
	end

CeruleanGymHiddenMachinePart:
	hiddenitem MACHINE_PART, EVENT_FOUND_MACHINE_PART_IN_CERULEAN_GYM

CeruleanGymStatue1:
	checkevent EVENT_TRAINERS_IN_CERULEAN_GYM
	iffalse CeruleanGymStatue
	opentext
	writetext CeruleanGymNote1Text
	waitbutton
	closetext
	end

CeruleanGymStatue2:
	checkevent EVENT_TRAINERS_IN_CERULEAN_GYM
	iffalse CeruleanGymStatue
	opentext
	writetext CeruleanGymNote2Text
	waitbutton
	closetext
	end

CeruleanGymStatue:
	checkflag ENGINE_CASCADEBADGE
	iftrue .Beaten
	jumpstd GymStatue1Script
.Beaten:
	gettrainername STRING_BUFFER_4, MISTY, MISTY1
	jumpstd GymStatue2Script

CeruleanGymGruntRunsDownMovement:
	big_step DOWN
	big_step DOWN
	big_step DOWN
	big_step DOWN
	step_end

CeruleanGymGruntRunsOutMovement:
	big_step RIGHT
	big_step DOWN
	step_end

CeruleanGymGruntRunsIntoYouMovement:
	fix_facing
	set_sliding
	jump_step UP
	remove_sliding
	remove_fixed_facing
	step_sleep 8
	step_sleep 8
	step DOWN
	step DOWN
	step_end

CeruleanGymGruntMovesCloseMovement:
	big_step DOWN
	step_end

CeruleanGymGruntBacksAwayMovement:
	fix_facing
	slow_step UP
	remove_fixed_facing
	step_end

CeruleanGymGruntIntroText:
	text "オー！ソーりー！"
	line "ユーけがナッシング"
	cont "ですかー？"
	cont "私べりービジーね！"
	cont "ユーとゆっくり"
	cont "トーキングで"
	cont "きませーん！"
	cont "だれかにみられたら"
	cont "私こまりまーす！"

	para "今とてもいそがしい"
	line "んだ。"
	cont "話すひまはないよ。"
	cont "だれかに見られると"
	cont "まずいんだ…"
	done

CeruleanGymGruntBigMistakeText:
	text "<……>オーノー！"
	line "すでにユーにみられ"
	cont "ました！ビッグマイ"
	cont "ミステイク！"
	done

CeruleanGymGruntByeText:
	text "へイユー！この"
	line "ことフォーゲット"
	cont "するね！ユーはなに"
	cont "もみないきかない"
	cont "知らないね！"

	para "バイキッド！ロング"
	line "グッドバイ！！"

	para "わか<KOUGEKI>な？"
	line "じゃあな、こぞう！"

	para "とっとと消えろ！"
	done

CeruleanGymNote1Text:
	text "ちょっとでか"
	line "けてます<……>"
	cont "ジムりーダーカスミ"
	done

CeruleanGymNote2Text:
	text "カスミさんが"
	line "いないのであそびに"
	cont "い<TM>ます<……>"
	cont "ジム<TRAINER>い"
	cont "ちどう"
	done

MistyIntroText:
	text "カスミ「きたわね！"
	line "オジャマムシ！"

	para "ジョウトの"
	line "ジムバッジを"
	cont "たくさん持<TM>るみ"
	cont "たいだけどなめても"
	cont "らっちゃこまるわ！"

	para "私の水タイプの"
	line "<POKEMON>は強いわ"
	cont "よっ！"

	para "私の水<POKEMON>は"
	line "すっごく強いんだか"
	cont "ら"
	done

MistyWinLossText:
	text "カスミ「やるじゃな"
	line "い<……>"

	para "あんたの実力すなお"
	line "にみとめるわ<……>"

	para "はいこれ"
	line "ブルーバッジよ！"
	done

ReceivedCascadeBadgeText:
	text "<PLAYER>はカスミ"
	line "からブルーバッジを"
	cont "もら<KOUGEKI>！"
	done

MistyFightDoneText:
	text "カスミ「強い"
	line "<TRAINER>が"
	cont "ジョウトには"
	cont "たくさんいるの？"
	cont "あんたみたいに"

	para "あたしもいつか"
	line "たびにでて強い"
	cont "<TRAINER>と"
	cont "戦うわ！"

	para "もっと強い人と"
	line "戦<TM>みたいわ！"
	done

SwimmerfDianaSeenText:
	text "ゴメンねーるすし"
	line "ちゃ<TM>！さっそく"
	cont "勝負しましょうか！"
	done

SwimmerfDianaBeatenText:
	text "まい<KOUGEKI>わ！私の"
	line "まけ！"
	done

SwimmerfDianaAfterBattleText:
	text "大人しく泳いで"
	line "まーす"
	done

SwimmerfBrianaSeenText:
	text "わたくしのかれい"
	line "なおよぎをみても"
	cont "びびらないでよ！"
	done

SwimmerfBrianaBeatenText:
	text "ぜんぜんびび<TM>な"
	line "い<……>すごくれいせ"
	cont "いだわ<……>！"
	done

SwimmerfBrianaAfterBattleText:
	text "わたくしをたおした"
	line "から<TM>安心しな"
	cont "いことね！カスミは"
	cont "ほんと強いわよ！"

	para "油断してると"
	line "カスミにコテンパン"
	cont "にされるわよ！"
	done

SwimmermParkerSeenText:
	text "おわっぷ！"

	para "まずはおれが"
	line "相手だ！かか<TM>"
	cont "こい！"
	done

SwimmermParkerBeatenText:
	text "こんなはずはない"
	done

SwimmermParkerAfterBattleText:
	text "カスミはここすう"
	line "ねんでどんどん強く"
	cont "な<TM>るんだ！ゆだ"
	cont "んしないことだな！"
	cont "いたいめにあうぜ！"

	para "油断すると"
	line "負けちゃうわよ！"
	done

CeruleanGymGuideText:
	text "おーす！みらいの"
	line "チャンピオン！"

	para "カスミたちが"
	line "いないもんだから"
	cont "オレっちもあそびに"
	cont "いっちゃ<KOUGEKI>！"
	cont "わははははっ！"
	done

CeruleanGymGuideWinText:
	text "さすがに強いな！い"
	line "いた高いだ<KOUGEKI>ぜ！"

	para "相変わらず最高の"
	line "バトルだ<KOUGEKI>な！"
	done

CeruleanGym_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 15, CERULEAN_CITY, 5
	warp_event  5, 15, CERULEAN_CITY, 5

	def_coord_events

	def_bg_events
	bg_event  3,  8, BGEVENT_ITEM, CeruleanGymHiddenMachinePart
	bg_event  2, 13, BGEVENT_READ, CeruleanGymStatue1
	bg_event  6, 13, BGEVENT_READ, CeruleanGymStatue2

	def_object_events
	object_event  4, 10, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_CERULEAN_GYM_ROCKET
	object_event  5,  3, SPRITE_MISTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, CeruleanGymMistyScript, EVENT_TRAINERS_IN_CERULEAN_GYM
	object_event  4,  6, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 3, TrainerSwimmerfDiana, EVENT_TRAINERS_IN_CERULEAN_GYM
	object_event  1,  9, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 1, TrainerSwimmerfBriana, EVENT_TRAINERS_IN_CERULEAN_GYM
	object_event  8,  9, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerSwimmermParker, EVENT_TRAINERS_IN_CERULEAN_GYM
	object_event  7, 13, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, CeruleanGymGuideScript, EVENT_TRAINERS_IN_CERULEAN_GYM
