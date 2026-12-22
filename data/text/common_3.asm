_OakText6::
	text "きみの名前は？"
	prompt

_OakText7::
	text "<PLAYER>準備は"
	line "いいか？"

	para "きみだけの<POKEMON>"
	line "ものがたりが"
	para "今始まる。"

	para "うれしいことも"
	line "くるしいことも"
	para "あるだろう。"

	para "ゆめとぼうけんの"
	line "<POKEMON>のせかいへ"
	para "いざしゅっぱつ！"

	para "い<TM>らっしゃい！"
	line "またあとであおう！"
	done

_ClockTimeMayBeWrongText::
	text "時計がくるっ<WATASHI>"
	line "かもしれません。"

	para "じこくをあわせな"
	line "おして"
	prompt

_ClockSetWithControlPadText::
	text "じゅうじキーで設定"

	para "決定：エーボタンや"
	line "める：ビーボタン"
	done

_ClockIsThisOKText::
	text "これでいいですか？"
	done

_ClockHasResetText::
	text "時計をあわせ"
	line "ました。"
	done

_LinkTimeoutText::
	text "時間がたちすぎ"
	line "ましたもういちどた"
	cont "めしてね。"
	prompt

_LinkTradeCantBattleText::
	text "この<POKEMON>を"
	line "交換するとたたか"
	cont "えなくなるよ。"
	prompt

_LinkAbnormalMonText::
	text "友達の@"
	text_ram wStringBuffer1
	text_start
	line "がおかしいみた"
	line "いだ！"
	prompt

_LinkAskTradeForText::
	text "@"
	text_ram wBufferTrademonNickname
	text_start
	line "と@"
	text_ram wStringBuffer1
	text "を交換しますか？"
	done

_MobileBattleMustPickThreeMonText::
	text "モバイル対戦では"
	line "3びきえらんでた"
	cont "高います。"

	para "これでいいですか？"
	done

_MobileBattleMoreInfoText::
	text "モバイル対戦の"
	line "説明をききます"
	cont "か？？"
	done

_MobileBattleRulesText::
	text "モバイル対戦は3"
	line "びきをえらびます。"

	para "1にちに10ぷんまで"
	line "対戦できます。"

	para "時間ないにきまらぬ"
	line "ときたおれたかずが"
	cont "すくないほうがか"
	cont "ちです。"

	para "おなじかずのと"
	line "きはへ<KOUGEKI>体力が"
	cont "すくない。"
	done

_WouldYouLikeToMobileBattleText::
	text "今日ののこり"
	line "対戦時間@"
	text_decimal wStringBuffer2, 1, 2
	text "ふん。"

	para "対戦しますか？"
	done

_WantAQuickMobileBattleText::
	text "今日はあと@"
	text_decimal wStringBuffer2, 1, 2
	text "ふんしかあり"
	line "ません。"

	para "いそいでやり"
	line "ますか？"
	done

_WantToRushThroughAMobileBattleText::
	text "今日はあと1ぷんし"
	line "かありません！"

	para "いそいでやり"
	line "ますか？"
	done

_PleaseTryAgainTomorrowText::
	text "今日ののこり"
	line "時間は1ぷんを"
	cont "きりました！"

	para "また明日ためしてね"
	done

_TryAgainUsingSameSettingsText::
	text "おなじ設定でもうい"
	line "ちどためしますか"
	done

_MobileBattleLessThanOneMinuteLeftText::
	text "今日ののこり"
	line "時間は1ぷんを"
	cont "きりました！"
	done

_MobileBattleNoTimeLeftForLinkingText::
	text "今日の通信時間はも"
	line "うありません。"
	done

_PickThreeMonForMobileBattleText::
	text "対戦にだす3びきを"
	line "えらんでね。"
	done

_MobileBattleRemainingTimeText::
	text "今日ののこり"
	line "対戦時間@"
	text_decimal wStringBuffer2, 1, 2
	text "ふん。"
	done

