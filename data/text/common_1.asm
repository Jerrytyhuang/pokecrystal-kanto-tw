_FruitBearingTreeText::
	text "這是一棵"
	line "會結果實的樹。"
	done

_HeyItsFruitText::
	text "嘿！是"
	line "@"
	text_ram wStringBuffer3
	text "！"
	done

_ObtainedFruitText::
	text "得到了"
	line "@"
	text_ram wStringBuffer3
	text "！"
	done

_FruitPackIsFullText::
	text "可是背包"
	line "已經滿了……"
	done

_NothingHereText::
	text "這裡什麼"
	line "都沒有……"
	done

_WhichApricornText::
	text "要用哪一種"
	line "球果呢？"
	done

_HowManyShouldIMakeText::
	text "要做幾顆呢？"
	done

_RecoveredSomeHPText::
	text_ram wStringBuffer1
	text_start
	line "回復了@"
	text_decimal wCurHPAnimDeltaHP, 2, 3
	text "ＨＰ！"
	done

_CuredOfPoisonText::
	text_ram wStringBuffer1
	text_start
	line "的毒解除了。"
	done

_RidOfParalysisText::
	text_ram wStringBuffer1
	text_start
	line "的麻痺解除了。"
	done

_BurnWasHealedText::
	text_ram wStringBuffer1
	text_start
	line "的灼傷治好了。"
	done

_WasDefrostedText::
	text_ram wStringBuffer1
	text_start
	line "解凍了。"
	done

_WokeUpText::
	text_ram wStringBuffer1
	text_start
	line "醒過來了。"
	done

_HealthReturnedText::
	text_ram wStringBuffer1
	text_start
	line "恢復了健康。"
	done

_RevitalizedText::
	text_ram wStringBuffer1
	text_start
	line "恢復了精神。"
	done

_GrewToLevelText::
	text_ram wStringBuffer1
	text_start
	line "升到了等級@"
	text_decimal wCurPartyLevel, 1, 3
	text "！@"
	sound_dex_fanfare_50_79 ; plays SFX_DEX_FANFARE_50_79, identical to SFX_LEVEL_UP
	text_promptbutton
	text_end

_CameToItsSensesText::
	text_ram wStringBuffer1
	text_start
	line "恢復了理智。"
	done

_EnterNewPasscodeText::
	text "請輸入任意四位數"
	line "的密碼。"
	done

_ConfirmPasscodeText::
	text "請再輸入一次相同"
	line "的數字以確認。"
	done

_PasscodesNotSameText::
	text "輸入的數字與先前"
	line "不同。"
	done

_PasscodeSetText::
	text "密碼設定完成了。"

	para "下次開啟卡片夾時"
	line "，請輸入這組數字"
	cont "。"

	para ""
	done

_FourZerosInvalidText::
	text "不能設定0000！"

	para ""
	done

_EnterPasscodeText::
	text "請輸入卡片夾的"
	next "密碼。"
	done

_IncorrectPasscodeText::
	text "密碼錯誤！"

	para ""
	done

_CardFolderOpenText::
	text "卡片夾已開啟。@"
	text_end

_OakTimeWokeUpText::
	text "<……><……><……><……><……><……>"
	line "<……><……><……><……><……><……>"

	para "呼嚕……嗯？什麼……？"
	line "你把我吵醒了！"

	para "可以幫我看一下"
	line "時鐘嗎？"
	prompt

_OakTimeWhatTimeIsItText::
	text "現在幾點了？"
	done

_OakTimeWhatHoursText::
	text "什麼？@"
	text_end

_OakTimeHoursQuestionMarkText::
	text "？"
	done

_OakTimeHowManyMinutesText::
	text "那幾分呢？"
	done

_OakTimeWhoaMinutesText::
	text "哇！@"
	text_end

_OakTimeMinutesQuestionMarkText::
	text "？"
	done

_OakTimeOversleptText::
	text "！"
	line "我睡過頭了！"
	done

_OakTimeYikesText::
	text "！"
	line "糟糕！我睡過頭了！"
	done

_OakTimeSoDarkText::
	text "！"
	line "難怪這麼暗！"
	done

_OakTimeWhatDayIsItText::
	text "今天是星期幾？"
	done

_OakTimeIsItText::
	text "，對嗎？"
	done

; Mobile Adapter

_ThereIsNothingConnectedText:: ; unreferenced
	text "沒有連接任何裝置"
	line "。"
	done

_CheckCellPhoneAdapterText:: ; unreferenced
	text "請檢查手機適配器"
	line "。"
	done

_CheckCDMAAdapterText:: ; unreferenced
	text "請檢查CDMA適配器"
	line "。"
	done

