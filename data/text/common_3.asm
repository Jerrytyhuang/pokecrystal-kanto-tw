_OakText6::
	text "那麼，你叫什麼"
	line "名字呢？"
	prompt

_OakText7::
	text "<PLAYER>，"
	line "準備好了嗎？"

	para "屬於你自己的"
	line "寶可夢故事，"
	para "現在就要開始了。"

	para "你會遇到開心的事，"
	line "也會面對艱難的"
	para "挑戰。"

	para "充滿夢想和冒險的"
	line "寶可夢世界，"
	para "正等著你！"

	para "出發吧！"
	line "我們稍後見！"
	done

_ClockTimeMayBeWrongText::
	text "時鐘的時間可能有"
	line "誤。"

	para "請重新設定時間。"
	prompt

_ClockSetWithControlPadText::
	text "請用方向鍵設定。"

	para "確定：Ａ鍵"
	line "取消：Ｂ鍵"
	done

_ClockIsThisOKText::
	text "這樣可以嗎？"
	done

_ClockHasResetText::
	text "時鐘已重新設定。"
	done

_LinkTimeoutText::
	text "已經過了太長時間"
	line "，請再試一次。"
	prompt

_LinkTradeCantBattleText::
	text "交換這隻寶可夢的"
	line "話，會變得無法"
	cont "對戰喔。"
	prompt

_LinkAbnormalMonText::
	text "朋友的@"
	text_ram wStringBuffer1
	text_start
	line "似乎有異常！"
	prompt

_LinkAskTradeForText::
	text "要用@"
	text_ram wBufferTrademonNickname
	text_start
	line "交換@"
	text_ram wStringBuffer1
	text "嗎？"
	done

_MobileBattleMustPickThreeMonText::
	text "參加行動對戰時，"
	line "必須選出三隻"
	cont "寶可夢。"

	para "這樣可以嗎？"
	done

_MobileBattleMoreInfoText::
	text "要聽取更多關於"
	line "行動對戰的說明嗎"
	cont "？"
	done

_MobileBattleRulesText::
	text "行動對戰需選出"
	line "三隻寶可夢。"

	para "每位連線玩家每天"
	line "最多可對戰十分鐘"
	cont "。"

	para "若在時限內未能分"
	line "出勝負，倒下較少"
	cont "寶可夢的一方獲勝"
	cont "。"

	para "若平手，則損失"
	line "HP較少的一方獲勝"
	cont "。"
	done

_WouldYouLikeToMobileBattleText::
	text "今天剩餘的對戰"
	line "時間為@"
	text_decimal wStringBuffer2, 1, 2
	text "分鐘。"

	para "要進行對戰嗎？"
	done

_WantAQuickMobileBattleText::
	text "今天只剩下@"
	text_decimal wStringBuffer2, 1, 2
	text "分鐘"
	line "了。"

	para "要快速打一場嗎？"
	done

_WantToRushThroughAMobileBattleText::
	text "今天只剩下1分鐘"
	line "了！"

	para "要趕快打一場嗎？"
	done

_PleaseTryAgainTomorrowText::
	text "今天剩餘時間已"
	line "不足1分鐘！"

	para "請明天再試。"
	done

_TryAgainUsingSameSettingsText::
	text "要以相同設定再試"
	line "一次嗎？"
	done

_MobileBattleLessThanOneMinuteLeftText::
	text "今天剩餘時間已"
	line "不足1分鐘！"
	done

_MobileBattleNoTimeLeftForLinkingText::
	text "今天已經沒有剩餘"
	line "的連線時間了。"
	done

_PickThreeMonForMobileBattleText::
	text "請選出三隻要參加"
	line "對戰的寶可夢。"
	done

_MobileBattleRemainingTimeText::
	text "今天剩餘的對戰"
	line "時間為@"
	text_decimal wStringBuffer2, 1, 2
	text "分鐘。"
	done

_WouldYouLikeToSaveTheGameText::
	text "要紀錄進度嗎？"
	done

_SavingDontTurnOffThePowerText::
	text "紀錄中……"
	line "請勿切斷電源。"
	done

_SavedTheGameText::
	text "<PLAYER>紀錄了"
	line "遊戲進度。"
	done

_AlreadyASaveFileText::
	text "已經有紀錄檔了。"
	line "可以覆蓋嗎？"
	done

