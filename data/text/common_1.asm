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
	text "Please enter any"
	line "four-digit number."
	done

_ConfirmPasscodeText::
	text "Enter the same"
	line "number to confirm."
	done

_PasscodesNotSameText::
	text "That's not the"
	line "same number."
	done

_PasscodeSetText::
	text "Your PASSCODE has"
	line "been set."

	para "Enter this number"
	line "next time to open"
	cont "the CARD FOLDER."

	para ""
	done

_FourZerosInvalidText::
	text "0000 is invalid!"

	para ""
	done

_EnterPasscodeText::
	text "Enter the CARD"
	next "FOLDER PASSCODE."
	done

_IncorrectPasscodeText::
	text "Incorrect"
	line "PASSCODE!"

	para ""
	done

_CardFolderOpenText::
	text "CARD FOLDER open.@"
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
	text "There is nothing"
	line "connected."
	done

_CheckCellPhoneAdapterText:: ; unreferenced
	text "Check cell phone"
	line "adapter."
	done

_CheckCDMAAdapterText:: ; unreferenced
	text "Check CDMA"
	line "adapter."
	done

_CheckDOCOMOPHSAdapterText:: ; unreferenced
	text "Check DOCOMO PHS"
	line "adapter."
	done

_CheckDDIPHSAdapterText:: ; unreferenced
	text "Check DDI PHS"
	line "adapter."
	done

_CheckMobileAdapterText:: ; unreferenced
	text "Check unlimited"
	line "battle mobile"
	cont "adapter."
	done

; Mobile Adapter End

_ThePasswordIsText:: ; unreferenced
	text "The password is:"
	line ""
	done

_IsThisOKText:: ; unreferenced
	text "Is this OK?"
	done

_EnterTheIDNoText:: ; unreferenced
	text "Enter the"
	line "ID no."
	done

_EnterTheAmountText:: ; unreferenced
	text "Enter the"
	line "amount."
	done

_NothingToChooseText::
	text "There's nothing to"
	line "choose."
	prompt

_WhichSidePutOnText::
	text "Which side do you"
	line "want to put it on?"
	done

_WhichSidePutAwayText::
	text "Which side do you"
	line "want to put away?"
	done

_PutAwayTheDecoText::
	text "Put away the"
	line "@"
	text_ram wStringBuffer3
	text "."
	prompt

_NothingToPutAwayText::
	text "There's nothing to"
	line "put away."
	prompt

_SetUpTheDecoText::
	text "Set up the"
	line "@"
	text_ram wStringBuffer3
	text "."
	prompt

_PutAwayAndSetUpText::
	text "Put away the"
	line "@"
	text_ram wStringBuffer3
	text_start

	para "and set up the"
	line "@"
	text_ram wStringBuffer4
	text "."
	prompt

_AlreadySetUpText::
	text "That's already set"
	line "up."
	prompt

_LookTownMapText::
	text "是城鎮地圖。"
	done

_LookPikachuPosterText::
	text "It's a poster of a"
	line "cute PIKACHU."
	done

_LookClefairyPosterText::
	text "It's a poster of a"
	line "cute CLEFAIRY."
	done

_LookJigglypuffPosterText::
	text "It's a poster of a"
	line "cute JIGGLYPUFF."
	done

_LookAdorableDecoText::
	text "It's an adorable"
	line "@"
	text_ram wStringBuffer3
	text "."
	done

_LookGiantDecoText::
	text "A giant doll! It's"
	line "fluffy and cuddly."
	done

_MomHiHowAreYouText::
	text "Hi, <PLAYER>!"
	line "How are you?"
	prompt

_MomFoundAnItemText::
	text "I found a useful"
	line "item shopping, so"
	prompt

_MomBoughtWithYourMoneyText::
	text "I bought it with"
	line "your money. Sorry!"
	prompt

_MomItsInPCText::
	text "It's in your PC."
	line "You'll like it!"
	done

_MomFoundADollText::
	text "While shopping"
	line "today, I saw this"
	cont "adorable doll, so"
	prompt

_MomItsInYourRoomText::
	text "It's in your room."
	line "You'll love it!"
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
	text "For @"
	text_ram wPlayerTrademonSenderName
	text "'s"
	line "@"
	text_ram wPlayerTrademonSpeciesName
	text ","
	done

_OTSendsText::
	text_ram wOTTrademonSenderName
	text " sends"
	line "@"
	text_ram wOTTrademonSpeciesName
	text "."
	done

