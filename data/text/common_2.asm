_NoPhotoText::
	text "おやとらないのか"
	line "い？またきてね！"
	done

_EggPhotoText::
	text "タマゴ？わしのうで"
	line "がなきますぞ…"
	done

_NameRaterHelloText::
	text "はいはい！わしは"
	line "せいめいはんだん"
	cont "しじゃ"

	para "<POKEMON>の名前を"
	line "うらな<TM>おる。"

	para "名前をうらな<TM>ほ"
	line "しいかの？"
	done

_NameRaterWhichMonText::
	text "どの<POKEMON>の"
	line "なまえをみるかの？"
	prompt

_NameRaterBetterNameText::
	text "ふむ…@"
	text_ram wStringBuffer1
	text "<……>なかなかいいな"
	line "まえ。"

	para "じゃがもっといいな"
	line "まえにするか？"

	para "もっといい名前を"
	line "つけてあげようか？"
	done

_NameRaterWhatNameText::
	text "よし！どんな名前に"
	line "するかの？"
	prompt

_NameRaterFinishedText::
	text "まえよりずっと"
	line "いいなまえじゃ！"

	para "よくや<KOUGEKI>な！"
	done

_NameRaterComeAgainText::
	text "そうか。またいつで"
	line "もくるがよい。"
	done

_NameRaterPerfectNameText::
	text "ふむ…@"
	text_ram wStringBuffer1
	text "？素晴らしいな"
	line "まえじゃカンペキ"
	cont "じゃぞ。"

	para "これからも大事に@"
	text_ram wStringBuffer1
	text "してやるんじゃよ。"
	done

_NameRaterEggText::
	text "おや…これはタマゴ"
	line "じゃな。"
	done

_NameRaterSameNameText::
	text "まえとおなじに"
	line "みえるが"

	para "新しい名前のほうが"
	line "いいな！"

	para "よくや<KOUGEKI>な！"
	done

_NameRaterNamedText::
	text "よし！この<POKEMON>"
	line "はいまから@"
	text_ram wStringBuffer1
	text "とよぶがよい。"
	prompt

Text_Gained::
	text_ram wStringBuffer1
	text "は@"
	text_end

_BoostedExpPointsText::
	; BUG: Five-digit experience gain is printed incorrectly (see docs/bugs_and_glitches.md)
	text_start
	line "おおめに@"
	text_decimal wStringBuffer2, 2, 4
	text_start
	cont "経験値をもら<KOUGEKI>！"
	prompt

_ExpPointsText::
	; BUG: Five-digit experience gain is printed incorrectly (see docs/bugs_and_glitches.md)
	text_start
	line "@"
	text_decimal wStringBuffer2, 2, 4
	text "経験値をもら<KOUGEKI>！"
	prompt

_GoMonText::
	text "ゆけっ！@"
	text_end

_DoItMonText::
	text "がんばれ！@"
	text_end

_GoForItMonText::
	text "いけっ！@"
	text_end

_YourFoesWeakGetmMonText::
	text "相手がよわ<TM>る！"
	line "チャンスだ！@"
	text_end

_BattleMonNicknameText::
	text_ram wBattleMonNickname
	text "！"
	done

_BattleMonNickCommaText::
	text_ram wBattleMonNickname
	text "@"
	text_end

_ThatsEnoughComeBackText::
	text_start
	line "もういい！もどれ！@"
	text_end

_OKComeBackText::
	text_start
	line "よし！もどれ！@"
	text_end

_GoodComeBackText::
	text_start
	line "よくや<KOUGEKI>！"
	line "もどれ！@"
	text_end

_ComeBackText::
	text_start
	line "もどれ！"
	done

_BootedTMText::
	text "わざマシンをきど"
	line "うした"
	prompt

_BootedHMText::
	text "ひでんマシンを"
	line "きどう"
	prompt

_ContainedMoveText::
	text "中には@"
	text_ram wStringBuffer2
	text "。"
	para "を@"
	text_ram wStringBuffer2
	text_start
	line "おぼえさせますか？"
	done