_AnotherSaveFileText::
	text "還有另一份紀錄檔。"
	line "可以覆蓋嗎？"
	done

_SaveFileCorruptedText::
	text "存檔已經損毀了！"
	prompt

_ChangeBoxSaveText::
	text "更換寶可夢箱子時"
	line "會儲存資料，"
	cont "可以嗎？"
	done

_MoveMonWOMailSaveText::
	text "每次移動寶可夢"
	line "都會儲存資料，"
	cont "可以嗎？"
	done

_WindowAreaExceededErrorText:: ; unreferenced
	text "已超出視窗儲存"
	line "區域上限。"
	done

_WindowPoppingErrorText::
	text "沒有可供彈出的"
	line "視窗。"
	done

_CorruptedEventText:: ; unreferenced
	text "事件資料毀損！"
	prompt

_ObjectEventText::
	text "物件事件"
	done

_BGEventText::
	text "背景事件"
	done

_CoordinatesEventText::
	text "座標事件"
	done

_ReceivedItemText::
	text "<PLAYER>得到了"
	line "@"
	text_ram wStringBuffer4
	text "。"
	done

_PutItemInPocketText::
	text "<PLAYER>把@"
	text_ram wStringBuffer1
	text_start
	line "放進了@"
	text_ram wStringBuffer3
	text "。"
	prompt

_PocketIsFullText::
	text "@"
	text_ram wStringBuffer3
	text_start
	line "已經滿了……"
	prompt

_SeerSeeAllText::
	text "我無所不見。"
	line "我無所不知……"

	para "你的寶可夢的事，"
	line "我當然也一清二楚"
	cont "！"
	done

_SeerCantTellAThingText::
	text "什、什麼？我竟然"
	line "一點也看不透！"

	para "我怎麼會不知道"
	line "這件事呢？"
	done

_SeerNameLocationText::
	text "嗯……我看到你是在"
	line "@"
	text_ram wSeerCaughtLocation
	text_start
	cont "遇見@"
	text_ram wSeerNickname
	text "的！"
	prompt

_SeerTimeLevelText::
	text "當時的時間是"
	line "@"
	text_ram wSeerTimeOfDay
	text "！"

	para "牠當時的等級是"
	line "@"
	text_ram wSeerCaughtLevelString
	text "！"

	para "我是不是很神準啊"
	line "？"
	prompt

_SeerTradeText::
	text "嗯……@"
	text_ram wSeerNickname
	text "是"
	line "從@"
	text_ram wSeerOT
	text "那裡"
	cont "交換來的吧？"

	para "@"
	text_ram wSeerOT
	text "是在"
	line "@"
	text_ram wSeerCaughtLocation
	text_start
	cont "遇見@"
	text_ram wSeerNickname
	text "的！"
	prompt

_SeerNoLocationText::
	text "什麼！？太驚人了"
	line "！"

	para "雖然不明白原因，"
	line "但真是太神奇了！"
	cont "你很特別呢。"

	para "我看不出你在哪裡"
	line "遇見牠的，但當時"
	cont "牠是等級@"
	text_ram wSeerCaughtLevelString
	text "。"

	para "我是不是很神準啊"
	line "？"
	prompt

_SeerEggText::
	text "喂！"

	para "這是一顆蛋啊！"

	para "還不能算是你們"
	line "已經相遇了呢……"
	done

_SeerDoNothingText::
	text "呼呼呼！我早算出"
	line "你什麼都不會做！"
	done

_SeerMoreCareText::
	text "順帶一提……"

	para "多用點心照顧你的"
	line "寶可夢會比較好喔"
	cont "。"
	done

_SeerMoreConfidentText::
	text "順帶一提……"

	para "牠似乎稍微成長了"
	line "一些呢。"

	para "@"
	text_ram wSeerNickname
	text "看起來"
	line "變得更有自信了。"
	done

_SeerMuchStrengthText::
	text "順帶一提……"

	para "@"
	text_ram wSeerNickname
	text "成長了"
	line "，變得強壯許多呢"
	cont "。"
	done

_SeerMightyText::
	text "順帶一提……"

	para "牠確實變得相當"
	line "強大了呢！"

	para "這隻@"
	text_ram wSeerNickname
	text_start
	line "肯定經歷了無數場"
	cont "寶可夢對戰。"

	para "牠看起來充滿了"
	line "自信呢。"
	done

