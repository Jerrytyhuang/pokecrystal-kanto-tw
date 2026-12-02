_NoPhotoText::
	text "Oh, no picture?"
	line "Come again, OK?"
	done

_EggPhotoText::
	text "An EGG? My talent"
	line "is worth more…"
	done

_NameRaterHelloText::
	text "Hello, hello! I'm"
	line "the NAME RATER."

	para "I rate the names"
	line "of #MON."

	para "Would you like me"
	line "to rate names?"
	done

_NameRaterWhichMonText::
	text "Which #MON's"
	line "nickname should I"
	cont "rate for you?"
	prompt

_NameRaterBetterNameText::
	text "Hm… @"
	text_ram wStringBuffer1
	text "…"
	line "That's a fairly"
	cont "decent name."

	para "But, how about a"
	line "slightly better"
	cont "nickname?"

	para "Want me to give it"
	line "a better name?"
	done

_NameRaterWhatNameText::
	text "All right. What"
	line "name should we"
	cont "give it, then?"
	prompt

_NameRaterFinishedText::
	text "That's a better"
	line "name than before!"

	para "Well done!"
	done

_NameRaterComeAgainText::
	text "OK, then. Come"
	line "again sometime."
	done

_NameRaterPerfectNameText::
	text "Hm… @"
	text_ram wStringBuffer1
	text "?"
	line "What a great name!"
	cont "It's perfect."

	para "Treat @"
	text_ram wStringBuffer1
	text_start
	line "with loving care."
	done

_NameRaterEggText::
	text "Whoa… That's just"
	line "an EGG."
	done

_NameRaterSameNameText::
	text "It might look the"
	line "same as before,"

	para "but this new name"
	line "is much better!"

	para "Well done!"
	done

_NameRaterNamedText::
	text "All right. This"
	line "#MON is now"
	cont "named @"
	text_ram wStringBuffer1
	text "."
	prompt

Text_Gained::
	text_ram wStringBuffer1
	text "獲得了@"
	text_end

_BoostedExpPointsText::
	; BUG: Five-digit experience gain is printed incorrectly (see docs/bugs_and_glitches.md)
	text_start
	line "加成後的@"
	text_decimal wStringBuffer2, 2, 4
	text_start
	cont "點經驗值！"
	prompt

_ExpPointsText::
	; BUG: Five-digit experience gain is printed incorrectly (see docs/bugs_and_glitches.md)
	text_start
	line "@"
	text_decimal wStringBuffer2, 2, 4
	text "點經驗值！"
	prompt

_GoMonText::
	text "去吧！@"
	text_end

_DoItMonText::
	text "上吧！@"
	text_end

_GoForItMonText::
	text "加油！"
	line "@"
	text_end

_YourFoesWeakGetmMonText::
	text "對手很虛弱了！"
	line "上吧！@"
	text_end

_BattleMonNicknameText::
	text_ram wBattleMonNickname
	text "！"
	done

_BattleMonNickCommaText::
	text_ram wBattleMonNickname
	text "，@"
	text_end

_ThatsEnoughComeBackText::
	text "，回來吧！"
	line "已經夠了！@"
	text_end

_OKComeBackText::
	text "，好！"
	line "回來吧！@"
	text_end

_GoodComeBackText::
	text "，做得好！"
	line "回來吧！@"
	text_end

_ComeBackText::
	text "，回來吧！"
	done

_BootedTMText::
	text "啟動了招式學習器。"
	prompt

_BootedHMText::
	text "啟動了秘傳學習器。"
	prompt

_ContainedMoveText::
	text "裡面記錄著"
	line "@"
	text_ram wStringBuffer2
	text "。"
	para "要把@"
	text_ram wStringBuffer2
	text_start
	line "教給寶可夢嗎？"
	done

_TMHMNotCompatibleText::
	text_ram wStringBuffer2
	text_start
	line "和@"
	text_ram wStringBuffer1
	text_start
	cont "不相容。"
	para "無法學會"
	line "@"
	text_ram wStringBuffer2
	text "。"
	prompt

_NoRoomTMHMText::
	text "已經放不下更多的"
	line "@"
	text_ram wStringBuffer1
	text "了。"
	prompt

_ReceivedTMHMText::
	text "得到了"
	line "@"
	text_ram wStringBuffer1
	text "！"
	prompt

_MysteryGiftCanceledText::
	text "The link has been"
	line "cancelled."
	prompt