_CheckDOCOMOPHSAdapterText:: ; unreferenced
	text "請檢查DOCOMO PHS"
	line "適配器。"
	done

_CheckDDIPHSAdapterText:: ; unreferenced
	text "請檢查DDI PHS"
	line "適配器。"
	done

_CheckMobileAdapterText:: ; unreferenced
	text "請檢查無線對戰"
	line "行動適配器。"
	done

; Mobile Adapter End

_ThePasswordIsText:: ; unreferenced
	text "密碼是："
	line ""
	done

_IsThisOKText:: ; unreferenced
	text "這樣可以嗎？"
	done

_EnterTheIDNoText:: ; unreferenced
	text "請輸入ID號碼。"
	done

_EnterTheAmountText:: ; unreferenced
	text "請輸入金額。"
	done

_NothingToChooseText::
	text "沒有可以選擇的"
	line "項目。"
	prompt

_WhichSidePutOnText::
	text "要擺放在哪一邊呢"
	line "？"
	done

_WhichSidePutAwayText::
	text "要收起哪一邊的"
	line "擺設呢？"
	done

_PutAwayTheDecoText::
	text "收起了"
	line "@"
	text_ram wStringBuffer3
	text "。"
	prompt

_NothingToPutAwayText::
	text "沒有可以收起的"
	line "東西。"
	prompt

_SetUpTheDecoText::
	text "擺放了"
	line "@"
	text_ram wStringBuffer3
	text "。"
	prompt

_PutAwayAndSetUpText::
	text "收起了"
	line "@"
	text_ram wStringBuffer3
	text "，"

	para "並擺放了"
	line "@"
	text_ram wStringBuffer4
	text "。"
	prompt

_AlreadySetUpText::
	text "已經擺放好了。"
	prompt

_LookTownMapText::
	text "是城鎮地圖。"
	done

_LookPikachuPosterText::
	text "這是一張可愛的"
	line "皮卡丘海報。"
	done

_LookClefairyPosterText::
	text "這是一張可愛的"
	line "皮皮海報。"
	done

_LookJigglypuffPosterText::
	text "這是一張可愛的"
	line "胖丁海報。"
	done

_LookAdorableDecoText::
	text "這是可愛的"
	line "@"
	text_ram wStringBuffer3
	text "。"
	done

_LookGiantDecoText::
	text "好大的玩偶！毛茸"
	line "茸的抱起來好舒服"
	cont "。"
	done

_MomHiHowAreYouText::
	text "嗨，<PLAYER>！"
	line "過得好嗎？"
	prompt

_MomFoundAnItemText::
	text "我逛街時看到一個"
	line "很實用的道具，"
	prompt

_MomBoughtWithYourMoneyText::
	text "就用你存的錢買下"
	line "來了。抱歉喔！"
	prompt

_MomItsInPCText::
	text "已經放進你電腦裡"
	line "了，你會喜歡的！"
	done

_MomFoundADollText::
	text "今天逛街時看到"
	line "這個可愛的玩偶，"
	prompt

_MomItsInYourRoomText::
	text "已經放在你房間了"
	line "，你一定會喜歡！"
	done

_MonWasSentToText::
	text_ram wPlayerTrademonSpeciesName
	text "被送到了"
	line "@"
	text_ram wOTTrademonSenderName
	text "那裡。"
	done

_MonNameSentToText::
	text_start
	done

_BidsFarewellToMonText::
	text_ram wOTTrademonSenderName
	text "向"
	line "道別了"
	done

_MonNameBidsFarewellText::
	text_ram wOTTrademonSpeciesName
	text "."
	done

_TakeGoodCareOfMonText::
	text "請好好照顧"
	line "@"
	text_ram wOTTrademonSpeciesName
	text "。"
	done

_ForYourMonSendsText::
	text "用@"
	text_ram wPlayerTrademonSenderName
	text "的"
	line "@"
	text_ram wPlayerTrademonSpeciesName
	text "，"
	done

_OTSendsText::
	text "交換@"
	text_ram wOTTrademonSenderName
	text "的"
	line "@"
	text_ram wOTTrademonSpeciesName
	text "。"
	done

_WillTradeText::
	text_ram wOTTrademonSenderName
	text "將用"
	line "@"
	text_ram wOTTrademonSpeciesName
	text_end

	text_end ; unreferenced

_ForYourMonWillTradeText::
	text "交換@"
	text_ram wPlayerTrademonSenderName
	text "的"
	line "@"
	text_ram wPlayerTrademonSpeciesName
	text "。"
	done