_SeerImpressedText::
	text "順帶一提……"

	para "你的用心真令人"
	line "佩服。"

	para "我已經好久沒見過"
	line "像這隻@"
	text_ram wSeerNickname
	text_start
	cont "這麼強的寶可夢了"
	cont "。"

	para "相信無論誰看到"
	line "@"
	text_ram wSeerNickname
	text "對戰，"
	cont "都會熱血沸騰的。"
	done

_CongratulationsYourPokemonText::
	text "恭喜！你的"
	line "@"
	text_ram wStringBuffer2
	text_end

	text_end ; unreferenced

_EvolvedIntoText::
	text_start
	para "進化成了"
	line "@"
	text_ram wStringBuffer1
	text "！"
	done

_StoppedEvolvingText::
	text "咦？@"
	text_ram wStringBuffer2
	text_start
	line "停止進化了！"
	prompt

_EvolvingText::
	text "什麼？@"
	text_ram wStringBuffer2
	text_start
	line "要進化了！"
	done

_MartHowManyText::
	text "要買幾個？"
	done

_MartFinalPriceText::
	text_decimal wItemQuantityChange, 1, 2
	text "個@"
	text_ram wStringBuffer2
	text_start
	line "一共@"
	text_decimal hMoneyTemp, 3, 6
	text "元。"
	done

_HerbShopLadyIntroText::
	text "你好啊，孩子。"

	para "我賣的是便宜的"
	line "漢方藥。"

	para "效果不錯，"
	line "就是有點苦。"

	para "你的寶可夢"
	line "可能不喜歡喔。"

	para "呵呵呵呵……"
	done

_HerbalLadyHowManyText::
	text "要買幾個？"
	done

_HerbalLadyFinalPriceText::
	text_decimal wItemQuantityChange, 1, 2
	text "個@"
	text_ram wStringBuffer2
	text_start
	line "一共@"
	text_decimal hMoneyTemp, 3, 6
	text "元。"
	done

_HerbalLadyThanksText::
	text "謝謝你，孩子。"
	line "呵呵呵呵……"
	done

_HerbalLadyPackFullText::
	text "哎呀？你的背包"
	line "滿了呢，孩子。"
	done

_HerbalLadyNoMoneyText::
	text "呵呵呵……你的"
	line "錢不夠喔。"
	done

_HerbalLadyComeAgainText::
	text "歡迎再來，孩子。"
	line "呵呵呵呵……"
	done

_BargainShopIntroText::
	text "嘿！要不要看看"
	line "特價商品？"

	para "我賣的是別處"
	line "買不到的稀有道具，"

	para "不過每種道具"
	line "只有一個喔。"
	done

_BargainShopFinalPriceText::
	text_ram wStringBuffer2
	text_start
	line "要@"
	text_decimal hMoneyTemp, 3, 6
	text "元。要買嗎？"
	done

_BargainShopThanksText::
	text "謝啦。"
	done

_BargainShopPackFullText::
	text "糟糕，你的背包"
	line "已經塞滿了。"
	done

_BargainShopSoldOutText::
	text "那個你已經買過了，"
	line "我已經賣完囉。"
	done

_BargainShopNoFundsText::
	text "糟糕，你的錢"
	line "不夠喔。"
	done

_BargainShopComeAgainText::
	text "下次再來"
	line "逛逛吧。"
	done

_PharmacyIntroText::
	text "怎麼了？需要"
	line "藥品嗎？"
	done

_PharmacyHowManyText::
	text "要買幾個？"
	done

_PharmacyFinalPriceText::
	text_decimal wItemQuantityChange, 1, 2
	text "個@"
	text_ram wStringBuffer2
	text_start
	line "一共@"
	text_decimal hMoneyTemp, 3, 6
	text "元。"
	done

_PharmacyThanksText::
	text "多謝惠顧！"
	done

_PharmacyPackFullText::
	text "你已經沒有"
	line "多餘的空間了。"
	done

_PharmacyNoMoneyText::
	text "咦？這點錢"
	line "不夠喔。"
	done

_PharmacyComeAgainText::
	text "好吧，"
	line "回頭見。"
	done

_NothingToSellText::
	text "你沒有可以"
	line "賣的東西。"
	prompt

_MartSellHowManyText::
	text "要賣幾個？"
	done