_WouldYouLikeToSaveTheGameText::
	text "レポートに"
	line "かきますか？"
	done

_SavingDontTurnOffThePowerText::
	text "レポートかきこみ中"
	line "でんげんきらないで"
	done

_SavedTheGameText::
	text "<PLAYER>は"
	line "レポートにかいた！"
	done

_AlreadyASaveFileText::
	text "まえの レポートが"
	line "あります。"
	done

_AnotherSaveFileText::
	text "べつの レポートを"
	line "うわがきしますか？"
	done

_SaveFileCorruptedText::
	text "レポートがこわれ"
	line "てる！"
	prompt

_ChangeBoxSaveText::
	text "ボックスをかえると"
	line "きレポートをか"
	cont "きますがよろしい"
	cont "ですか？"
	done

_MoveMonWOMailSaveText::
	text "<POKEMON>をうごか"
	line "すたびレポートを"
	cont "かきますがよろしい"
	cont "ですか？"
	done

_WindowAreaExceededErrorText:: ; unreferenced
	text "ウィンドウ保存じょ"
	line "うげんをこえました"
	done

_WindowPoppingErrorText::
	text "とじるウィンドウが"
	line "ありません。"
	done

_CorruptedEventText:: ; unreferenced
	text "イベントデータ以上"
	prompt

_ObjectEventText::
	text "オブジェク"
	line "トイベント"
	done

_BGEventText::
	text "はいけいイベント"
	done

_CoordinatesEventText::
	text "ざひょうイベント"
	done

_ReceivedItemText::
	text "<PLAYER>は@"
	text_ram wStringBuffer4
	text "。"
	done

_PutItemInPocketText::
	text "<PLAYER>は@"
	text_ram wStringBuffer1
	line "を@"
	text_ram wStringBuffer3
	text "。"
	prompt

_PocketIsFullText::
	text "@"
	text_ram wStringBuffer3
	text_start
	line "にいれられない…"
	prompt

_SeerSeeAllText::
	text "なんでもみえる。"
	line "なんでも知<TM>る…"

	para "きみの<POKEMON>のこ"
	line "とももちろんおみと"
	cont "おしだ！！"
	done

_SeerCantTellAThingText::
	text "ななにい？ま<KOUGEKI>く"
	line "みえない！"

	para "どうしてわしにわか"
	line "らないのじゃ？"
	done

_SeerNameLocationText::
	text "ふむ…きみは@"
	text_ram wSeerCaughtLocation
	text_start
	cont "で@"
	text_ram wSeerNickname
	text "にあ<KOUGEKI>のじゃな！"
	prompt

_SeerTimeLevelText::
	text "そのときの時間は@"
	text_ram wSeerTimeOfDay
	text "！"

	para "そのときのレベルは@"
	text_ram wSeerCaughtLevelString
	text "！"

	para "どうじゃ？あたりか"
	line "の？？"
	prompt

_SeerTradeText::
	text "ふむ…@"
	text_ram wSeerNickname
	text "は@"
	text_ram wSeerOT
	text "と交換したの"
	line "じゃな？"

	para "@"
	text_ram wSeerOT
	text "は@"
	text_ram wSeerCaughtLocation
	text_start
	cont "で@"
	text_ram wSeerNickname
	text "にあ<KOUGEKI>のじゃな！"
	prompt

_SeerNoLocationText::
	text "なんと！おどろい"
	line "た！！"

	para "理由はわからぬが"
	line "すごいことじゃ！"
	cont "特別なこじゃな。"

	para "あ<KOUGEKI>場所はわか"
	line "らぬがそのときの"
	cont "レベルは@"
	text_ram wSeerCaughtLevelString
	text "。"

	para "どうじゃ？あたりか"
	line "の？？"
	prompt

_SeerEggText::
	text "こらっ！"

	para "それはタマゴじゃ！"

	para "まだあ<KOUGEKI>とは"
	line "いえぬぞ…"
	done