_WillTradeText::
	text_ram wOTTrademonSenderName
	text " will"
	line "trade @"
	text_ram wOTTrademonSpeciesName
	text_end

	text_end ; unreferenced

_ForYourMonWillTradeText::
	text "for @"
	text_ram wPlayerTrademonSenderName
	text "'s"
	line "@"
	text_ram wPlayerTrademonSpeciesName
	text "."
	done

_MobilePlayerWillTradeMonText::
	text_ram wPlayerTrademonSenderName
	text " will"
	line "trade @"
	text_ram wPlayerTrademonSpeciesName
	text_end

	text_end ; unreferenced

_MobileForPartnersMonText::
	text "for @"
	text_ram wOTTrademonSenderName
	text "'s"
	line "@"
	text_ram wOTTrademonSpeciesName
	text "."
	done

_MobilePlayersMonTradeText::
	text_ram wPlayerTrademonSenderName
	text "'s"
	line "@"
	text_ram wPlayerTrademonSpeciesName
	text " trade…"
	done

_MobileTakeGoodCareOfMonText::
	text "Take good care of"
	line "@"
	text_ram wOTTrademonSpeciesName
	text "."
	done

_MobilePlayersMonTrade2Text::
	text_ram wPlayerTrademonSenderName
	text "'s"
	line "@"
	text_ram wPlayerTrademonSpeciesName
	text " trade…"
	done

_MobileTakeGoodCareOfText::
	text "Take good care of"
	line "@"
	text_ram wOTTrademonSpeciesName
	text "."
	done

_MobileTradeCameBackText::
	text_ram wOTTrademonSpeciesName
	text " came"
	line "back!"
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
	text "That can't be used"
	line "right now."
	prompt

_ThatItemCantBePutInThePackText:: ; unreferenced
	text "That item can't be"
	line "put in the PACK."
	done

_TheItemWasPutInThePackText:: ; unreferenced
	text "The @"
	text_ram wStringBuffer1
	text_start
	line "was put in the"
	cont "PACK."
	done

_RemainingTimeText:: ; unreferenced
	text "Remaining Time"
	done

_YourMonsHPWasHealedText:: ; unreferenced
	text "Your #MON's HP"
	line "was healed."
	prompt

_WarpingText:: ; unreferenced
	text "Warping…"
	done

_ChangeWhichNumberText:: ; unreferenced
	text "Which number"
	line "should be changed?"
	done

_WillYouPlayWithMonText:: ; unreferenced
	text "Will you play with"
	line "@"
	text_ram wStringBuffer2
	text "?"
	done

_YouNeedTwoMonForBreedingText:: ; unreferenced
	text "You need two #-"
	line "MON for breeding."
	prompt

_BreedingIsNotPossibleText:: ; unreferenced
	text "Breeding is not"
	line "possible."
	prompt

_CompatibilityShouldTheyBreedText:: ; unreferenced
	text "The compatibility"
	line "is @"
	text_decimal wBreedingCompatibility, 1, 3
	text "."
	cont "Should they breed?"
	done

_ThereIsNoEggText:: ; unreferenced
	text "There is no EGG."
	line ""
	prompt

_ItsGoingToHatchText:: ; unreferenced
	text "It's going to"
	line "hatch!"
	prompt

_TestEventText:: ; unreferenced
	text "Test event"
	line "@"
	text_decimal wStringBuffer2, 1, 2
	text "?"
	done

_StartText:: ; unreferenced
	text "Start!"
	done

_EndText:: ; unreferenced
	text "End!"
	done

_ForABoyText:: ; unreferenced
	text "For a boy!"
	done

_ForAGirlText:: ; unreferenced
	text "For a girl!"
	done

_DoesntConcernABoyText:: ; unreferenced
	text "This doesn't"
	line "concern a boy!"
	done

_TheBoxIsFullText:: ; unreferenced
	text "The BOX is full!"
	done

; Mobile Adapter

_NewCardArrivedText::
	text "收到一張新的"
	line "名片，來自@"
	text_ram wStringBuffer2
	text "。"
	done

_PutCardInCardFolderText::
	text "Put this CARD in"
	line "the CARD FOLDER?"
	done

_CardWasListedText::
	text_ram wStringBuffer2
	text "'s CARD was"
	line "listed as no.@"
	text_decimal wStringBuffer1, 1, 2
	text "."
	prompt

_StartingLinkText::
	text "Starting link."
	done

_LinkTerminatedText::
	text "Link terminated."
	done

_ClosingLinkText::
	text "Closing link."
	done

_ClearTimeLimitText:: ; unreferenced
	text "Clear the time"
	line "limit?"
	done

