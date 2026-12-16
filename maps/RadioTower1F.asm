	object_const_def
	const RADIOTOWER1F_RECEPTIONIST
	const RADIOTOWER1F_LASS
	const RADIOTOWER1F_YOUNGSTER
	const RADIOTOWER1F_ROCKET
	const RADIOTOWER1F_LUCKYNUMBERMAN
	const RADIOTOWER1F_CARD_WOMAN

RadioTower1F_MapScripts:
	def_scene_scripts

	def_callbacks

RadioTower1FReceptionistScript:
	faceplayer
	opentext
	checkflag ENGINE_ROCKETS_IN_RADIO_TOWER
	iftrue .Rockets
	writetext RadioTower1FReceptionistWelcomeText
	waitbutton
	closetext
	end

.Rockets:
	writetext RadioTower1FReceptionistNoToursText
	waitbutton
	closetext
	end

RadioTower1FLuckyNumberManScript:
	faceplayer
	opentext
	writetext RadioTower1FLuckyNumberManAskToPlayText
	promptbutton
	special CheckLuckyNumberShowFlag
	iffalse .skip
	special ResetLuckyNumberShowFlag
.skip
	special PrintTodaysLuckyNumber
	checkflag ENGINE_LUCKY_NUMBER_SHOW
	iftrue .GameOver
	writetext RadioTower1FLuckyNumberManThisWeeksIdIsText
	promptbutton
	closetext
	applymovement RADIOTOWER1F_LUCKYNUMBERMAN, RadioTower1FLuckyNumberManGoToPCMovement
	opentext
	writetext RadioTower1FLuckyNumberManCheckIfMatchText
	promptbutton
	waitsfx
	writetext RadioTower1FLuckyNumberManDotDotDotText
	playsound SFX_DEX_FANFARE_20_49
	waitsfx
	promptbutton
	special CheckForLuckyNumberWinners
	closetext
	applymovement RADIOTOWER1F_LUCKYNUMBERMAN, RadioTower1FLuckyNumberManReturnToPlayerMovement
	opentext
	ifequal 1, .FirstPlace
	ifequal 2, .SecondPlace
	ifequal 3, .ThirdPlace
	sjump .NoPrize

.GameOver:
	writetext RadioTower1FLuckyNumberManComeAgainText
	waitbutton
	closetext
	end

.FirstPlace:
	writetext RadioTower1FLuckyNumberManPerfectMatchText
	playsound SFX_1ST_PLACE
	waitsfx
	promptbutton
	giveitem MASTER_BALL
	iffalse .BagFull
	itemnotify
	setflag ENGINE_LUCKY_NUMBER_SHOW
	sjump .GameOver

.SecondPlace:
	writetext RadioTower1FLuckyNumberManOkayMatchText
	playsound SFX_2ND_PLACE
	waitsfx
	promptbutton
	giveitem EXP_SHARE
	iffalse .BagFull
	itemnotify
	setflag ENGINE_LUCKY_NUMBER_SHOW
	sjump .GameOver

.ThirdPlace:
	writetext RadioTower1FLuckyNumberManWeakMatchText
	playsound SFX_3RD_PLACE
	waitsfx
	promptbutton
	giveitem PP_UP
	iffalse .BagFull
	itemnotify
	setflag ENGINE_LUCKY_NUMBER_SHOW
	sjump .GameOver

.NoPrize:
	writetext RadioTower1FLuckyNumberManNoneOfYourIDNumbersMatchText
	waitbutton
	closetext
	end

.BagFull:
	writetext RadioTower1FLuckyNumberManNoRoomForYourPrizeText
	waitbutton
	closetext
	end

RadioTower1FRadioCardWomanScript:
	faceplayer
	opentext
	checkflag ENGINE_RADIO_CARD
	iftrue .GotCard
	writetext RadioTower1FRadioCardWomanOfferQuizText
	yesorno
	iffalse .NoQuiz
	writetext RadioTower1FRadioCardWomanQuestion1Text
	yesorno
	iffalse .WrongAnswer
	playsound SFX_ELEVATOR_END
	waitsfx
	writetext RadioTower1FRadioCardWomanQuestion2Text
	yesorno
	iffalse .WrongAnswer
	playsound SFX_ELEVATOR_END
	waitsfx
	writetext RadioTower1FRadioCardWomanQuestion3Text
	yesorno
	iftrue .WrongAnswer
	playsound SFX_ELEVATOR_END
	waitsfx
	writetext RadioTower1FRadioCardWomanQuestion4Text
	yesorno
	iffalse .WrongAnswer
	playsound SFX_ELEVATOR_END
	waitsfx
	writetext RadioTower1FRadioCardWomanQuestion5Text
	yesorno
	iftrue .WrongAnswer
	playsound SFX_ELEVATOR_END
	waitsfx
	writetext RadioTower1FRadioCardWomanYouWinText
	promptbutton
	getstring STRING_BUFFER_4, .RadioCardText
	scall .ReceiveItem
	writetext RadioTower1FPokegearIsARadioText
	promptbutton
	setflag ENGINE_RADIO_CARD