_MobilePlayerWillTradeMonText::
	text_ram wPlayerTrademonSenderName
	text "將用"
	line "@"
	text_ram wPlayerTrademonSpeciesName
	text_end

	text_end ; unreferenced

_MobileForPartnersMonText::
	text "交換@"
	text_ram wOTTrademonSenderName
	text "的"
	line "@"
	text_ram wOTTrademonSpeciesName
	text "。"
	done

_MobilePlayersMonTradeText::
	text_ram wPlayerTrademonSenderName
	text "的"
	line "@"
	text_ram wPlayerTrademonSpeciesName
	text "交換中……"
	done

_MobileTakeGoodCareOfMonText::
	text "請好好照顧"
	line "@"
	text_ram wOTTrademonSpeciesName
	text "喔。"
	done

_MobilePlayersMonTrade2Text::
	text_ram wPlayerTrademonSenderName
	text "的"
	line "@"
	text_ram wPlayerTrademonSpeciesName
	text "交換中……"
	done

_MobileTakeGoodCareOfText::
	text "請好好照顧"
	line "@"
	text_ram wOTTrademonSpeciesName
	text "喔。"
	done

_MobileTradeCameBackText::
	text_ram wOTTrademonSpeciesName
	text "回來了！"
	done

; Oak's Pokémon Talk

_OPT_IntroText1::
	text_start
	line "胡桃：大木博士的"
	done

_OPT_IntroText2::
	text_start
	line "寶可夢講座！"
	done

_OPT_IntroText3::
	text_start
	line "主持人是我胡桃！"
	done

_OPT_OakText1::
	text_start
	line "大木：@"
	text_ram wMonOrItemNameBuffer
	text_end

	text_end ; unreferenced

_OPT_OakText2::
	text_start
	line "似乎會出沒在"
	done

_OPT_OakText3::
	text_start
	line "@"
	text_ram wStringBuffer1
	text "一帶。"
	done

_OPT_MaryText1::
	text_start
	line "胡桃：@"
	text_ram wStringBuffer1
	text "呀"
	done

_OPT_SweetAdorablyText::
	text_start
	line "又甜美又可愛，"
	done

_OPT_WigglySlicklyText::
	text_start
	line "滑溜溜又靈活，"
	done

_OPT_AptlyNamedText::
	text_start
	line "果然如其名，真是"
	done

_OPT_UndeniablyKindOfText::
	text_start
	line "無可否認地有些"
	done

_OPT_UnbearablyText::
	text_start
	line "真的是令人受不了"
	done

_OPT_WowImpressivelyText::
	text_start
	line "哇，令人印象深刻"
	done

_OPT_AlmostPoisonouslyText::
	text_start
	line "簡直像帶毒一樣地"
	done

_OPT_SensuallyText::
	text_start
	line "喔，這麼性感又"
	done

_OPT_MischievouslyText::
	text_start
	line "這麼調皮搗蛋又"
	done

_OPT_TopicallyText::
	text_start
	line "非常有話題性又"
	done

_OPT_AddictivelyText::
	text_start
	line "真的會讓人上癮地"
	done

_OPT_LooksInWaterText::
	text_start
	line "在水裡的樣子真是"
	done

_OPT_EvolutionMustBeText::
	text_start
	line "進化之後一定非常"
	done

_OPT_ProvocativelyText::
	text_start
	line "充滿挑戰感又"
	done

_OPT_FlippedOutText::
	text_start
	line "讓人驚喜到不行又"
	done

_OPT_HeartMeltinglyText::
	text_start
	line "令人心都融化了，"
	done

_OPT_CuteText::
	text_start
	line "太可愛了！"
	done

_OPT_WeirdText::
	text_start
	line "好怪異喔。"
	done

_OPT_PleasantText::
	text_start
	line "好舒服喔。"
	done

_OPT_BoldSortOfText::
	text_start
	line "還算蠻大膽的呢。"
	done

_OPT_FrighteningText::
	text_start
	line "有點可怕呢。"
	done

_OPT_SuaveDebonairText::
	text_start
	line "既優雅又迷人！"
	done

_OPT_PowerfulText::
	text_start
	line "非常有氣勢！"
	done

_OPT_ExcitingText::
	text_start
	line "好刺激啊！"
	done

_OPT_GroovyText::
	text_start
	line "太時髦了吧！"
	done

_OPT_InspiringText::
	text_start
	line "很鼓舞人心呢！"
	done

_OPT_FriendlyText::
	text_start
	line "非常親切呢！"
	done

_OPT_HotHotHotText::
	text_start
	line "火熱熱的呢！"
	done

_OPT_StimulatingText::
	text_start
	line "非常刺激呢！"
	done

