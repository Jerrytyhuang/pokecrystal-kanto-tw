_NoPhotoText::
	text "喔，不拍照了嗎？"
	line "歡迎下次再來喔！"
	done

_EggPhotoText::
	text "蛋？我的攝影技術"
	line "可不只值這個……"
	done

_NameRaterHelloText::
	text "你好你好！我是"
	line "取名評鑑師。"

	para "我專門評鑑"
	line "寶可夢的名字。"

	para "要我幫你評鑑"
	line "名字嗎？"
	done

_NameRaterWhichMonText::
	text "要我評鑑哪隻"
	line "寶可夢的名字？"
	prompt

_NameRaterBetterNameText::
	text "嗯……@"
	text_ram wStringBuffer1
	text "……"
	line "名字還算不錯。"

	para "不過，要不要換個"
	line "更好一點的名字？"

	para "要我幫牠取個"
	line "更好的名字嗎？"
	done

_NameRaterWhatNameText::
	text "好的。那要幫牠"
	line "取什麼名字呢？"
	prompt

_NameRaterFinishedText::
	text "這名字比之前的"
	line "好多了！"

	para "做得好！"
	done

_NameRaterComeAgainText::
	text "好吧，那歡迎"
	line "下次再來。"
	done

_NameRaterPerfectNameText::
	text "嗯……@"
	text_ram wStringBuffer1
	text "？"
	line "好棒的名字！"
	cont "真是完美。"

	para "要好好疼愛"
	line "@"
	text_ram wStringBuffer1
	text "喔。"
	done

_NameRaterEggText::
	text "哇……這只是"
	line "一顆蛋啊。"
	done

_NameRaterSameNameText::
	text "雖然看起來"
	line "跟之前一樣，"

	para "但這個新名字"
	line "好多了！"

	para "做得好！"
	done

_NameRaterNamedText::
	text "好的。這隻寶可夢"
	line "現在叫做"
	cont "@"
	text_ram wStringBuffer1
	text "了。"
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
	text_start
	line "已經夠了！回來吧！@"
	text_end

_OKComeBackText::
	text_start
	line "好！回來吧！@"
	text_end

_GoodComeBackText::
	text_start
	line "做得好！回來吧！@"
	text_end

_ComeBackText::
	text_start
	line "回來吧！"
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
	text "連線已取消。"
	prompt

_MysteryGiftCommErrorText::
	text "通訊發生錯誤。"
	prompt

_RetrieveMysteryGiftText::
	text "請先到寶可夢中心"
	line "領取禮物。"
	prompt

_YourFriendIsNotReadyText::
	text "朋友尚未準備好。"
	prompt

_MysteryGiftFiveADayText::
	text "抱歉，每天最多"
	line "只能收五份禮物。"
	prompt

_MysteryGiftOneADayText::
	text "抱歉，每人每天"
	line "只能交換一次禮物"
	cont "。"
	prompt

_MysteryGiftSentText::
	text_ram wMysteryGiftPartnerName
	text "送來了"
	line "@"
	text_ram wStringBuffer1
	text "。"
	prompt

_MysteryGiftSentHomeText::
	text_ram wMysteryGiftPartnerName
	text "把"
	line "@"
	text_ram wStringBuffer1
	text_start
	cont "送到@"
	text_ram wMysteryGiftPlayerName
	text "家了。"
	prompt

_NameCardReceivedCardText::
	text "收到了@"
	text_ram wMysteryGiftCardHolderName
	text_start
	line "的卡片。"
	prompt

_NameCardListedCardText::
	text_ram wMysteryGiftCardHolderName
	text "的卡片"
	line "已登錄為第@"
	text_decimal wTextDecimalByte, 1, 2
	text "號。"
	prompt

_NameCardNotRegisteredCardText::
	text "卡片未能登錄。"
	prompt

_NameCardLinkCancelledText::
	text "連線已取消。"
	prompt

_NameCardLinkCommErrorText::
	text "通訊發生錯誤。"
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
	text "使用了"
	line "攀瀑！"
	done

_HugeWaterfallText::
	text "哇，"
	line "好大的瀑布。"
	done

_AskWaterfallText::
	text "要使用攀瀑嗎？"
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
	text "使用了"
	line "漩渦！"
	prompt

_MayPassWhirlpoolText::
	text "好兇猛的漩渦！"
	para "寶可夢也許"
	line "能通過。"
	done

_AskWhirlpoolText::
	text "漩渦擋住了去路。"
	para "要使用漩渦嗎？"
	done

_UseHeadbuttText::
	text_ram wStringBuffer2
	text "使出了"
	line "頭錘！"
	prompt

_HeadbuttNothingText::
	text "什麼也沒有……"
	done

_AskHeadbuttText::
	text "這棵樹上可能"
	line "有寶可夢。"
	para "要使用頭錘嗎？"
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
	text "這裡看起來什麼也"
	line "沒有。"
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
	text "<PLAYER>灑了些水"
	line "。"

	para "但是什麼事也沒有"
	line "發生……"
	done