_MysteryGiftCommErrorText::
	text "Communication"
	line "error."
	prompt

_RetrieveMysteryGiftText::
	text "Must retrieve GIFT"
	line "at #MON CENTER."
	prompt

_YourFriendIsNotReadyText::
	text "Your friend isn't"
	line "ready."
	prompt

_MysteryGiftFiveADayText::
	text "Sorry--only five"
	line "GIFTS a day."
	prompt

_MysteryGiftOneADayText::
	text "Sorry. One GIFT"
	line "a day per person."
	prompt

_MysteryGiftSentText::
	text_ram wMysteryGiftPartnerName
	text " sent"
	line "@"
	text_ram wStringBuffer1
	text "."
	prompt

_MysteryGiftSentHomeText::
	text_ram wMysteryGiftPartnerName
	text " sent"
	line "@"
	text_ram wStringBuffer1
	text_start
	cont "to @"
	text_ram wMysteryGiftPlayerName
	text "'s home."
	prompt

_NameCardReceivedCardText::
	text "Received"
	line "@"
	text_ram wMysteryGiftCardHolderName
	text "'s CARD."
	prompt

_NameCardListedCardText::
	text_ram wMysteryGiftCardHolderName
	text "'s CARD was"
	line "listed as no.@"
	text_decimal wTextDecimalByte, 1, 2
	text "."
	prompt

_NameCardNotRegisteredCardText::
	text "The CARD was not"
	line "registered."
	prompt

_NameCardLinkCancelledText::
	text "The link has been"
	line "cancelled."
	prompt

_NameCardLinkCommErrorText::
	text "Communication"
	line "error."
	prompt

_BadgeRequiredText::
	text "抱歉！需要新的"
	line "徽章才行。"
	prompt

_CantUseItemText::
	text "這裡不能使用。"
	prompt

_UseCutText::
	text_ram wStringBuffer2
	text_start
	line "使用了居合斬！"
	prompt

_CutNothingText::
	text "這裡沒有可以"
	line "砍的東西。"
	prompt

_BlindingFlashText::
	text "刺眼的閃光"
	line "照亮了周圍！@"
	text_promptbutton
	text_end
	text_end ; unreferenced

_UsedSurfText::
	text_ram wStringBuffer2
	text "使用了"
	line "衝浪！"
	done

_CantSurfText::
	text "這裡不能"
	line "衝浪。"
	prompt

_AlreadySurfingText::
	text "你已經在"
	line "衝浪了。"
	prompt

_AskSurfText::
	text "水面很平靜。"
	line "要衝浪嗎？"
	done

_UseWaterfallText::
	text_ram wStringBuffer2
	text " used"
	line "WATERFALL!"
	done

_HugeWaterfallText::
	text "Wow, it's a huge"
	line "waterfall."
	done

_AskWaterfallText::
	text "Do you want to use"
	line "WATERFALL?"
	done

_UseDigText::
	text_ram wStringBuffer2
	text "使用了"
	line "挖洞！"
	done

_UseEscapeRopeText::
	text "<PLAYER>使用了"
	line "離洞繩。"
	done

_CantUseDigText::
	text "這裡不能"
	line "使用。"
	done

_TeleportReturnText::
	text "回到上一個"
	line "寶可夢中心。"
	done

_CantUseTeleportText::
	text "這裡不能"
	line "使用。"
	para ""
	done

_AlreadyUsingStrengthText::
	text "已經有寶可夢"
	line "正在使用怪力。"
	prompt

_UseStrengthText::
	text_ram wStringBuffer2
	text "使用了"
	line "怪力！"
	done

_MoveBoulderText::
	text_ram wStringBuffer1
	text "可以"
	line "推動大石頭。"
	prompt

_AskStrengthText::
	text "寶可夢也許"
	line "能推動這個。"
	para "要使用怪力嗎？"
	done

_BouldersMoveText::
	text "現在可以"
	line "推動大石頭了！"
	done

_BouldersMayMoveText::
	text "寶可夢也許"
	line "能推動這個。"
	done

_UseWhirlpoolText::
	text_ram wStringBuffer2
	text " used"
	line "WHIRLPOOL!"
	prompt

_MayPassWhirlpoolText::
	text "It's a vicious"
	line "whirlpool!"

	para "A #MON may be"
	line "able to pass it."
	done

