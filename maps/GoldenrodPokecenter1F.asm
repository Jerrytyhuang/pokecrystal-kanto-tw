	object_const_def
	const GOLDENRODPOKECENTER1F_NURSE
	const GOLDENRODPOKECENTER1F_PCC_TRADE_CORNER_RECEPTIONIST
	const GOLDENRODPOKECENTER1F_GAMEBOY_KID
	const GOLDENRODPOKECENTER1F_LASS
	const GOLDENRODPOKECENTER1F_POKEFAN_F

GoldenrodPokecenter1F_MapScripts:
	def_scene_scripts
	scene_const SCENE_GOLDENRODPOKECENTER1F_GS_BALL

	def_callbacks

GoldenrodPokecenter1FNurseScript:
	jumpstd PokecenterNurseScript

GoldenrodPokecenter1F_GSBallSceneLeft:
	setval BATTLETOWERACTION_GSBALL
	special BattleTowerAction
	ifequal GS_BALL_AVAILABLE, .gsball
	end

.gsball
	checkevent EVENT_GOT_GS_BALL_FROM_GOLDENROD_POKEMON_CENTER
	iftrue .cancel
	playsound SFX_EXIT_BUILDING
	moveobject GOLDENRODPOKECENTER1F_PCC_TRADE_CORNER_RECEPTIONIST, 0, 7
	disappear GOLDENRODPOKECENTER1F_PCC_TRADE_CORNER_RECEPTIONIST
	appear GOLDENRODPOKECENTER1F_PCC_TRADE_CORNER_RECEPTIONIST
	playmusic MUSIC_SHOW_ME_AROUND
	applymovement GOLDENRODPOKECENTER1F_PCC_TRADE_CORNER_RECEPTIONIST, GoldenrodPokeCenter1FLinkReceptionistApproachPlayerAtLeftDoorwayTileMovement
	turnobject PLAYER, UP
	opentext
	writetext GoldenrodPokeCenter1FLinkReceptionistPleaseAcceptGSBallText
	waitbutton
	verbosegiveitem GS_BALL
	setevent EVENT_GOT_GS_BALL_FROM_GOLDENROD_POKEMON_CENTER
	setevent EVENT_CAN_GIVE_GS_BALL_TO_KURT
	writetext GoldenrodPokeCenter1FLinkReceptionistPleaseDoComeAgainText
	waitbutton
	closetext
	applymovement GOLDENRODPOKECENTER1F_PCC_TRADE_CORNER_RECEPTIONIST, GoldenrodPokeCenter1FLinkReceptionistWalkToStairsFromLeftDoorwayTileMovement
	special RestartMapMusic
	disappear GOLDENRODPOKECENTER1F_PCC_TRADE_CORNER_RECEPTIONIST
	playsound SFX_EXIT_BUILDING
.cancel
	end

GoldenrodPokecenter1F_GSBallSceneRight:
	setval BATTLETOWERACTION_GSBALL
	special BattleTowerAction
	ifequal GS_BALL_AVAILABLE, .gsball
	end

.gsball
	checkevent EVENT_GOT_GS_BALL_FROM_GOLDENROD_POKEMON_CENTER
	iftrue .cancel
	playsound SFX_EXIT_BUILDING
	moveobject GOLDENRODPOKECENTER1F_PCC_TRADE_CORNER_RECEPTIONIST, 0, 7
	disappear GOLDENRODPOKECENTER1F_PCC_TRADE_CORNER_RECEPTIONIST
	appear GOLDENRODPOKECENTER1F_PCC_TRADE_CORNER_RECEPTIONIST
	playmusic MUSIC_SHOW_ME_AROUND
	applymovement GOLDENRODPOKECENTER1F_PCC_TRADE_CORNER_RECEPTIONIST, GoldenrodPokeCenter1FLinkReceptionistApproachPlayerAtRightDoorwayTileMovement
	turnobject PLAYER, UP
	opentext
	writetext GoldenrodPokeCenter1FLinkReceptionistPleaseAcceptGSBallText
	waitbutton
	verbosegiveitem GS_BALL
	setevent EVENT_GOT_GS_BALL_FROM_GOLDENROD_POKEMON_CENTER
	setevent EVENT_CAN_GIVE_GS_BALL_TO_KURT
	writetext GoldenrodPokeCenter1FLinkReceptionistPleaseDoComeAgainText
	waitbutton
	closetext
	applymovement GOLDENRODPOKECENTER1F_PCC_TRADE_CORNER_RECEPTIONIST, GoldenrodPokeCenter1FLinkReceptionistWalkToStairsFromRightDoorwayTileMovement
	special RestartMapMusic
	disappear GOLDENRODPOKECENTER1F_PCC_TRADE_CORNER_RECEPTIONIST
	playsound SFX_EXIT_BUILDING
