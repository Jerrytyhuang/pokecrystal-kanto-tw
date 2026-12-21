_NoPhotoText::
	text "おや とらないのかい？"
	line "また きてね！"
	done

_EggPhotoText::
	text "タマゴ？ わしのうでが"
	line "なきますぞ…"
	done

_NameRaterHelloText::
	text "はいはい！ わしは"
	line "せいめいはんだんしじゃ"

	para "ポケモンの なまえを"
	line "うらなって おる。"

	para "なまえを うらなって"
	line "ほしいかの？"
	done

_NameRaterWhichMonText::
	text "どの ポケモンの"
	line "なまえを みるかの？"
	prompt

_NameRaterBetterNameText::
	text "ふむ… @"
	text_ram wStringBuffer1
	text "……"
	line "なかなか いいなまえ。"

	para "じゃが もっと いい"
	line "なまえに するか？"

	para "もっと いい なまえを"
	line "つけて あげようか？"
	done

_NameRaterWhatNameText::
	text "よし！ どんな なまえに"
	line "するかの？"
	prompt

_NameRaterFinishedText::
	text "まえより ずっと"
	line "いい なまえじゃ！"

	para "よく やったな！"
	done

_NameRaterComeAgainText::
	text "そうか。また いつでも"
	line "くるが よい。"
	done

_NameRaterPerfectNameText::
	text "ふむ… @"
	text_ram wStringBuffer1
	text "？"
	line "すばらしい なまえじゃ"
	cont "カンペキ じゃぞ。"

	para "これからも だいじに"
	line "@"
	text_ram wStringBuffer1
	text "して やるんじゃよ。"
	done

_NameRaterEggText::
	text "おや… これは"
	line "タマゴ じゃな。"
	done

_NameRaterSameNameText::
	text "まえと おなじに"
	line "みえるが "

	para "あたらしい なまえの"
	line "ほうが いいな！"

	para "よく やったな！"
	done

_NameRaterNamedText::
	text "よし！ このポケモンは"
	line "いまから"
	cont "@"
	text_ram wStringBuffer1
	text "と よぶがよい。"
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
	cont "けいけんちをもらった！"
	prompt

_ExpPointsText::
	; BUG: Five-digit experience gain is printed incorrectly (see docs/bugs_and_glitches.md)
	text_start
	line "@"
	text_decimal wStringBuffer2, 2, 4
	text "けいけんちをもらった！"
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
	text "あいてが よわってる！"
	line "チャンスだ！ @"
	text_end

_BattleMonNicknameText::
	text_ram wBattleMonNickname
	text "！"
	done

_BattleMonNickCommaText::
	text_ram wBattleMonNickname
	text " @"
	text_end

_ThatsEnoughComeBackText::
	text_start
	line "もう いい！ もどれ！@"
	text_end

_OKComeBackText::
	text_start
	line "よし！ もどれ！@"
	text_end

_GoodComeBackText::
	text_start
	line "よくやった！ もどれ！@"
	text_end

_ComeBackText::
	text_start
	line "もどれ！"
	done

_BootedTMText::
	text "わざマシンをきどうした"
	prompt

_BootedHMText::
	text "ひでんマシンを きどう"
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
	cont "と あいしょうが わるい"
	para "おぼえられません！"
	line "@"
	text_ram wStringBuffer2
	text "。"
	prompt

_NoRoomTMHMText::
	text "もう これいじょう"
	line "@"
	text_ram wStringBuffer1
	text "は もてません。"
	prompt

_ReceivedTMHMText::
	text "を てにいれた！"
	line "@"
	text_ram wStringBuffer1
	text "！"
	prompt

_MysteryGiftCanceledText::
	text "つうしんをやめました。"
	prompt

_MysteryGiftCommErrorText::
	text "つうしん エラーです。"
	prompt

_RetrieveMysteryGiftText::
	text "ポケモンセンターで"
	line "プレゼントをうけとって"
	prompt

_YourFriendIsNotReadyText::
	text "ともだちの じゅんびちゅう"
	prompt

