_NoPhotoText::
	text "おや、とらないのか"
	line "い？"
	cont "また きてね！"
	done

_EggPhotoText::
	text "タマゴ？"
	line "わしのうでが"
	cont "なきますぞ…"
	done

_NameRaterHelloText::
	text "はいはい！ わしは"
	line "せいめいはんだんし"
	cont "じゃ"

	para "ポケモンの 名前を"
	line "うらなって おる。"

	para "名前を うらなって"
	line "ほしいかの？"
	done

_NameRaterWhichMonText::
	text "どの ポケモンの"
	line "名前を 見るかの？"
	prompt

_NameRaterBetterNameText::
	text "ふむ… @"
	text_ram wStringBuffer1
	text "……"
	line "なかなか"
	cont "いい名前。"

	para "じゃが、もっと"
	line "いい"
	cont "名前に するか？"

	para "もっと いい 名前を"
	line "つけて"
	cont "あげようか？"
	done

_NameRaterWhatNameText::
	text "よし！ どんな"
	line "名前に"
	cont "するかの？"
	prompt

_NameRaterFinishedText::
	text "まえより ずっと"
	line "いい 名前じゃ！"

	para "よく やったな！"
	done

_NameRaterComeAgainText::
	text "そうか。また"
	line "いつでも"
	cont "くるが よい。"
	done

_NameRaterPerfectNameText::
	text "ふむ… @"
	text_ram wStringBuffer1
	text "？"
	line "すばらしい"
	cont "名前じゃ"
	cont "カンペキ じゃぞ。"

	para "これからも 大事に"
	line "@"
	text_ram wStringBuffer1
	text "して"
	line "やるんじゃよ。"
	done

_NameRaterEggText::
	text "おや… これは"
	line "タマゴ じゃな。"
	done

_NameRaterSameNameText::
	text "まえと おなじに"
	line "みえるが、"

	para "新しい 名前の"
	line "ほうが いいな！"

	para "よく やったな！"
	done

_NameRaterNamedText::
	text "よし！ このポケモ"
	line "ンは"
	cont "いまから"
	cont "@"
	text_ram wStringBuffer1
	text "と よぶ"
	cont "がよい。"
	prompt

Text_Gained::
	text_ram wStringBuffer1
	text "は @"
	text_end

_BoostedExpPointsText::
	; BUG: Five-digit experience gain is printed incorrectly (see docs/bugs_and_glitches.md)
	text_start
	line "おおめに @"
	text_decimal wStringBuffer2, 2, 4
	text_start
	cont "経験値をもらった！"
	prompt

_ExpPointsText::
	; BUG: Five-digit experience gain is printed incorrectly (see docs/bugs_and_glitches.md)
	text_start
	line "@"
	text_decimal wStringBuffer2, 2, 4
	text "経験値をも"
	line "らった！"
	prompt

_GoMonText::
	text "ゆけっ！ @"
	text_end

_DoItMonText::
	text "がんばれ！ @"
	text_end

_GoForItMonText::
	text "いけっ！"
	line "@"
	text_end

_YourFoesWeakGetmMonText::
	text "相手が"
	line "よわってる！チャン"
	cont "スだ！@"
	text_end

_BattleMonNicknameText::
	text_ram wBattleMonNickname
	text "！"
	done

_BattleMonNickCommaText::
	text_ram wBattleMonNickname
	text "、@"
	text_end

_ThatsEnoughComeBackText::
	text_start
	line "もう いい！"
	line "もどれ！@"
	text_end

_OKComeBackText::
	text_start
	line "よし！ もどれ！@"
	text_end

_GoodComeBackText::
	text_start
	line "よくやった！"
	line "もどれ！@"
	text_end

_ComeBackText::
	text_start
	line "もどれ！"
	done

_BootedTMText::
	text "わざマシンをきどう"
	line "した"
	prompt

_BootedHMText::
	text "ひでんマシンを"
	line "きどう"
	prompt

_ContainedMoveText::
	text "なかには"
	line "@"
	text_ram wStringBuffer2
	text "。"
	para "を @"
	text_ram wStringBuffer2
	text_start
	line "おぼえさせますか？"
	done