_SeerDoNothingText::
	text "ふふふ！なにも"
	line "しないのもおみと"
	cont "おしじゃ！"
	done

_SeerMoreCareText::
	text "そうそう…"

	para "もっと大切に育てて"
	line "やるんじゃぞ。"
	done

_SeerMoreConfidentText::
	text "そうそう…"

	para "すこし成長したよう"
	line "じゃな。"

	para "@"
	text_ram wSeerNickname
	text "まえよりじしんが"
	line "ついたみたいじゃ。"
	done

_SeerMuchStrengthText::
	text "そうそう…"

	para "@"
	text_ram wSeerNickname
	text "そだ<TM>だいぶ"
	line "強くな<KOUGEKI>な。"
	done

_SeerMightyText::
	text "そうそう…"

	para "たしかにかなり"
	line "強くな<KOUGEKI>のう！"

	para "この@"
	text_ram wSeerNickname
	text_start
	line "はたくさんの勝負を"
	line "くぐりぬけたな。"

	para "とてもじしんに"
	line "あふれておる。"
	done

_SeerImpressedText::
	text "そうそう…"

	para "きみのねっしんさに"
	line "はかんしんするぞ。"

	para "こんなに強い@"
	text_ram wSeerNickname
	text_start
	cont "ひさしぶりじゃ。"

	para "だれがみても@"
	text_ram wSeerNickname
	text "勝負にもえるは"
	line "ずじゃ。"
	done

_CongratulationsYourPokemonText::
	text "おめでとう！きみの@"
	text_ram wStringBuffer2
	text_end

	text_end ; unreferenced

_EvolvedIntoText::
	text_start
	para "@"
	text_ram wStringBuffer1
	text "にしんか下！"
	done

_StoppedEvolvingText::
	text "あれ？@"
	text_ram wStringBuffer2
	text_start
	line "は進化をやめた！"
	prompt

_EvolvingText::
	text "おや！？@"
	text_ram wStringBuffer2
	text_start
	line "のようすが…！"
	done

_MartHowManyText::
	text "いくつかいますか？"
	done

_MartFinalPriceText::
	text_decimal wItemQuantityChange, 1, 2
	text "こ@"
	text_ram wStringBuffer2
	text_start
	line "合計@"
	text_decimal hMoneyTemp, 3, 6
	text "えんです。"
	done

_HerbShopLadyIntroText::
	text "ようこそぼうや。"

	para "やすくてよくきくか"
	line "んぽうやくだよ。"

	para "ききめはばつぐん"
	line "だがすこしにがいか"
	cont "らね。"

	para "<POKEMON>はいやが"
	line "るかもしれないよ。"

	para "ふぉっふぉっふぉ…"
	done

_HerbalLadyHowManyText::
	text "いくつかいますか？"
	done

_HerbalLadyFinalPriceText::
	text_decimal wItemQuantityChange, 1, 2
	text "こ@"
	text_ram wStringBuffer2
	text_start
	line "合計@"
	text_decimal hMoneyTemp, 3, 6
	text "えんだよ。"
	done

_HerbalLadyThanksText::
	text "ありがとうよ。"
	line "ふぉっふぉっふぉ…"
	done

_HerbalLadyPackFullText::
	text "おや？リュックが"
	line "いっぱいだよ。"
	done

_HerbalLadyNoMoneyText::
	text "ふぉっふぉっ…おか"
	line "ねがたりないよ。"
	done

_HerbalLadyComeAgainText::
	text "またおいでね。"
	line "ふぉっふぉっふぉ…"
	done

_BargainShopIntroText::
	text "ねえおかいどくひん"
	line "をみていかないか？"

	para "よそではかえないめ"
	line "ずらしい道具だよ。"

	para "ただし1こずつしか"
	line "ないからね。"
	done