_MysteryGiftFiveADayText::
	text "ごめんね。1にちに"
	line "5つまで なんだ。"
	prompt

_MysteryGiftOneADayText::
	text "ごめんね。おなじひとと"
	line "1にち 1かいまで。"
	cont "。"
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
	text "へ おくった！"
	prompt

_NameCardReceivedCardText::
	text "@"
	text_ram wMysteryGiftCardHolderName
	text_start
	line "の カードを もらった。"
	prompt

_NameCardListedCardText::
	text_ram wMysteryGiftCardHolderName
	text "の カードは"
	line "だい @"
	text_decimal wTextDecimalByte, 1, 2
	text "ごうに とうろく。"
	prompt

_NameCardNotRegisteredCardText::
	text "とうろく できません。"
	prompt

_NameCardLinkCancelledText::
	text "つうしんをやめました。"
	prompt

_NameCardLinkCommErrorText::
	text "つうしん エラーです。"
	prompt

_BadgeRequiredText::
	text "だめ！ あたらしい"
	line "バッジが ひつようだ。"
	prompt

_CantUseItemText::
	text "ここでは つかえない。"
	prompt

_UseCutText::
	text_ram wStringBuffer2
	text_start
	line "いあいぎりをつかった！"
	prompt

_CutNothingText::
	text "ここでは きるものが"
	line "ありません。"
	prompt

_BlindingFlashText::
	text "まぶしい ひかりが"
	line "あたりを てらす！@"
	text_promptbutton
	text_end
	text_end ; unreferenced

_UsedSurfText::
	text_ram wStringBuffer2
	text "は なみのりを"
	line "つかった！"
	done

_CantSurfText::
	text "ここでは なみのりは"
	line "できません。"
	prompt

_AlreadySurfingText::
	text "もう なみのり"
	line "して います。"
	prompt

_AskSurfText::
	text "おだやかな みなもだ。"
	line "なみのりを つかう？"
	done

_UseWaterfallText::
	text_ram wStringBuffer2
	text "は たきのぼりを"
	line "つかった！"
	done

_HugeWaterfallText::
	text "うわぁ "
	line "おおきな たきだ。"
	done

_AskWaterfallText::
	text "たきのぼりを つかう？"
	done

_UseDigText::
	text_ram wStringBuffer2
	text "は あなをほるを"
	line "つかった！"
	done

_UseEscapeRopeText::
	text "<PLAYER>は"
	line "あなぬけのヒモをつかう"
	done

_CantUseDigText::
	text "ここでは"
	line "つかえません。"
	done

_TeleportReturnText::
	text "さいごの ポケモン"
	line "センターへ もどる。"
	done

_CantUseTeleportText::
	text "ここでは"
	line "つかえません。"
	para ""
	done

_AlreadyUsingStrengthText::
	text "すでに かいりきを"
	line "つかって います。"
	prompt

_UseStrengthText::
	text_ram wStringBuffer2
	text "は かいりきを"
	line "つかった！"
	done

_MoveBoulderText::
	text_ram wStringBuffer1
	text "いわを おすことが"
	line "できるように なった！"
	prompt

_AskStrengthText::
	text "ポケモンなら いわを"
	line "おせる かも。"
	para "かいりきを つかう？"
	done

_BouldersMoveText::
	text "いまなら いわを"
	line "おせるぞ！"
	done

_BouldersMayMoveText::
	text "ポケモンなら いわを"
	line "おせる かも。"
	done

_UseWhirlpoolText::
	text_ram wStringBuffer2
	text "は うずしおを"
	line "つかった！"
	prompt

_MayPassWhirlpoolText::
	text "すごい うずしおだ！"
	para "ポケモンなら"
	line "こえられる かも。"
	done

_AskWhirlpoolText::
	text "うずしおが じゃまだ。"
	para "うずしおを つかう？"
	done

_UseHeadbuttText::
	text_ram wStringBuffer2
	text "は ずつきを"
	line "つかった！"
	prompt

_HeadbuttNothingText::
	text "なにも いない…"
	done

_AskHeadbuttText::
	text "このきに ポケモンが"
	line "いるかも しれない。"
	para "ずつきを つかう？"
	done