_TMHMNotCompatibleText::
	text_ram wStringBuffer2
	text_start
	line "は @"
	text_ram wStringBuffer1
	text_start
	cont "と あいしょうが"
	cont "悪い"
	para "おぼえられません！"
	line "@"
	text_ram wStringBuffer2
	text "。"
	prompt

_NoRoomTMHMText::
	text "もう これいじょう"
	line "@"
	text_ram wStringBuffer1
	text "は もて"
	cont "ません。"
	prompt

_ReceivedTMHMText::
	text "@"
	text_ram wStringBuffer1
	text "を"
	line "手に入れた！"
	prompt

_MysteryGiftCanceledText::
	text "通信をやめました。"
	prompt

_MysteryGiftCommErrorText::
	text "通信 エラーです。"
	prompt

_RetrieveMysteryGiftText::
	text "ポケモンセンターで"
	line "プレゼントをうけと"
	cont "って"
	prompt

_YourFriendIsNotReadyText::
	text "友達の 準備中"
	prompt

_MysteryGiftFiveADayText::
	text "ごめんね。1にちに"
	line "5つまで なんだ。"
	prompt

_MysteryGiftOneADayText::
	text "ごめんね。"
	line "おなじ人と"
	cont "1にち 1かいまで。"
	prompt

_MysteryGiftSentText::
	text_ram wMysteryGiftPartnerName
	text "が"
	line "@"
	text_ram wStringBuffer1
	text "。"
	prompt

_MysteryGiftSentHomeText::
	text_ram wMysteryGiftPartnerName
	text "から"
	line "@"
	text_ram wStringBuffer1
	text_start
	cont "を @"
	text_ram wMysteryGiftPlayerName
	text "へ お"
	cont "くった！"
	prompt

_NameCardReceivedCardText::
	text "@"
	text_ram wMysteryGiftCardHolderName
	text_start
	line "の カードを"
	cont "もらった。"
	prompt

_NameCardListedCardText::
	text_ram wMysteryGiftCardHolderName
	text "の カー"
	line "ドは第@"
	text_decimal wTextDecimalByte, 1, 2
	text "ごうに"
	cont "とうろく。"
	prompt

_NameCardNotRegisteredCardText::
	text "とうろく"
	line "できません。"
	prompt

_NameCardLinkCancelledText::
	text "通信をやめました。"
	prompt

_NameCardLinkCommErrorText::
	text "通信 エラーです。"
	prompt

_BadgeRequiredText::
	text "だめ！ 新しい"
	line "バッジが"
	cont "ひつようだ。"
	prompt

_CantUseItemText::
	text "ここでは"
	line "つかえない。"
	prompt

_UseCutText::
	text_ram wStringBuffer2
	text_start
	line "いあいぎりをつかっ"
	cont "た！"
	prompt

_CutNothingText::
	text "ここでは"
	line "きるものが"
	cont "ありません。"
	prompt

_BlindingFlashText::
	text "まぶしい 光が"
	line "あたりを てらす！@"
	text_promptbutton
	text_end
	text_end ; unreferenced

_UsedSurfText::
	text_ram wStringBuffer2
	text "は なみ"
	line "のりをつかった！"
	done

_CantSurfText::
	text "ここでは"
	line "なみのりは"
	cont "できません。"
	prompt

_AlreadySurfingText::
	text "もう なみのり"
	line "して います。"
	prompt

_AskSurfText::
	text "おだやかな"
	line "みなもだ。"
	cont "なみのりを 使う？"
	done

_UseWaterfallText::
	text_ram wStringBuffer2
	text "は たき"
	line "のぼりをつかった！"
	done

_HugeWaterfallText::
	text "うわぁ、"
	line "おおきな たきだ。"
	done

_AskWaterfallText::
	text "たきのぼりを"
	line "使う？"
	done

_UseDigText::
	text_ram wStringBuffer2
	text "は あな"
	line "をほるをつかった！"
	done

_UseEscapeRopeText::
	text "<PLAYER>は"
	line "あなぬけのヒモを使"
	cont "う"
	done

_CantUseDigText::
	text "ここでは"
	line "つかえません。"
	done

_TeleportReturnText::
	text "最後の ポケモン"
	line "センターへ"
	cont "もどる。"
	done