_TMHMNotCompatibleText::
	text_ram wStringBuffer2
	text_start
	line "は@"
	text_ram wStringBuffer1
	text_start
	cont "とあいしょうが悪い"
	para "おぼえられません！@"
	text_ram wStringBuffer2
	text "。"
	prompt

_NoRoomTMHMText::
	text "もうこれ以上@"
	text_ram wStringBuffer1
	text "はもてません。"
	prompt

_ReceivedTMHMText::
	text "を手に入れた！@"
	text_ram wStringBuffer1
	text "！"
	prompt

_MysteryGiftCanceledText::
	text "通信をやめました。"
	prompt

_MysteryGiftCommErrorText::
	text "通信エラーです。"
	prompt

_RetrieveMysteryGiftText::
	text "<POKEMON>センターで"
	line "プレゼントをうけ"
	cont "と<TM>"
	prompt

_YourFriendIsNotReadyText::
	text "友達の準備ちゅう"
	prompt

_MysteryGiftFiveADayText::
	text "ごめんね。1にちに"
	line "5つまでなんだ。"
	prompt

_MysteryGiftOneADayText::
	text "ごめんね。おな"
	line "じひとと1にち1か"
	cont "いまで。"
	prompt

_MysteryGiftSentText::
	text_ram wMysteryGiftPartnerName
	text "が@"
	text_ram wStringBuffer1
	text "。"
	prompt

_MysteryGiftSentHomeText::
	text_ram wMysteryGiftPartnerName
	text "から@"
	text_ram wStringBuffer1
	text_start
	cont "を@"
	text_ram wMysteryGiftPlayerName
	text "へおく<KOUGEKI>！"
	prompt

_NameCardReceivedCardText::
	text "@"
	text_ram wMysteryGiftCardHolderName
	text_start
	line "のカードをも"
	line "ら<KOUGEKI>。"
	prompt

_NameCardListedCardText::
	text_ram wMysteryGiftCardHolderName
	text "のカードはだい@"
	text_decimal wTextDecimalByte, 1, 2
	text "ごうにとうろく。"
	prompt

_NameCardNotRegisteredCardText::
	text "とうろくでき"
	line "ません。"
	prompt

_NameCardLinkCancelledText::
	text "通信をやめました。"
	prompt

_NameCardLinkCommErrorText::
	text "通信エラーです。"
	prompt

_BadgeRequiredText::
	text "だめ！新しいバッジ"
	line "が必要だ。"
	prompt

_CantUseItemText::
	text "ここではつか"
	line "えない。"
	prompt

_UseCutText::
	text_ram wStringBuffer2
	text_start
	line "いあいぎりを"
	line "つか<KOUGEKI>！"
	prompt

_CutNothingText::
	text "ここではきるものが"
	line "ありません。"
	prompt

_BlindingFlashText::
	text "まぶしい光があたり"
	line "をてらす！@"
	text_promptbutton
	text_end
	text_end ; unreferenced

_UsedSurfText::
	text_ram wStringBuffer2
	text "はなみのりを"
	line "つか<KOUGEKI>！"
	done

_CantSurfText::
	text "ここではなみのりは"
	line "できません。"
	prompt

_AlreadySurfingText::
	text "もうなみのりしてい"
	line "ます。"
	prompt

_AskSurfText::
	text "おだやかなみなも"
	line "だ。なみのりを"
	cont "使う？"
	done

_UseWaterfallText::
	text_ram wStringBuffer2
	text "はたきのぼりを"
	line "つか<KOUGEKI>！"
	done

_HugeWaterfallText::
	text "うわぁ大きなた"
	line "きだ。"
	done

_AskWaterfallText::
	text "たきのぼりを使う？"
	done

_UseDigText::
	text_ram wStringBuffer2
	text "はあなをほるを"
	line "つか<KOUGEKI>！"
	done

_UseEscapeRopeText::
	text "<PLAYER>はあなぬ"
	line "けのヒモをつかう"
	done