_UseRockSmashText::
	text_ram wStringBuffer2
	text "は いわくだきを"
	line "つかった！"
	prompt

_MaySmashText::
	text "ポケモンなら いわを"
	line "くだく かも。"
	done

_AskRockSmashText::
	text "この いわ "
	line "くだけ そうだ。"
	para "いわくだきを つかう？"
	done

_RodBiteText::
	text "おっ！"
	line "ポケモンが つれた！"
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
	text "<PLAYER>は のった。"
	line "@"
	text_ram wStringBuffer2
	text "。"
	done

_GotOffBikeText::
	text "<PLAYER>は おりた。"
	line "@"
	text_ram wStringBuffer2
	text "。"
	done

_AskCutText::
	text "このきは いあいぎりで"
	line "きることが できる！"
	para "いあいぎりを つかう？"
	done

_CanCutText::
	text "このきは いあいぎりで"
	line "きることが できる！"
	done

_FoundItemText::
	text "<PLAYER>は"
	line "@"
	text_ram wStringBuffer3
	text "！"
	done

_CantCarryItemText::
	text "しかし <PLAYER>は"
	line "これいじょう もてない。"
	done

_WhitedOutText::
	text "<PLAYER>の てもちは"
	line "ぜんめつ した！"
	para "<PLAYER>は めのまえが"
	line "まっくらに なった！"
	done

_ItemfinderItemNearbyText::
	text "はんのう あり！"
	line "ちかくに どうぐがある"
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
	text "<PLAYER>の てもちは"
	line "ぜんめつ した！"
	para "<PLAYER>は めのまえが"
	line "まっくらに なった！"
	prompt

_UseSweetScentText::
	text_ram wStringBuffer3
	text "は あまいかおりを"
	line "つかった！"
	done

_SweetScentNothingText::
	text "ここには なにも"
	line "いない みたいだ…"
	done

_SquirtbottleNothingText::
	text "<PLAYER>はみずをかけた"
	line "。"

	para "しかし なにも"
	line "おこらなかった…"
	done

_UseSacredAshText::
	text "<PLAYER>の ポケモンは"
	line "みんな げんきになった！"
	done

_AnEggCantHoldAnItemText::
	text "タマゴに どうぐは"
	line "もたせられない。"
	prompt

_PackNoItemText::
	text "どうぐが ありません。"
	done

_AskThrowAwayText::
	text "いくつ すてますか？"
	done

_AskQuantityThrowAwayText::
	text "@"
	text_decimal wItemQuantityChange, 1, 2
	text "こ"
	line "@"
	text_ram wStringBuffer2
	text "すてますか？"
	done

_ThrewAwayText::
	text "を すてた。"
	line "@"
	text_ram wStringBuffer2
	text "。"
	prompt

_OakThisIsntTheTimeText::
	text "オーキド「<PLAYER>！"
	line "いまは そのときでは"
	cont "ないぞ！"
	prompt

_YouDontHaveAMonText::
	text "ポケモンが いません！"
	prompt

_RegisteredItemText::
	text "を とうろくした。"
	line "@"
	text_ram wStringBuffer2
	text "。"
	prompt

_CantRegisterText::
	text "この どうぐは"
	line "とうろく できません。"
	prompt

_AskItemMoveText::
	text "どこへ うごかす？"
	line "いどうする？"
	done

_PackEmptyText::
	text_start
	done

_YouCantUseItInABattleText::
	text "しょうぶ ちゅうは"
	line "つかえない。"
	prompt

_AreYouABoyOrAreYouAGirlText::
	text "きみは おとこのこ？"
	line "それとも おんなのこ？"
	done

Text_BattleEffectActivate::
	text "<USER>の"
	line "@"
	text_ram wStringBuffer2
	text_end

	text_end ; unreferenced

_BattleStatWentWayUpText::
	text_pause
	text "<SCROLL>ぐーんと あがった！"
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
	text "<SCROLL>がくっと さがった！"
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
	line "ひかりを あつめた！"
	prompt

_BattleLoweredHeadText::
	text_start
	line "あたまを ひっこめた！"
	prompt