_CantUseTeleportText::
	text "ここでは"
	line "つかえません。"
	para ""
	done

_AlreadyUsingStrengthText::
	text "すでに かいりきを"
	line "使って います。"
	prompt

_UseStrengthText::
	text_ram wStringBuffer2
	text "は かい"
	line "りきをつかった！"
	done

_MoveBoulderText::
	text_ram wStringBuffer1
	text "いわを"
	line "おすことができるよ"
	cont "うになった！"
	prompt

_AskStrengthText::
	text "ポケモンなら"
	line "いわを"
	cont "おせる かも。"
	para "かいりきを 使う？"
	done

_BouldersMoveText::
	text "いまなら いわを"
	line "おせるぞ！"
	done

_BouldersMayMoveText::
	text "ポケモンなら"
	line "いわを"
	cont "おせる かも。"
	done

_UseWhirlpoolText::
	text_ram wStringBuffer2
	text "は うず"
	line "しおをつかった！"
	prompt

_MayPassWhirlpoolText::
	text "すごい"
	line "うずしおだ！"
	para "ポケモンなら"
	line "こえられる かも。"
	done

_AskWhirlpoolText::
	text "うずしおが"
	line "じゃまだ。"
	para "うずしおを 使う？"
	done

_UseHeadbuttText::
	text_ram wStringBuffer2
	text "は ずつ"
	line "きをつかった！"
	prompt

_HeadbuttNothingText::
	text "なにも いない…"
	done

_AskHeadbuttText::
	text "このきに"
	line "ポケモンが"
	cont "いるかも"
	cont "しれない。"
	para "ずつきを 使う？"
	done

_UseRockSmashText::
	text_ram wStringBuffer2
	text "は いわ"
	line "くだきをつかった！"
	prompt

_MaySmashText::
	text "ポケモンなら"
	line "いわを"
	cont "くだく かも。"
	done

_AskRockSmashText::
	text "この いわ、"
	line "くだけ そうだ。"
	para "いわくだきを"
	line "使う？"
	done

_RodBiteText::
	text "おっ！"
	line "ポケモンが"
	cont "つれた！"
	prompt

_RodNothingText::
	text "つれないなぁ…"
	prompt

_UnusedNothingHereText::
	text "ここには なにも"
	line "ないみたいだ。"
	prompt

_CantGetOffBikeText::
	text "ここでは"
	line "おりられない！"
	done

_GotOnBikeText::
	text "<PLAYER>は"
	line "@"
	text_ram wStringBuffer2
	text "に のっ"
	cont "た！"
	done

_GotOffBikeText::
	text "<PLAYER>は"
	line "@"
	text_ram wStringBuffer2
	text "から お"
	cont "りた。"
	done

_AskCutText::
	text "このきは"
	line "いあいぎりで"
	cont "きることが"
	cont "できる！"
	para "いあいぎりを"
	line "使う？"
	done

_CanCutText::
	text "このきは"
	line "いあいぎりで"
	cont "きることが"
	cont "できる！"
	done

_FoundItemText::
	text "<PLAYER>は"
	line "@"
	text_ram wStringBuffer3
	text "を"
	cont "見つけた！"
	done

_CantCarryItemText::
	text "しかし <PLAYER>は"
	line "これ以上"
	cont "もてない。"
	done

_WhitedOutText::
	text "<PLAYER>の てもち"
	line "は"
	cont "ぜんめつ した！"
	para "<PLAYER>は めのま"
	line "えが"
	cont "まっくらに"
	cont "なった！"
	done

_ItemfinderItemNearbyText::
	text "はんのう あり！"
	line "ちかくに"
	cont "道具がある"
	prompt

_ItemfinderNopeText::
	text "はんのう なし。"
	prompt

_PoisonFaintText::
	text_ram wStringBuffer3
	text_start
	line "は たおれた！"
	prompt

_PoisonWhiteoutText::
	text "<PLAYER>の てもち"
	line "は"
	cont "ぜんめつ した！"
	para "<PLAYER>は めのま"
	line "えが"
	cont "まっくらに"
	cont "なった！"
	prompt

