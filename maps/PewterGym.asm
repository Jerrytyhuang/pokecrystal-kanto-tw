	object_const_def
	const PEWTERGYM_BROCK
	const PEWTERGYM_YOUNGSTER
	const PEWTERGYM_GYM_GUIDE

PewterGym_MapScripts:
	def_scene_scripts

	def_callbacks

PewterGymBrockScript:
	faceplayer
	opentext
	checkflag ENGINE_BOULDERBADGE
	iftrue .FightDone
	writetext BrockIntroText
	waitbutton
	closetext
	winlosstext BrockWinLossText, 0
	loadtrainer BROCK, BROCK1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_BROCK
	setevent EVENT_BEAT_CAMPER_JERRY
	opentext
	writetext ReceivedBoulderBadgeText
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_BOULDERBADGE
	writetext BrockBoulderBadgeText
	waitbutton
	closetext
	end

.FightDone:
	writetext BrockFightDoneText
	waitbutton
	closetext
	end

TrainerCamperJerry:
	trainer CAMPER, JERRY, EVENT_BEAT_CAMPER_JERRY, CamperJerrySeenText, CamperJerryBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CamperJerryAfterBattleText
	waitbutton
	closetext
	end

PewterGymGuideScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_BROCK
	iftrue .PewterGymGuideWinScript
	writetext PewterGymGuideText
	waitbutton
	closetext
	end

.PewterGymGuideWinScript:
	writetext PewterGymGuideWinText
	waitbutton
	closetext
	end

PewterGymStatue:
	checkflag ENGINE_BOULDERBADGE
	iftrue .Beaten
	jumpstd GymStatue1Script
.Beaten:
	gettrainername STRING_BUFFER_4, BROCK, BROCK1
	jumpstd GymStatue2Script

BrockIntroText:
	text "タケシ「おお、"
	line "ジョウト"
	cont "からの ちょうせん"
	cont "しゃ"
	cont "とは めずらしいな"
	cont "。"

	para "おれはニビジムリー"
	line "ダー"
	cont "タケシ だ。"

	para "いわ タイプの"
	line "エキスパート だ。"

	para "おれの ポケモンの"
	line "まもりは"
	cont "かたいぞ。"

	para "かんたんにはダメー"
	line "ジを"
	cont "あたえ られないぜ"
	cont "！"

	para "かかって こい！"
	done

BrockWinLossText:
	text "タケシ「いわのよう"
	line "な"
	cont "まもりを とっぱ"
	cont "されるとは…"

	para "おもった"
	line "いじょうの"
	cont "つよさ だぜ…"

	para "この バッジを"
	line "うけとれ！"
	done

ReceivedBoulderBadgeText:
	text "<PLAYER>は"
	line "グレーバッジをもら"
	cont "った"
	done

BrockBoulderBadgeText:
	text "タケシ「<PLAY_G>、"
	line "ありがとう。"

	para "くやしい けど"
	line "楽しい勝負だった"

	para "その グレーバッジ"
	line "で"
	cont "きみの ポケモンが"
	cont "もっと つよくなる"
	cont "ぞ。"
	done

BrockFightDoneText:
	text "タケシ「世界はひろ"
	line "く"
	cont "きみみたいな 強い"
	cont "トレーナーがいるん"
	cont "だな"

	para "みてろよ！"
	line "おれも もっと"
	cont "つよく なるぞ！"
	done

CamperJerrySeenText:
	text "この ジムの"
	line "トレーナー"
	cont "は いわタイプを"
	cont "使って くる。"

	para "いわタイプは"
	line "まもりが"
	cont "とても たかい。"

	para "ながびく かも"
	line "しれないが、準備は"
	cont "いいか？"
	done

CamperJerryBeatenText:
	text "ぜったい この勝負"
	line "かって みせる…"
	done

CamperJerryAfterBattleText:
	text "おい！ ジョウトの"
	line "トレーナー！"

	para "タケシは 強いぞ。"
	line "なめて かかると"
	cont "痛いめを 見るぜ！"
	done

PewterGymGuideText:
	text "未来のチャンピオン"
	line "！"
	cont "いい ちょうしだぜ"
	cont "！"

	para "カントーのジムリー"
	line "ダー"
	cont "に いどんでる"
	cont "のか？"

	para "ジョウトと"
	line "おなじで"
	cont "みんな つよくて"
	cont "ねっしん だぜ。"
	done

PewterGymGuideWinText:
	text "未来のチャンピオン"
	line "！"
	cont "ここは らくらく"
	cont "とっぱ だな。"

	para "みごとな"
	line "たたかいぶり"
	cont "本当に"
	cont "すごい ぞ！"
	done

PewterGym_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 13, PEWTER_CITY, 2
	warp_event  5, 13, PEWTER_CITY, 2

	def_coord_events

	def_bg_events
	bg_event  2, 11, BGEVENT_READ, PewterGymStatue
	bg_event  7, 11, BGEVENT_READ, PewterGymStatue

	def_object_events
	object_event  5,  1, SPRITE_BROCK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, PewterGymBrockScript, -1
	object_event  2,  5, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 3, TrainerCamperJerry, -1
	object_event  6, 11, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 1, PewterGymGuideScript, -1