_AskWhirlpoolText::
	text "A whirlpool is in"
	line "the way."

	para "Want to use"
	line "WHIRLPOOL?"
	done

_UseHeadbuttText::
	text_ram wStringBuffer2
	text " did a"
	line "HEADBUTT!"
	prompt

_HeadbuttNothingText::
	text "Nope. Nothing…"
	done

_AskHeadbuttText::
	text "A #MON could be"
	line "in this tree."

	para "Want to HEADBUTT"
	line "it?"
	done

_UseRockSmashText::
	text_ram wStringBuffer2
	text "使用了"
	line "碎岩！"
	prompt

_MaySmashText::
	text "也許寶可夢"
	line "可以打碎這個。"
	done

_AskRockSmashText::
	text "這塊岩石看起來"
	line "可以打碎。"
	para "要使用碎岩嗎？"
	done

_RodBiteText::
	text "哦！"
	line "有魚上鉤了！"
	prompt

_RodNothingText::
	text "一點動靜也沒有！"
	prompt

_UnusedNothingHereText::
	text "Looks like there's"
	line "nothing here."
	prompt

_CantGetOffBikeText::
	text "這裡不能"
	line "下車！"
	done

_GotOnBikeText::
	text "<PLAYER>騎上了"
	line "@"
	text_ram wStringBuffer2
	text "。"
	done

_GotOffBikeText::
	text "<PLAYER>跳下了"
	line "@"
	text_ram wStringBuffer2
	text "。"
	done

_AskCutText::
	text "這棵樹可以"
	line "用居合斬砍掉！"
	para "要使用居合斬嗎？"
	done

_CanCutText::
	text "這棵樹可以"
	line "用居合斬砍掉！"
	done

_FoundItemText::
	text "<PLAYER>找到了"
	line "@"
	text_ram wStringBuffer3
	text "！"
	done

_CantCarryItemText::
	text "但是<PLAYER>不能"
	line "再拿更多東西了。"
	done

_WhitedOutText::
	text "<PLAYER>已經沒有"
	line "能戰鬥的寶可夢了！"
	para "<PLAYER>眼前"
	line "一片空白！"
	done

_ItemfinderItemNearbyText::
	text "有反應！附近"
	line "有道具！"
	prompt

_ItemfinderNopeText::
	text "沒有反應。"
	prompt

_PoisonFaintText::
	text_ram wStringBuffer3
	text_start
	line "倒下了！"
	prompt

_PoisonWhiteoutText::
	text "<PLAYER>已經沒有"
	line "能戰鬥的寶可夢了！"
	para "<PLAYER>眼前"
	line "一片空白！"
	prompt

_UseSweetScentText::
	text_ram wStringBuffer3
	text "使用了"
	line "甜甜香氣！"
	done

_SweetScentNothingText::
	text "看起來這裡"
	line "什麼都沒有……"
	done

_SquirtbottleNothingText::
	text "<PLAYER> sprinkled"
	line "water."

	para "But nothing"
	line "happened…"
	done

_UseSacredAshText::
	text "<PLAYER>'s #MON"
	line "were all healed!"
	done

_AnEggCantHoldAnItemText::
	text "蛋不能攜帶"
	line "道具。"
	prompt

_PackNoItemText::
	text "沒有道具。"
	done

_AskThrowAwayText::
	text "要丟掉幾個？"
	done

_AskQuantityThrowAwayText::
	text "要丟掉@"
	text_decimal wItemQuantityChange, 1, 2
	text "個"
	line "@"
	text_ram wStringBuffer2
	text "嗎？"
	done

_ThrewAwayText::
	text "丟掉了"
	line "@"
	text_ram wStringBuffer2
	text "。"
	prompt

_OakThisIsntTheTimeText::
	text "大木：<PLAYER>！"
	line "現在不是使用"
	cont "這個的時候！"
	prompt

_YouDontHaveAMonText::
	text "你沒有寶可夢！"
	prompt

_RegisteredItemText::
	text "登錄了"
	line "@"
	text_ram wStringBuffer2
	text "。"
	prompt

_CantRegisterText::
	text "這個道具"
	line "不能登錄。"
	prompt

_AskItemMoveText::
	text "要移動到"
	line "哪裡？"
	done

_PackEmptyText::
	text_start
	done

_YouCantUseItInABattleText::
	text "戰鬥中"
	line "不能使用。"
	prompt

_AreYouABoyOrAreYouAGirlText::
	text "你是男生，"
	line "還是女生？"
	done