_BargainShopFinalPriceText::
	text_ram wStringBuffer2
	text_start
	line "は@"
	text_decimal hMoneyTemp, 3, 6
	text "えん。かうかい？"
	done

_BargainShopThanksText::
	text "まいどあり。"
	done

_BargainShopPackFullText::
	text "おっとリュックが"
	line "いっぱいみたい"
	cont "だな。"
	done

_BargainShopSoldOutText::
	text "それはもううり"
	line "きれ。ほかを見て"
	cont "くれ。"
	done

_BargainShopNoFundsText::
	text "おっとおかねがたり"
	line "ないみたいだな。"
	done

_BargainShopComeAgainText::
	text "またこんどのぞいて"
	line "くれよ。"
	done

_PharmacyIntroText::
	text "どうした？くすりが"
	line "必要なのか？"
	done

_PharmacyHowManyText::
	text "いくつかいますか？"
	done

_PharmacyFinalPriceText::
	text_decimal wItemQuantityChange, 1, 2
	text "こ@"
	text_ram wStringBuffer2
	text_start
	line "合計@"
	text_decimal hMoneyTemp, 3, 6
	text "えんじゃ。"
	done

_PharmacyThanksText::
	text "まいどあり！"
	done

_PharmacyPackFullText::
	text "これ以上もてな"
	line "いぞ。"
	done

_PharmacyNoMoneyText::
	text "おや？おかねが"
	line "たりないようじゃ。"
	done

_PharmacyComeAgainText::
	text "そうか。またくるが"
	line "よい。"
	done

_NothingToSellText::
	text "うれるものがないみ"
	line "たいだね。"
	prompt

_MartSellHowManyText::
	text "いくつうりますか？"
	done

_MartSellPriceText::
	text "かいとりは@"
	text_decimal hMoneyTemp, 3, 6
	text "えんです。"

	para "よろしいですか？"
	done

_MartWelcomeText::
	text "いらっしゃいませ！"
	line "なにかごよう"
	cont "ですか？"
	done

_MartThanksText::
	text "はいどうぞ。ありが"
	line "とうございます！"
	done

_MartNoMoneyText::
	text "おかねがたりないよ"
	line "うです。"
	done

_MartPackFullText::
	text "これ以上道具をも"
	line "てないようです。"
	done

_MartCantBuyText::
	text "その道具はかいと"
	line "れません。"
	prompt

_MartComeAgainText::
	text "またおこしくだ"
	line "さい！"
	done

_MartAskMoreText::
	text "ほかにごようは"
	line "ありますか？"
	done

_MartBoughtText::
	text_ram wStringBuffer2
	text_start
	line "@"
	text_decimal hMoneyTemp, 3, 6
	text "えんにな<KOUGEKI>。"
	done

_SlotsBetHowManyCoinsText::
	text "コインをなんまい？"
	done

_SlotsStartText::
	text "スタート！"
	done

_SlotsNotEnoughCoinsText::
	text "コインがたり"
	line "ません。"
	prompt

_SlotsRanOutOfCoinsText::
	text "くそっ…コインぎれ"
	line "だ<……>"
	done

_SlotsPlayAgainText::
	text "もういちど遊ぶ？"
	done

_SlotsLinedUpText::
	text "そろ<KOUGEKI>！コイン@"
	text_ram wStringBuffer2
	text "まいゲット！"
	done

_SlotsDarnText::
	text "残念！"
	done

_MobileStadiumEntryText::
	text "エヌ64"
	line "<POKEMON>スタジアム"
	cont "きんぎんの"
	cont "モバイルスタジアム"
	cont "をよみます。"

	para "よみこみますか？"
	done

_MobileStadiumSuccessText::
	text "てんそうかん"
	line "りょう。"

	para "エヌ64"
	line "<POKEMON>スタジアム"
	cont "きんぎんで"
	cont "モバイルスタジアム"
	cont "をたのしんでくだ"
	cont "さい。"

	para ""
	done