_OPT_GuardedText::
	text_start
	line "很有防備心呢。"
	done

_OPT_LovelyText::
	text_start
	line "非常迷人呢！"
	done

_OPT_SpeedyText::
	text_start
	line "速度好快啊！"
	done

_OPT_PokemonChannelText::
	text "寶可夢"
	done

_PokedexShowText::
	text_start
	line "@"
	text_ram wStringBuffer1
	text_end

	text_end ; unreferenced

; Pokémon Music Channel / Pokémusic

_BenIntroText1::
	text_start
	line "阿本：寶可夢音樂"
	done

_BenIntroText2::
	text_start
	line "頻道！"
	done

_BenIntroText3::
	text_start
	line "我是ＤＪ阿本！"
	done

_FernIntroText1::
	text_start
	line "阿芬：寶可夢音樂！"
	done

_FernIntroText2::
	text_start
	line "主持人ＤＪ阿芬！"
	done

_BenFernText1::
	text_start
	line "今天是@"
	text_today
	text "，"
	done

_BenFernText2A::
	text_start
	line "一起隨著節奏搖擺"
	done

_BenFernText2B::
	text_start
	line "一起放鬆心情收聽"
	done

_BenFernText3A::
	text_start
	line "寶可夢進行曲吧！"
	done

_BenFernText3B::
	text_start
	line "寶可夢搖籃曲吧！"
	done

; Lucky Channel

_LC_Text1::
	text_start
	line "阿利：呀呼！大家"
	done

_LC_Text2::
	text_start
	line "今天過得好嗎？"
	done

_LC_Text3::
	text_start
	line "不管你正得意"
	done

_LC_Text4::
	text_start
	line "還是心情低落，"
	done

_LC_Text5::
	text_start
	line "都別錯過本週的"
	done

_LC_Text6::
	text_start
	line "幸運號碼秀！"
	done

_LC_Text7::
	text_start
	line "本週的幸運號碼"
	done

_LC_Text8::
	text_start
	line "是@"
	text_pause
	text_ram wStringBuffer1
	text "！"
	done

_LC_Text9::
	text_start
	line "我再重複一次！"
	done

_LC_Text10::
	text_start
	line "對中了就快去"
	done

_LC_Text11::
	text_start
	line "廣播電台領獎吧！"
	done

_LC_DragText1::
	text_start
	line "……一直重複講"
	done

_LC_DragText2::
	text_start
	line "真是有夠累人的…"
	done

; Places and People

_PnP_Text1::
	text_start
	line "地區與人物！"
	done

_PnP_Text2::
	text_start
	line "為您播報的是"
	done

_PnP_Text3::
	text_start
	line "ＤＪ莉莉！"
	done

_PnP_Text4::
	text_start
	line "@"
	text_ram wStringBuffer2
	text " @"
	text_ram wStringBuffer1
	text_end

	text_end ; unreferenced

_PnP_CuteText::
	text_start
	line "好可愛喔。"
	done

_PnP_LazyText::
	text_start
	line "有點懶散呢。"
	done

_PnP_HappyText::
	text_start
	line "總是很開心呢。"
	done

_PnP_NoisyText::
	text_start
	line "相當吵鬧呢。"
	done

_PnP_PrecociousText::
	text_start
	line "真是早熟呢。"
	done

_PnP_BoldText::
	text_start
	line "有點大膽呢。"
	done

_PnP_PickyText::
	text_start
	line "太講究了啦！"
	done

_PnP_SortOfOKText::
	text_start
	line "還算不錯啦。"
	done

_PnP_SoSoText::
	text_start
	line "就馬馬虎虎吧。"
	done

_PnP_GreatText::
	text_start
	line "其實很厲害呢。"
	done

_PnP_MyTypeText::
	text_start
	line "正是我的菜呢。"
	done

_PnP_CoolText::
	text_start
	line "超酷的對吧？"
	done

_PnP_InspiringText::
	text_start
	line "令人振奮呢！"
	done

_PnP_WeirdText::
	text_start
	line "有點怪怪的呢。"
	done

_PnP_RightForMeText::
	text_start
	line "很適合我吧？"
	done

_PnP_OddText::
	text_start
	line "絕對很奇怪啦！"
	done

_PnP_Text5::
	text_start
	line "@"
	text_ram wStringBuffer1
	text_end

	text_end ; unreferenced

_RocketRadioText1::
	text_start
	line "……咳哼，我們是"
	done

_RocketRadioText2::
	text_start
	line "火箭隊！"
	done

_RocketRadioText3::
	text_start
	line "經過三年的準備，"
	done