Text_BattleEffectActivate::
	text "<USER>的"
	line "@"
	text_ram wStringBuffer2
	text_end

	text_end ; unreferenced

_BattleStatWentWayUpText::
	text_pause
	text "<SCROLL>大幅提升了！"
	prompt

_BattleStatWentUpText::
	text "提升了！"
	prompt

Text_BattleFoeEffectActivate::
	text "<TARGET>的"
	line "@"
	text_ram wStringBuffer2
	text_end

	text_end ; unreferenced

_BattleStatSharplyFellText::
	text_pause
	text "<SCROLL>大幅降低了！"
	prompt

_BattleStatFellText::
	text "降低了！"
	prompt

Text_BattleUser::
	text "<USER>@"
	text_end

_BattleMadeWhirlwindText::
	text_start
	line "颳起了旋風！"
	prompt

_BattleTookSunlightText::
	text_start
	line "吸收了陽光！"
	prompt

_BattleLoweredHeadText::
	text_start
	line "把頭縮了起來！"
	prompt

_BattleGlowingText::
	text_start
	line "發出了光芒！"
	prompt

_BattleFlewText::
	text_start
	line "飛到了高空！"
	prompt

_BattleDugText::
	text_start
	line "鑽進了地下！"
	prompt

_ActorNameText::
	text "<USER>@"
	text_end

_UsedMove1Text::
	text_start
	line "使出了@"
	text_end

_UsedMove2Text::
	text_start
	line "使出了@"
	text_end

_UsedInsteadText::
	text "改為使用"
	cont "@"
	text_end

_MoveNameText::
	text_ram wStringBuffer2
	text_end

	text_end ; unreferenced

_EndUsedMove1Text::
	text "！"
	done

_EndUsedMove2Text::
	text "！"
	done

_EndUsedMove3Text::
	text "！"
	done

_EndUsedMove4Text::
	text "！"
	done

_EndUsedMove5Text::
	text "！"
	done

Text_BreedHuh::
	text "Huh?"

	para "@"
	text_end

_BreedClearboxText::
	text_start
	done

_BreedEggHatchText::
	text_ram wStringBuffer1
	text " came"
	line "out of its EGG!@"
	sound_caught_mon
	text_promptbutton
	text_end

	text_end ; unreferenced

_BreedAskNicknameText::
	text "Give a nickname to"
	line "@"
	text_ram wStringBuffer1
	text "?"
	done

_LeftWithDayCareLadyText::
	text "It's @"
	text_ram wBreedMon2Nickname
	text_start
	line "that was left with"
	cont "the DAY-CARE LADY."
	done

_LeftWithDayCareManText::
	text "It's @"
	text_ram wBreedMon1Nickname
	text_start
	line "that was left with"
	cont "the DAY-CARE MAN."
	done

_BreedBrimmingWithEnergyText::
	text "It's brimming with"
	line "energy."
	prompt

_BreedNoInterestText::
	text "It has no interest"
	line "in @"
	text_ram wStringBuffer1
	text "."
	prompt

_BreedAppearsToCareForText::
	text "It appears to care"
	line "for @"
	text_ram wStringBuffer1
	text "."
	prompt

_BreedFriendlyText::
	text "It's friendly with"
	line "@"
	text_ram wStringBuffer1
	text "."
	prompt

_BreedShowsInterestText::
	text "It shows interest"
	line "in @"
	text_ram wStringBuffer1
	text "."
	prompt

_EmptyMailboxText::
	text "這裡沒有"
	line "郵件。"
	prompt

_MailClearedPutAwayText::
	text "The cleared MAIL"
	line "was put away."
	prompt

_MailPackFullText::
	text "背包滿了。"
	prompt

_MailMessageLostText::
	text "The MAIL's message"
	line "will be lost. OK?"
	done

_MailAlreadyHoldingItemText::
	text "It's already hold-"
	line "ing an item."
	prompt

_MailEggText::
	text "An EGG can't hold"
	line "any MAIL."
	prompt

_MailMovedFromBoxText::
	text "The MAIL was moved"
	line "from the MAILBOX."
	prompt

_YesPromptText:: ; unreferenced
	text "Yes"
	prompt

_NoPromptText:: ; unreferenced
	text "No"
	prompt

