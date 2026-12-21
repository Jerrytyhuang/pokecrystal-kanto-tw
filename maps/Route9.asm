	object_const_def
	const ROUTE9_YOUNGSTER1
	const ROUTE9_LASS1
	const ROUTE9_YOUNGSTER2
	const ROUTE9_LASS2
	const ROUTE9_POKEFAN_M1
	const ROUTE9_POKEFAN_M2

Route9_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerCamperDean:
	trainer CAMPER, DEAN, EVENT_BEAT_CAMPER_DEAN, CamperDeanSeenText, CamperDeanBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CamperDeanAfterBattleText
	waitbutton
	closetext
	end

TrainerPicnickerHeidi:
	trainer PICNICKER, HEIDI, EVENT_BEAT_PICNICKER_HEIDI, PicnickerHeidiSeenText, PicnickerHeidiBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PicnickerHeidiAfterBattleText
	waitbutton
	closetext
	end

TrainerCamperSid:
	trainer CAMPER, SID, EVENT_BEAT_CAMPER_SID, CamperSidSeenText, CamperSidBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CamperSidAfterBattleText
	waitbutton
	closetext
	end

TrainerPicnickerEdna:
	trainer PICNICKER, EDNA, EVENT_BEAT_PICNICKER_EDNA, PicnickerEdnaSeenText, PicnickerEdnaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PicnickerEdnaAfterBattleText
	waitbutton
	closetext
	end

TrainerHikerTim:
	trainer HIKER, TIM, EVENT_BEAT_HIKER_TIM, HikerTimSeenText, HikerTimBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext HikerTimAfterBattleText
	waitbutton
	closetext
	end

TrainerHikerSidney:
	trainer HIKER, SIDNEY, EVENT_BEAT_HIKER_SIDNEY, HikerSidneySeenText, HikerSidneyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext HikerSidneyAfterBattleText
	waitbutton
	closetext
	end

Route9Sign:
	jumptext Route9SignText

Route9HiddenEther:
	hiddenitem ETHER, EVENT_ROUTE_9_HIDDEN_ETHER

CamperDeanSeenText:
	text "イワヤマトンネルを"
	line "探検しにきたのさ。"
	done

CamperDeanBeatenText:
	text "わあ！あぶない！"
	done

CamperDeanAfterBattleText:
	text "トンネルに入る前に"
	line "ケガしちゃったよ。"

	para "いそいでセンターに"
	line "連れていこう。"
	done

PicnickerHeidiSeenText:
	text "ピクニックしたこと"
	line "は"
	cont "ある？楽しいよ！"
	done

PicnickerHeidiBeatenText:
	text "おおおっ！"
	done

PicnickerHeidiAfterBattleText:
	text "おかしをたくさん"
	line "焼いてわけたの。"
	done

CamperSidSeenText:
	text "おい！ポイ捨て禁止"
	line "！"
	done

CamperSidBeatenText:
	text "注意しただけだぞ…"
	done

CamperSidAfterBattleText:
	text "ごめん かんちがい"
	line "だ。"
	cont "捨ててなかったね。"
	done

PicnickerEdnaSeenText:
	text "みんなでゴミは"
	line "持ち帰ろうな。"
	done

PicnickerEdnaBeatenText:
	text "あっ…負けた…"
	done

PicnickerEdnaAfterBattleText:
	text "節電も大事だけど"
	line "自然を守るのも大事"
	cont "。"
	done

HikerTimSeenText:
	text "シロガネ山こえてー"

	para "シロガネ山って"
	line "ジョウトだっけ？"
	done

HikerTimBeatenText:
	text "歌に夢中で……"
	done

HikerTimAfterBattleText:
	text "勝負で大事なのは"
	line "集中力だね。"
	done

HikerSidneySeenText:
	text "秘密を教えてあげる"
	line "。"
	cont "でも先に勝負ね！"
	done

HikerSidneyBeatenText:
	text "あらら しまった！"
	line "負けちゃった……"
	done

HikerSidneyAfterBattleText:
	text "発電所はあの小川の"
	line "むこうにあるわよ。"
	done

Route9SignText:
	text "9番道路"

	para "ハナダーイワヤマ"
	done

Route9_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 48, 15, ROCK_TUNNEL_1F, 1

	def_coord_events

	def_bg_events
	bg_event 15,  7, BGEVENT_READ, Route9Sign
	bg_event 41, 15, BGEVENT_ITEM, Route9HiddenEther

	def_object_events
	object_event 23, 11, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 3, TrainerCamperDean, -1
	object_event 39,  8, SPRITE_LASS, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 3, TrainerPicnickerHeidi, -1
	object_event 11,  4, SPRITE_YOUNGSTER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 5, TrainerCamperSid, -1
	object_event 12, 15, SPRITE_LASS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 1, TrainerPicnickerEdna, -1
	object_event 28,  3, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 2, TrainerHikerTim, -1
	object_event 36, 15, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 4, TrainerHikerSidney, -1