_TimeLimitWasClearedText:: ; unreferenced
	text "The time limit was"
	line "cleared."
	done

_PickErrorPacketText:: ; unreferenced
	text "Pick which packet"
	line "as an error?"
	done

_TradingMonForOTMonText::
	text "Trading @"
	text_ram wStringBuffer2
	text_start
	line "for @"
	text_ram wStringBuffer1
	text "…"
	done

; Mobile Adapter End

_ObtainedTheVoltorbBadgeText:: ; unreferenced
	text "Obtained the"
	line "VOLTORBBADGE!"
	done

_AskFloorElevatorText::
	text "要去幾樓？"
	done

_BugCatchingContestTimeUpText::
	text "ANNOUNCER: BEEEP!"

	para "Time's up!"
	done

_BugCatchingContestIsOverText::
	text "ANNOUNCER: The"
	line "Contest is over!"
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
	text "I just saw some"
	line "rare @"
	text_ram wStringBuffer1
	text " in"
	cont "@"
	text_ram wStringBuffer2
	text "."

	para "I'll call you if I"
	line "see another rare"
	cont "#MON, OK?"
	prompt

_SavingRecordText::
	text "SAVING RECORD…"
	line "DON'T TURN OFF!"
	done

_ReceiveItemText::
	text_ram wPlayerName
	text " received"
	line "@"
	text_ram wStringBuffer1
	text "!@"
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

	para "Want to trade it"
	line "for my @"
	text_ram wStringBuffer2
	text "?"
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

	para "If you have"
	line "@"
	text_ram wStringBuffer1
	text ", would"

	para "you trade it for"
	line "my @"
	text_ram wStringBuffer2
	text "?"
	done

_NPCTradeCancelText2::
	text "你也沒有嗎？"

	para "唉，真的很"
	line "令人失望……"
	done

	para "Gee, that's really"
	line "disappointing…"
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

	para "I finally got"
	line "@"
	text_ram wStringBuffer1
	text "."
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

	para "it. Do you have"
	line "@"
	text_ram wStringBuffer1
	text "?"

	para "Want to trade it"
	line "for my @"
	text_ram wStringBuffer2
	text "?"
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

	para "Please trade with"
	line "me if you get one."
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

	para "Your @"
	text_ram wMonOrItemNameBuffer
	text "'s"
	line "so cute!"
	done

_NPCTradeCompleteText4::
	text "咦？怎麼了？"
	done

_NPCTradeAfterText4::
	text "交換真是奇妙……"

	para "我還有很多"
	line "要學的呢。"
	done

	para "I still have a lot"
	line "to learn about it."
	done

_MomLeavingText1::
	text "Wow, that's a cute"
	line "#MON."

	para "Where did you get"
	line "it?"

	para "…"

	para "So, you're leaving"
	line "on an adventure…"

	para "OK!"
	line "I'll help too."

	para "But what can I do"
	line "for you?"

	para "I know! I'll save"
	line "money for you."

	para "On a long journey,"
	line "money's important."

	para "Do you want me to"
	line "save your money?"
	done

_MomLeavingText2::
	text "OK, I'll take care"
	line "of your money."

	para "<……><……><……>"
	prompt

_MomLeavingText3::
	text "Be careful."

	para "#MON are your"
	line "friends. You need"
	cont "to work as a team."

	para "Now, go on!"
	done

_MomIsThisAboutYourMoneyText::
	text "Hi! Welcome home!"
	line "You're trying very"
	cont "hard, I see."

	para "I've kept your"
	line "room tidy."

	para "Or is this about"
	line "your money?"
	done

_MomBankWhatDoYouWantToDoText::
	text "What do you want"
	line "to do?"
	done

_MomStoreMoneyText::
	text "How much do you"
	line "want to save?"
	done

_MomTakeMoneyText::
	text "How much do you"
	line "want to take?"
	done

_MomSaveMoneyText::
	text "Do you want to"
	line "save some money?"
	done

_MomHaventSavedThatMuchText::
	text "You haven't saved"
	line "that much."
	prompt

_MomNotEnoughRoomInWalletText::
	text "You can't take"
	line "that much."
	prompt

_MomInsufficientFundsInWalletText::
	text "You don't have"
	line "that much."
	prompt

_MomNotEnoughRoomInBankText::
	text "You can't save"
	line "that much."
	prompt

_MomStartSavingMoneyText::
	text "OK, I'll save your"
	line "money. Trust me!"

	para "<PLAYER>, stick"
	line "with it!"
	done