.cancel
	end

GoldenrodPokecenter1FGameboyKidScript:
	jumptextfaceplayer GoldenrodPokecenter1FGameboyKidText

GoldenrodPokecenter1FLassScript:
	jumptextfaceplayer GoldenrodPokecenter1FLassText

GoldenrodPokecenter1FPokefanF:
	faceplayer
	opentext
	writetext GoldenrodPokecenter1FPokefanFDoYouHaveEonMailText
	waitbutton
	writetext GoldenrodPokecenter1FAskGiveAwayAnEonMailText
	yesorno
	iffalse .NoEonMail
	takeitem EON_MAIL
	iffalse .NoEonMail
	writetext GoldenrodPokecenter1FPlayerGaveAwayTheEonMailText
	waitbutton
	writetext GoldenrodPokecenter1FPokefanFThisIsForYouText
	waitbutton
	verbosegiveitem REVIVE
	iffalse .NoRoom
	writetext GoldenrodPokecenter1FPokefanFDaughterWillBeDelightedText
	waitbutton
	closetext
	end

.NoEonMail:
	writetext GoldenrodPokecenter1FPokefanFTooBadText
	waitbutton
	closetext
	end

.NoRoom:
	giveitem EON_MAIL
	writetext GoldenrodPokecenter1FPokefanFAnotherTimeThenText
	waitbutton
	closetext
	end

GoldenrodPokeCenter1FLinkReceptionistApproachPlayerAtLeftDoorwayTileMovement:
	step UP
	step RIGHT
	step RIGHT
	step RIGHT
	turn_head DOWN
	step_end

GoldenrodPokeCenter1FLinkReceptionistWalkToStairsFromLeftDoorwayTileMovement:
	step LEFT
	step LEFT
	step LEFT
	step DOWN
	step_end

GoldenrodPokeCenter1FLinkReceptionistApproachPlayerAtRightDoorwayTileMovement:
	step UP
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	turn_head DOWN
	step_end

GoldenrodPokeCenter1FLinkReceptionistWalkToStairsFromRightDoorwayTileMovement:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step DOWN
	step_end

GoldenrodPokecomCenterWelcomeToTradeCornerText: ; unreferenced
	text "您好！歡迎來到寶可"
	line "夢通訊中心交換處。"
	para "在這裡可以和遠方的"
	line "玩家交換寶可夢喔。"
	done

GoldenrodPokecomCenterWeMustHoldYourMonText: ; unreferenced
	text "進行交換需要暫時寄"
	line "放您的寶可夢，確定"
	cont "要交換嗎？"
	done

GoldenrodPokecomCenterWhatMonDoYouWantText: ; unreferenced
	text "您想要交換哪一種寶"
	line "可夢？"
	done

GoldenrodPokecomCenterWeWillTradeYourMonForMonText: ; unreferenced
	text "好的，我們會試著用"
	line "您的@"
	text_ram wStringBuffer3
	text_start
	cont "交換對方的@"
	text_ram wStringBuffer4
	text "。"
	para "交換期間需要寄放您"
	line "的寶可夢，請稍候我"
	cont "們準備交換室。"
	done

GoldenrodPokecomCenterWeWillTradeYourMonForNewText: ; unreferenced
	text "好的，我們會試著用"
	line "您的@"
	text_ram wStringBuffer3
	text_start
	para "交換您從未見過的"
	line "寶可夢。"
	para "交換期間需要寄放您"
	line "的寶可夢，請稍候我"
	cont "們準備交換室。"
	done

GoldenrodPokecomCenterYourMonHasBeenReceivedText: ; unreferenced
	text "已收到您要交換的寶"
	line "可夢。"
	para "尋找交換對象需要一"
	line "點時間，請過一段時"
	cont "間再來。"
	done

GoldenrodPokecomCenterYouHaveOnlyOneMonText: ; unreferenced
	text "哎呀？您同行只有一"
	line "隻寶可夢。"
	para "請多帶幾隻寶可夢再"
	line "來吧。"
	done

GoldenrodPokecomCenterWeHopeToSeeYouAgainText: ; unreferenced
	text "期待您的再次光臨。"
	done

GoldenrodPokecomCenterCommunicationErrorText: ; unreferenced
	text "通訊發生錯誤……"
	done

