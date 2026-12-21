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
	text "……とうだいでは"
	line "ありがとう……"

	para "でもここはジムだから"
	line "あらためてじこしょう"
	cont "かいしますね。"

	para "ジムリーダーのミカン"
	line "はがねタイプです。"

	para "……はがねタイプって"
	line "しってますか？"

	para "さいきんみつかった"
	line "あたらしいタイプです"

	para "……あの……"
	line "はじめていいですか？"
	done

Jasmine_BetterTrainer:
	text "……つよさも"
	line "やさしさも"
	cont "あなたのほうがうえ。"

	para "リーグのきまりなので"
	line "このバッジを"
	cont "おわたしします。"
	done

Text_ReceivedMineralBadge:
	text "<PLAYER>は"
	line "スチールバッジをえた"
	done

Jasmine_BadgeSpeech:
	text "スチールバッジで"
	line "ポケモンの ぼうぎょが"
	cont "あがります。"

	para "……あの……"
	line "これも うけとって……"
	done

Text_ReceivedTM09: ; unreferenced
	text "<PLAYER>は"
	line "わざマシン23を もらった！"
	done

Jasmine_IronTailSpeech:
	text "……その マシンで"
	line "アイアンテールを"
	cont "おぼえられます。"
	done

Jasmine_GoodLuck:
	text "あの…… うまく いえず"
	line "ごめんなさい……"
	cont "がんばってね……"
	done

OlivineGymGuideText:
	text "ミカンは あたらしく"
	line "みつかった はがねタイプを"
	cont "つかいこなすんだ。"

	para "じつは ぼくも まだ"
	line "よく しらないんだ。"
	done

OlivineGymGuideWinText:
	text "すばらしい！"
	line "はがねタイプ……"
	cont "みちの タイプとの"
	cont "せっきん しょうぶだったな！"
	done

OlivineGymGuidePreText:
	text "リーダーの ミカンは"
	line "いま とうだいだよ。"

	para "びょうきの ポケモンを"
	line "かんびょう してるんだ。"
	cont "つよくて やさしい ひとだよ。"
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