_CantUseDigText::
	text "ここではつか"
	line "えません。"
	done

_TeleportReturnText::
	text "最後の"
	line "<POKEMON>センターへ"
	cont "もどる。"
	done

_CantUseTeleportText::
	text "ここではつか"
	line "えません。"
	para ""
	done

_AlreadyUsingStrengthText::
	text "すでにかいりきを"
	line "つか<TM>います。"
	prompt

_UseStrengthText::
	text_ram wStringBuffer2
	text "はかいりきを"
	line "つか<KOUGEKI>！"
	done

_MoveBoulderText::
	text_ram wStringBuffer1
	text "いわをおすことがで"
	line "きるようにな<KOUGEKI>！"
	prompt

_AskStrengthText::
	text "<POKEMON>ならいわを"
	line "おせるかも。"
	para "かいりきを使う？"
	done

_BouldersMoveText::
	text "いまならいわを"
	line "おせるぞ！"
	done

_BouldersMayMoveText::
	text "<POKEMON>ならいわを"
	line "おせるかも。"
	done

_UseWhirlpoolText::
	text_ram wStringBuffer2
	text "はうずしおを"
	line "つか<KOUGEKI>！"
	prompt

_MayPassWhirlpoolText::
	text "すごいうずしおだ！"
	para "<POKEMON>ならこえら"
	line "れるかも。"
	done

_AskWhirlpoolText::
	text "うずしおがじゃ"
	line "まだ。"
	para "うずしおを使う？"
	done

_UseHeadbuttText::
	text_ram wStringBuffer2
	text "はずつきをつ"
	line "か<KOUGEKI>！"
	prompt

_HeadbuttNothingText::
	text "なにもいない…"
	done

_AskHeadbuttText::
	text "このきに<POKEMON>が"
	line "いるかもしれない。"
	para "ずつきを使う？"
	done

_UseRockSmashText::
	text_ram wStringBuffer2
	text "はいわくだきを"
	line "つか<KOUGEKI>！"
	prompt

_MaySmashText::
	text "<POKEMON>ならいわを"
	line "くだくかも。"
	done

_AskRockSmashText::
	text "このいわくだけそ"
	line "うだ。"
	para "いわくだきを使う？"
	done

_RodBiteText::
	text "おっ！<POKEMON>が"
	line "つれた！"
	prompt

_RodNothingText::
	text "つれないなぁ…"
	prompt

_UnusedNothingHereText::
	text "ここにはなにも"
	line "ないみたいだ。"
	prompt

_CantGetOffBikeText::
	text "ここではおりられ"
	line "ない！"
	done

_GotOnBikeText::
	text "<PLAYER>は"
	line "の<KOUGEKI>。@"
	text_ram wStringBuffer2
	text "。"
	done

_GotOffBikeText::
	text "<PLAYER>は"
	line "おりた。@"
	text_ram wStringBuffer2
	text "。"
	done

_AskCutText::
	text "このきはいあいぎ"
	line "りできることがで"
	cont "きる！"
	para "いあいぎりを使う？"
	done

_CanCutText::
	text "このきはいあいぎ"
	line "りできることがで"
	cont "きる！"
	done

_FoundItemText::
	text "<PLAYER>は@"
	text_ram wStringBuffer3
	text "！"
	done

_CantCarryItemText::
	text "しかし<PLAYER>は"
	line "これ以上もてない。"
	done

_WhitedOutText::
	text "<PLAYER>のても"
	line "ちはぜんめつ下！"
	para "<PLAYER>はめの"
	line "まえがまっくらに"
	cont "な<KOUGEKI>！"
	done

_ItemfinderItemNearbyText::
	text "はんのうあり！"
	line "近くに道具がある"
	prompt

_ItemfinderNopeText::
	text "はんのうなし。"
	prompt

_PoisonFaintText::
	text_ram wStringBuffer3
	text_start
	line "はたおれた！"
	prompt