GoldenrodPokecomCenterCantAcceptLastMonText: ; unreferenced
	text "如果收下這隻寶可夢"
	line "，您就沒有寶可夢可"
	cont "以對戰了喔？"
	done

GoldenrodPokecomCenterCantAcceptEggText: ; unreferenced
	text "抱歉，我們無法受理"
	line "寶可夢的蛋。"
	done

GoldenrodPokecomCenterCantAcceptAbnormalMonText: ; unreferenced
	text "抱歉，您的寶可夢似"
	line "乎有些異常，無法受"
	cont "理。"
	done

GoldenrodPokecomCenterAlreadyHoldingMonText: ; unreferenced
	text "哎呀？我們不是已經"
	line "在替您保管寶可夢了"
	cont "嗎？"
	done

GoldenrodPokecomCenterCheckingTheRoomsText: ; unreferenced
	text "正在確認交換室狀況"
	line "，請稍候。"
	done

GoldenrodPokecomCenterTradePartnerHasBeenFoundText: ; unreferenced
	text "久等了，已經為您找"
	line "到交換對象囉！"
	done

GoldenrodPokecomCenterItsYourNewPartnerText: ; unreferenced
	text "這就是您的新夥伴。"
	para "請好好愛護牠喔！"
	para "期待您的再次光臨。"
	done

GoldenrodPokecomCenterYourPartyIsFullText: ; unreferenced
	text "糟糕，您的同行寶可"
	line "夢已經滿了。"
	para "請空出位子後再來領"
	line "取。"
	done

GoldenrodPokecomCenterNoTradePartnerFoundText: ; unreferenced
	text "很遺憾，目前還沒有"
	line "人前來交換。"
	para "您要把寶可夢領回去"
	line "嗎？"
	done

GoldenrodPokecomCenterReturnedYourMonText: ; unreferenced
	text "已將您的寶可夢歸還"
	line "給您。"
	done

GoldenrodPokecomCenterYourMonIsLonelyText: ; unreferenced
	text "很遺憾，一直沒有人"
	line "前來交換。"
	para "我們保管了太久，牠"
	line "好像覺得很寂寞呢。"
	para "抱歉，只好先把牠還"
	line "給您了。"
	done

GoldenrodPokecenter1FWeHopeToSeeYouAgainText_2: ; unreferenced
	text "期待您的再次光臨。"
	done

GoldenrodPokecomCenterContinueToHoldYourMonText: ; unreferenced
	text "好的，我們會繼續為"
	line "您保管寶可夢。"
	done

GoldenrodPokecomCenterRecentlyLeftYourMonText: ; unreferenced
	text "哎呀？您才剛把寶可"
	line "夢寄放在這裡不久，"
	cont "請過一段時間再來吧"
	cont "。"
	done

GoldenrodPokecomCenterSaveBeforeTradeCornerText: ; unreferenced
	text "連線至通訊中心前，"
	line "會先記錄目前的冒險"
	cont "進度。"
	done

GoldenrodPokecomCenterWhichMonToTradeText: ; unreferenced
	text "您想要交換哪一隻寶"
	line "可夢？"
	done

GoldenrodPokecomCenterTradeCanceledText: ; unreferenced
	text "抱歉，只好取消這次"
	line "交換了。"
	done

GoldenrodPokecomCenterEggTicketText: ; unreferenced
	text "喔！"
	para "我看見您有蛋券呢！"
	para "這是特別的人才能用"
	line "來兌換特別寶可夢的"
	cont "票券！"
	done

GoldenrodPokecomCenterOddEggBriefingText: ; unreferenced
	text "容我簡單說明一下。"
	para "交換處是在彼此不知"
	line "對方身分的情況下進"
	cont "行交換。"
	para "因此通常需要一些時"
	line "間。"
	para "不過我們剛好為您準"
	line "備了一顆奇異蛋，可"
	cont "以立刻送給您！"
	para "請從中心的房間裡選"
	line "一間，奇異蛋就會從"
	cont "那間房傳送過來。"
	done

GoldenrodPokecomCenterPleaseWaitAMomentText: ; unreferenced
	text "請稍候片刻。"
	done

GoldenrodPokecomCenterHereIsYourOddEggText: ; unreferenced
	text "久等了，我們已收到"
	line "您的奇異蛋！"
	para "請收下吧！"
	para "請用愛心好好培育牠"
	line "喔。"
	done

GoldenrodPokecomCenterNoEggTicketServiceText: ; unreferenced
	text "非常抱歉，蛋券兌換"
	line "服務目前尚未開放。"
	done