_UseSacredAshText::
	text "<PLAYER>的寶可夢"
	line "全都恢復健康了！"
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
	text "咦？"

	para "@"
	text_end

_BreedClearboxText::
	text_start
	done

_BreedEggHatchText::
	text_ram wStringBuffer1
	text "從蛋裡"
	line "孵出來了！@"
	sound_caught_mon
	text_promptbutton
	text_end

	text_end ; unreferenced

_BreedAskNicknameText::
	text "要幫@"
	text_ram wStringBuffer1
	text_start
	line "取個暱稱嗎？"
	done

_LeftWithDayCareLadyText::
	text "這是寄放在"
	line "培育屋老奶奶那的"
	cont "@"
	text_ram wBreedMon2Nickname
	text "。"
	done

_LeftWithDayCareManText::
	text "這是寄放在"
	line "培育屋老爺爺那的"
	cont "@"
	text_ram wBreedMon1Nickname
	text "。"
	done

_BreedBrimmingWithEnergyText::
	text "牠精力充沛呢。"
	prompt

_BreedNoInterestText::
	text "牠對@"
	text_ram wStringBuffer1
	text_start
	line "似乎毫無興趣。"
	prompt

_BreedAppearsToCareForText::
	text "牠看起來很關心"
	line "@"
	text_ram wStringBuffer1
	text "。"
	prompt

_BreedFriendlyText::
	text "牠和@"
	text_ram wStringBuffer1
	text_start
	line "相處得非常融洽。"
	prompt

_BreedShowsInterestText::
	text "牠對@"
	text_ram wStringBuffer1
	text_start
	line "似乎有點興趣。"
	prompt

_EmptyMailboxText::
	text "這裡沒有"
	line "郵件。"
	prompt

_MailClearedPutAwayText::
	text "已將清除內容的"
	line "郵件收好了。"
	prompt

_MailPackFullText::
	text "背包滿了。"
	prompt

_MailMessageLostText::
	text "郵件的內容將會"
	line "消失，可以嗎？"
	done

_MailAlreadyHoldingItemText::
	text "牠已經攜帶著"
	line "道具了。"
	prompt

_MailEggText::
	text "蛋無法攜帶郵件。"
	prompt

_MailMovedFromBoxText::
	text "已將郵件從信箱"
	line "移出。"
	prompt

_YesPromptText:: ; unreferenced
	text "是"
	prompt

_NoPromptText:: ; unreferenced
	text "No"
	prompt

_AnimationTypeText:: ; unreferenced
	text_decimal wcf64, 1, 3
	text " @"
	text_ram wStringBuffer1
	text_start
	line "動畫類型@"
	text_ram wStringBuffer2
	text_end

	text_end ; unreferenced

_MonNumberText:: ; unreferenced
	text "寶可夢編號？"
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
	text "要做什麼？"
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
	text "捉到了@"
	text_ram wStringBuffer1
	text "！"
	prompt

_ContestAskSwitchText::
	text "要替換寶可夢嗎？"
	done

_ContestAlreadyCaughtText::
	text "你已經捉到一隻"
	line "@"
	text_ram wStringBuffer1
	text "了。"
	prompt

_ContestJudging_FirstPlaceText::
	text "本次捕蟲大賽的"
	line "冠軍是@"
	text_pause
	text "……"

	para "捉到@"
	text_ram wStringBuffer1
	text "的"
	line "@"
	text_ram wBugContestWinnerName
	text "！@"
	text_end

_ContestJudging_FirstPlaceScoreText::
	text_start

	para "奪冠分數是"
	line "@"
	text_decimal wBugContestFirstPlaceScore, 2, 3
	text "分！"
	prompt

_ContestJudging_SecondPlaceText::
	text "第二名是"
	line "@"
	text_ram wBugContestWinnerName
	text "，"

	para "捉到了"
	line "@"
	text_ram wStringBuffer1
	text "！@"
	text_end

_ContestJudging_SecondPlaceScoreText::
	text_start

	para "分數是"
	line "@"
	text_decimal wBugContestSecondPlaceScore, 2, 3
	text "分！"
	prompt

_ContestJudging_ThirdPlaceText::
	text "第三名是"
	line "@"
	text_ram wBugContestWinnerName
	text "，"

	para "捉到了"
	line "@"
	text_ram wStringBuffer1
	text "！@"
	text_end

_ContestJudging_ThirdPlaceScoreText::
	text_start

	para "分數是"
	line "@"
	text_decimal wBugContestThirdPlaceScore, 2, 3
	text "分！"
	prompt

_MagikarpGuruMeasureText::
	text "讓我量量看那隻"
	line "鯉魚王吧。"

	para "……嗯，量起來是"
	line "@"
	text_ram wStringBuffer1
	text "。"
	prompt