_UseSweetScentText::
	text_ram wStringBuffer3
	text "は あま"
	line "いかおりをつかっ"
	cont "た！"
	done

_SweetScentNothingText::
	text "ここには なにも"
	line "いない みたいだ…"
	done

_SquirtbottleNothingText::
	text "<PLAYER>は水をかけ"
	line "た。"

	para "しかし なにも"
	line "おこらなかった…"
	done

_UseSacredAshText::
	text "<PLAYER>の ポケモ"
	line "ンは"
	cont "みんな 元気になっ"
	cont "た！"
	done

_AnEggCantHoldAnItemText::
	text "タマゴに 道具は"
	line "もたせられない。"
	prompt

_PackNoItemText::
	text "道具が"
	line "ありません。"
	done

_AskThrowAwayText::
	text "いくつ"
	line "すてますか？"
	done

_AskQuantityThrowAwayText::
	text "@"
	text_decimal wItemQuantityChange, 1, 2
	text "こ"
	line "@"
	text_ram wStringBuffer2
	text "すてます"
	cont "か？"
	done

_ThrewAwayText::
	text "を すてた。"
	line "@"
	text_ram wStringBuffer2
	text "。"
	prompt

_OakThisIsntTheTimeText::
	text "オーキド「<PLAYER>"
	line "！"
	cont "いまは そのときで"
	cont "は"
	cont "ないぞ！"
	prompt

_YouDontHaveAMonText::
	text "ポケモンが"
	line "いません！"
	prompt

_RegisteredItemText::
	text "を とうろくした。"
	line "@"
	text_ram wStringBuffer2
	text "。"
	prompt

_CantRegisterText::
	text "この 道具は"
	line "とうろく"
	cont "できません。"
	prompt

_AskItemMoveText::
	text "どこへ うごかす？"
	line "いどうする？"
	done

_PackEmptyText::
	text_start
	done

_YouCantUseItInABattleText::
	text "勝負 ちゅうは"
	line "つかえない。"
	prompt

_AreYouABoyOrAreYouAGirlText::
	text "きみは 男の子？"
	line "それとも 女の子？"
	done

Text_BattleEffectActivate::
	text "<USER>の"
	line "@"
	text_ram wStringBuffer2
	text_end

	text_end ; unreferenced

_BattleStatWentWayUpText::
	text_pause
	text "<SCROLL>ぐーんと"
	line "あがった！"
	prompt

_BattleStatWentUpText::
	text "あがった！"
	prompt

Text_BattleFoeEffectActivate::
	text "<TARGET>の"
	line "@"
	text_ram wStringBuffer2
	text_end

	text_end ; unreferenced

_BattleStatSharplyFellText::
	text_pause
	text "<SCROLL>がくっと"
	line "さがった！"
	prompt

_BattleStatFellText::
	text "さがった！"
	prompt

Text_BattleUser::
	text "<USER>@"
	text_end

_BattleMadeWhirlwindText::
	text_start
	line "かぜを おこした！"
	prompt

_BattleTookSunlightText::
	text_start
	line "光を あつめた！"
	prompt

_BattleLoweredHeadText::
	text_start
	line "頭を ひっこめた！"
	prompt

_BattleGlowingText::
	text_start
	line "光を はなった！"
	prompt

_BattleFlewText::
	text_start
	line "たかく とびあがっ"
	cont "た！"
	prompt

_BattleDugText::
	text_start
	line "あなを ほった！"
	prompt

_ActorNameText::
	text "<USER>@"
	text_end

_UsedMove1Text::
	text_start
	line "の @"
	text_end

_UsedMove2Text::
	text_start
	line "の @"
	text_end

_UsedInsteadText::
	text "かわりに"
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
	text "おや？"

	para "@"
	text_end

_BreedClearboxText::
	text_start
	done

_BreedEggHatchText::
	text_ram wStringBuffer1
	text "タマゴか"
	line "らかえった！@"
	sound_caught_mon
	text_promptbutton
	text_end

	text_end ; unreferenced

_BreedAskNicknameText::
	text "@"
	text_ram wStringBuffer1
	text_start
	line "にニックネームつけ"
	cont "る？"
	done