_MartSellPriceText::
	text "我可以付你"
	line "@"
	text_decimal hMoneyTemp, 3, 6
	text "元。"

	para "這樣可以嗎？"
	done

_MartWelcomeText::
	text "歡迎光臨！有什麼"
	line "需要的嗎？"
	done

_MartThanksText::
	text "給你。"
	line "謝謝惠顧！"
	done

_MartNoMoneyText::
	text "你的錢"
	line "不夠喔。"
	done

_MartPackFullText::
	text "你不能再帶"
	line "更多道具了。"
	done

_MartCantBuyText::
	text "抱歉，我不收"
	line "這個東西。"
	prompt

_MartComeAgainText::
	text "歡迎再來！"
	done

_MartAskMoreText::
	text "還有什麼"
	line "需要幫忙的嗎？"
	done

_MartBoughtText::
	text_ram wStringBuffer2
	text_start
	line "換得@"
	text_decimal hMoneyTemp, 3, 6
	text "元。"
	done

_SlotsBetHowManyCoinsText::
	text "要下注幾枚代幣？"
	done

_SlotsStartText::
	text "開始！"
	done

_SlotsNotEnoughCoinsText::
	text "代幣不夠。"
	prompt

_SlotsRanOutOfCoinsText::
	text "可惡……代幣用光了"
	line "……"
	done

_SlotsPlayAgainText::
	text "要再玩一次嗎？"
	done

_SlotsLinedUpText::
	text "連線了！"
	line "贏得@"
	text_ram wStringBuffer2
	text "枚代幣！"
	done

_SlotsDarnText::
	text "可惡！"
	done

_MobileStadiumEntryText::
	text "這裡可讀取N64"
	line "寶可夢競技場金銀"
	cont "的行動競技場資料"
	cont "。"

	para "要讀取資料嗎？"
	done

_MobileStadiumSuccessText::
	text "資料傳輸完成。"

	para "祝您在N64寶可夢"
	line "競技場金銀中盡情"
	cont "享受行動競技場的"
	cont "對戰。"

	para ""
	done

_MainMenuTimeUnknownText::
	text "時鐘時間不明"
	done

_DeleteSavedLoginPasswordText::
	text "要刪除已儲存的"
	line "登入密碼嗎？"
	done

_DeletedTheLoginPasswordText::
	text "已刪除登入密碼。"
	done

_MobilePickThreeMonForBattleText::
	text "請選出三隻要參加"
	line "對戰的寶可夢。"
	prompt

_MobileUseTheseThreeMonText::
	text_ram wMobileParticipant1Nickname
	text "、"
	line "@"
	text_ram wMobileParticipant2Nickname
	text "和"
	cont "@"
	text_ram wMobileParticipant3Nickname
	text "。"

	para "要派這三隻出場嗎"
	line "？"
	done

_MobileOnlyThreeMonMayEnterText::
	text "只能派三隻寶可夢"
	line "出場。"
	prompt

_MobileCardFolderIntro1Text::
	text "卡片夾可收納自己"
	line "和朋友的卡片。"

	para "卡片上記錄了姓名"
	line "、電話號碼與個人"
	cont "資料等資訊。"

	para ""
	done

_MobileCardFolderIntro2Text::
	text "這是您的卡片。"

	para "輸入電話號碼後，"
	line "就能與朋友交換"
	cont "卡片。"

	para ""
	done

_MobileCardFolderIntro3Text::
	text "擁有朋友的卡片後"
	line "，便能在寶可夢"
	cont "中心二樓用手機"
	cont "撥打電話給對方。"

	para ""
	done

_MobileCardFolderIntro4Text::
	text "為了妥善保管您"
	line "收集的卡片，必須"
	cont "為卡片夾設定密碼"
	cont "。"

	para ""
	done

_MobileCardFolderAskDeleteText::
	text "若刪除卡片夾，"
	line "裡面的所有卡片與"
	cont "密碼也都會一併"
	cont "刪除。"

	para "請注意，卡片夾"
	line "一旦刪除便無法"
	cont "復原。"

	para "要刪除卡片夾嗎？"
	done

_MobileCardFolderDeleteAreYouSureText::
	text "您確定要刪除嗎？"
	done

_MobileCardFolderDeletedText::
	text "已刪除卡片夾。"

	para ""
	done

