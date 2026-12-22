	object_const_def
	const OLIVINEGYM_JASMINE
	const OLIVINEGYM_GYM_GUIDE

OlivineGym_MapScripts:
	def_scene_scripts

	def_callbacks

OlivineGymJasmineScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_JASMINE
	iftrue .FightDone
	writetext Jasmine_SteelTypeIntro
	waitbutton
	closetext
	winlosstext Jasmine_BetterTrainer, 0
	loadtrainer JASMINE, JASMINE1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_JASMINE
	opentext
	writetext Text_ReceivedMineralBadge
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_MINERALBADGE
	readvar VAR_BADGES
	scall OlivineGymActivateRockets
.FightDone:
	checkevent EVENT_GOT_TM23_IRON_TAIL
	iftrue .GotIronTail
	writetext Jasmine_BadgeSpeech
	promptbutton
	verbosegiveitem TM_IRON_TAIL
	iffalse .NoRoomForIronTail
	setevent EVENT_GOT_TM23_IRON_TAIL
	writetext Jasmine_IronTailSpeech
	waitbutton
	closetext
	end

.GotIronTail:
	writetext Jasmine_GoodLuck
	waitbutton
.NoRoomForIronTail:
	closetext
	end

OlivineGymActivateRockets:
	ifequal 7, .RadioTowerRockets
	ifequal 6, .GoldenrodRockets
	end

.GoldenrodRockets:
	jumpstd GoldenrodRocketsScript

.RadioTowerRockets:
	jumpstd RadioTowerRocketsScript

OlivineGymGuideScript:
	faceplayer
	checkevent EVENT_BEAT_JASMINE
	iftrue .OlivineGymGuideWinScript
	checkevent EVENT_JASMINE_RETURNED_TO_GYM
	iffalse .OlivineGymGuidePreScript
	opentext
	writetext OlivineGymGuideText
	waitbutton
	closetext
	end

.OlivineGymGuideWinScript:
	opentext
	writetext OlivineGymGuideWinText
	waitbutton
	closetext
	end

.OlivineGymGuidePreScript:
	opentext
	writetext OlivineGymGuidePreText
	waitbutton
	closetext
	end

OlivineGymStatue:
	checkflag ENGINE_MINERALBADGE
	iftrue .Beaten
	jumpstd GymStatue1Script
.Beaten:
	gettrainername STRING_BUFFER_4, JASMINE, JASMINE1
	jumpstd GymStatue2Script

Jasmine_SteelTypeIntro:
	text "<……>とうだいでは"
	line "ありがとう<……>"

	para "でも<KOKO_WA>ジムだか"
	line "らあらためてじ"
	cont "こしょうかいし"
	cont "ますね。"

	para "ジムリーダーの"
	line "ミカンはがねタイプ"
	cont "です。"

	para "<……>はがね"
	line "タイプ<TM>知<TM>"
	cont "ますか？"

	para "最近みつか<KOUGEKI>"
	line "新しいタイプです"

	para "<……>あの<……>は"
	line "じめていいですか？"
	done

Jasmine_BetterTrainer:
	text "<……>強さもやさし"
	line "さもあなたのほうが"
	cont "うえ。"

	para "リーグのきまりなの"
	line "でこのバッジをお"
	cont "わたしします。"
	done

Text_ReceivedMineralBadge:
	text "<PLAYER>は"
	line "スチールバッジ"
	cont "をえた"
	done

Jasmine_BadgeSpeech:
	text "スチールバッジで"
	line "<POKEMON>のぼうぎょ"
	cont "があがります。"

	para "<……>あの<……>これも"
	line "うけと<TM><……>"
	done

Text_ReceivedTM09: ; unreferenced
	text "<PLAYER>は"
	line "わざマシン23をも"
	cont "ら<KOUGEKI>！"
	done

Jasmine_IronTailSpeech:
	text "<……>そのマシンで"
	line "アイアンテールを"
	cont "おぼえられます。"
	done

Jasmine_GoodLuck:
	text "あの<……>うまくいえ"
	line "ずごめんなさい<……>"
	cont "がんば<TM>ね<……>"
	done

OlivineGymGuideText:
	text "ミカンは新しく"
	line "みつか<KOUGEKI>はが"
	cont "ねタイプをつか"
	cont "いこなすんだ。"

	para "じつはぼくもまだよ"
	line "く知らないんだ。"
	done

OlivineGymGuideWinText:
	text "素晴らしい！はが"
	line "ねタイプ<……>みちの"
	cont "タイプとのせっきん"
	cont "勝負だ<KOUGEKI>な！"

	para "よくしらないんだ。"

	para "すばらしい！"
	line "鋼タイプ<……>"
	cont "みちのタイプとの"
	done

OlivineGymGuidePreText:
	text "リーダーのミカンは"
	line "いまとうだいだよ。"

	para "びょうきの<POKEMON>"
	line "をかんびょうしてる"
	cont "んだ。強くて優しい"
	cont "人だよ。"

	para "びょうきの<POKEMON>"
	line "を"
	cont "かんびょうしてるん"
	cont "だ"
	cont "つよくてやさしい"
	done

OlivineGym_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 15, OLIVINE_CITY, 2
	warp_event  5, 15, OLIVINE_CITY, 2

	def_coord_events

	def_bg_events
	bg_event  3, 13, BGEVENT_READ, OlivineGymStatue
	bg_event  6, 13, BGEVENT_READ, OlivineGymStatue

	def_object_events
	object_event  5,  3, SPRITE_JASMINE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, OlivineGymJasmineScript, EVENT_OLIVINE_GYM_JASMINE
	object_event  7, 13, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, OlivineGymGuideScript, -1