_MomStoredMoneyText::
	text "Your money's safe"
	line "here! Get going!"
	done

_MomTakenMoneyText::
	text "<PLAYER>, don't"
	line "give up!"
	done

_MomJustDoWhatYouCanText::
	text "Just do what"
	line "you can."
	done

_DaycareDummyText::
	text_start
	done

_DayCareManIntroText::
	text "I'm the DAY-CARE"
	line "MAN. Want me to"
	cont "raise a #MON?"
	done

_DayCareManIntroEggText::
	text "I'm the DAY-CARE"
	line "MAN. Do you know"
	cont "about EGGS?"

	para "I was raising"
	line "#MON with my"
	cont "wife, you see."

	para "We were shocked to"
	line "find an EGG!"

	para "How incredible is"
	line "that?"

	para "So, want me to"
	line "raise a #MON?"
	done

_DayCareLadyIntroText::
	text "I'm the DAY-CARE"
	line "LADY."

	para "Should I raise a"
	line "#MON for you?"
	done

_DayCareLadyIntroEggText::
	text "I'm the DAY-CARE"
	line "LADY. Do you know"
	cont "about EGGS?"

	para "My husband and I"
	line "were raising some"
	cont "#MON, you see."

	para "We were shocked to"
	line "find an EGG!"

	para "How incredible"
	line "could that be?"

	para "Should I raise a"
	line "#MON for you?"
	done

_WhatShouldIRaiseText::
	text "What should I"
	line "raise for you?"
	prompt

_OnlyOneMonText::
	text "Oh? But you have"
	line "just one #MON."
	prompt

_CantAcceptEggText::
	text "Sorry, but I can't"
	line "accept an EGG."
	prompt

_RemoveMailText::
	text "Remove MAIL before"
	line "you come see me."
	prompt

_LastHealthyMonText::
	text "If you give me"
	line "that, what will"
	cont "you battle with?"
	prompt

_IllRaiseYourMonText::
	text "OK. I'll raise"
	line "your @"
	text_ram wStringBuffer1
	text "."
	prompt

_ComeBackLaterText::
	text "Come back for it"
	line "later."
	done

_AreWeGeniusesText::
	text "Are we geniuses or"
	line "what? Want to see"
	cont "your @"
	text_ram wStringBuffer1
	text "?"
	done

_YourMonHasGrownText::
	text "Your @"
	text_ram wStringBuffer1
	text_start
	line "has grown a lot."

	para "By level, it's"
	line "grown by @"
	text_decimal wStringBuffer2 + 1, 1, 3
	text "."

	para "If you want your"
	line "#MON back, it"
	cont "will cost ¥@"
	text_decimal wStringBuffer2 + 2, 3, 4
	text "."
	done

_PerfectHeresYourMonText::
	text "Perfect! Here's"
	line "your #MON."
	prompt

_GotBackMonText::
	text "<PLAYER> got back"
	line "@"
	text_ram wStringBuffer1
	text "."
	prompt

_BackAlreadyText::
	text "Huh? Back already?"
	line "Your @"
	text_ram wStringBuffer1
	text_start
	para "needs a little"
	line "more time with us."

	para "If you want your"
	line "#MON back, it"
	cont "will cost ¥100."
	done

_HaveNoRoomText::
	text "You have no room"
	line "for it."
	prompt

_NotEnoughMoneyText::
	text "You don't have"
	line "enough money."
	prompt

_OhFineThenText::
	text "Oh, fine then."
	prompt

_ComeAgainText::
	text "Come again."
	done

_NotYetText::
	text "Not yet…"
	done

_FoundAnEggText::
	text "Ah, it's you!"

	para "We were raising"
	line "your #MON, and"

	para "my goodness, were"
	line "we surprised!"

	para "Your #MON had"
	line "an EGG!"

	para "We don't know how"
	line "it got there, but"

	para "your #MON had"
	line "it. You want it?"
	done

_ReceivedEggText::
	text "<PLAYER> received"
	line "the EGG!"
	done

_TakeGoodCareOfEggText::
	text "Take good care of"
	line "it."
	done

_IllKeepItThanksText::
	text "Well then, I'll"
	line "keep it. Thanks!"
	done

_NoRoomForEggText::
	text "You have no room"
	line "in your party."
	cont "Come back later."
	done

_WhichMonPhotoText::
	text "Which #MON"
	line "should I photo-"
	cont "graph?"
	prompt

_HoldStillText::
	text "All righty. Hold"
	line "still for a bit."
	prompt

_PrestoAllDoneText::
	text "Presto! All done."
	line "Come again, OK?"
	done