_RocketRadioText4::
	text_start
	line "我們終於從灰燼中"
	done

_RocketRadioText5::
	text_start
	line "東山再起了！"
	done

_RocketRadioText6::
	text_start
	line "坂木老大！"
	done

_RocketRadioText7::
	text_start
	line "您聽到了嗎？@"
	text_pause
	done

_RocketRadioText8::
	text_start
	line "我們辦到了！@"
	text_pause
	done

_RocketRadioText9::
	text_start
	line "@"
	text_pause
	text "老大在哪裡呢？"
	done

_RocketRadioText10::
	text_start
	line "@"
	text_pause
	text "他有在聽嗎？"
	done

_BuenaRadioText1::
	text_start
	line "葵：這裡是小葵！"
	done

_BuenaRadioText2::
	text_start
	line "今天的暗號是！"
	done

_BuenaRadioText3::
	text_start
	line "我想想……是"
	done

_BuenaRadioText4::
	text_start
	line "@"
	text_ram wStringBuffer1
	text "！"
	done

_BuenaRadioText5::
	text_start
	line "可別忘記囉！"
	done

_BuenaRadioText6::
	text_start
	line "我在滿金市的"
	done

_BuenaRadioText7::
	text_start
	line "廣播電台等你喔！"
	done

_BuenaRadioMidnightText1::
	text_start
	line "葵：哎呀……"
	done

_BuenaRadioMidnightText2::
	text_start
	line "已經半夜十二點了"
	done

_BuenaRadioMidnightText3::
	text_start
	line "節目要結束了！"
	done

_BuenaRadioMidnightText4::
	text_start
	line "謝謝大家收聽到"
	done

_BuenaRadioMidnightText5::
	text_start
	line "最後！不過可別"
	done

_BuenaRadioMidnightText6::
	text_start
	line "太晚還沒睡喔！"
	done

_BuenaRadioMidnightText7::
	text_start
	line "為您播報的是"
	done

_BuenaRadioMidnightText8::
	text_start
	line "ＤＪ小葵！"
	done

_BuenaRadioMidnightText9::
	text "那我先閃囉！"
	done

_BuenaRadioMidnightText10::
	text "……"
	done

_BuenaOffTheAirText::
	text_start
	line ""
	done

_EnemyWithdrewText::
	text "<ENEMY>"
	line "收回了"
	cont "@"
	text_ram wEnemyMonNickname
	text "！"
	prompt

_EnemyUsedOnText::
	text "<ENEMY>對"
	line "@"
	text_ram wEnemyMonNickname
	text "使用了"
	cont "@"
	text_ram wMonOrItemNameBuffer
	text "！"
	prompt

_ThatCantBeUsedRightNowText:: ; unreferenced
	text "現在不能使用這個"
	line "。"
	prompt

_ThatItemCantBePutInThePackText:: ; unreferenced
	text "這個道具無法放進"
	line "包包裡。"
	done

_TheItemWasPutInThePackText:: ; unreferenced
	text "將@"
	text_ram wStringBuffer1
	text_start
	line "放進了包包。"
	done

_RemainingTimeText:: ; unreferenced
	text "剩餘時間"
	done

_YourMonsHPWasHealedText:: ; unreferenced
	text "寶可夢的HP恢復了"
	line "。"
	prompt

_WarpingText:: ; unreferenced
	text "傳送中……"
	done

_ChangeWhichNumberText:: ; unreferenced
	text "要更改哪一個數字"
	line "？"
	done

_WillYouPlayWithMonText:: ; unreferenced
	text "要和@"
	text_ram wStringBuffer2
	text_start
	line "一起玩嗎？"
	done

_YouNeedTwoMonForBreedingText:: ; unreferenced
	text "需要兩隻寶可夢"
	line "才能進行培育。"
	prompt

_BreedingIsNotPossibleText:: ; unreferenced
	text "無法進行培育。"
	prompt

_CompatibilityShouldTheyBreedText:: ; unreferenced
	text "契合度為@"
	text_decimal wBreedingCompatibility, 1, 3
	text "。"
	line "要讓牠們培育嗎？"
	done

_ThereIsNoEggText:: ; unreferenced
	text "沒有蛋。"
	line ""
	prompt

_ItsGoingToHatchText:: ; unreferenced
	text "蛋快要孵化了！"
	prompt

_TestEventText:: ; unreferenced
	text "測試事件@"
	text_decimal wStringBuffer2, 1, 2
	text "？"
	done

_StartText:: ; unreferenced
	text "開始！"
	done

_EndText:: ; unreferenced
	text "結束！"
	done

_ForABoyText:: ; unreferenced
	text "給男生的！"
	done

