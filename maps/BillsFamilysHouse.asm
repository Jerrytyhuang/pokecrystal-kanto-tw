	object_const_def
	const BILLSFAMILYSHOUSE_BILL
	const BILLSFAMILYSHOUSE_POKEFAN_F
	const BILLSFAMILYSHOUSE_TWIN

BillsFamilysHouse_MapScripts:
	def_scene_scripts

	def_callbacks

BillScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_EEVEE
	iftrue .GotEevee
	writetext BillTakeThisEeveeText
	yesorno
	iffalse .Refused
	writetext BillImCountingOnYouText
	promptbutton
	waitsfx
	readvar VAR_PARTYCOUNT
	ifequal PARTY_LENGTH, .NoRoom
	writetext ReceivedEeveeText
	playsound SFX_CAUGHT_MON
	waitsfx
	givepoke EEVEE, 20
	setevent EVENT_GOT_EEVEE
	writetext BillEeveeMayEvolveText
	waitbutton
	closetext
	end

.NoRoom:
	writetext BillPartyFullText
	waitbutton
	closetext
	end

.Refused:
	writetext BillNoEeveeText
	waitbutton
	closetext
	end

.GotEevee:
	writetext BillPopWontWorkText
	waitbutton
	closetext
	end

BillsMomScript:
	faceplayer
	opentext
	checkevent EVENT_MET_BILL
	iffalse .HaventMetBill
	writetext BillsMomText_BeforeEcruteak
	waitbutton
	closetext
	end

.HaventMetBill:
	writetext BillsMomText_AfterEcruteak
	waitbutton
	closetext
	end

BillsYoungerSisterScript:
	faceplayer
	opentext
	checkcellnum PHONE_BILL
	iftrue .GotBillsNumber
	writetext BillsYoungerSisterUsefulNumberText
	askforphonenumber PHONE_BILL
	ifequal PHONE_CONTACTS_FULL, .NoRoom
	ifequal PHONE_CONTACT_REFUSED, .Refused
	waitsfx
	addcellnum PHONE_BILL
	writetext RecordedBillsNumberText
	playsound SFX_REGISTER_PHONE_NUMBER
	waitsfx
	promptbutton
.GotBillsNumber:
	writetext BillsYoungerSisterStorageSystemText
	waitbutton
	closetext
	end

.Refused:
	writetext BillsYoungerSisterRefusedNumberText
	waitbutton
	closetext
	end

.NoRoom:
	writetext BillsYoungerSisterPhoneFullText
	promptbutton
	sjump .Refused

BillsHouseBookshelf1:
	jumpstd PictureBookshelfScript

BillsHouseBookshelf2:
	jumpstd MagazineBookshelfScript

BillsHouseRadio:
	jumpstd Radio2Script

BillTakeThisEeveeText:
	text "正輝：嗨，"
	line "<PLAYER>！幫我個"
	cont "忙，收下這隻伊布"
	cont "吧。"
	para "這是我調整時空膠囊"
	line "時跑過來的。"
	para "總得有人好好照顧"
	line "牠，但我不太喜歡出"
	cont "門。"
	para "可以拜託你陪牠一起"
	line "冒險嗎，<PLAYER>？"
	done

BillImCountingOnYouText:
	text "正輝：我就知道你一"
	line "定會答應！"
	para "太棒了！果然沒看錯"
	line "人！"
	para "那就拜託你了，要好"
	line "好照顧牠喔！"
	done

ReceivedEeveeText:
	text "<PLAYER>收下了伊"
	line "布！"
	done

BillEeveeMayEvolveText:
	text "正輝：空木博士說，"
	line "伊布好像還存在著未"
	cont "知的新進化方式呢。"
	done

BillPartyFullText:
	text "喔，等一下。你身上"
	line "已經帶不下更多寶可"
	cont "夢了。"
	done

BillNoEeveeText:
	text "唔……這下該怎麼辦呢"
	line "……"
	done

BillPopWontWorkText:
	text "正輝：我爸真是的，"
	line "成天不工作只知道到"
	cont "處混，真讓我頭大……"
	done

BillsMomText_BeforeEcruteak:
	text "喔，你在收集寶可夢"
	line "嗎？我兒子正輝可是"
	cont "這方面的專家喔。"
	para "他剛剛被叫去圓朱市"
	line "的寶可夢中心了。"
	para "至於我老公，沒人叫"
	line "他就自己跑去遊戲城"
	cont "玩了……"
	done

BillsMomText_AfterEcruteak:
	text "我老公以前曾被稱為"
	line "「寶可夢狂熱者」。正"
	cont "輝大概就是遺傳到他"
	cont "爸爸吧。"
	done

BillsYoungerSisterUsefulNumberText:
	text "你是訓練家嗎？"
	para "我這裡有一個很好用"
	line "的電話號碼要給你"
	cont "喔。"
	done

RecordedBillsNumberText:
	text "<PLAYER>登錄了正輝"
	line "的電話號碼！"
	done

BillsYoungerSisterRefusedNumberText:
	text "我哥哥可是開發出寶"
	line "可夢電腦寄放系統的"
	cont "人耶，我本來想把正"
	cont "輝的號碼給你的……"
	done

BillsYoungerSisterPhoneFullText:
	text "你的電話簿已經登錄"
	line "滿了。"
	done

BillsYoungerSisterStorageSystemText:
	text "我哥哥正輝開發了寶"
	line "可夢的電腦寄放系統"
	cont "喔！"
	done

BillsFamilysHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, GOLDENROD_CITY, 4
	warp_event  3,  7, GOLDENROD_CITY, 4

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_READ, BillsHouseBookshelf2
	bg_event  1,  1, BGEVENT_READ, BillsHouseBookshelf1
	bg_event  7,  1, BGEVENT_READ, BillsHouseRadio

	def_object_events
	object_event  2,  3, SPRITE_BILL, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BillScript, EVENT_MET_BILL
	object_event  5,  3, SPRITE_POKEFAN_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BillsMomScript, -1
	object_event  5,  4, SPRITE_TWIN, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, BillsYoungerSisterScript, -1