_PoisonWhiteoutText::
	text "<PLAYER>のても"
	line "ちはぜんめつ下！"
	para "<PLAYER>はめの"
	line "まえがまっくらに"
	cont "な<KOUGEKI>！"
	prompt

_UseSweetScentText::
	text_ram wStringBuffer3
	text "はあまいかおりを"
	line "つか<KOUGEKI>！"
	done

_SweetScentNothingText::
	text "ここにはなにも"
	line "いないみたいだ…"
	done

_SquirtbottleNothingText::
	text "<PLAYER>はみずを"
	line "かけた。"

	para "しかしなにもおこら"
	line "なか<KOUGEKI>…"
	done

_UseSacredAshText::
	text "<PLAYER>の"
	line "<POKEMON>はみんな"
	cont "元気にな<KOUGEKI>！"
	done

_AnEggCantHoldAnItemText::
	text "タマゴに道具はも"
	line "たせられない。"
	prompt

_PackNoItemText::
	text "道具がありません。"
	done

_AskThrowAwayText::
	text "いくつすてますか？"
	done

_AskQuantityThrowAwayText::
	text "@"
	text_decimal wItemQuantityChange, 1, 2
	text "こ@"
	text_ram wStringBuffer2
	text "すてますか？"
	done

_ThrewAwayText::
	text "をすてた。@"
	text_ram wStringBuffer2
	text "。"
	prompt

_OakThisIsntTheTimeText::
	text "オーキド"
	line "「<PLAYER>！"
	cont "今はそのときでは"
	cont "ないぞ！"
	prompt

_YouDontHaveAMonText::
	text "<POKEMON>がい"
	line "ません！"
	prompt

_RegisteredItemText::
	text "をとうろくした。@"
	text_ram wStringBuffer2
	text "。"
	prompt

_CantRegisterText::
	text "この道具はとうろく"
	line "できません。"
	prompt

_AskItemMoveText::
	text "どこへうごかす？"
	line "いどうする？"
	done

_PackEmptyText::
	text_start
	done

_YouCantUseItInABattleText::
	text "勝負ちゅうはつか"
	line "えない。"
	prompt

_AreYouABoyOrAreYouAGirlText::
	text "きみは男の子？"
	line "それとも女の子？"
	done

Text_BattleEffectActivate::
	text "<USER>の@"
	text_ram wStringBuffer2
	text_end

	text_end ; unreferenced

_BattleStatWentWayUpText::
	text_pause
	text "<SCROLL>ぐーんとあ"
	line "が<KOUGEKI>！"
	prompt

_BattleStatWentUpText::
	text "あが<KOUGEKI>！"
	prompt

Text_BattleFoeEffectActivate::
	text "<TARGET>の@"
	text_ram wStringBuffer2
	text_end

	text_end ; unreferenced

_BattleStatSharplyFellText::
	text_pause
	text "<SCROLL>がくっとさ"
	line "が<KOUGEKI>！"
	prompt

_BattleStatFellText::
	text "さが<KOUGEKI>！"
	prompt

Text_BattleUser::
	text "<USER>@"
	text_end

_BattleMadeWhirlwindText::
	text_start
	line "風をおこした！"
	prompt

_BattleTookSunlightText::
	text_start
	line "光をあつめた！"
	prompt

_BattleLoweredHeadText::
	text_start
	line "頭をひっこめた！"
	prompt

_BattleGlowingText::
	text_start
	line "光をはな<KOUGEKI>！"
	prompt

_BattleFlewText::
	text_start
	line "たかくとびあ"
	line "が<KOUGEKI>！"
	prompt

_BattleDugText::
	text_start
	line "あなをほ<KOUGEKI>！"
	prompt

_ActorNameText::
	text "<USER>@"
	text_end

_UsedMove1Text::
	text_start
	line "の@"
	text_end

_UsedMove2Text::
	text_start
	line "の@"
	text_end

_UsedInsteadText::
	text "かわりに@"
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
	text "タマゴからか"
	line "え<KOUGEKI>！@"
	sound_caught_mon
	text_promptbutton
	text_end

	text_end ; unreferenced