_ForAGirlText:: ; unreferenced
	text "給女生的！"
	done

_DoesntConcernABoyText:: ; unreferenced
	text "這跟男生無關！"
	done

_TheBoxIsFullText:: ; unreferenced
	text "盒子已經滿了！"
	done

; Mobile Adapter

_NewCardArrivedText::
	text "收到一張新的"
	line "名片，來自@"
	text_ram wStringBuffer2
	text "。"
	done

_PutCardInCardFolderText::
	text "要將這張卡片放進"
	line "卡片夾嗎？"
	done

_CardWasListedText::
	text_ram wStringBuffer2
	text "的卡片"
	line "已登錄為第@"
	text_decimal wStringBuffer1, 1, 2
	text "號。"
	prompt

_StartingLinkText::
	text "開始連線。"
	done

_LinkTerminatedText::
	text "連線已中斷。"
	done

_ClosingLinkText::
	text "正在關閉連線。"
	done

_ClearTimeLimitText:: ; unreferenced
	text "要清除時間限制嗎"
	line "？"
	done

_TimeLimitWasClearedText:: ; unreferenced
	text "時間限制已清除。"
	done

_PickErrorPacketText:: ; unreferenced
	text "要將哪個封包設為"
	line "錯誤？"
	done

_TradingMonForOTMonText::
	text "正在用@"
	text_ram wStringBuffer2
	text_start
	line "交換@"
	text_ram wStringBuffer1
	text "……"
	done

; Mobile Adapter End

_ObtainedTheVoltorbBadgeText:: ; unreferenced
	text "獲得了霹靂電球"
	line "徽章！"
	done

_AskFloorElevatorText::
	text "要去幾樓？"
	done

_BugCatchingContestTimeUpText::
	text "播報員：嗶——！"

	para "時間到！"
	done

_BugCatchingContestIsOverText::
	text "播報員：捕蟲大賽"
	line "結束！"
	done

_RepelWoreOffText::
	text "除蟲噴霧的"
	line "效果消失了。"
	done

_PlayerFoundItemText::
	text "<PLAYER>找到了"
	line "@"
	text_ram wStringBuffer3
	text "！"
	done

_ButNoSpaceText::
	text "但是<PLAYER>"
	line "已經沒有空間了……"
	done

_JustSawSomeRareMonText::
	text "我剛才在"
	line "@"
	text_ram wStringBuffer2
	text "看到"
	cont "稀有的@"
	text_ram wStringBuffer1
	text "。"

	para "要是再看到其他"
	line "稀有寶可夢，我會"
	cont "再打電話給你喔！"
	prompt

_SavingRecordText::
	text "正在寫入紀錄……"
	line "請勿關閉電源！"
	done

_ReceiveItemText::
	text_ram wPlayerName
	text "獲得了"
	line "@"
	text_ram wStringBuffer1
	text "！@"
	sound_item
	text_promptbutton
	text_end

	text_end ; unreferenced

_NoCoinsText::
	text "你沒有代幣。"
	prompt

_NoCoinCaseText::
	text "你沒有"
	line "代幣盒。"
	prompt

_NPCTradeCableText::
	text "好，請連接"
	line "連接線。"
	prompt

Text_NPCTraded::
	text "<PLAYER>用@"
	text_ram wMonOrItemNameBuffer
	text_start
	line "交換了@"
	text_ram wStringBuffer2
	text "。@"
	text_end

_NPCTradeFanfareText::
	sound_dex_fanfare_80_109
	text_pause
	text_end

	text_end ; unreferenced

_NPCTradeIntroText1::
	text "我在收集寶可夢。"
	line "你有沒有"
	cont "@"
	text_ram wStringBuffer1
	text "？"

	para "願意和我的"
	line "@"
	text_ram wStringBuffer2
	text "交換嗎？"
	done

_NPCTradeCancelText1::
	text "你不想交換嗎？"
	line "唉……"
	done

_NPCTradeWrongText1::
	text "咦？這不是"
	line "@"
	text_ram wStringBuffer1
	text "。"
	cont "真令人失望……"
	done

_NPCTradeCompleteText1::
	text "耶！我得到了"
	line "@"
	text_ram wStringBuffer1
	text "！"
	cont "謝謝你！"
	done

_NPCTradeAfterText1::
	text "嗨，我以前的"
	line "@"
	text_ram wStringBuffer2
	text "過得好嗎？"
	done

_NPCTradeIntroText2::
	text "嗨，我在找"
	line "這種寶可夢。"

	para "如果你有"
	line "@"
	text_ram wStringBuffer1
	text "，"

	para "願意和我的"
	line "@"
	text_ram wStringBuffer2
	text "交換嗎？"
	done

