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
	text "タケシ「ジョウトか"
	line "らちょうせんとは"
	cont "めずらしい！"

	para "おれは"
	line "ニビ<POKEMON>ジム"
	cont "りーダーのタケシ！"
	cont "いわタイプの"
	cont "エキスパートさ！"

	para "ちょっとやそっとの"
	line "こうげきじゃおれの"
	cont "<POKEMON>たちは"
	cont "へいきいたくもか"
	cont "ゆくもないぜ！"

	para "かか<TM>こい！"

	para "かんたんには"
	line "ダメージをあたえら"
	cont "れないぜ！"

	para "かか<TM> こい！"
	done

BrockWinLossText:
	text "タケシ「<……>"
	line "まもりをうわまわる"
	cont "きょうれつなこうげ"
	cont "き<……>おれのよそう"
	cont "以上だ<……>！"

	para "さあこのバッジを"
	line "持<TM>い<TM>くれ！"

	para "この バッジを"
	line "うけとれ！"
	done

ReceivedBoulderBadgeText:
	text "<PLAYER>はタケシ"
	line "からグレーバッジを"
	cont "もら<KOUGEKI>！"
	done

BrockBoulderBadgeText:
	text "タケシ「ありがと"
	line "う<PLAY_G>！いい"
	cont "しあいができた！"

	para "ぼくのグレーバッジ"
	line "できみの<POKEMON>は"
	cont "さらに強くなるよ"
	cont "ちょっとくやしいけ"
	cont "どね！"

	para "その グレーバッジ"
	line "で"
	cont "きみの <POKEMON>が"
	cont "もっと つよくなる"
	cont "ぞ。"
	done

BrockFightDoneText:
	text "タケシ「よのなかは"
	line "広いな<……>こんなに"
	cont "強い<TRAINER>が"
	cont "まだまだたくさんい"
	cont "るんだ"

	para "おれももっともっと"
	line "強い<TRAINER>に"
	cont "なるよ！"
	done

CamperJerrySeenText:
	text "<KOKO_WA>いわ"
	line "<POKEMON>をあつかう"
	cont "<TRAINER>のジム！"

	para "いわタイプはぼう"
	line "ぎょりょくが高いか"
	cont "らな！"

	para "た高いがながびく"
	line "ぜ！かくごしろよ！"
	done

CamperJerryBeatenText:
	text "た高いはかたなく"
	line "ちゃ<……>"
	done

CamperJerryAfterBattleText:
	text "タケシさんは"
	line "強いぜ！ゆだん"
	cont "するといたいめに"
	cont "あうぜジョウトの"
	cont "<TRAINER>！"

	para "タケシは 強いぞ。"
	line "なめて かかると"
	cont "痛いめを 見るぜ！"
	done

PewterGymGuideText:
	text "おーすみらいの"
	line "チャンピオン！"
	cont "ちょうしよさそうだ"
	cont "なあ！"

	para "カントーのジム"
	line "りーダーと戦<TM>る"
	cont "かい？"

	para "ジョウトにまけず"
	line "おとらずてごわい"
	cont "ヤツらだぜ！"
	done

PewterGymGuideWinText:
	text "さすがみらいの"
	line "チャンピオン！"
	cont "あぶなげないた高い"
	cont "だ<KOUGEKI>ぜ！かんどう"
	cont "したよいやホント！"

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