_MobileCardFolderAskOpenOldText::
	text "發現先前冒險留下"
	line "的舊卡片夾。"

	para "要開啟它嗎？"
	done

_MobileCardFolderAskDeleteOldText::
	text "要刪除舊的卡片夾"
	line "嗎？"
	done

_MobileCardFolderFinishRegisteringCardsText::
	text "要結束卡片登錄嗎"
	line "？"
	done

_PhoneWrongNumberText::
	text "咦？抱歉，"
	line "打錯了！"
	done

_PhoneClickText::
	text "喀嚓！"
	done

_PhoneEllipseText::
	text "<……>"
	done

_PhoneOutOfAreaText::
	text "您撥的號碼"
	line "不在服務區內。"
	done

_PhoneJustTalkToThemText::
	text "直接去跟"
	line "那個人說話吧！"
	done

_PhoneThankYouText::
	text "謝謝！"
	done

_SpaceSpaceColonText:: ; unreferenced
	text "  :"
	done

_PasswordAskResetText::
	text "密碼正確。請選擇"
	line "「繼續遊戲」以"
	cont "重設設定。"
	prompt

_PasswordWrongText::
	text "密碼錯誤！"
	prompt

_PasswordAskResetClockText::
	text "要重設時鐘嗎？"
	done

_PasswordAskEnterText::
	text "請輸入密碼。"
	done

_ClearAllSaveDataText::
	text "要清除所有紀錄"
	line "資料嗎？"
	done

_LearnedMoveText::
	text_ram wMonOrItemNameBuffer
	text "學會了"
	line "@"
	text_ram wStringBuffer2
	text "！@"
	sound_dex_fanfare_50_79
	text_promptbutton
	text_end

_MoveAskForgetText::
	text "要忘記"
	next "哪個招式？"
	done

_StopLearningMoveText::
	text "要放棄學習"
	line "@"
	text_ram wStringBuffer2
	text "嗎？"
	done

_DidNotLearnMoveText::
	text_ram wMonOrItemNameBuffer
	text_start
	line "沒有學會"
	cont "@"
	text_ram wStringBuffer2
	text "。"
	prompt

_AskForgetMoveText::
	text_ram wMonOrItemNameBuffer
	text_start
	line "想要學習"
	cont "@"
	text_ram wStringBuffer2
	text "。"
	para "但是@"
	text_ram wMonOrItemNameBuffer
	text_start
	line "最多只能記住"
	cont "４個招式。"
	para "要忘記舊招式來"
	line "學習@"
	text_ram wStringBuffer2
	text "嗎？"
	done

Text_MoveForgetCount::
	text "１、２……@"
	text_pause
	text_end

	text_end ; unreferenced

_MoveForgotText::
	text "噗！@"
	text_pause
	text_start
	para "@"
	text_ram wMonOrItemNameBuffer
	text "忘記了"
	line "@"
	text_ram wStringBuffer1
	text "。"
	para "然後……"
	prompt

_MoveCantForgetHMText::
	text "秘傳招式現在"
	line "不能忘記。"
	prompt

_CardFlipPlayWithThreeCoinsText::
	text "要花3枚代幣玩"
	line "一局嗎？"
	done

_CardFlipNotEnoughCoinsText::
	text "代幣不夠……"
	prompt

_CardFlipChooseACardText::
	text "請選擇一張牌。"
	done

_CardFlipPlaceYourBetText::
	text "請下注。"
	done

_CardFlipPlayAgainText::
	text "要再玩一次嗎？"
	done

_CardFlipShuffledText::
	text "已經重新洗牌了。"
	prompt

_CardFlipYeahText::
	text "太棒了！"
	done

_CardFlipDarnText::
	text "可惡……"
	done

_GearTodayText::
	text_today
	text_end

	text_end ; unreferenced

_GearEllipseText::
	text "<……>"
	done

_GearOutOfServiceText::
	text "你在服務區外。"
	prompt

_PokegearAskWhoCallText::
	text "你要打電話"
	line "給誰？"
	done

_PokegearPressButtonText::
	text "按任意鍵離開。"
	done

_PokegearAskDeleteText::
	text "要刪除這個"
	line "電話號碼嗎？"
	done

_BuenaAskWhichPrizeText::
	text "您想要兌換哪個"
	line "獎品呢？"
	done

_BuenaIsThatRightText::
	text "要兌換@"
	text_ram wStringBuffer1
	text_start
	line "沒錯嗎？"
	done

