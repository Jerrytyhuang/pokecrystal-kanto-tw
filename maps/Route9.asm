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
	line "探検しにきたのさ！"
	done

CamperDeanBeatenText:
	text "ややばい！"
	done

CamperDeanAfterBattleText:
	text "トンネル入るまえに"
	line "<POKEMON>キズ"
	cont "ついちゃ<KOUGEKI>"
	cont "<POKEMON>センター"
	cont "いこうっと！"

	para "いそいでセンターに"
	line "連れていこう。"
	done

PicnickerHeidiSeenText:
	text "あなたピクニック"
	line "したことある？"
	cont "と<TM>も面白い"
	cont "のよ！"
	done

PicnickerHeidiBeatenText:
	text "いやーん！"
	done

PicnickerHeidiAfterBattleText:
	text "たくさんおかしを"
	line "作<TM>みんなで"
	cont "食べるの！おいしい"
	cont "わよ！"
	done

CamperSidSeenText:
	text "おいおまえ！"
	line "タバコのポイすてき"
	cont "んしだよ！"
	done

CamperSidBeatenText:
	text "注意しただけなの"
	line "に<……>"
	done

CamperSidAfterBattleText:
	text "タバコなんてす<TM>"
	line "ないねボクのみまち"
	cont "がえだ<KOUGEKI>"
	done

PicnickerEdnaSeenText:
	text "ゴミはきちんと"
	line "自分でもちかえら"
	cont "なくちゃいけない"
	cont "のよ！"
	done

PicnickerEdnaBeatenText:
	text "ああ<……>まけ"
	line "ちゃ<KOUGEKI><……>"
	done

PicnickerEdnaAfterBattleText:
	text "電気も大切だけど"
	line "自然も大切にしてね"
	done

HikerTimSeenText:
	text "やーまーはしろーが"
	line "ねー<……>"

	para "シロガネ<TM>山が"
	line "ジョウトにある"
	cont "でしょ？"
	done

HikerTimBeatenText:
	text "うたにむちゅうで"
	line "<POKEMON>おろそ"
	cont "か<……>"
	done

HikerTimAfterBattleText:
	text "た高いはしゅ"
	line "宇宙りょく！"
	done

HikerSidneySeenText:
	text "ヒミツを教えてあ"
	line "げよう！でもその"
	cont "まえに<POKEMON>だ！"
	done

HikerSidneyBeatenText:
	text "くそ！負けたか！"
	done

HikerSidneyAfterBattleText:
	text "ほそいかわをわた"
	line "ると大きな発電所が"
	cont "あるぜ"
	done

Route9SignText:
	text "<KOKO_WA>9ばん"
	line "道路ハナダ<……>"
	cont "イワヤマトンネル"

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