_MainMenuTimeUnknownText::
	text "じこくがふめい"
	line "です。"
	done

_DeleteSavedLoginPasswordText::
	text "保存したパスワード"
	line "をけしますか？"
	done

_DeletedTheLoginPasswordText::
	text "パスワードをけし"
	line "ました"
	done

_MobilePickThreeMonForBattleText::
	text "対戦にだす3びきを"
	line "えらんでね。"
	prompt

_MobileUseTheseThreeMonText::
	text_ram wMobileParticipant1Nickname
	text "@"
	text_ram wMobileParticipant2Nickname
	text "と@"
	text_ram wMobileParticipant3Nickname
	text "。"

	para "この3びきで"
	line "いい？？"
	done

_MobileOnlyThreeMonMayEnterText::
	text "3びきしかだせ"
	line "ません。"
	prompt

_MobileCardFolderIntro1Text::
	text "カードフォルダには"
	line "自分と友達の"

	para "カードをしまえ"
	line "ます。なまえや"
	cont "電話番号などがか"
	cont "いてあります"

	para ""
	done

_MobileCardFolderIntro2Text::
	text "これがあなたの"
	line "カード。"

	para "電話番号をいれて"
	line "友達とカードを"
	cont "交換できます。"

	para ""
	done

_MobileCardFolderIntro3Text::
	text "友達のカードで"
	line "<POKEMON>センター2"
	cont "かいでんわからかけ"
	cont "ることができます。"

	para ""
	done

_MobileCardFolderIntro4Text::
	text "カードを守るため"
	line "フォルダに"
	cont "パスワードをつけて"
	cont "ください。"

	para ""
	done

_MobileCardFolderAskDeleteText::
	text "フォルダをけすと"
	line "中のカードと"
	cont "パスワードもきえて"
	cont "しまいます。"

	para "いちどけすと"
	line "もどせません。"
	cont "注意してください。"

	para "フォルダをけし"
	line "ますか？"
	done

_MobileCardFolderDeleteAreYouSureText::
	text "本当にけしますか？"
	done

_MobileCardFolderDeletedText::
	text "フォルダをけし"
	line "ました。"

	para ""
	done

_MobileCardFolderAskOpenOldText::
	text "前のぼうけんの"
	line "フォルダがあり"
	cont "ます。"

	para "ひらきますか？"
	done

_MobileCardFolderAskDeleteOldText::
	text "古いフォルダを"
	line "けしますか？"
	done

_MobileCardFolderFinishRegisteringCardsText::
	text "とうろくを終わり"
	line "ますか？"
	done

_PhoneWrongNumberText::
	text "あれ？ごめんな"
	line "さいかけまちが"
	cont "えました！"
	done

_PhoneClickText::
	text "ガチャッ！"
	done

_PhoneEllipseText::
	text "<……>"
	done

_PhoneOutOfAreaText::
	text "おかけの番号は"
	line "つうじません。"
	done

_PhoneJustTalkToThemText::
	text "ちょくせつ話してみ"
	line "よう！"
	done

_PhoneThankYouText::
	text "ありがとう！"
	done

_SpaceSpaceColonText:: ; unreferenced
	text ":"
	done

_PasswordAskResetText::
	text "パスワードせいか"
	line "い！つづきからを"
	cont "えらんで設定を"
	cont "なおしてね。"
	prompt

_PasswordWrongText::
	text "パスワードが"
	line "ちがう！"
	prompt

_PasswordAskResetClockText::
	text "時計をなおし"
	line "ますか？"
	done

_PasswordAskEnterText::
	text "パスワードをいれ"
	line "てね。"
	done

_ClearAllSaveDataText::
	text "レポートをすべてけ"
	line "しますか？"
	done

_LearnedMoveText::
	text_ram wMonOrItemNameBuffer
	text "を覚えた！@"
	text_ram wStringBuffer2
	text "！@"
	sound_dex_fanfare_50_79
	text_promptbutton
	text_end