GoldenrodPokecomCenterNewsMachineText: ; unreferenced
	text "這是一台寶可夢新聞"
	line "機。"
	done

GoldenrodPokecomCenterWhatToDoText: ; unreferenced
	text "請問要做什麼？"
	done

GoldenrodPokecomCenterNewsMachineExplanationText: ; unreferenced
	text "寶可夢新聞是彙整自"
	line "各位訓練家存檔的新"
	cont "聞。"
	para "讀取新聞時，您的存"
	line "檔資料也可能會被傳"
	cont "送出去。"
	para "傳送的資料包含您的"
	line "冒險紀錄與行動裝置"
	cont "個人檔案，但不會傳"
	cont "送電話號碼。"
	para "新聞內容會依照您與"
	line "其他訓練家傳送的資"
	cont "料而變化，說不定您"
	cont "也會登上新聞喔！"
	done

GoldenrodPokecomCenterWouldYouLikeTheNewsText: ; unreferenced
	text "您想要讀取最新的新"
	line "聞嗎？"
	done

GoldenrodPokecomCenterReadingTheLatestNewsText: ; unreferenced
	text "正在讀取最新新聞……"
	line "請稍候。"
	done

GoldenrodPokecomCenterNoOldNewsText: ; unreferenced
	text "沒有舊的新聞紀錄……"
	done

GoldenrodPokecomCenterCorruptedNewsDataText: ; unreferenced
	text "新聞資料已損毀，請"
	line "重新下載新聞。"
	done

GoldenrodPokecomCenterMakingPreparationsText: ; unreferenced
	text "目前正在準備中，請"
	line "過一段時間再來。"
	done

GoldenrodPokecomCenterSaveBeforeNewsMachineText: ; unreferenced
	text "啟動新聞機前，會先"
	line "記錄目前的冒險進度"
	cont "。"
	done

GoldenrodPokecomCenterPerson1Text: ; unreferenced
	text "哇，這間寶可夢中心"
	line "好大啊！"
	para "聽說是剛蓋好的，還"
	line "裝了好多新機器呢。"
	done

GoldenrodPokecomCenterPerson2Text: ; unreferenced
	text "我想到一個在交換處"
	line "超好玩的點子！"
	para "讓波波帶著郵件，然"
	line "後放上去跟別人交換"
	cont "！"
	para "如果大家都這麼做，"
	line "就能和各種人交換郵"
	cont "件了！"
	para "我稱之為「波波郵件」"
	line "！"
	para "要是流行起來，我就"
	line "能交到好多新朋友了"
	cont "！"
	done

GoldenrodPokecomCenterPerson3Text: ; unreferenced
	text "聽說在上面可以跟素"
	line "昧平生的人交換寶可"
	cont "夢。"
	para "不過系統好像還在調"
	line "整中。"
	done

GoldenrodPokecomCenterPerson4Text: ; unreferenced
	text "有個不認識的女生傳"
	line "了一隻毽子草給我。"
	cont "你也去交換想要的寶"
	cont "可夢看看吧。"
	done

GoldenrodPokecomCenterPerson5Text: ; unreferenced
	text "我收到了一隻母的毽"
	line "子草，可是牠的名字"
	cont "叫史丹利！"
	para "那是我爸爸的名字耶"
	line "！"
	done

GoldenrodPokecomCenterPerson6Text: ; unreferenced
	text "新聞機是什麼啊？"
	para "它收到的新聞範圍比"
	line "廣播還要廣嗎？"
	done

GoldenrodPokecomCenterPerson7Text: ; unreferenced
	text "通訊中心會用無線網"
	line "路把所有寶可夢中心"
	cont "連起來。"
	para "也就是說，以後就能"
	line "跟各式各樣的人連線"
	cont "了呢。"
	done

GoldenrodPokecomCenterPerson8Text: ; unreferenced
	text "這裡的機器還不能用"
	line "。"
	para "不過能比別人早一步"
	line "來這麼時髦的地方也"
	cont "不錯啦。"
	done

GoldenrodPokecomCenterPerson9Text: ; unreferenced
	text "我朋友前陣子上了新"
	line "聞呢！我嚇了好大一"
	cont "跳！"
	done

GoldenrodPokecomCenterPerson10Text: ; unreferenced
	text "不看最新新聞的話，"
	line "我就會覺得心裡毛毛"
	cont "的！"
	done