_LeftWithDayCareLadyText::
	text "そだてや"
	line "ばあさんに"
	cont "あずけている"
	cont "@"
	text_ram wBreedMon2Nickname
	text "。"
	done

_LeftWithDayCareManText::
	text "そだてや"
	line "じいさんに"
	cont "あずけている"
	cont "@"
	text_ram wBreedMon1Nickname
	text "。"
	done

_BreedBrimmingWithEnergyText::
	text "元気が"
	line "あふれてる。"
	prompt

_BreedNoInterestText::
	text "@"
	text_ram wStringBuffer1
	text_start
	line "には 興味がない。"
	prompt

_BreedAppearsToCareForText::
	text "きにして"
	line "いるみたい。"
	cont "@"
	text_ram wStringBuffer1
	text "。"
	prompt

_BreedFriendlyText::
	text "@"
	text_ram wStringBuffer1
	text_start
	line "と とっても"
	cont "なかよし。"
	prompt

_BreedShowsInterestText::
	text "@"
	text_ram wStringBuffer1
	text_start
	line "に 興味がある。"
	prompt

_EmptyMailboxText::
	text "メールは"
	line "ありません。"
	prompt

_MailClearedPutAwayText::
	text "なかみをけしたメー"
	line "ルを"
	cont "しまった。"
	prompt

_MailPackFullText::
	text "リュックがいっぱい"
	line "だ。"
	prompt

_MailMessageLostText::
	text "メールの なかみが"
	line "きえます。"
	cont "いいですか？"
	done

_MailAlreadyHoldingItemText::
	text "すでに 道具を"
	line "もって います。"
	prompt

_MailEggText::
	text "タマゴに メールは"
	prompt

_MailMovedFromBoxText::
	text "メールをボックス"
	line "から とりだした。"
	prompt

_YesPromptText:: ; unreferenced
	text "は"
	prompt

_NoPromptText:: ; unreferenced
	text "ナンバー"
	prompt

_AnimationTypeText:: ; unreferenced
	text_decimal wcf64, 1, 3
	text " @"
	text_ram wStringBuffer1
	text_start
	line "アニメタイプ @"
	text_ram wStringBuffer2
	text_end

	text_end ; unreferenced

_MonNumberText:: ; unreferenced
	text "ポケモン番号？"
	done

_WasSentToBillsPCText::
	text_ram wStringBuffer1
	text_start
	line "は マサキの"
	cont "パソコンに"
	cont "てんそう された。"
	prompt

_PCGottaHavePokemonText::
	text "ポケモンが"
	line "いないと"
	cont "電話 できません！"
	prompt

_PCWhatText::
	text "なにを しますか？"
	done

_PCMonHoldingMailText::
	text "メールを"
	line "もっている"
	cont "ポケモンが"
	cont "います。"
	para "さきに メールを"
	line "はずして"
	cont "ください。"
	prompt

_PCNoSingleMonText::
	text "ポケモンが 1ぴきも"
	line "いません！"
	prompt

_PCCantDepositLastMonText::
	text "最後の 1ぴきは"
	line "あずけられません！"
	prompt

_PCCantTakeText::
	text "これいじょうポケモ"
	line "ンを"
	cont "ひきとれません。"
	prompt

_ContestCaughtMonText::
	text "@"
	text_ram wStringBuffer1
	text "！"
	prompt

_ContestAskSwitchText::
	text "いれかえますか？"
	done

_ContestAlreadyCaughtText::
	text "すでに 1ぴき"
	line "@"
	text_ram wStringBuffer1
	text "つかまえ"
	cont "ています。"
	prompt

_ContestJudging_FirstPlaceText::
	text "むしとり"
	line "たいかいの"
	cont "優勝は @"
	text_pause
	text "……"

	para "@"
	text_ram wStringBuffer1
	text "の"
	line "@"
	text_ram wBugContestWinnerName
	text "！@"
	text_end

_ContestJudging_FirstPlaceScoreText::
	text_start

	para "優勝 スコアは"
	line "@"
	text_decimal wBugContestFirstPlaceScore, 2, 3
	text "てん！"
	prompt

_ContestJudging_SecondPlaceText::
	text "2いは"
	line "@"
	text_ram wBugContestWinnerName
	text "、"

	para "つかまえたのは"
	line "@"
	text_ram wStringBuffer1
	text "！@"
	text_end

