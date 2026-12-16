	object_const_def
	const ROUTE35GOLDENRODGATE_RANDY
	const ROUTE35GOLDENRODGATE_POKEFAN_F
	const ROUTE35GOLDENRODGATE_FISHER

Route35GoldenrodGate_MapScripts:
	def_scene_scripts

	def_callbacks

RandyScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_HP_UP_FROM_RANDY
	iftrue .gothpup
	checkevent EVENT_GAVE_KENYA
	iftrue .questcomplete
	checkevent EVENT_GOT_KENYA
	iftrue .alreadyhavekenya
	writetext Route35GoldenrodGateRandyAskTakeThisMonToMyFriendText
	yesorno
	iffalse .refused
	writetext Route35GoldenrodGateRandyThanksText
	promptbutton
	waitsfx
	readvar VAR_PARTYCOUNT
	ifequal PARTY_LENGTH, .partyfull
	writetext Route35GoldenrodGatePlayerReceivedAMonWithMailText
	playsound SFX_KEY_ITEM
	waitsfx
	givepoke SPEAROW, 10, NO_ITEM, GiftSpearowName, GiftSpearowOTName
	givepokemail GiftSpearowMail
	setevent EVENT_GOT_KENYA
.alreadyhavekenya
	writetext Route35GoldenrodGateRandyWeirdTreeBlockingRoadText
	waitbutton
	closetext
	end

.partyfull
	writetext Route35GoldenrodGateRandyCantCarryAnotherMonText
	waitbutton
	closetext
	end

.refused
	writetext Route35GoldenrodGateRandyOhNeverMindThenText
	waitbutton
	closetext
	end

.questcomplete
	writetext Route35GoldenrodGateRandySomethingForYourTroubleText
	promptbutton
	verbosegiveitem HP_UP
	iffalse .bagfull
	setevent EVENT_GOT_HP_UP_FROM_RANDY
.gothpup
	writetext Route35GoldenrodGateRandyMyPalWasSnoozingRightText
	waitbutton
.bagfull
	closetext
	end

GiftSpearowMail:
	db FLOWER_MAIL
	db   "黑暗洞穴通往"
	next "另一條路@"

GiftSpearowName:
	db "KENYA@"

GiftSpearowOTName:
	db "RANDY@"

	db 0 ; unused

Route35GoldenrodGatePokefanFScript:
	faceplayer
	opentext
	checkevent EVENT_FOUGHT_SUDOWOODO
	iftrue .FoughtSudowoodo
	writetext Route35GoldenrodGatePokefanFText
	waitbutton
	closetext
	end

.FoughtSudowoodo
	writetext Route35GoldenrodGatePokefanFText_FoughtSudowoodo
	waitbutton
	closetext
	end

Route35GoldenrodGateFisherScript:
	jumptextfaceplayer Route35GoldenrodGateFisherText

Route35GoldenrodGateRandyAskTakeThisMonToMyFriendText:
	text "借過一下，小朋友！"
	line "能幫個忙嗎？"
	para "可以幫我把這隻帶著"
	line "郵件的寶可夢送到我"
	cont "朋友那裡嗎？"
	para "他在31號道路上。"
	done

Route35GoldenrodGateRandyThanksText:
	text "你願意嗎？太好了！"
	line "謝啦，小朋友！"
	para "我朋友是個胖胖的、"
	line "整天都在打瞌睡的大"
	cont "叔，你一眼就能認出"
	cont "來的！"
	done

Route35GoldenrodGatePlayerReceivedAMonWithMailText:
	text "<PLAYER>收下了帶著"
	line "郵件的寶可夢。"
	done

Route35GoldenrodGateRandyWeirdTreeBlockingRoadText:
	text "郵件內容你可以看，"
	line "但別弄丟了喔！地點"
	cont "在31號道路！"
	para "對了，聽說前面有棵"
	line "怪樹擋在路中間，不"
	cont "知道被清掉了沒？"
	done

Route35GoldenrodGateRandyCantCarryAnotherMonText:
	text "你已經帶不下更多寶"
	line "可夢了……"
	done

Route35GoldenrodGateRandyOhNeverMindThenText:
	text "喔……那就算了吧……"
	done

Route35GoldenrodGateRandySomethingForYourTroubleText:
	text "謝啦，小朋友！你幫"
	line "我把信送到囉！"
	para "這點東西就當作謝禮"
	line "吧！"
	done

Route35GoldenrodGateRandyMyPalWasSnoozingRightText:
	text "我朋友果然在打瞌睡"
	line "對吧？嘿嘿，我說得"
	cont "沒錯吧？"
	done

Route35GoldenrodGatePokefanFText:
	text "前面的路上有棵奇怪"
	line "的樹擋在那裡。"
	para "跟牠說話牠還會扭來"
	line "扭去的。"
	para "我聽說有人用傑尼龜"
	line "灑水壺對牠澆水後，"
	cont "牠就突然變得野性大"
	cont "發了。"
	done

Route35GoldenrodGatePokefanFText_FoughtSudowoodo:
	text "我很喜歡廣播裡播放"
	line "的「寶可夢搖籃曲」。"
	done

Route35GoldenrodGateFisherText:
	text "真好奇世界上到底有"
	line "多少種寶可夢啊。"
	para "三年前，大木博士說"
	line "大約有150種左右。"
	done


; Kanto TW (milestone 5 boundary): Route 35 and beyond are not open yet;
; two officers stand in front of the north exit
Route35GoldenrodGateOfficerTWScript:
	jumptextfaceplayer Route35GoldenrodGateOfficerTWText

Route35GoldenrodGateOfficerTWText:
	text "前面是35號道路。"
	para "不過前面的道路"
	line "正在施工，"
	cont "暫時禁止通行。"
	para "抱歉，請改天"
	line "再來吧！"
	done

Route35GoldenrodGate_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4,  0, ROUTE_35, 1
	warp_event  5,  0, ROUTE_35, 2
	warp_event  4,  7, GOLDENROD_CITY, 12
	warp_event  5,  7, GOLDENROD_CITY, 12

	def_coord_events

	def_bg_events

	def_object_events
	object_event  0,  4, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, RandyScript, -1
	object_event  6,  4, SPRITE_POKEFAN_F, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, Route35GoldenrodGatePokefanFScript, -1
	object_event  3,  2, SPRITE_FISHER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, Route35GoldenrodGateFisherScript, -1
	object_event  4,  1, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, Route35GoldenrodGateOfficerTWScript, -1
	object_event  5,  1, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, Route35GoldenrodGateOfficerTWScript, -1