.GotCard:
	writetext RadioTower1FRadioCardWomanTuneInText
	waitbutton
	closetext
	end

.RadioCardText:
	db "RADIO CARD@"

.ReceiveItem:
	jumpstd ReceiveItemScript
	end

.WrongAnswer:
	playsound SFX_WRONG
	writetext RadioTower1FRadioCardWomanWrongAnswerText
	waitbutton
	closetext
	end

.NoQuiz:
	writetext RadioTower1FRadioCardWomanNotTakingQuizText
	waitbutton
	closetext
	end

RadioTower1FLassScript:
	jumptextfaceplayer RadioTower1FLassText

RadioTower1FYoungsterScript:
	jumptextfaceplayer RadioTower1FYoungsterText

TrainerGruntM3:
	trainer GRUNTM, GRUNTM_3, EVENT_BEAT_ROCKET_GRUNTM_3, GruntM3SeenText, GruntM3BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GruntM3AfterBattleText
	waitbutton
	closetext
	end

RadioTower1FDirectory:
	jumptext RadioTower1FDirectoryText

RadioTower1FLuckyChannelSign:
	jumptext RadioTower1FLuckyChannelSignText

RadioTower1FLuckyNumberManGoToPCMovement:
	step RIGHT
	turn_head UP
	step_end

RadioTower1FLuckyNumberManReturnToPlayerMovement:
	step LEFT
	turn_head UP
	step_end

RadioTower1FReceptionistWelcomeText:
	text "歡迎光臨！"
	done

RadioTower1FReceptionistNoToursText:
	text "您好，非常抱歉，今"
	line "天不開放參觀喔。"
	done

RadioTower1FLuckyNumberManAskToPlayText:
	text "嗨，你是來參加「幸"
	line "運號碼秀」的嗎？"
	para "要幫你核對寶可夢的"
	line "ID 號碼嗎？"
	para "如果幸運對中了，就"
	line "能獲得獎品喔。"
	done

RadioTower1FLuckyNumberManThisWeeksIdIsText:
	text "本週的幸運號碼是"
	para "@@"
	text_ram wStringBuffer3
	para "。"
	done

RadioTower1FLuckyNumberManCheckIfMatchText:
	text "讓我們來看看有沒有"
	line "對中吧！"
	done

RadioTower1FLuckyNumberManDotDotDotText:
	text "<……>"
	line "<……>"
	done

RadioTower1FLuckyNumberManComeAgainText:
	text "請下週再來對下一期"
	line "的幸運號碼喔！"
	done

RadioTower1FLuckyNumberManPerfectMatchText:
	text "哇！五個數字完全一"
	line "致！"
	para "特等獎得主誕生了！"
	para "恭喜你獲得大師球！"
	done

RadioTower1FLuckyNumberManOkayMatchText:
	text "嘿！你對中了末三碼"
	line "！"
	para "恭喜獲得二等獎，學"
	line "習裝置！"
	done

RadioTower1FLuckyNumberManWeakMatchText:
	text "喔，你對中了末兩碼"
	line "！"
	para "恭喜獲得三等獎，PP"
	line "提升劑！"
	done

RadioTower1FLuckyNumberManNoneOfYourIDNumbersMatchText:
	text "哎呀，沒有任何一組"
	line "ID號碼對中呢。"
	done

RadioTower1FLuckyNumberManNoRoomForYourPrizeText:
	text "你的包包已經滿了，"
	line "無法領取獎品。"
	para "清出空間後再馬上回"
	line "來領取吧。"
	done

RadioTower1FRadioCardWomanOfferQuizText:
	text "我們現在正在舉辦特"
	line "別猜謎活動！"
	para "只要連續答對五題，"
	line "就能獲得「廣播卡」。"
	para "裝進寶可裝置裡，就"
	line "能隨時隨地收聽廣播"
	cont "囉！"
	para "要參加猜謎嗎？"
	done