_BuenaHereYouGoText::
	text "請收下！"

	para ""
	done

_BuenaNotEnoughPointsText::
	text "您的點數不夠喔。"

	para ""
	done

_BuenaNoRoomText::
	text "您沒有空位可以"
	line "收下它喔。"

	para ""
	done

_BuenaComeAgainText::
	text "喔，歡迎下次再來"
	line "！"
	done

_BTExcuseMeText::
	text "不好意思！"

	para ""
	done

_ExcuseMeYoureNotReadyText::
	text "不好意思，您尚未"
	line "準備就緒。"

	para ""
	done

_BattleTowerReturnWhenReadyText::
	text "請準備好之後再"
	line "回來。"
	done

_NeedAtLeastThreeMonText::
	text "至少需要三隻"
	line "寶可夢才能參加。"

	para ""
	done

_EggDoesNotQualifyText::
	text "抱歉，蛋不符合"
	line "參賽資格。"

	para ""
	done

_OnlyThreeMonMayBeEnteredText::
	text "只能派三隻寶可夢"
	line "參賽。"

	para ""
	done

_TheMonMustAllBeDifferentKindsText::
	text "這@"
	text_ram wStringBuffer2
	text "隻寶可夢"
	line "必須全部是不同"
	cont "種類。"

	para ""
	done

_TheMonMustNotHoldTheSameItemsText::
	text "這@"
	text_ram wStringBuffer2
	text "隻寶可夢"
	line "不能攜帶相同的"
	cont "道具。"

	para ""
	done

_YouCantTakeAnEggText::
	text "不能帶蛋參賽喔！"

	para ""
	done

_BallDodgedText::
	text "球被躲開了！"
	line "這隻寶可夢"
	cont "不能捕捉！"
	prompt

_BallMissedText::
	text "沒有丟中"
	line "寶可夢！"
	prompt

_BallBrokeFreeText::
	text "哎呀！寶可夢"
	line "掙脫出來了！"
	prompt

_BallAppearedCaughtText::
	text "啊！好像"
	line "已經抓到了！"
	prompt

_BallAlmostHadItText::
	text "啊啊！"
	line "差一點就抓到了！"
	prompt

_BallSoCloseText::
	text "可惡！"
	line "就差那麼一點！"
	prompt

Text_BallCaught::
	text "太好了！抓到了"
	line "@"
	text_ram wEnemyMonNickname
	text "！@"
	sound_caught_mon
	text_end
	text_end ; unreferenced

_WaitButtonText::
	text_promptbutton
	text_end

	text_end ; unreferenced

_BallSentToPCText::
	text_ram wMonOrItemNameBuffer
	text "被送到了"
	line "正輝的電腦。"
	prompt

_NewDexDataText::
	text_ram wEnemyMonNickname
	text "的資料"
	line "已新增到"
	cont "圖鑑中。@"
	sound_slot_machine_start
	text_promptbutton
	text_end
	text_end ; unreferenced

_AskGiveNicknameText::
	text "要幫@"
	text_ram wStringBuffer1
	text_start
	line "取綽號嗎？"
	done

_ItemStatRoseText::
	text_ram wStringBuffer1
	text "的"
	line "@"
	text_ram wStringBuffer2
	text "提升了。"
	prompt

_ItemCantUseOnMonText::
	text "這個無法對"
	line "這隻寶可夢使用。"
	prompt

_RepelUsedEarlierIsStillInEffectText::
	text "先前使用的"
	line "除蟲噴霧"
	cont "效果還在。"
	prompt

_PlayedFluteText::
	text "吹了寶可夢笛。"
	para "哇，好動聽的"
	line "旋律啊！"
	prompt

_FluteWakeUpText::
	text "所有睡著的"
	line "寶可夢都醒了。"
	prompt

Text_PlayedPokeFlute::
	text "<PLAYER>吹了"
	line "寶可夢笛。@"
	text_promptbutton
	text_end
	text_end ; unreferenced

_BlueCardBalanceText::
	text "您目前擁有"
	line "@"
	text_decimal wBlueCardBalance, 1, 2
	text "點。"
	done

_CoinCaseCountText::
	text "代幣："
	line "@"
	text_decimal wCoins, 2, 4
	text_end

	text_end ; unreferenced