GoldenrodPokecomCenterPerson11Text: ; unreferenced
	text "要是我上了新聞變成"
	line "名人，大家一定會超"
	cont "崇拜我的。"
	para "要怎樣才能上新聞呢"
	line "？"
	done

GoldenrodPokecenter1FGameboyKidText:
	text "樓上的對戰競技場可"
	line "以連線對戰。"
	para "戰績會公布在牆上，"
	line "所以我絕對不能輸。"
	done

GoldenrodPokecomCenterPerson12Text: ; unreferenced
	text "我聽說滿金市的寶可"
	line "夢中心裝了從沒見過"
	cont "的新機器，才特地跑"
	cont "來看看。"
	para "不過看樣子還在準備"
	line "中呢……"
	done

GoldenrodPokecomCenterPerson13Text: ; unreferenced
	text "光是看到這麼多新奇"
	line "的東西，就覺得自己"
	cont "都變年輕了！"
	done

GoldenrodPokecenter1FLassText:
	text "等級高的寶可夢也不"
	line "一定會贏喔。"
	para "畢竟還是有屬性相剋"
	line "的問題嘛。"
	para "我覺得沒有任何一隻"
	line "寶可夢是絕對無敵的"
	cont "。"
	done

GoldenrodPokeCenter1FLinkReceptionistPleaseAcceptGSBallText:
	text "請問是<PLAYER>嗎？"
	para "恭喜您！"
	para "這是一份特別贈禮，"
	line "專程為您寄來的GS球"
	cont "！"
	para "請收下吧！"
	done

GoldenrodPokeCenter1FLinkReceptionistPleaseDoComeAgainText:
	text "歡迎您再次光臨！"
	done

GoldenrodPokecomCenterSignText: ; unreferenced
	text "通訊中心 1樓導覽"
	para "左側：櫃台管理處"
	para "中央：交換處"
	para "右側：寶可夢新聞"
	done

GoldenrodPokecomCenterNewsMachineNotYetText: ; unreferenced
	text "是寶可夢新聞機！"
	para "不過現在還沒開始運"
	line "作……"
	done

GoldenrodPokecenter1FPokefanFDoYouHaveEonMailText:
	text "哎呀，你的包包看起"
	line "來好鼓喔！"
	para "哦！你剛好有叫做伊"
	line "布郵件的東西嗎？"
	para "我女兒一直很想要一"
	line "張，可以分我一張嗎"
	cont "？"
	done

GoldenrodPokecenter1FAskGiveAwayAnEonMailText:
	text "要送出伊布郵件嗎？"
	done

GoldenrodPokecenter1FPokefanFThisIsForYouText:
	text "喔，真是太好了！謝"
	line "謝你，小甜心！"
	para "來，這是我給你的謝"
	line "禮！"
	done

GoldenrodPokecenter1FPokefanFDaughterWillBeDelightedText:
	text "我女兒一定會高興壞"
	line "了！"
	done

GoldenrodPokecenter1FPokefanFTooBadText:
	text "咦？你沒有嗎？真可"
	line "惜。"
	done

GoldenrodPokecenter1FPokefanFAnotherTimeThenText:
	text "喔……那下次有機會再"
	line "說吧。"
	done

GoldenrodPokecenter1FPlayerGaveAwayTheEonMailText:
	text "<PLAYER>送出了伊布"
	line "郵件。"
	done

GoldenrodPokecenter1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  3,  7, GOLDENROD_CITY, 15
	warp_event  4,  7, GOLDENROD_CITY, 15
	warp_event  0,  6, POKECOM_CENTER_ADMIN_OFFICE_MOBILE, 1
	warp_event  0,  7, POKECENTER_2F, 1

	def_coord_events
	coord_event  3,  7, SCENE_GOLDENRODPOKECENTER1F_GS_BALL, GoldenrodPokecenter1F_GSBallSceneLeft
	coord_event  4,  7, SCENE_GOLDENRODPOKECENTER1F_GS_BALL, GoldenrodPokecenter1F_GSBallSceneRight

	def_bg_events

	def_object_events
	object_event  3,  1, SPRITE_NURSE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, GoldenrodPokecenter1FNurseScript, -1
	object_event 16,  8, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ObjectEvent, -1
	object_event  6,  1, SPRITE_GAMEBOY_KID, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, GoldenrodPokecenter1FGameboyKidScript, -1
	object_event  1,  4, SPRITE_LASS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, GoldenrodPokecenter1FLassScript, -1
	object_event  7,  5, SPRITE_POKEFAN_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, GoldenrodPokecenter1FPokefanF, -1