RadioTower1FRadioCardWomanQuestion1Text:
	text "第1題："
	para "有沒有只在早上才會"
	line "出現的寶可夢？"
	done

RadioTower1FRadioCardWomanQuestion2Text:
	text "答對了！第2題："
	para "這句話正確嗎？"
	para "「在友好商店裡買不"
	line "到樹果。」"
	done

RadioTower1FRadioCardWomanQuestion3Text:
	text "正中紅心！第3題："
	para "秘傳學習器01裡面裝"
	line "的招式是閃光嗎？"
	done

RadioTower1FRadioCardWomanQuestion4Text:
	text "目前表現很好喔！第"
	line "4題："
	para "使用鳥寶可夢的桔梗"
	line "道館館主，名字叫做"
	cont "阿速嗎？"
	done

RadioTower1FRadioCardWomanQuestion5Text:
	text "哇！又答對了！最後"
	line "一題："
	para "滿金遊戲城的吃角子"
	line "老虎轉盤上，有小火"
	cont "龍的圖案嗎？"
	done

RadioTower1FRadioCardWomanYouWinText:
	text "賓果！全對！恭喜你"
	line "！"
	para "這是你的獎品，廣播"
	line "卡！"
	done

RadioTower1FPokegearIsARadioText:
	text "<PLAYER>的寶可裝置"
	line "現在可以當作廣播來"
	cont "使用了！"
	done

RadioTower1FRadioCardWomanTuneInText:
	text "請記得收聽我們的廣"
	line "播節目喔。"
	done

RadioTower1FRadioCardWomanWrongAnswerText:
	text "哎呀，真可惜，答錯"
	line "了。請再挑戰一次吧"
	cont "！"
	done

RadioTower1FRadioCardWomanNotTakingQuizText:
	text "喔，這樣啊。改變心"
	line "意的話隨時來找我喔"
	cont "。"
	done

RadioTower1FLassText:
	text "阿Ben是個超棒的DJ"
	line "，他甜美的聲音聽得"
	cont "我都快融化了！"
	done

RadioTower1FYoungsterText:
	text "我超喜歡「寶可夢講"
	line "座」的胡桃！"
	para "雖然我只聽過她的聲"
	line "音就是了。"
	done

GruntM3SeenText:
	text "我們終於佔領廣播塔"
	line "了！"
	para "現在大家都要見識到"
	line "火箭隊真正的恐怖了"
	cont "！"
	para "讓你看看我們有多可"
	line "怕！"
	done

GruntM3BeatenText:
	text "太強了！我們必須盯"
	line "緊你……"
	done

GruntM3AfterBattleText:
	text "你太強了，我們的計"
	line "畫可能會被破壞，我"
	cont "得去通知其他人……"
	done

RadioTower1FDirectoryText:
	text "1樓 接待處 2樓 "
	line "販售部"
	para "3樓 人事部 4樓 "
	line "製作部"
	para "5樓 局長室"
	done

RadioTower1FLuckyChannelSignText:
	text "幸運頻道！"
	para "用寶可夢的ID號碼贏"
	line "大獎！"
	para "多跟別人交換寶可夢"
	line "來收集不同的ID號碼"
	cont "吧！"
	done

RadioTower1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, GOLDENROD_CITY, 11
	warp_event  3,  7, GOLDENROD_CITY, 11
	warp_event 15,  0, RADIO_TOWER_2F, 2

	def_coord_events

	def_bg_events
	bg_event  3,  0, BGEVENT_READ, RadioTower1FDirectory
	bg_event 13,  0, BGEVENT_READ, RadioTower1FLuckyChannelSign

	def_object_events
	object_event  5,  6, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, RadioTower1FReceptionistScript, -1
	object_event 16,  4, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, RadioTower1FLassScript, EVENT_GOLDENROD_CITY_CIVILIANS
	object_event 15,  4, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, RadioTower1FYoungsterScript, EVENT_GOLDENROD_CITY_CIVILIANS
	object_event 14,  1, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerGruntM3, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event  8,  6, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, RadioTower1FLuckyNumberManScript, EVENT_GOLDENROD_CITY_CIVILIANS
	object_event 12,  6, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, RadioTower1FRadioCardWomanScript, EVENT_GOLDENROD_CITY_CIVILIANS