_BattleGlowingText::
	text_start
	line "ひかりを はなった！"
	prompt

_BattleFlewText::
	text_start
	line "たかく とびあがった！"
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
	text "タマゴから"
	line "かえった！ @"
	sound_caught_mon
	text_promptbutton
	text_end

	text_end ; unreferenced

_BreedAskNicknameText::
	text "@"
	text_ram wStringBuffer1
	text_start
	line "にニックネームつける？"
	done

_LeftWithDayCareLadyText::
	text "そだてや ばあさんに"
	line "あずけている"
	cont "@"
	text_ram wBreedMon2Nickname
	text "。"
	done

_LeftWithDayCareManText::
	text "そだてや じいさんに"
	line "あずけている"
	cont "@"
	text_ram wBreedMon1Nickname
	text "。"
	done

_BreedBrimmingWithEnergyText::
	text "げんきが あふれてる。"
	prompt

_BreedNoInterestText::
	text "@"
	text_ram wStringBuffer1
	text_start
	line "には きょうみがない。"
	prompt

_BreedAppearsToCareForText::
	text "きにして いるみたい。"
	line "@"
	text_ram wStringBuffer1
	text "。"
	prompt

_BreedFriendlyText::
	text "@"
	text_ram wStringBuffer1
	text_start
	line "と とっても なかよし。"
	prompt

_BreedShowsInterestText::
	text "@"
	text_ram wStringBuffer1
	text_start
	line "に きょうみがある。"
	prompt

_EmptyMailboxText::
	text "メールは"
	line "ありません。"
	prompt

_MailClearedPutAwayText::
	text "なかみをけしたメールを"
	line "しまった。"
	prompt

_MailPackFullText::
	text "リュックがいっぱいだ。"
	prompt

_MailMessageLostText::
	text "メールの なかみが"
	line "きえます。いいですか？"
	done

_MailAlreadyHoldingItemText::
	text "すでに どうぐを"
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
	text "ポケモンばんごう？"
	done

_WasSentToBillsPCText::
	text_ram wStringBuffer1
	text_start
	line "は マサキの パソコンに"
	cont "てんそう された。"
	prompt

_PCGottaHavePokemonText::
	text "ポケモンが いないと"
	line "でんわ できません！"
	prompt

_PCWhatText::
	text "なにを しますか？"
	done

_PCMonHoldingMailText::
	text "メールを もっている"
	line "ポケモンが います。"
	para "さきに メールを"
	line "はずして ください。"
	prompt

_PCNoSingleMonText::
	text "ポケモンが 1ぴきも"
	line "いません！"
	prompt

_PCCantDepositLastMonText::
	text "さいごの 1ぴきは"
	line "あずけられません！"
	prompt

_PCCantTakeText::
	text "これいじょうポケモンを"
	line "ひきとれません。"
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
	text "つかまえて います。"
	prompt

_ContestJudging_FirstPlaceText::
	text "むしとり たいかいの"
	line "ゆうしょうは @"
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

	para "ゆうしょう スコアは"
	line "@"
	text_decimal wBugContestFirstPlaceScore, 2, 3
	text "てん！"
	prompt

_ContestJudging_SecondPlaceText::
	text "2いは"
	line "@"
	text_ram wBugContestWinnerName
	text " "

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
	text " "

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

	para "…ふむ おおきさは"
	line "@"
	text_ram wStringBuffer1
	text "。"
	prompt

_KarpGuruRecordText::
	text "げんざいの きろく"

	para "@"
	text_ram wStringBuffer1
	text " ほじしゃ："
	line "@"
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
	cont "アイディーが あたりました！"
	prompt

_LuckyNumberMatchPCText::
	text "おめでとう！"

	para "ボックスの"
	line "@"
	text_ram wStringBuffer1
	text "の"
	cont "アイディーが あたりました！"
	prompt

_CaughtAskNicknameText::
	text "この"
	line "@"
	text_ram wStringBuffer1
	text "になまえをつけますか？"
	done

_PokecenterPCCantUseText::
	text "ビーッ！ ポケモンが"
	line "いないと つかえません"
	cont "よ！"
	prompt