_BreedAskNicknameText::
	text "@"
	text_ram wStringBuffer1
	text_start
	line "にニックネームつ"
	line "ける？"
	done

_LeftWithDayCareLadyText::
	text "そだてやばあさんに"
	line "あずけ<WATASHI>@"
	text_ram wBreedMon2Nickname
	text "。"
	done

_LeftWithDayCareManText::
	text "そだてやじいさんに"
	line "あずけ<WATASHI>@"
	text_ram wBreedMon1Nickname
	text "。"
	done

_BreedBrimmingWithEnergyText::
	text "元気があふれてる。"
	prompt

_BreedNoInterestText::
	text "@"
	text_ram wStringBuffer1
	text_start
	line "には興味がない。"
	prompt

_BreedAppearsToCareForText::
	text "きにし<WATASHI>み"
	line "たい。@"
	text_ram wStringBuffer1
	text "。"
	prompt

_BreedFriendlyText::
	text "@"
	text_ram wStringBuffer1
	text_start
	line "とと<TM>もなか"
	line "よし。"
	prompt

_BreedShowsInterestText::
	text "@"
	text_ram wStringBuffer1
	text_start
	line "に興味がある。"
	prompt

_EmptyMailboxText::
	text "メールはあり"
	line "ません。"
	prompt

_MailClearedPutAwayText::
	text "なかみをけした"
	line "メールをしま<KOUGEKI>。"
	prompt

_MailPackFullText::
	text "リュックがいっぱ"
	line "いだ。"
	prompt

_MailMessageLostText::
	text "メールのなか"
	line "みがきえます。"
	cont "いいですか？"
	done

_MailAlreadyHoldingItemText::
	text "すでに道具を持<TM>"
	line "います。"
	prompt

_MailEggText::
	text "タマゴにメールは"
	prompt

_MailMovedFromBoxText::
	text "メールをボックスか"
	line "らとりだした。"
	prompt

_YesPromptText:: ; unreferenced
	text "は"
	prompt

_NoPromptText:: ; unreferenced
	text "ナンバー"
	prompt

_AnimationTypeText:: ; unreferenced
	text_decimal wcf64, 1, 3
	text "@"
	text_ram wStringBuffer1
	text_start
	line "アニメタイプ@"
	text_ram wStringBuffer2
	text_end

	text_end ; unreferenced

_MonNumberText:: ; unreferenced
	text "<POKEMON>番号？"
	done

_WasSentToBillsPCText::
	text_ram wStringBuffer1
	text_start
	line "はマサキの<PC>"
	line "にてんそうされた。"
	prompt

_PCGottaHavePokemonText::
	text "<POKEMON>がいないと"
	line "でんわできません！"
	prompt

_PCWhatText::
	text "なにをしますか？"
	done

_PCMonHoldingMailText::
	text "メールを持っ<WATASHI>"
	line "<POKEMON>がいます。"
	para "さきにメールをは"
	line "ずしてください。"
	prompt

_PCNoSingleMonText::
	text "<POKEMON>が1ぴきも"
	line "いません！"
	prompt

_PCCantDepositLastMonText::
	text "最後の1ぴきは"
	line "あずけられません！"
	prompt

_PCCantTakeText::
	text "これ以上<POKEMON>を"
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
	text "すでに1ぴき@"
	text_ram wStringBuffer1
	text "つかまえています。"
	prompt

_ContestJudging_FirstPlaceText::
	text "むしとり大会の"
	line "優勝は@"
	text_pause
	text "<……>"

	para "@"
	text_ram wStringBuffer1
	text "の@"
	text_ram wBugContestWinnerName
	text "！@"
	text_end

_ContestJudging_FirstPlaceScoreText::
	text_start

	para "優勝スコアは@"
	text_decimal wBugContestFirstPlaceScore, 2, 3
	text "てん！"
	prompt