_AnimationTypeText:: ; unreferenced
	text_decimal wcf64, 1, 3
	text " @"
	text_ram wStringBuffer1
	text_start
	line "Animation type @"
	text_ram wStringBuffer2
	text_end

	text_end ; unreferenced

_MonNumberText:: ; unreferenced
	text "#MON number?"
	done

_WasSentToBillsPCText::
	text_ram wStringBuffer1
	text_start
	line "被送到了正輝的"
	cont "電腦裡。"
	prompt

_PCGottaHavePokemonText::
	text "沒有寶可夢"
	line "不能打電話喔！"
	prompt

_PCWhatText::
	text "什麼？"
	done

_PCMonHoldingMailText::
	text "有寶可夢"
	line "拿著郵件。"
	para "請先取下"
	line "郵件。"
	prompt

_PCNoSingleMonText::
	text "你一隻寶可夢"
	line "都沒有！"
	prompt

_PCCantDepositLastMonText::
	text "不能寄放你"
	line "最後一隻寶可夢！"
	prompt

_PCCantTakeText::
	text "不能再領取"
	line "更多寶可夢了。"
	prompt

_ContestCaughtMonText::
	text "Caught @"
	text_ram wStringBuffer1
	text "!"
	prompt

_ContestAskSwitchText::
	text "Switch #MON?"
	done

_ContestAlreadyCaughtText::
	text "You already caught"
	line "a @"
	text_ram wStringBuffer1
	text "."
	prompt

_ContestJudging_FirstPlaceText::
	text "This Bug-Catching"
	line "Contest winner is@"
	text_pause
	text "…"

	para "@"
	text_ram wBugContestWinnerName
	text ","
	line "who caught a"
	cont "@"
	text_ram wStringBuffer1
	text "!@"
	text_end

_ContestJudging_FirstPlaceScoreText::
	text_start

	para "The winning score"
	line "was @"
	text_decimal wBugContestFirstPlaceScore, 2, 3
	text " points!"
	prompt

_ContestJudging_SecondPlaceText::
	text "Placing second was"
	line "@"
	text_ram wBugContestWinnerName
	text ","

	para "who caught a"
	line "@"
	text_ram wStringBuffer1
	text "!@"
	text_end

_ContestJudging_SecondPlaceScoreText::
	text_start

	para "The score was"
	line "@"
	text_decimal wBugContestSecondPlaceScore, 2, 3
	text " points!"
	prompt

_ContestJudging_ThirdPlaceText::
	text "Placing third was"
	line "@"
	text_ram wBugContestWinnerName
	text ","

	para "who caught a"
	line "@"
	text_ram wStringBuffer1
	text "!@"
	text_end

_ContestJudging_ThirdPlaceScoreText::
	text_start

	para "The score was"
	line "@"
	text_decimal wBugContestThirdPlaceScore, 2, 3
	text " points!"
	prompt

_MagikarpGuruMeasureText::
	text "Let me measure"
	line "that MAGIKARP."

	para "…Hm, it measures"
	line "@"
	text_ram wStringBuffer1
	text "."
	prompt

_KarpGuruRecordText::
	text "CURRENT RECORD"

	para "@"
	text_ram wStringBuffer1
	text " caught by"
	line "@"
	text_ram wMagikarpRecordHoldersName
	text_promptbutton
	text_end

	text_end ; unreferenced

_LuckyNumberMatchPartyText::
	text "Congratulations!"

	para "We have a match"
	line "with the ID number"

	para "of @"
	text_ram wStringBuffer1
	text " in"
	line "your party."
	prompt

_LuckyNumberMatchPCText::
	text "Congratulations!"

	para "We have a match"
	line "with the ID number"

	para "of @"
	text_ram wStringBuffer1
	text " in"
	line "your PC BOX."
	prompt

_CaughtAskNicknameText::
	text "要給這隻"
	line "@"
	text_ram wStringBuffer1
	text "取名字嗎？"
	done

_PokecenterPCCantUseText::
	text "嗶——！必須有"
	line "寶可夢才能"
	cont "使用這個！"
	prompt

_PlayersPCTurnOnText::
	text "<PLAYER>打開了"
	line "電腦。"
	prompt

_PlayersPCAskWhatDoText::
	text "你想做什麼？"
	done

_PlayersPCHowManyWithdrawText::
	text "要取出"
	line "幾個？"
	done

_PlayersPCWithdrewItemsText::
	text "取出了@"
	text_decimal wItemQuantityChange, 1, 2
	text_start
	line "個@"
	text_ram wStringBuffer2
	text "。"
	prompt