_NPCTradeCancelText2::
	text "你也沒有嗎？"

	para "唉，真的很"
	line "令人失望……"
	done

_NPCTradeWrongText2::
	text "你沒有"
	line "@"
	text_ram wStringBuffer1
	text "嗎？"
	cont "那真可惜。"
	done

_NPCTradeCompleteText2::
	text "太好了！謝謝你！"

	para "我終於得到了"
	line "@"
	text_ram wStringBuffer1
	text "。"
	done

_NPCTradeAfterText2::
	text "嗨！你換給我的"
	line "@"
	text_ram wMonOrItemNameBuffer
	text_start
	cont "過得很好喔！"
	done

_NPCTradeIntroText3::
	text_ram wMonOrItemNameBuffer
	text "很可愛，"
	line "可是我沒有。"

	para "你有"
	line "@"
	text_ram wStringBuffer1
	text "嗎？"

	para "願意和我的"
	line "@"
	text_ram wStringBuffer2
	text "交換嗎？"
	done

_NPCTradeCancelText3::
	text "你不想交換嗎？"
	line "唉，真可惜……"
	done

_NPCTradeWrongText3::
	text "這不是"
	line "@"
	text_ram wStringBuffer1
	text "。"

	para "如果你有的話，"
	line "請和我交換。"
	done

_NPCTradeCompleteText3::
	text "哇！謝謝你！"
	line "我一直很想要"
	cont "@"
	text_ram wMonOrItemNameBuffer
	text "！"
	done

_NPCTradeAfterText3::
	text "我換給你的"
	line "@"
	text_ram wStringBuffer2
	text_start
	cont "過得好嗎？"

	para "你的@"
	text_ram wMonOrItemNameBuffer
	text "真可愛！"
	done

_NPCTradeCompleteText4::
	text "咦？怎麼了？"
	done

_NPCTradeAfterText4::
	text "交換真是奇妙……"

	para "我還有很多"
	line "要學的呢。"
	done

_MomLeavingText1::
	text "哇，真是隻可愛的"
	line "寶可夢。"

	para "你是在哪裡得到牠"
	line "的呢？"

	para "……"

	para "原來如此，你要"
	line "出發去冒險了呀……"

	para "好！媽媽也來幫忙"
	line "吧。"

	para "不過我能幫你做些"
	line "什麼呢？"

	para "對了！我來幫你"
	line "存錢吧。"

	para "踏上長途旅行時，"
	line "錢是很重要的。"

	para "要讓媽媽幫你存錢"
	line "嗎？"
	done

_MomLeavingText2::
	text "好，你的錢就交給"
	line "我來保管吧。"

	para "<……><……><……>"
	prompt

_MomLeavingText3::
	text "路上要小心喔。"

	para "寶可夢是你的夥伴"
	line "，要同心協力才行"
	cont "。"

	para "好了，出發吧！"
	done

_MomIsThisAboutYourMoneyText::
	text "歡迎回家！看來你"
	line "非常努力呢。"

	para "我一直把你的房間"
	line "收拾得很整齊喔。"

	para "還是說，你是為了"
	line "存錢的事回來呢？"
	done

_MomBankWhatDoYouWantToDoText::
	text "請問要做什麼呢？"
	done

_MomStoreMoneyText::
	text "要存多少錢呢？"
	done

_MomTakeMoneyText::
	text "要領多少錢呢？"
	done

_MomSaveMoneyText::
	text "要讓媽媽幫你存錢"
	line "嗎？"
	done

_MomHaventSavedThatMuchText::
	text "你沒有存那麼多錢"
	line "喔。"
	prompt

_MomNotEnoughRoomInWalletText::
	text "你身上裝不下那麼"
	line "多錢喔。"
	prompt

_MomInsufficientFundsInWalletText::
	text "你身上沒有那麼多"
	line "錢喔。"
	prompt

_MomNotEnoughRoomInBankText::
	text "我這裡存不下那麼"
	line "多錢了。"
	prompt

_MomStartSavingMoneyText::
	text "好，交給我幫你"
	line "存錢，放心吧！"

	para "<PLAYER>，要加油"
	line "喔！"
	done

_MomStoredMoneyText::
	text "你的錢在這裡很"
	line "安全！出發吧！"
	done

_MomTakenMoneyText::
	text "<PLAYER>，別放棄"
	line "喔！"
	done

_MomJustDoWhatYouCanText::
	text "盡力而為就好喔。"
	done

_DaycareDummyText::
	text_start
	done