_ContestJudging_SecondPlaceText::
	text "2いは@"
	text_ram wBugContestWinnerName
	text ""

	para "つかまえたのは@"
	text_ram wStringBuffer1
	text "！@"
	text_end

_ContestJudging_SecondPlaceScoreText::
	text_start

	para "スコアは@"
	text_decimal wBugContestSecondPlaceScore, 2, 3
	text "てん！"
	prompt

_ContestJudging_ThirdPlaceText::
	text "3いは@"
	text_ram wBugContestWinnerName
	text ""

	para "つかまえたのは@"
	text_ram wStringBuffer1
	text "！@"
	text_end

_ContestJudging_ThirdPlaceScoreText::
	text_start

	para "スコアは@"
	text_decimal wBugContestThirdPlaceScore, 2, 3
	text "てん！"
	prompt

_MagikarpGuruMeasureText::
	text "そのコイキングをは"
	line "か<TM>みよう。"

	para "…ふむ大きさは@"
	text_ram wStringBuffer1
	text "。"
	prompt

_KarpGuruRecordText::
	text "げんざいの記録"

	para "@"
	text_ram wStringBuffer1
	text "ほじしゃ：@"
	text_ram wMagikarpRecordHoldersName
	text_promptbutton
	text_end

	text_end ; unreferenced

_LuckyNumberMatchPartyText::
	text "おめでとう！"

	para "てもちの@"
	text_ram wStringBuffer1
	text "のアイディーが"
	line "あたりました！"
	prompt

_LuckyNumberMatchPCText::
	text "おめでとう！"

	para "ボックスの@"
	text_ram wStringBuffer1
	text "のアイディーが"
	line "あたりました！"
	prompt

_CaughtAskNicknameText::
	text "この@"
	text_ram wStringBuffer1
	text "になまえをつけ"
	line "ますか？"
	done

_PokecenterPCCantUseText::
	text "ビーッ！<POKEMON>が"
	line "いないとつかえませ"
	cont "んよ！"
	prompt

_PlayersPCTurnOnText::
	text "<PLAYER>は"
	line "<PC>のスイッチ"
	cont "をいれた。"
	prompt

_PlayersPCAskWhatDoText::
	text "なにをしますか？"
	done

_PlayersPCHowManyWithdrawText::
	text "いくつひきだし"
	line "ますか？"
	done

_PlayersPCWithdrewItemsText::
	text "@"
	text_decimal wItemQuantityChange, 1, 2
	text_start
	line "こ@"
	text_ram wStringBuffer2
	text "。"
	prompt

_PlayersPCNoRoomWithdrawText::
	text "道具らんがいっぱい"
	line "です。"
	prompt

_PlayersPCNoItemsText::
	text "道具がありません！"
	prompt

_PlayersPCHowManyDepositText::
	text "いくつあずけ"
	line "ますか？"
	done

_PlayersPCDepositItemsText::
	text "@"
	text_decimal wItemQuantityChange, 1, 2
	text_start
	line "こ@"
	text_ram wStringBuffer2
	text "。"
	prompt

_PlayersPCNoRoomDepositText::
	text "これ以上あずけられ"
	line "ません。"
	prompt

_PokecenterPCTurnOnText::
	text "<PLAYER>は"
	line "<PC>のスイッチ"
	cont "をいれた。"
	prompt

_PokecenterPCWhoseText::
	text "だれの<PC>？"
	done

_PokecenterBillsPCText::
	text "マサキの<PC>と"
	line "通信しました。"
	para "<POKEMON>あずかり"
	line "システムきどう！"
	prompt

_PokecenterPlayersPCText::
	text "自分の<PC>と"
	line "通信しました。"
	para "道具あずかり"
	line "システムきどう！"
	prompt

_PokecenterOaksPCText::
	text "オーキド博士の"
	line "<PC>と通信。"
	para "ずかんひょうか"
	line "システムきどう！"
	prompt

_PokecenterPCOaksClosedText::
	text "<……>通信をきり"
	line "ました…"
	done

_OakPCText1::
	text "ずかんをひょうか"
	line "してもらいますか？"
	done