_PlayersPCTurnOnText::
	text "<PLAYER>は パソコンの"
	line "スイッチを いれた。"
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
	text "どうぐらんが"
	line "いっぱい です。"
	prompt

_PlayersPCNoItemsText::
	text "どうぐが ありません！"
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
	text "<PLAYER>は パソコンの"
	line "スイッチを いれた。"
	prompt

_PokecenterPCWhoseText::
	text "だれの パソコン？"
	done

_PokecenterBillsPCText::
	text "マサキの パソコンと"
	line "つうしん しました。"
	para "ポケモン あずかり"
	line "システム きどう！"
	prompt

_PokecenterPlayersPCText::
	text "じぶんの パソコンと"
	line "つうしん しました。"
	para "どうぐ あずかり"
	line "システム きどう！"
	prompt

_PokecenterOaksPCText::
	text "オーキドはかせの"
	line "パソコンと つうしん。"
	para "ずかん ひょうか"
	line "システム きどう！"
	prompt

_PokecenterPCOaksClosedText::
	text "……"
	line "つうしんをきりました…"
	done

_OakPCText1::
	text "ずかんを ひょうか"
	line "して もらいますか？"
	done

_OakPCText2::
	text "いまの ポケモンずかん"
	line "きろく："
	prompt

_OakPCText3::
	text "みつけた ポケモン："
	line "@"
	text_ram wStringBuffer3
	text "ひき"
	cont "つかまえた ポケモン："
	line "@"
	text_ram wStringBuffer4
	text "ひき"

	para "オーキドの ひょうか："
	done

_OakRating01::
	text "くさむらで ポケモンを"
	line "さがして みよう！"
	done

_OakRating02::
	text "よし！ ボールの"
	line "つかいかたは もう"
	cont "わかった ようだな。"
	done

_OakRating03::
	text "だんだん なれてきた。"
	line "でも かんせいまでは"
	cont "まだまだ これからだ。"
	done

_OakRating04::
	text "もっと ずかんを"
	line "あつめないとな。"

	para "いろんな ポケモンを"
	line "つかまえて こい！"
	done

_OakRating05::
	text "がんばっているのが"
	line "わかるぞ。"

	para "ずかんが ずいぶん"
	line "できあがって きたな。"
	done

_OakRating06::
	text "レベルアップだけでなく"
	line "しんかの いしを"

	para "つかって しんかする"
	line "ポケモンも いるぞ。"
	done

_OakRating07::
	text "つりざおは もったか？"
	line "つりで みつかる"
	cont "ポケモンも おおいぞ。"
	done

_OakRating08::
	text "すごいぞ！あつめるのが"
	line "すき なんだな！"
	done

_OakRating09::
	text "きまった じかんたいに"
	line "しか でない ポケモンも"
	cont "いるぞ。"
	done

_OakRating10::
	text "ずかんが じゅうじつ"
	line "してきた。がんばれ！"
	done

_OakRating11::
	text "かんしん したぞ。"
	line "つかまえるだけでなく"
	cont "しんかも させているな"
	done

_OakRating12::
	text "ガンテツにはあったか？"
	line "とくせい ボールが"
	cont "やくだつ はずだ。"
	done

_OakRating13::
	text "おお！ まえの"
	line "けんきゅう より"
	cont "おおく みつけたな！"
	done

_OakRating14::
	text "ともだちと こうかんは"
	line "して いるか？"

	para "ひとりでは ぜんぶ"
	line "あつめにくい からな！"
	done

_OakRating15::
	text "おお！ 200ひき とっぱ"
	line "この ずかんは"
	cont "すばらしい ぞ！"
	done

_OakRating16::
	text "こんなに たくさん"
	line "みつける とは！"

	para "けんきゅうの おおきな"
	line "たすけに なるぞ！"
	done

_OakRating17::
	text "たいした ものだ！"
	line "きみは もう はかせに"
	cont "なれる レベルだ！"
	done

_OakRating18::
	text "すごい ずかんだ！"
	line "もう プロの"
	cont "けんきゅうしゃ だな！"
	done