_RaiseThePPOfWhichMoveText::
	text "要提升哪個招式"
	line "的PP？"
	done

_RestoreThePPOfWhichMoveText::
	text "要恢復哪個招式"
	line "的PP？"
	done

_PPIsMaxedOutText::
	text_ram wStringBuffer2
	text "的PP"
	line "已經到達上限。"
	prompt

_PPsIncreasedText::
	text_ram wStringBuffer2
	text "的PP"
	line "增加了。"
	prompt

_PPRestoredText::
	text "PP恢復了。"
	prompt

_SentTrophyHomeText::
	text "裡面有一座獎盃！@"
	sound_dex_fanfare_50_79
	text_start

	para "@"
	text_ram wPlayerName
	text "把獎盃"
	line "寄回家了。"
	prompt

_ItemLooksBitterText::
	text "看起來好苦……"
	prompt

_ItemCantUseOnEggText::
	text "這個無法對"
	line "蛋使用。"
	prompt

_ItemOakWarningText::
	text "大木：<PLAYER>！"
	line "現在不是"
	cont "用這個的時候！"
	prompt

_ItemBelongsToSomeoneElseText::
	text "那是別人的"
	line "東西！"
	prompt

_ItemWontHaveEffectText::
	text "使用了也"
	line "沒有效果。"
	prompt

_BallBlockedText::
	text "訓練家擋下了"
	line "精靈球！"
	prompt

_BallDontBeAThiefText::
	text "不可以當小偷！"
	prompt

_NoCyclingText::
	text "這裡不能"
	line "騎自行車。"
	prompt

_ItemCantGetOnText::
	text "現在無法騎上"
	line "@"
	text_ram wStringBuffer1
	text "。"
	prompt

_BallBoxFullText::
	text "寶可夢箱子"
	line "已經滿了，現在"
	cont "無法使用。"
	prompt

_ItemUsedText::
	text "<PLAYER>使用了@"
	text_low
	text_ram wStringBuffer2
	text "。"
	done

_ItemGotOnText::
	text "<PLAYER>騎上了@"
	text_low
	text_ram wStringBuffer2
	text "。"
	prompt

_ItemGotOffText::
	text "<PLAYER>跳下了@"
	text_low
	text_ram wStringBuffer2
	text "。"
	prompt

_KnowsMoveText::
	text_ram wStringBuffer1
	text_start
	line "已經會@"
	text_ram wStringBuffer2
	text "了。"
	prompt

_MoveKnowsOneText::
	text "這隻寶可夢"
	line "只會一個招式。"
	done

_AskDeleteMoveText::
	text "哦，要讓牠忘記"
	line "@"
	text_ram wStringBuffer1
	text "嗎？"
	done

_DeleterForgotMoveText::
	text "好了！你的寶可夢"
	line "忘記那個招式了。"
	done

_DeleterEggText::
	text "蛋不會"
	line "任何招式喔！"
	done

_DeleterNoComeAgainText::
	text "不要嗎？"
	line "歡迎再來找我。"
	done

_DeleterAskWhichMoveText::
	text "那麼，要讓牠忘記"
	line "哪個招式呢？"
	prompt

_DeleterIntroText::
	text "嗯……喔對，我是"
	line "遺忘老人。"
	para "我可以讓寶可夢"
	line "忘記招式。"
	para "要讓寶可夢"
	line "忘記招式嗎？"
	done

_DeleterAskWhichMonText::
	text "哪一隻寶可夢？"
	prompt

_DSTIsThatOKText::
	text " 夏令時間，"
	line "這樣可以嗎？"
	done

_TimeAskOkayText::
	text "，"
	line "這樣可以嗎？"
	done

_TimesetAskDSTText::
	text "要切換為夏令時間"
	line "嗎？"
	done

_TimesetDSTText::
	text "已將時鐘調快"
	line "一小時。"
	prompt

_TimesetAskNotDSTText::
	text "夏令時間已經結束"
	line "了嗎？"
	done

_TimesetNotDSTText::
	text "已將時鐘調慢"
	line "一小時。"
	prompt

_TimesetAskAdjustDSTText::
	text "要配合夏令時間"
	line "調整時鐘嗎？"
	done

_MomLostGearBookletText::
	text "我把寶可夢裝置的"
	line "說明書弄丟了。"

	para "過一陣子再回來"
	line "看看吧。"
	prompt