_OakPCText2::
	text "今の<POKEMON>ずか"
	line "ん記録："
	prompt

_OakPCText3::
	text "見つけた<POKEMON>：@"
	text_ram wStringBuffer3
	text "ひきつかまえた"
	line "<POKEMON>：@"
	text_ram wStringBuffer4
	text "ひき"

	para "オーキドのひょ"
	line "うか："
	done

_OakRating01::
	text "草むらで<POKEMON>を"
	line "探してみよう！"
	done

_OakRating02::
	text "よし！ボールの"
	line "つかいかたはもうわ"
	cont "か<KOUGEKI>ようだな。"
	done

_OakRating03::
	text "だんだんなれてき"
	line "た。でも完成まで"
	cont "はまだまだこれか"
	cont "らだ。"
	done

_OakRating04::
	text "もっとずかんを"
	line "あつめないとな。"

	para "いろんな<POKEMON>を"
	line "つかまえてこい！"
	done

_OakRating05::
	text "がんばっ<WATASHI>のが"
	line "わかるぞ。"

	para "ずかんがずいぶんで"
	line "きあが<TM>きたな。"
	done

_OakRating06::
	text "レベルアップだけで"
	line "なくしんかのいしを"

	para "使<TM>進化する"
	line "<POKEMON>もいるぞ。"
	done

_OakRating07::
	text "つりざおは持<KOUGEKI>"
	line "か？つりでみつか"
	cont "る<POKEMON>もおお"
	cont "いぞ。"
	done

_OakRating08::
	text "すごいぞ！あつめる"
	line "のがすきなんだな！"
	done

_OakRating09::
	text "きま<KOUGEKI>時間たいに"
	line "しかでない<POKEMON>"
	cont "もいるぞ。"
	done

_OakRating10::
	text "ずかんがじゅう"
	line "じつしてきた。"
	cont "がんばれ！"
	done

_OakRating11::
	text "かんしんしたぞ。"
	line "つかまえるだけで"
	cont "なくしんかもさせて"
	cont "いるな"
	done

_OakRating12::
	text "ガンテツにはあ<KOUGEKI>"
	line "か？とくせいボール"
	cont "がやくだつはずだ。"
	done

_OakRating13::
	text "おお！前の研究より"
	line "おおく見つけたな！"
	done

_OakRating14::
	text "友達と交換はしてい"
	line "るか？"

	para "一人では全部あつめ"
	line "にくいからな！"
	done

_OakRating15::
	text "おお！200ひき"
	line "とっぱこのずかんは"
	cont "素晴らしいぞ！"
	done

_OakRating16::
	text "こんなにたくさん"
	line "見つけるとは！"

	para "研究の大きなたすけ"
	line "になるぞ！"
	done

_OakRating17::
	text "たいしたものだ！"
	line "きみはもう博士に"
	cont "なれるレベルだ！"
	done

_OakRating18::
	text "すごいずかんだ！"
	line "もうプロの"
	cont "研究者だな！"
	done

_OakRating19::
	text "おおお！かんぺきな"
	line "<POKEMON>ずかんだ！"

	para "わしの夢がかな<KOUGEKI>"
	line "おめでとう！"
	done

_OakPCText4::
	text "オーキド博士の"
	line "<PC>をきり"
	cont "ました。"
	done

_TrainerRankingExplanationText:: ; unreferenced
	text "3種類の<TRAINER>"
	line "ランキング！"

	para "今おく<KOUGEKI>記録が"
	line "ランクインするか"
	cont "も？！"

	para ""
	done

_TrainerRankingNoDataText:: ; unreferenced
	text "ランキングデータ"
	line "が。"

	para "通信してしゅと"
	line "くしてください。"

	para ""
	done

_MemoryGameYeahText::
	text "や<KOUGEKI>ね！"
	done

_MemoryGameDarnText::
	text "くそっ…"
	done

_StartMenuContestEndText::
	text "むしとり大会を？"
	done