_PlayersPCNoRoomWithdrawText::
	text "道具欄位"
	line "已經滿了。"
	prompt

_PlayersPCNoItemsText::
	text "這裡沒有道具！"
	prompt

_PlayersPCHowManyDepositText::
	text "要寄放"
	line "幾個？"
	done

_PlayersPCDepositItemsText::
	text "寄放了@"
	text_decimal wItemQuantityChange, 1, 2
	text_start
	line "個@"
	text_ram wStringBuffer2
	text "。"
	prompt

_PlayersPCNoRoomDepositText::
	text "已經放不下"
	line "更多道具了。"
	prompt

_PokecenterPCTurnOnText::
	text "<PLAYER>打開了"
	line "電腦。"
	prompt

_PokecenterPCWhoseText::
	text "要連線到誰的電腦？"
	done

_PokecenterBillsPCText::
	text "已連線到"
	line "BILL的電腦。"
	para "寶可夢保管系統"
	line "已啟動。"
	prompt

_PokecenterPlayersPCText::
	text "已連線到"
	line "自己的電腦。"
	para "道具保管系統"
	line "已啟動。"
	prompt

_PokecenterOaksPCText::
	text "已連線到"
	line "大木博士的電腦。"
	para "圖鑑評價系統"
	line "已啟動。"
	prompt

_PokecenterPCOaksClosedText::
	text "……"
	line "連線中斷……"
	done

_OakPCText1::
	text "Want to get your"
	line "#DEX rated?"
	done

_OakPCText2::
	text "Current #DEX"
	line "completion level:"
	prompt

_OakPCText3::
	text_ram wStringBuffer3
	text " #MON seen"
	line "@"
	text_ram wStringBuffer4
	text " #MON owned"

	para "PROF.OAK's"
	line "Rating:"
	done

_OakRating01::
	text "Look for #MON"
	line "in grassy areas!"
	done

_OakRating02::
	text "Good. I see you"
	line "understand how to"
	cont "use # BALLS."
	done

_OakRating03::
	text "You're getting"
	line "good at this."

	para "But you have a"
	line "long way to go."
	done

_OakRating04::
	text "You need to fill"
	line "up the #DEX."

	para "Catch different"
	line "kinds of #MON!"
	done

_OakRating05::
	text "You're trying--I"
	line "can see that."

	para "Your #DEX is"
	line "coming together."
	done

_OakRating06::
	text "To evolve, some"
	line "#MON grow,"

	para "others use the"
	line "effects of STONES."
	done

_OakRating07::
	text "Have you gotten a"
	line "fishing ROD? You"

	para "can catch #MON"
	line "by fishing."
	done

_OakRating08::
	text "Excellent! You"
	line "seem to like col-"
	cont "lecting things!"
	done

_OakRating09::
	text "Some #MON only"
	line "appear during"

	para "certain times of"
	line "the day."
	done

_OakRating10::
	text "Your #DEX is"
	line "filling up. Keep"
	cont "up the good work!"
	done

_OakRating11::
	text "I'm impressed."
	line "You're evolving"

	para "#MON, not just"
	line "catching them."
	done

_OakRating12::
	text "Have you met KURT?"
	line "His custom BALLS"
	cont "should help."
	done

_OakRating13::
	text "Wow. You've found"
	line "more #MON than"

	para "the last #DEX"
	line "research project."
	done

_OakRating14::
	text "Are you trading"
	line "your #MON?"

	para "It's tough to do"
	line "this alone!"
	done

_OakRating15::
	text "Wow! You've hit"
	line "200! Your #DEX"
	cont "is looking great!"
	done

_OakRating16::
	text "You've found so"
	line "many #MON!"

	para "You've really"
	line "helped my studies!"
	done

_OakRating17::
	text "Magnificent! You"
	line "could become a"

	para "#MON professor"
	line "right now!"
	done

_OakRating18::
	text "Your #DEX is"
	line "amazing! You're"

	para "ready to turn"
	line "professional!"
	done

_OakRating19::
	text "Whoa! A perfect"
	line "#DEX! I've"

	para "dreamt about this!"
	line "Congratulations!"
	done

_OakPCText4::
	text "The link to PROF."
	line "OAK's PC closed."
	done