_ContestJudging_SecondPlaceScoreText::
	text_start

	para "スコアは"
	line "@"
	text_decimal wBugContestSecondPlaceScore, 2, 3
	text "てん！"
	prompt

_ContestJudging_ThirdPlaceText::
	text "3いは"
	line "@"
	text_ram wBugContestWinnerName
	text "、"

	para "つかまえたのは"
	line "@"
	text_ram wStringBuffer1
	text "！@"
	text_end

_ContestJudging_ThirdPlaceScoreText::
	text_start

	para "スコアは"
	line "@"
	text_decimal wBugContestThirdPlaceScore, 2, 3
	text "てん！"
	prompt

_MagikarpGuruMeasureText::
	text "その コイキングを"
	line "はかってみよう。"

	para "…ふむ、おおきさは"
	line "@"
	text_ram wStringBuffer1
	text "。"
	prompt

_KarpGuruRecordText::
	text "げんざいの 記録"

	para "@"
	text_ram wStringBuffer1
	text "ほじしゃ"
	line ":@"
	text_ram wMagikarpRecordHoldersName
	text_promptbutton
	text_end

	text_end ; unreferenced

_LuckyNumberMatchPartyText::
	text "おめでとう！"

	para "てもちの"
	line "@"
	text_ram wStringBuffer1
	text "の"
	cont "アイディーが"
	cont "あたりました！"
	prompt

_LuckyNumberMatchPCText::
	text "おめでとう！"

	para "ボックスの"
	line "@"
	text_ram wStringBuffer1
	text "の"
	cont "アイディーが"
	cont "あたりました！"
	prompt

_CaughtAskNicknameText::
	text "この"
	line "@"
	text_ram wStringBuffer1
	text "に名前を"
	cont "つけますか？"
	done

_PokecenterPCCantUseText::
	text "ビーッ！"
	line "ポケモンが"
	cont "いないと"
	cont "つかえません"
	cont "よ！"
	prompt

_PlayersPCTurnOnText::
	text "<PLAYER>は パソコ"
	line "ンの"
	cont "スイッチを"
	cont "いれた。"
	prompt

_PlayersPCAskWhatDoText::
	text "なにを しますか？"
	done

_PlayersPCHowManyWithdrawText::
	text "いくつ"
	line "ひきだしますか？"
	done

_PlayersPCWithdrewItemsText::
	text "@"
	text_decimal wItemQuantityChange, 1, 2
	text_start
	line "こ @"
	text_ram wStringBuffer2
	text "。"
	prompt

_PlayersPCNoRoomWithdrawText::
	text "道具らんが"
	line "いっぱい です。"
	prompt

_PlayersPCNoItemsText::
	text "道具が"
	line "ありません！"
	prompt

_PlayersPCHowManyDepositText::
	text "いくつ"
	line "あずけますか？"
	done

_PlayersPCDepositItemsText::
	text "@"
	text_decimal wItemQuantityChange, 1, 2
	text_start
	line "こ @"
	text_ram wStringBuffer2
	text "。"
	prompt

_PlayersPCNoRoomDepositText::
	text "これいじょう"
	line "あずけられません。"
	prompt

_PokecenterPCTurnOnText::
	text "<PLAYER>は パソコ"
	line "ンの"
	cont "スイッチを"
	cont "いれた。"
	prompt

_PokecenterPCWhoseText::
	text "だれの パソコン？"
	done

_PokecenterBillsPCText::
	text "マサキの"
	line "パソコンと"
	cont "通信 しました。"
	para "ポケモン あずかり"
	line "システム きどう！"
	prompt

_PokecenterPlayersPCText::
	text "自分の パソコンと"
	line "通信 しました。"
	para "道具 あずかり"
	line "システム きどう！"
	prompt

_PokecenterOaksPCText::
	text "オーキド博士の"
	line "パソコンと 通信。"
	para "ずかん ひょうか"
	line "システム きどう！"
	prompt

_PokecenterPCOaksClosedText::
	text "……"
	line "通信をきりました…"
	done