_ItemsTossOutHowManyText::
	text "いくつすてますか？@"
	text_ram wStringBuffer2
	text "？"
	done

_ItemsThrowAwayText::
	text "@"
	text_decimal wItemQuantityChange, 1, 2
	text "こ@"
	text_ram wStringBuffer2
	text "すてますか？"
	done

_ItemsDiscardedText::
	text "をすてた。@"
	text_ram wStringBuffer1
	text "。"
	prompt

_ItemsTooImportantText::
	text "それはだいじなもの"
	line "だ。すてることはで"
	cont "きない！"
	prompt

_ItemsOakWarningText::
	text "オーキド"
	line "「<PLAYER>！"
	cont "今はそのときでは"
	cont "ないぞ！"
	done

_PokemonSwapItemText::
	text "@"
	text_ram wMonOrItemNameBuffer
	text "からあずか<KOUGEKI>@"
	text_ram wStringBuffer1
	text ""

	para "かわりにもたせた@"
	text_ram wStringBuffer2
	text "。"
	prompt

_PokemonHoldItemText::
	text "@"
	text_ram wMonOrItemNameBuffer
	text_start
	line "にもたせた@"
	text_ram wStringBuffer2
	text "。"
	prompt

_PokemonRemoveMailText::
	text "さきにメールをは"
	line "ずしてください。"
	prompt

_PokemonNotHoldingText::
	text_ram wMonOrItemNameBuffer
	text_start
	line "は道具を"
	prompt

_ItemStorageFullText::
	text "これ以上道具をも"
	line "てません。"
	prompt

_PokemonTookItemText::
	text "@"
	text_ram wMonOrItemNameBuffer
	text "からあずか<KOUGEKI>@"
	text_ram wStringBuffer1
	text "。"
	prompt

_PokemonAskSwapItemText::
	text_ram wMonOrItemNameBuffer
	text_start
	line "はすでに"

	para "@"
	text_ram wStringBuffer1
	text "。とりかえますか？"
	done

_ItemCantHeldText::
	text "この道具はもたせら"
	line "れません。"
	prompt

_MailLoseMessageText::
	text "メールのなか"
	line "みがきえます。"
	cont "いいですか？"
	done

_MailDetachedText::
	text "@"
	text_ram wStringBuffer1
	text "からメールをは"
	line "ずした。"
	prompt

_MailNoSpaceText::
	text "はずしたメールを"
	line "しまうスペースが"
	cont "ない。"
	prompt

_MailAskSendToPCText::
	text "はずしたメールを"
	line "<PC>におくる？"
	done

_MailboxFullText::
	text "<PC>の"
	line "メールボックスが"
	cont "いっぱいだ。"
	prompt

_MailSentToPCText::
	text "メールを<PC>に"
	line "おくりました。"
	prompt

_PokemonNotEnoughHPText::
	text "体力がたりない！"
	prompt

_MayRegisterItemText::
	text "リュックの道具は"
	line "セレクトボタンに"

	para "とうろくしてつか"
	line "えるぞ！"
	done

_OakText1::
	text "やあ！またせたな！"

	para "<POKEMON>のせかいへ"
	line "ようこそ！"

	para "わしの名前は"

	para "オーキド。みんなか"
	line "らは<POKEMON>博士と"
	prompt

_OakText2::
	text "この世界には"
	line "<POKEMON>とよばれる"
	para "生き物がいる！@"
	text_end

_OakText3::
	text_promptbutton
	text_end

	text_end ; unreferenced

_OakText4::
	text "ひとと<POKEMON>はた"
	line "すけあ<TM>暮らす。"

	para "遊ぶものもいれ"
	line "場所うぶをする"
	cont "ものも"
	para "いる。"
	prompt

_OakText5::
	text "じゃが<POKEMON>に"
	line "ついてはまだまだ"
	para "わからないことが"

	para "たくさんあるの"
	line "じゃ。なぞがいっぱ"
	cont "いだ。"

	para "だからわしは"
	line "毎日研究しておる。"
	prompt
