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
	text "タケシ「おお ジョウト"
	line "からの ちょうせんしゃ"
	cont "とは めずらしいな。"

	para "おれはニビジムリーダー"
	line "タケシ だ。"

	para "いわ タイプの"
	line "エキスパート だ。"

	para "おれの ポケモンの"
	line "まもりは かたいぞ。"

	para "かんたんにはダメージを"
	line "あたえ られないぜ！"

	para "かかって こい！"
	done

BrockWinLossText:
	text "タケシ「いわのような"
	line "まもりを とっぱ"
	cont "されるとは…"

	para "おもった いじょうの"
	line "つよさ だぜ…"

	para "この バッジを"
	line "うけとれ！"
	done

ReceivedBoulderBadgeText:
	text "<PLAYER>は"
	line "グレーバッジをもらった"
	done

BrockBoulderBadgeText:
	text "タケシ「<PLAY_G> "
	line "ありがとう。"

	para "くやしい けど"
	line "たのしいしょうぶだった"

	para "その グレーバッジで"
	line "きみの ポケモンが"
	cont "もっと つよくなるぞ。"
	done

BrockFightDoneText:
	text "タケシ「せかいはひろく"
	line "きみみたいな つよい"
	cont "トレーナーがいるんだな"

	para "みてろよ！"
	line "おれも もっと"
	cont "つよく なるぞ！"
	done

CamperJerrySeenText:
	text "この ジムの トレーナー"
	line "は いわタイプを"
	cont "つかって くる。"

	para "いわタイプは まもりが"
	line "とても たかい。"

	para "ながびく かも"
	line "しれないが じゅんびは"
	cont "いいか？"
	done

CamperJerryBeatenText:
	text "ぜったい このしょうぶ"
	line "かって みせる…"
	done

CamperJerryAfterBattleText:
	text "おい！ ジョウトの"
	line "トレーナー！"

	para "タケシは つよいぞ。"
	line "なめて かかると"
	cont "いたいめを みるぜ！"
	done

PewterGymGuideText:
	text "みらいのチャンピオン！"
	line "いい ちょうしだぜ！"

	para "カントーのジムリーダー"
	line "に いどんでる のか？"

	para "ジョウトと おなじで"
	line "みんな つよくて"
	cont "ねっしん だぜ。"
	done

PewterGymGuideWinText:
	text "みらいのチャンピオン！"
	line "ここは らくらく"
	cont "とっぱ だな。"

	para "みごとな たたかいぶり"
	line "ほんとうに"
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
