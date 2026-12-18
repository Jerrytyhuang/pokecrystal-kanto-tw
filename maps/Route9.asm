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
	text "我是來探索"
	line "岩山隧道的。"
	done

CamperDeanBeatenText:
	text "哇！真危險！"
	done

CamperDeanAfterBattleText:
	text "還沒進岩山隧道，"
	line "寶可夢就受傷了。"

	para "還是趕快帶牠們去"
	line "寶可夢中心吧。"
	done

PicnickerHeidiSeenText:
	text "你有去野餐過嗎？"
	line "超好玩的喔！"
	done

PicnickerHeidiBeatenText:
	text "喔喔喔！"
	done

PicnickerHeidiAfterBattleText:
	text "我們烤了好多點心"
	line "分給大家，很好吃！"
	done

CamperSidSeenText:
	text "喂！不准亂丟垃圾！"
	done

CamperSidBeatenText:
	text "我只是提醒一下…"
	done

CamperSidAfterBattleText:
	text "抱歉，你沒有亂丟，"
	line "是我誤會了。"
	done

PicnickerEdnaSeenText:
	text "大家都不應該亂丟"
	line "垃圾才對。"
	done

PicnickerEdnaBeatenText:
	text "喔…我輸了…"
	done

PicnickerEdnaAfterBattleText:
	text "節約能源很重要，"
	line "但保護環境更重要。"
	done

HikerTimSeenText:
	text "翻越白銀山的時候～"

	para "白銀山是在城都地區"
	line "沒錯吧？"
	done

HikerTimBeatenText:
	text "我光顧著唱歌了…"
	done

HikerTimAfterBattleText:
	text "對戰最重要的是"
	line "專注力呢。"
	done

HikerSidneySeenText:
	text "我告訴你一個秘密。"
	line "但要先對戰一場！"
	done

HikerSidneyBeatenText:
	text "哎呀，真糟糕！"
	line "我輸掉了…"
	done

HikerSidneyAfterBattleText:
	text "發電廠就在那條"
	line "小河的對面。"
	done

Route9SignText:
	text "９號道路"

	para "華藍市－岩山隧道"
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