_TrainerRankingExplanationText:: ; unreferenced
	text "Triple-theme"
	line "trainer ranking!"

	para "The SAVE file you"
	line "just sent might"
	cont "make the rankings!"

	para ""
	done

_TrainerRankingNoDataText:: ; unreferenced
	text "There is no"
	line "ranking data."

	para "Link to obtain"
	line "ranking data."

	para ""
	done

_MemoryGameYeahText::
	text " , yeah!"
	done

_MemoryGameDarnText::
	text "Darn…"
	done

_StartMenuContestEndText::
	text "Would you like to"
	line "end the Contest?"
	done

_ItemsTossOutHowManyText::
	text "要丟棄幾個"
	line "@"
	text_ram wStringBuffer2
	text "？"
	done

_ItemsThrowAwayText::
	text "要把@"
	text_decimal wItemQuantityChange, 1, 2
	text "個"
	line "@"
	text_ram wStringBuffer2
	text "丟掉嗎？"
	done

_ItemsDiscardedText::
	text "丟掉了"
	line "@"
	text_ram wStringBuffer1
	text "。"
	prompt

_ItemsTooImportantText::
	text "這個很重要，"
	line "不能丟掉！"
	prompt

_ItemsOakWarningText::
	text "大木：<PLAYER>！"
	line "現在不是使用"
	cont "那個的時候！"
	done

_PokemonSwapItemText::
	text "從@"
	text_ram wMonOrItemNameBuffer
	text "身上"
	line "拿回了@"
	text_ram wStringBuffer1
	text "，"

	para "改讓牠攜帶"
	line "@"
	text_ram wStringBuffer2
	text "。"
	prompt

_PokemonHoldItemText::
	text "讓@"
	text_ram wMonOrItemNameBuffer
	text_start
	line "攜帶了@"
	text_ram wStringBuffer2
	text "。"
	prompt

_PokemonRemoveMailText::
	text "請先把郵件"
	line "拿下來。"
	prompt

_PokemonNotHoldingText::
	text_ram wMonOrItemNameBuffer
	text_start
	line "沒有攜帶道具。"
	prompt

_ItemStorageFullText::
	text "道具已經"
	line "放不下了。"
	prompt

_PokemonTookItemText::
	text "從@"
	text_ram wMonOrItemNameBuffer
	text "身上"
	line "拿回了@"
	text_ram wStringBuffer1
	text "。"
	prompt

_PokemonAskSwapItemText::
	text_ram wMonOrItemNameBuffer
	text_start
	line "已經攜帶著"

	para "@"
	text_ram wStringBuffer1
	text "。"
	line "要交換道具嗎？"
	done

_ItemCantHeldText::
	text "這個道具"
	line "不能攜帶。"
	prompt

_MailLoseMessageText::
	text "The MAIL will lose"
	line "its message. OK?"
	done

_MailDetachedText::
	text "MAIL detached from"
	line "@"
	text_ram wStringBuffer1
	text "."
	prompt

_MailNoSpaceText::
	text "There's no space"
	line "for removing MAIL."
	prompt

_MailAskSendToPCText::
	text "Send the removed"
	line "MAIL to your PC?"
	done

_MailboxFullText::
	text "Your PC's MAILBOX"
	line "is full."
	prompt

_MailSentToPCText::
	text "The MAIL was sent"
	line "to your PC."
	prompt

_PokemonNotEnoughHPText::
	text "HP不足！"
	prompt

_MayRegisterItemText::
	text "背包裡的道具"
	line "可以登錄到"

	para "ＳＥＬＥＣＴ鍵上"
	line "使用。"
	done

_OakText1::
	text "你好！讓你久等了！"

	para "歡迎來到寶可夢的"
	line "世界！"

	para "我叫大木。"

	para "大家都叫我寶可夢"
	line "博士。"
	prompt

_OakText2::
	text "這個世界住著"
	line "被稱為寶可夢的"
	para "生物。@"
	text_end

_OakText3::
	text_promptbutton
	text_end

	text_end ; unreferenced

_OakText4::
	text "人和寶可夢會互相"
	line "幫助，一起生活。"

	para "有人喜歡和寶可夢"
	line "玩耍，也有人會"
	para "一起對戰。"
	prompt

_OakText5::
	text "不過，關於寶可夢"
	line "我們還有很多"
	para "不了解的事。"

	para "還有許多謎團等著"
	line "被解開。"

	para "所以我每天都在"
	line "研究寶可夢。"
	prompt