_KarpGuruRecordText::
	text "目前紀錄"

	para "@"
	text_ram wStringBuffer1
	text " 保持人："
	line "@"
	text_ram wMagikarpRecordHoldersName
	text_promptbutton
	text_end

	text_end ; unreferenced

_LuckyNumberMatchPartyText::
	text "恭喜你！"

	para "同行隊伍中"
	line "@"
	text_ram wStringBuffer1
	text "的"
	cont "ID號碼中獎了！"
	prompt

_LuckyNumberMatchPCText::
	text "恭喜你！"

	para "電腦盒子裡"
	line "@"
	text_ram wStringBuffer1
	text "的"
	cont "ID號碼中獎了！"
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
	line "正輝的電腦。"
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
	text "要進行圖鑑"
	line "評價嗎？"
	done

_OakPCText2::
	text "目前的寶可夢"
	line "圖鑑紀錄："
	prompt

_OakPCText3::
	text "見過的寶可夢："
	line "@"
	text_ram wStringBuffer3
	text "隻"
	cont "收服的寶可夢："
	line "@"
	text_ram wStringBuffer4
	text "隻"

	para "大木博士的評價："
	done

_OakRating01::
	text "試著到草叢裡"
	line "找找看寶可夢吧！"
	done

_OakRating02::
	text "很好！看來你"
	line "已經懂得怎麼用"
	cont "精靈球了。"
	done

_OakRating03::
	text "漸漸上手了呢。"
	line "不過距離完成"
	cont "還有很長的路喔。"
	done

_OakRating04::
	text "必須再多收集"
	line "圖鑑才行。"

	para "去收服各種不同"
	line "的寶可夢吧！"
	done

_OakRating05::
	text "我看得出你很"
	line "努力。"

	para "你的圖鑑越來越"
	line "有樣子了。"
	done

_OakRating06::
	text "寶可夢除了靠"
	line "等級成長進化，"

	para "有些還得藉助"
	line "進化石的力量。"
	done

_OakRating07::
	text "拿到釣竿了嗎？"
	line "用釣魚也能遇到"
	cont "不少寶可夢喔。"
	done

_OakRating08::
	text "太棒了！你似乎"
	line "很喜歡收集呢！"
	done

_OakRating09::
	text "有些寶可夢只在"
	line "特定的時段才會"
	cont "出現喔。"
	done

_OakRating10::
	text "圖鑑越來越豐富"
	line "了，繼續加油！"
	done

_OakRating11::
	text "真令人佩服。"
	line "你不只收服，"
	cont "還用心培育進化。"
	done

_OakRating12::
	text "見過鋼鐵先生"
	line "了嗎？他特製的"
	cont "球應該能幫上忙。"
	done

_OakRating13::
	text "哇！你發現的"
	line "寶可夢比上次的"
	cont "研究還多呢。"
	done

_OakRating14::
	text "有跟朋友交換"
	line "寶可夢嗎？"

	para "只靠自己一個人"
	line "是很難集齊的！"
	done

_OakRating15::
	text "哇！突破200隻"
	line "了！這份圖鑑"
	cont "真是太精彩了！"
	done

_OakRating16::
	text "你找到了這麼多"
	line "寶可夢！"

	para "真是幫了我的"
	line "研究大忙！"
	done

_OakRating17::
	text "太了不起了！"
	line "你現在簡直能"
	cont "當博士了！"
	done

_OakRating18::
	text "你的圖鑑太驚人"
	line "了！已經夠格"
	cont "當專家囉！"
	done

_OakRating19::
	text "喔喔！完美的"
	line "寶可夢圖鑑！"

	para "這是我一直以來的"
	line "夢想！恭喜你！"
	done

_OakPCText4::
	text "已中斷與大木"
	line "博士電腦的連線。"
	done

_TrainerRankingExplanationText:: ; unreferenced
	text "三項主題的訓練家"
	line "排行榜！"

	para "您剛傳送的紀錄"
	line "或許能榜上有名喔"
	cont "！"

	para ""
	done

_TrainerRankingNoDataText:: ; unreferenced
	text "目前沒有排行資料"
	line "。"

	para "請連線取得排行"
	line "資料。"

	para ""
	done

_MemoryGameYeahText::
	text "，太棒了！"
	done

_MemoryGameDarnText::
	text "可惡……"
	done

_StartMenuContestEndText::
	text "要結束捕蟲大賽嗎"
	line "？"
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
	text "郵件的內容將會"
	line "消失，可以嗎？"
	done

_MailDetachedText::
	text "從@"
	text_ram wStringBuffer1
	text "身上"
	line "取下了郵件。"
	prompt

_MailNoSpaceText::
	text "沒有空間可以收起"
	line "取下的郵件。"
	prompt

_MailAskSendToPCText::
	text "要將取下的郵件"
	line "傳送到電腦嗎？"
	done

_MailboxFullText::
	text "電腦的信箱已經"
	line "滿了。"
	prompt

_MailSentToPCText::
	text "已將郵件傳送到"
	line "電腦了。"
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