_OakPCText1::
	text "ずかんを ひょうか"
	line "して"
	cont "もらいますか？"
	done

_OakPCText2::
	text "いまの ポケモンず"
	line "かん"
	cont "記録:"
	prompt

_OakPCText3::
	text "見つけた ポケモン:"
	line "@"
	text_ram wStringBuffer3
	text "ひき"
	cont "つかまえた"
	cont "ポケモン:"
	cont "@"
	text_ram wStringBuffer4
	text "ひき"

	para "オーキドの"
	line "ひょうか:"
	done

_OakRating01::
	text "草むらで"
	line "ポケモンを"
	cont "探して みよう！"
	done

_OakRating02::
	text "よし！ ボールの"
	line "つかいかたは もう"
	cont "わかった"
	cont "ようだな。"
	done

_OakRating03::
	text "だんだん"
	line "なれてきた。"
	cont "でも 完成までは"
	cont "まだまだ これ体。"
	done

_OakRating04::
	text "もっと ずかんを"
	line "あつめないとな。"

	para "いろんな"
	line "ポケモンを"
	cont "つかまえて こい！"
	done

_OakRating05::
	text "がんばっているのが"
	line "わかるぞ。"

	para "ずかんが ずいぶん"
	line "できあがって"
	cont "きたな。"
	done

_OakRating06::
	text "レベルアップだけで"
	line "なく"
	cont "進化の いしを"

	para "使って 進化する"
	line "ポケモンも"
	cont "いるぞ。"
	done

_OakRating07::
	text "つりざおは"
	line "もったか？"
	cont "つりで みつかる"
	cont "ポケモンも"
	cont "おおいぞ。"
	done

_OakRating08::
	text "すごいぞ！"
	line "あつめるのが"
	cont "すき なんだな！"
	done

_OakRating09::
	text "きまった"
	line "時間たいに"
	cont "しか でない"
	cont "ポケモンも"
	cont "いるぞ。"
	done

_OakRating10::
	text "ずかんが"
	line "じゅうじつ"
	cont "してきた。"
	cont "がんばれ！"
	done

_OakRating11::
	text "かんしん したぞ。"
	line "つかまえるだけでな"
	cont "く"
	cont "進化も させている"
	cont "な"
	done

_OakRating12::
	text "ガンテツにはあった"
	line "か？"
	cont "とくせい ボールが"
	cont "やくだつ はずだ。"
	done

_OakRating13::
	text "おお！ まえの"
	line "研究 より"
	cont "おおく"
	cont "見つけたな！"
	done

_OakRating14::
	text "友達と 交換は"
	line "して いるか？"

	para "一人では ぜんぶ"
	line "あつめにくい"
	cont "からな！"
	done

_OakRating15::
	text "おお！ 200ひき"
	line "とっぱ"
	cont "この ずかんは"
	cont "すばらしい ぞ！"
	done

_OakRating16::
	text "こんなに たくさん"
	line "見つける とは！"

	para "研究の おおきな"
	line "たすけに なるぞ！"
	done

_OakRating17::
	text "たいした ものだ！"
	line "きみは もう 博士に"
	cont "なれる レベルだ！"
	done

_OakRating18::
	text "すごい ずかんだ！"
	line "もう プロの"
	cont "研究しゃ だな！"
	done

_OakRating19::
	text "おおお！"
	line "かんぺきな"
	cont "ポケモン"
	cont "ずかんだ！"

	para "わしの ゆめが"
	line "かなった"
	cont "おめでとう！"
	done

_OakPCText4::
	text "オーキド博士の"
	line "パソコンをきりまし"
	cont "た。"
	done

_TrainerRankingExplanationText:: ; unreferenced
	text "3種類の トレーナー"
	line "ランキング！"

	para "いま おくった"
	line "記録が"
	cont "ランクイン"
	cont "するかも？！"

	para ""
	done

_TrainerRankingNoDataText:: ; unreferenced
	text "ランキング"
	line "データが。"

	para "通信 して"
	line "しゅとくしてくださ"
	cont "い。"

	para ""
	done

_MemoryGameYeahText::
	text "、やったね！"
	done

_MemoryGameDarnText::
	text "くそっ…"
	done