_MoveAskForgetText::
	text "どのわざを"
	next "わすれさせますか？"
	done

_StopLearningMoveText::
	text "覚えるのを@"
	text_ram wStringBuffer2
	text "やめますか？"
	done

_DidNotLearnMoveText::
	text_ram wMonOrItemNameBuffer
	text_start
	line "はおぼえなか<KOUGEKI>。@"
	text_ram wStringBuffer2
	text "。"
	prompt

_AskForgetMoveText::
	text_ram wMonOrItemNameBuffer
	text_start
	line "をおぼえさせたい！@"
	text_ram wStringBuffer2
	text "。"
	para "しかし@"
	text_ram wMonOrItemNameBuffer
	text_start
	line "はわざを4つしか"
	line "覚えられない。"
	para "どれかわすれさせて@"
	text_ram wStringBuffer2
	text "をおぼえますか？"
	done

Text_MoveForgetCount::
	text "1 2<……>@"
	text_pause
	text_end

	text_end ; unreferenced

_MoveForgotText::
	text "ポカン！@"
	text_pause
	text_start
	para "@"
	text_ram wMonOrItemNameBuffer
	text "を忘れた！@"
	text_ram wStringBuffer1
	text "。"
	para "そして…"
	prompt

_MoveCantForgetHMText::
	text "ひでんわざはいまわ"
	line "すれられません。"
	prompt

_CardFlipPlayWithThreeCoinsText::
	text "コイン3まいで1か"
	line "いあそびますか？"
	done

_CardFlipNotEnoughCoinsText::
	text "コインがたり"
	line "ません…"
	prompt

_CardFlipChooseACardText::
	text "カードをえらん"
	line "でね。"
	done

_CardFlipPlaceYourBetText::
	text "かけてください。"
	done

_CardFlipPlayAgainText::
	text "もういちど遊ぶ？"
	done

_CardFlipShuffledText::
	text "カードをきりなお"
	line "した。"
	prompt

_CardFlipYeahText::
	text "や<KOUGEKI>ね！"
	done

_CardFlipDarnText::
	text "くそっ…"
	done

_GearTodayText::
	text_today
	text_end

	text_end ; unreferenced

_GearEllipseText::
	text "<……>"
	done

_GearOutOfServiceText::
	text "けんがいです。"
	prompt

_PokegearAskWhoCallText::
	text "だれに電話をか"
	line "けますか？"
	done

_PokegearPressButtonText::
	text "なにかボタンを"
	line "おして"
	done

_PokegearAskDeleteText::
	text "この番号をけし"
	line "ますか？"
	done

_BuenaAskWhichPrizeText::
	text "どのけいひんと"
	line "交換しますか？"
	done

_BuenaIsThatRightText::
	text "@"
	text_ram wStringBuffer1
	text_start
	line "でよろしいですか？"
	done

_BuenaHereYouGoText::
	text "はいどうぞ！"

	para ""
	done

_BuenaNotEnoughPointsText::
	text "ポイントがたり"
	line "ません。"

	para ""
	done

_BuenaNoRoomText::
	text "これ以上もて"
	line "ません。"

	para ""
	done

_BuenaComeAgainText::
	text "またおこしくださ"
	line "い！！"
	done

_BTExcuseMeText::
	text "すみません！"

	para ""
	done

_ExcuseMeYoureNotReadyText::
	text "すみません。"
	line "準備ができていない"
	cont "ようです"

	para ""
	done

_BattleTowerReturnWhenReadyText::
	text "準備ができたらまた"
	line "きてくださいね。"
	done

_NeedAtLeastThreeMonText::
	text "さんかには3びき"
	line "以上必要です。"

	para ""
	done

_EggDoesNotQualifyText::
	text "タマゴはさんかで"
	line "きません。"

	para ""
	done