_OakRating19::
	text "おおお！ かんぺきな"
	line "ポケモン ずかんだ！"

	para "わしの ゆめが かなった"
	line "おめでとう！"
	done

_OakPCText4::
	text "オーキドはかせの"
	line "パソコンをきりました。"
	done

_TrainerRankingExplanationText:: ; unreferenced
	text "3しゅるいの トレーナー"
	line "ランキング！"

	para "いま おくった きろくが"
	line "ランクイン するかも？"
	cont "！"

	para ""
	done

_TrainerRankingNoDataText:: ; unreferenced
	text "ランキング データが"
	line "。"

	para "つうしん して"
	line "しゅとくしてください。"

	para ""
	done

_MemoryGameYeahText::
	text " やったね！"
	done

_MemoryGameDarnText::
	text "くそっ…"
	done

_StartMenuContestEndText::
	text "むしとり たいかいを"
	line "？"
	done

_ItemsTossOutHowManyText::
	text "いくつ すてますか？"
	line "@"
	text_ram wStringBuffer2
	text "？"
	done

_ItemsThrowAwayText::
	text "@"
	text_decimal wItemQuantityChange, 1, 2
	text "こ"
	line "@"
	text_ram wStringBuffer2
	text "すてますか？"
	done

_ItemsDiscardedText::
	text "を すてた。"
	line "@"
	text_ram wStringBuffer1
	text "。"
	prompt

_ItemsTooImportantText::
	text "それはだいじなものだ。"
	line "すてることはできない！"
	prompt

_ItemsOakWarningText::
	text "オーキド「<PLAYER>！"
	line "いまは そのときでは"
	cont "ないぞ！"
	done

_PokemonSwapItemText::
	text "@"
	text_ram wMonOrItemNameBuffer
	text "から"
	line "あずかった @"
	text_ram wStringBuffer1
	text " "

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
	line "はずして ください。"
	prompt

_PokemonNotHoldingText::
	text_ram wMonOrItemNameBuffer
	text_start
	line "は どうぐを"
	prompt

_ItemStorageFullText::
	text "これいじょう どうぐを"
	line "もてません。"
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
	text "この どうぐは"
	line "もたせられません。"
	prompt

_MailLoseMessageText::
	text "メールの なかみが"
	line "きえます。いいですか？"
	done

_MailDetachedText::
	text "@"
	text_ram wStringBuffer1
	text "から"
	line "メールを はずした。"
	prompt

_MailNoSpaceText::
	text "はずした メールを"
	line "しまうスペースがない。"
	prompt

_MailAskSendToPCText::
	text "はずした メールを"
	line "パソコンに おくる？"
	done

_MailboxFullText::
	text "パソコンの メール"
	line "ボックスがいっぱいだ。"
	prompt

_MailSentToPCText::
	text "メールを パソコンに"
	line "おくりました。"
	prompt

_PokemonNotEnoughHPText::
	text "たいりょくが たりない！"
	prompt

_MayRegisterItemText::
	text "リュックの どうぐは"
	line "セレクトボタンに"

	para "とうろく して"
	line "つかえるぞ！"
	done

_OakText1::
	text "やあ！ またせたな！"

	para "ポケモンの せかいへ"
	line "ようこそ！"

	para "わしの なまえは"

	para "オーキド。みんなからは"
	line "ポケモンはかせ と"
	prompt

_OakText2::
	text "この せかいには"
	line "ポケモンと よばれる"
	para "いきものが いる！@"
	text_end

_OakText3::
	text_promptbutton
	text_end

	text_end ; unreferenced

_OakText4::
	text "ひとと ポケモンは"
	line "たすけあって くらす。"

	para "あそぶ ものも いれば"
	line "しょうぶを するものも"
	para "いる。"
	prompt

_OakText5::
	text "じゃが ポケモンに"
	line "ついては まだまだ"
	para "わからない ことが"

	para "たくさん あるのじゃ。"
	line "なぞが いっぱいだ。"

	para "だから わしは まいにち"
	line "けんきゅう しておる。"
	prompt