_StartMenuContestEndText::
	text "むしとり"
	line "たいかいを？"
	done

_ItemsTossOutHowManyText::
	text "いくつ"
	line "すてますか？"
	cont "@"
	text_ram wStringBuffer2
	text "？"
	done

_ItemsThrowAwayText::
	text "@"
	text_decimal wItemQuantityChange, 1, 2
	text "こ"
	line "@"
	text_ram wStringBuffer2
	text "すてます"
	cont "か？"
	done

_ItemsDiscardedText::
	text "を すてた。"
	line "@"
	text_ram wStringBuffer1
	text "。"
	prompt

_ItemsTooImportantText::
	text "それは大事なも"
	line "のだ。"
	cont "すてることはできな"
	cont "い！"
	prompt

_ItemsOakWarningText::
	text "オーキド「<PLAYER>"
	line "！"
	cont "いまは そのときで"
	cont "は"
	cont "ないぞ！"
	done

_PokemonSwapItemText::
	text "@"
	text_ram wMonOrItemNameBuffer
	text "から"
	line "あずかった @"
	text_ram wStringBuffer1
	text "、"

	para "かわりに もたせた"
	line "@"
	text_ram wStringBuffer2
	text "。"
	prompt

_PokemonHoldItemText::
	text "@"
	text_ram wMonOrItemNameBuffer
	text_start
	line "に もたせた @"
	text_ram wStringBuffer2
	text "。"
	prompt

_PokemonRemoveMailText::
	text "さきに メールを"
	line "はずして"
	cont "ください。"
	prompt

_PokemonNotHoldingText::
	text_ram wMonOrItemNameBuffer
	text_start
	line "は 道具を"
	prompt

_ItemStorageFullText::
	text "これいじょう"
	line "道具を"
	cont "もてません。"
	prompt

_PokemonTookItemText::
	text "@"
	text_ram wMonOrItemNameBuffer
	text "から"
	line "あずかった @"
	text_ram wStringBuffer1
	text "。"
	prompt

_PokemonAskSwapItemText::
	text_ram wMonOrItemNameBuffer
	text_start
	line "は すでに"

	para "@"
	text_ram wStringBuffer1
	text "。"
	line "とりかえますか？"
	done

_ItemCantHeldText::
	text "この 道具は"
	line "もたせられません。"
	prompt

_MailLoseMessageText::
	text "メールの なかみが"
	line "きえます。"
	cont "いいですか？"
	done

_MailDetachedText::
	text "@"
	text_ram wStringBuffer1
	text "から"
	line "メールを"
	cont "はずした。"
	prompt

_MailNoSpaceText::
	text "はずした メールを"
	line "しまうスペースがな"
	cont "い。"
	prompt

_MailAskSendToPCText::
	text "はずした メールを"
	line "パソコンに"
	cont "おくる？"
	done

_MailboxFullText::
	text "パソコンの メール"
	line "ボックスがいっぱい"
	cont "だ。"
	prompt

_MailSentToPCText::
	text "メールをパソコンに"
	line "おくりました。"
	prompt

_PokemonNotEnoughHPText::
	text "体力が たりない！"
	prompt

_MayRegisterItemText::
	text "リュックの 道具は"
	line "セレクトボタンに"

	para "とうろく して"
	line "つ変えるぞ！"
	done

_OakText1::
	text "やあ！またせたな！"

	para "ポケモンの 世界へ"
	line "ようこそ！"

	para "わしの 名前は"
	line "オーキドじゃ。"

	para "みんなからは"
	line "ポケモン博士と"
	prompt

_OakText2::
	text "この 世界には"
	line "ポケモンとよばれる"
	para "生き物が いる！@"
	text_end

_OakText3::
	text_promptbutton
	text_end

	text_end ; unreferenced

_OakText4::
	text "人と ポケモンは"
	line "助け合って暮らす。"

	para "遊ぶ ものも いれば"
	line "勝負を するものも"
	para "いる。"
	prompt

_OakText5::
	text "じゃが ポケモンに"
	line "ついては まだまだ"
	para "わからない ことが"

	para "たくさん ある。"
	line "なぞがいっぱいだ。"

	para "だから わしは 毎日"
	line "研究 しておる。"
	prompt