_OnlyThreeMonMayBeEnteredText::
	text "3びきしかさんかで"
	line "きません。"

	para ""
	done

_TheMonMustAllBeDifferentKindsText::
	text "この@"
	text_ram wStringBuffer2
	text "びきの<POKEMON>は"
	line "全部ちがう種類に"
	cont "してください"

	para ""
	done

_TheMonMustNotHoldTheSameItemsText::
	text "この@"
	text_ram wStringBuffer2
	text "びきの<POKEMON>は"
	line "おなじ道具をも"
	cont "たせられません。"

	para ""
	done

_YouCantTakeAnEggText::
	text "タマゴはダメ"
	line "ですよ！"

	para ""
	done

_BallDodgedText::
	text "ボールをかわされ"
	line "た！この<POKEMON>は"
	cont "つかまえられない！"
	prompt

_BallMissedText::
	text "うまくあたらな"
	line "か<KOUGEKI>ぞ！"
	prompt

_BallBrokeFreeText::
	text "だめだ！<POKEMON>が"
	line "ボールからで"
	cont "てきた！"
	prompt

_BallAppearedCaughtText::
	text "ああ！つかまえたと"
	line "思<KOUGEKI>のに！"
	prompt

_BallAlmostHadItText::
	text "残念！もうすこし"
	line "だ<KOUGEKI>のに"
	prompt

_BallSoCloseText::
	text "くそっ！もうすこし"
	line "で…！"
	prompt

Text_BallCaught::
	text "や<KOUGEKI>ー！つか"
	line "まえた@"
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
	text "はマサキの<PC>"
	line "にてんそうされた。"
	prompt

_NewDexDataText::
	text_ram wEnemyMonNickname
	text "のデータがずかんに"
	line "とうろくされた！@"
	sound_slot_machine_start
	text_promptbutton
	text_end
	text_end ; unreferenced

_AskGiveNicknameText::
	text "@"
	text_ram wStringBuffer1
	text_start
	line "にニックネームつ"
	line "ける？"
	done

_ItemStatRoseText::
	text_ram wStringBuffer1
	text "の@"
	text_ram wStringBuffer2
	text "があが<KOUGEKI>。"
	prompt

_ItemCantUseOnMonText::
	text "この<POKEMON>には"
	line "つかえません。"
	prompt

_RepelUsedEarlierIsStillInEffectText::
	text "前につか<KOUGEKI>むしよ"
	line "けスプレーのこうか"
	cont "がのこっ<WATASHI>"
	prompt

_PlayedFluteText::
	text "<POKEMON>のふえ"
	line "をふく"
	para "うーんいいねいろだ"
	line "なぁ！"
	prompt

_FluteWakeUpText::
	text "ねていた<POKEMON>が"
	line "みんな起きた！"
	prompt

Text_PlayedPokeFlute::
	text "<PLAYER>は"
	line "<POKEMON>のふえ"
	cont "をふく@"
	text_promptbutton
	text_end
	text_end ; unreferenced

_BlueCardBalanceText::
	text "げんざいの@"
	text_decimal wBlueCardBalance, 1, 2
	text "ポイントです。"
	done

_CoinCaseCountText::
	text "コイン：@"
	text_decimal wCoins, 2, 4
	text_end

	text_end ; unreferenced

_RaiseThePPOfWhichMoveText::
	text "どのわざのピーピー"
	line "をあげますか？"
	done

_RestoreThePPOfWhichMoveText::
	text "どのわざのピーピー"
	line "を回復しますか？"
	done

_PPIsMaxedOutText::
	text_ram wStringBuffer2
	text "のピーピーはも"
	line "ういっぱいだ。"
	prompt

_PPsIncreasedText::
	text_ram wStringBuffer2
	text "のピーピーが"
	line "ふえた。"
	prompt

_PPRestoredText::
	text "ピーピーが"
	line "回復した。"
	prompt