_DayCareManIntroText::
	text "我是培育屋老爺爺"
	line "。要讓我幫你培育"
	cont "寶可夢嗎？"
	done

_DayCareManIntroEggText::
	text "我是培育屋老爺爺"
	line "。你知道蛋的事嗎"
	cont "？"

	para "我原本正和老伴"
	line "一起培育寶可夢，"

	para "結果竟然發現了"
	line "一顆蛋，真是嚇了"
	cont "我們一大跳！"

	para "是不是很不可思議"
	line "呢？"

	para "那麼，要讓我幫你"
	line "培育寶可夢嗎？"
	done

_DayCareLadyIntroText::
	text "我是培育屋老奶奶"
	line "。"

	para "要讓我幫你培育"
	line "寶可夢嗎？"
	done

_DayCareLadyIntroEggText::
	text "我是培育屋老奶奶"
	line "。你知道蛋的事嗎"
	cont "？"

	para "我和老伴原本正在"
	line "培育寶可夢，"

	para "結果竟然發現了"
	line "一顆蛋，真是嚇了"
	cont "我們一大跳！"

	para "是不是太不可思議"
	line "了呢？"

	para "要讓我幫你培育"
	line "寶可夢嗎？"
	done

_WhatShouldIRaiseText::
	text "要讓我培育哪隻"
	line "寶可夢呢？"
	prompt

_OnlyOneMonText::
	text "哎呀，你身上只有"
	line "一隻寶可夢呢。"
	prompt

_CantAcceptEggText::
	text "抱歉，我沒辦法"
	line "收下蛋喔。"
	prompt

_RemoveMailText::
	text "請先取下郵件再"
	line "來找我喔。"
	prompt

_LastHealthyMonText::
	text "要是把牠交給我，"
	line "你要靠誰對戰呢？"
	prompt

_IllRaiseYourMonText::
	text "好，那我就幫你"
	line "培育@"
	text_ram wStringBuffer1
	text "吧。"
	prompt

_ComeBackLaterText::
	text "晚點再來接牠吧。"
	done

_AreWeGeniusesText::
	text "我們簡直是天才吧"
	line "？要看看你的"
	cont "@"
	text_ram wStringBuffer1
	text "嗎？"
	done

_YourMonHasGrownText::
	text "你的@"
	text_ram wStringBuffer1
	text_start
	line "成長了許多喔。"

	para "等級一共提升了"
	line "@"
	text_decimal wStringBuffer2 + 1, 1, 3
	text "級。"

	para "如果要接回寶可夢"
	line "，費用是¥@"
	text_decimal wStringBuffer2 + 2, 3, 4
	text "。"
	done

_PerfectHeresYourMonText::
	text "太好了！這是你的"
	line "寶可夢。"
	prompt

_GotBackMonText::
	text "<PLAYER>接回了"
	line "@"
	text_ram wStringBuffer1
	text "。"
	prompt

_BackAlreadyText::
	text "咦？這麼快就來接"
	line "牠啦？你的"
	cont "@"
	text_ram wStringBuffer1
	text_start

	para "還需要多待在我們"
	line "這裡一段時間呢。"

	para "如果要接回寶可夢"
	line "，費用是¥100。"
	done

_HaveNoRoomText::
	text "你沒有空位可以"
	line "收下牠了。"
	prompt

_NotEnoughMoneyText::
	text "你的錢不夠喔。"
	prompt

_OhFineThenText::
	text "喔，那好吧。"
	prompt

_ComeAgainText::
	text "歡迎再來。"
	done

_NotYetText::
	text "還沒呢……"
	done

_FoundAnEggText::
	text "啊，是你呀！"

	para "我們在幫你培育"
	line "寶可夢時，竟然"
	cont "發現了驚人的事！"

	para "你的寶可夢身邊"
	line "出現了一顆蛋！"

	para "我們也不知道它是"
	line "怎麼來的，但確實"
	cont "在牠身邊。要嗎？"
	done

_ReceivedEggText::
	text "<PLAYER>收下了"
	line "蛋！"
	done

_TakeGoodCareOfEggText::
	text "要好好照顧它喔。"
	done

_IllKeepItThanksText::
	text "那我就收下了。"
	line "謝謝你！"
	done

_NoRoomForEggText::
	text "你的同行隊伍已經"
	line "滿了，晚點再來吧"
	cont "。"
	done

_WhichMonPhotoText::
	text "要幫哪隻寶可夢"
	line "拍照呢？"
	prompt

_HoldStillText::
	text "好喔，稍微別動"
	line "一下喔。"
	prompt

_PrestoAllDoneText::
	text "喀嚓！拍好了。"
	line "歡迎下次再來喔！"
	done