_SentTrophyHomeText::
	text "トロフィーがある！@"
	sound_dex_fanfare_50_79
	text_start

	para "@"
	text_ram wPlayerName
	text "トロフィーをいえに"
	line "おく<KOUGEKI>。"
	prompt

_ItemLooksBitterText::
	text "にがそうだなぁ…"
	prompt

_ItemCantUseOnEggText::
	text "タマゴにはつか"
	line "えません。"
	prompt

_ItemOakWarningText::
	text "オーキド"
	line "「<PLAYER>！"
	cont "今はつかうときでは"
	cont "ないぞ！"
	prompt

_ItemBelongsToSomeoneElseText::
	text "それはほかのひとの"
	line "ものだぞ！"
	prompt

_ItemWontHaveEffectText::
	text "使<TM>もこうかが"
	line "ないよ。"
	prompt

_BallBlockedText::
	text "<TRAINER>にボール"
	line "をはじかれた！"
	prompt

_BallDontBeAThiefText::
	text "どろぼうはいけ"
	line "ません！"
	prompt

_NoCyclingText::
	text "ここでは自転車にの"
	line "れません。"
	prompt

_ItemCantGetOnText::
	text "今はのれない。@"
	text_ram wStringBuffer1
	text "。"
	prompt

_BallBoxFullText::
	text "ボックスがいっぱ"
	line "いでいまはつか"
	cont "えません。"
	prompt

_ItemUsedText::
	text "<PLAYER>は@"
	text_low
	text_ram wStringBuffer2
	text "。"
	done

_ItemGotOnText::
	text "<PLAYER>は@"
	text_low
	text_ram wStringBuffer2
	text "。"
	prompt

_ItemGotOffText::
	text "<PLAYER>は@"
	text_low
	text_ram wStringBuffer2
	text "。"
	prompt

_KnowsMoveText::
	text_ram wStringBuffer1
	text_start
	line "はすでに@"
	text_ram wStringBuffer2
	text "を覚え<WATASHI>。"
	prompt

_MoveKnowsOneText::
	text "この<POKEMON>はわざ"
	line "を1つしかおぼえぬ"
	done

_AskDeleteMoveText::
	text "おおそれを@"
	text_ram wStringBuffer1
	text "わすれさせますか？"
	done

_DeleterForgotMoveText::
	text "よし！<POKEMON>は"
	line "そのわざを忘れた！"
	done

_DeleterEggText::
	text "タマゴはわざを"
	line "覚えていないぞ！"
	done

_DeleterNoComeAgainText::
	text "そうか？またきてく"
	line "れよ。"
	done

_DeleterAskWhichMoveText::
	text "どのわざをわすれさ"
	line "せるんじゃ？"
	prompt

_DeleterIntroText::
	text "うーん…そうじゃわ"
	line "しはわすれおやじ。"
	para "<POKEMON>のわざを"
	line "わすれさせられる。"
	para "わざをわすれさせ"
	line "ますか？"
	done

_DeleterAskWhichMonText::
	text "どの<POKEMON>じゃ？"
	prompt

_DSTIsThatOKText::
	text "サマータイムになり"
	line "ます。いいですか？"
	done

_TimeAskOkayText::
	text "これでいいですか？"
	done

_TimesetAskDSTText::
	text "サマータイムにか"
	line "えますか？"
	done

_TimesetDSTText::
	text "時計を1時間すすめ"
	line "ておきました。"
	prompt

_TimesetAskNotDSTText::
	text "サマータイムは"
	line "終わりましたか？"
	done

_TimesetNotDSTText::
	text "時計を1時間も"
	line "どしておきました。"
	prompt

_TimesetAskAdjustDSTText::
	text "サマータイムに"
	line "あわせますか？"
	done

_MomLostGearBookletText::
	text "ポケギアの説明しょ"
	line "なくしちゃ<KOUGEKI>"
	cont "んだ。"

	para "もうすこしあとで"
	line "またきてね。"
	prompt
