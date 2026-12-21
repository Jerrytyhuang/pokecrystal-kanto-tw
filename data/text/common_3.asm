_OakText6::
	text "きみの 名前は？"
	prompt

_OakText7::
	text "<PLAYER>、"
	line "準備は いいか？"

	para "きみだけの"
	line "ポケモン"
	cont "ものがたりが、"
	para "いま 始まる。"

	para "うれしい ことも"
	line "くるしい ことも"
	para "あるだろう。"

	para "ゆめと ぼうけんの"
	line "ポケモンの 世界へ"
	para "いざ出発！"

	para "いってらっしゃい！"
	line "また あとで"
	cont "あおう！"
	done

_ClockTimeMayBeWrongText::
	text "時計が くるってい"
	line "る"
	cont "かも しれません。"

	para "じこくをあわせなお"
	line "して"
	prompt

_ClockSetWithControlPadText::
	text "じゅうじキーで設定"

	para "決定:エーボタン"
	line "やめる:ビーボタン"
	done

_ClockIsThisOKText::
	text "これで いいですか"
	line "？"
	done

_ClockHasResetText::
	text "時計をあわせました"
	line "。"
	done

_LinkTimeoutText::
	text "時間がたちすぎまし"
	line "た"
	cont "もういちどためして"
	cont "ね。"
	prompt

_LinkTradeCantBattleText::
	text "この ポケモンを"
	line "効果ん すると"
	cont "たたかえなく"
	cont "なるよ。"
	prompt

_LinkAbnormalMonText::
	text "友達の @"
	text_ram wStringBuffer1
	text_start
	line "が おかしい"
	cont "みたいだ！"
	prompt

_LinkAskTradeForText::
	text "@"
	text_ram wBufferTrademonNickname
	text_start
	line "と @"
	text_ram wStringBuffer1
	text "を 効果んしますか"
	line "？"
	done

_MobileBattleMustPickThreeMonText::
	text "モバイル 対戦では"
	line "3びき えらんで"
	cont "たたかいます。"

	para "これで いいですか"
	line "？"
	done

_MobileBattleMoreInfoText::
	text "モバイル 対戦の"
	line "説明をききますか？"
	cont "？"
	done

_MobileBattleRulesText::
	text "モバイル 対戦は"
	line "3びきを えらびます"
	cont "。"

	para "1にちに 10ぷんまで"
	line "対戦 できます。"
	cont "。"

	para "時間ないにきまらぬ"
	line "時"
	cont "たおれた数が"
	cont "少ない"
	cont "ほうが かち です。"
	cont "。"

	para "おなじ かずの"
	line "ときは"
	cont "へった 体力が"
	cont "すくない"
	cont "。"
	done

_WouldYouLikeToMobileBattleText::
	text "今日の のこり"
	line "対戦 時間 @"
	text_decimal wStringBuffer2, 1, 2
	text "ふん。"

	para "対戦 しますか？"
	done

_WantAQuickMobileBattleText::
	text "今日は あと @"
	text_decimal wStringBuffer2, 1, 2
	text "ふん"
	line "しか ありません。"

	para "いそいで"
	line "やりますか？"
	done

_WantToRushThroughAMobileBattleText::
	text "今日は あと 1ぷん"
	line "しか ありません！"

	para "いそいで"
	line "やりますか？"
	done

_PleaseTryAgainTomorrowText::
	text "今日ののこり時間は"
	line "1ぷんを きりました"
	cont "！"

	para "また 明日"
	line "ためしてね"
	done

_TryAgainUsingSameSettingsText::
	text "おなじ 設定で"
	line "もういちどためしま"
	cont "すか"
	done

_MobileBattleLessThanOneMinuteLeftText::
	text "今日ののこり時間は"
	line "1ぷんを きりました"
	cont "！"
	done

_MobileBattleNoTimeLeftForLinkingText::
	text "今日の通信時間"
	line "は もう ありません"
	cont "。"
	done

_PickThreeMonForMobileBattleText::
	text "対戦に だす"
	line "3びきを えらんでね"
	cont "。"
	done

_MobileBattleRemainingTimeText::
	text "今日の のこり"
	line "対戦 時間 @"
	text_decimal wStringBuffer2, 1, 2
	text "ふん。"
	done

_WouldYouLikeToSaveTheGameText::
	text "レポートにかきます"
	line "か？"
	done

_SavingDontTurnOffThePowerText::
	text "レポートかきこみ中"
	line "…"
	cont "でんげんをきらない"
	cont "で！"
	done

_SavedTheGameText::
	text "<PLAYER>は レポー"
	line "トに"
	cont "しっかり"
	cont "かきこんだ！"
	done

_AlreadyASaveFileText::
	text "まえに かかれた"
	line "レポートが"
	cont "あります。"
	done

_AnotherSaveFileText::
	text "べつの レポートが"
	line "あり。うわがきする"
	cont "？"
	done

_SaveFileCorruptedText::
	text "レポートがこわれて"
	line "る！"
	prompt

_ChangeBoxSaveText::
	text "ボックスを"
	line "変えるとき"
	cont "レポートを"
	cont "かきますが"
	cont "よろしい ですか？"
	done

_MoveMonWOMailSaveText::
	text "ポケモンをうごかす"
	line "たび"
	cont "レポートを"
	cont "かきますが"
	cont "よろしい ですか？"
	done

_WindowAreaExceededErrorText:: ; unreferenced
	text "ウィンドウ 保存"
	line "じょうげんをこえま"
	cont "した"
	done

_WindowPoppingErrorText::
	text "とじる ウィンドウ"
	line "が"
	cont "ありません。"
	done

_CorruptedEventText:: ; unreferenced
	text "イベントデータいじ"
	line "ょう"
	prompt

_ObjectEventText::
	text "オブジェクト"
	line "イベント"
	done

_BGEventText::
	text "はいけい イベント"
	done

_CoordinatesEventText::
	text "ざひょう イベント"
	done

_ReceivedItemText::
	text "<PLAYER>は"
	line "@"
	text_ram wStringBuffer4
	text "。"
	done

_PutItemInPocketText::
	text "<PLAYER>は @"
	text_ram wStringBuffer1
	text_start
	line "を @"
	text_ram wStringBuffer3
	text "。"
	prompt

_PocketIsFullText::
	text "@"
	text_ram wStringBuffer3
	text_start
	line "に いれられない…"
	prompt

_SeerSeeAllText::
	text "なんでも みえる。"
	line "なんでも"
	cont "しってる…"

	para "きみのポケモンのこ"
	line "とも"
	cont "もちろんおみとおし"
	cont "だ！"
	cont "！"
	done

_SeerCantTellAThingText::
	text "な、なにぃ？"
	line "まったく"
	cont "みえない！"

	para "どうして わしに"
	line "わからないのじゃ？"
	done

_SeerNameLocationText::
	text "ふむ… きみは"
	line "@"
	text_ram wSeerCaughtLocation
	text_start
	cont "で @"
	text_ram wSeerNickname
	text "に あったのじゃな"
	line "！"
	prompt

_SeerTimeLevelText::
	text "そのときの 時間は"
	line "@"
	text_ram wSeerTimeOfDay
	text "！"

	para "そのときの"
	line "レベルは"
	cont "@"
	text_ram wSeerCaughtLevelString
	text "！"

	para "どうじゃ？"
	line "あたりかの？"
	cont "？"
	prompt

_SeerTradeText::
	text "ふむ… @"
	text_ram wSeerNickname
	text "は"
	line "@"
	text_ram wSeerOT
	text "と"
	cont "効果んしたのじゃな"
	cont "？"

	para "@"
	text_ram wSeerOT
	text "は"
	line "@"
	text_ram wSeerCaughtLocation
	text_start
	cont "で @"
	text_ram wSeerNickname
	text "に あったのじゃな"
	line "！"
	prompt

_SeerNoLocationText::
	text "なんと！"
	line "おどろいた！"
	cont "！"

	para "理由は わからぬが"
	line "すごい ことじゃ！"
	cont "とくべつな こ"
	cont "じゃな。"

	para "あった 場所は"
	line "わからぬが、"
	cont "そのときの"
	cont "レベルは @"
	text_ram wSeerCaughtLevelString
	text "。"

	para "どうじゃ？"
	line "あたりかの？"
	cont "？"
	prompt

_SeerEggText::
	text "こらっ！"

	para "それは タマゴ"
	line "じゃ！"

	para "まだ あったとは"
	line "いえぬぞ…"
	done

_SeerDoNothingText::
	text "ふふふ！"
	line "なにもしない"
	cont "のも おみとおしじ"
	cont "ゃ！"
	done

_SeerMoreCareText::
	text "そうそう…"

	para "もっと 大切に"
	line "育ててやるんじゃぞ"
	cont "。"
	cont "。"
	done

_SeerMoreConfidentText::
	text "そうそう…"

	para "すこし せいちょう"
	line "した ようじゃな。"

	para "@"
	text_ram wSeerNickname
	text "まえより じしんが"
	line "ついた みたいじゃ"
	cont "。"
	done

_SeerMuchStrengthText::
	text "そうそう…"

	para "@"
	text_ram wSeerNickname
	text "そだって"
	line "だいぶつよくなった"
	cont "な。"
	cont "。"
	done

_SeerMightyText::
	text "そうそう…"

	para "たしかに かなり"
	line "つよく なったのう"
	cont "！"

	para "この @"
	text_ram wSeerNickname
	text_start
	line "は たくさんの 勝負"
	cont "を くぐりぬけたな"
	cont "。"

	para "とても じしんに"
	line "あふれて おる。"
	done

_SeerImpressedText::
	text "そうそう…"

	para "きみの ねっしんさ"
	line "には"
	cont "かんしん するぞ。"

	para "こんなに"
	line "強い @"
	text_ram wSeerNickname
	text_start
	cont "ひさしぶり じゃ。"
	cont "。"

	para "だれが みても"
	line "@"
	text_ram wSeerNickname
	text "勝負に"
	cont "もえる はずじゃ。"
	done

_CongratulationsYourPokemonText::
	text "おめでとう！"
	line "きみの"
	cont "@"
	text_ram wStringBuffer2
	text_end

	text_end ; unreferenced

_EvolvedIntoText::
	text_start
	para "@"
	text_ram wStringBuffer1
	text "に"
	line "進化 した！"
	done

_StoppedEvolvingText::
	text "あれ？ @"
	text_ram wStringBuffer2
	text_start
	line "は 進化を やめた！"
	prompt

_EvolvingText::
	text "おや！？ @"
	text_ram wStringBuffer2
	text_start
	line "の ようすが…！"
	done

_MartHowManyText::
	text "いくつ かいますか"
	line "？"
	done

_MartFinalPriceText::
	text_decimal wItemQuantityChange, 1, 2
	text "こ @"
	text_ram wStringBuffer2
	text_start
	line "合計 @"
	text_decimal hMoneyTemp, 3, 6
	text "えん です。"
	done

_HerbShopLadyIntroText::
	text "ようこそ ぼうや。"

	para "やすく て よく聞く"
	line "かんぽうやく"
	cont "だよ。"

	para "ききめは"
	line "ばつぐんだが"
	cont "すこし にがいから"
	cont "ね。"

	para "ポケモンはいやがる"
	line "かも"
	cont "しれないよ。"

	para "ふぉっふぉっふぉ…"
	done

_HerbalLadyHowManyText::
	text "いくつ かいますか"
	line "？"
	done

_HerbalLadyFinalPriceText::
	text_decimal wItemQuantityChange, 1, 2
	text "こ @"
	text_ram wStringBuffer2
	text_start
	line "合計 @"
	text_decimal hMoneyTemp, 3, 6
	text "えん だよ。"
	done

_HerbalLadyThanksText::
	text "ありがとうよ。"
	line "ふぉっふぉっふぉ…"
	done

_HerbalLadyPackFullText::
	text "おや？ リュックが"
	line "いっぱい だよ。"
	done

_HerbalLadyNoMoneyText::
	text "ふぉっふぉっ…"
	line "おかねが"
	cont "たりないよ。"
	done

_HerbalLadyComeAgainText::
	text "また おいでね。"
	line "ふぉっふぉっふぉ…"
	done

_BargainShopIntroText::
	text "ねえ、おかいどく品"
	line "を"
	cont "みて いかないか？"

	para "よそでは かえない"
	line "めずらしい道具だよ"
	cont "。"

	para "ただし 1こずつ"
	line "しか ないからね。"
	done

_BargainShopFinalPriceText::
	text_ram wStringBuffer2
	text_start
	line "は @"
	text_decimal hMoneyTemp, 3, 6
	text "えん。買うかい？"
	done

_BargainShopThanksText::
	text "まいど あり。"
	done

_BargainShopPackFullText::
	text "おっと、リュックが"
	line "いっぱい"
	cont "みたいだな。"
	done

_BargainShopSoldOutText::
	text "それは もう"
	line "うりきれ。"
	cont "ほかを みてくれ。"
	done

_BargainShopNoFundsText::
	text "おっと、おかねが"
	line "たりない"
	cont "みたいだな。"
	done

_BargainShopComeAgainText::
	text "また こんど"
	line "のぞいて くれよ。"
	done

_PharmacyIntroText::
	text "どうした？"
	line "くすりが"
	cont "ひつよう なのか？"
	done

_PharmacyHowManyText::
	text "いくつ かいますか"
	line "？"
	done

_PharmacyFinalPriceText::
	text_decimal wItemQuantityChange, 1, 2
	text "こ @"
	text_ram wStringBuffer2
	text_start
	line "合計 @"
	text_decimal hMoneyTemp, 3, 6
	text "えん じゃ。"
	done

_PharmacyThanksText::
	text "まいど あり！"
	done

_PharmacyPackFullText::
	text "これいじょう"
	line "もてない ぞ。"
	done

_PharmacyNoMoneyText::
	text "おや？ おかねが"
	line "たりない"
	cont "ようじゃ。"
	done

_PharmacyComeAgainText::
	text "そうか。"
	line "また くるがよい。"
	done

_NothingToSellText::
	text "うれる ものが"
	line "ないみたい だね。"
	prompt

_MartSellHowManyText::
	text "いくつ うりますか"
	line "？"
	done

_MartSellPriceText::
	text "かいとりは"
	line "@"
	text_decimal hMoneyTemp, 3, 6
	text "えん です。"

	para "よろしい ですか？"
	done

_MartWelcomeText::
	text "いらっしゃいませ！"
	line "なにか ごようです"
	cont "か？"
	done

_MartThanksText::
	text "はい どうぞ。"
	line "ありがとうございま"
	cont "す！"
	done

_MartNoMoneyText::
	text "おかねが"
	line "たりない"
	cont "ようです。"
	done

_MartPackFullText::
	text "これいじょう"
	line "道具を"
	cont "もてない"
	cont "ようです。"
	done

_MartCantBuyText::
	text "その 道具は"
	line "かいとれません。"
	prompt

_MartComeAgainText::
	text "また おこしくださ"
	line "い！"
	done

_MartAskMoreText::
	text "ほかに ごようは"
	line "ありますか？"
	done

_MartBoughtText::
	text_ram wStringBuffer2
	text_start
	line "@"
	text_decimal hMoneyTemp, 3, 6
	text "えん に なった。"
	done

_SlotsBetHowManyCoinsText::
	text "コインを"
	line "なんまい？"
	done

_SlotsStartText::
	text "スタート！"
	done

_SlotsNotEnoughCoinsText::
	text "コインが"
	line "たりません。"
	prompt

_SlotsRanOutOfCoinsText::
	text "くそっ…"
	line "コインぎれだ"
	cont "……"
	done

_SlotsPlayAgainText::
	text "もういちど 遊ぶ？"
	done

_SlotsLinedUpText::
	text "そろった！"
	line "コイン @"
	text_ram wStringBuffer2
	text "まい ゲット！"
	done

_SlotsDarnText::
	text "ざんねん！"
	done

_MobileStadiumEntryText::
	text "エヌ64 ポケモンス"
	line "タジアム"
	cont "きんぎんの"
	cont "モバイル"
	cont "スタジアムをよみま"
	cont "す。"
	cont "。"

	para "よみこみますか？"
	done

_MobileStadiumSuccessText::
	text "てんそう"
	line "かんりょう。"

	para "エヌ64 ポケモンス"
	line "タジアム"
	cont "きんぎんで"
	cont "モバイル"
	cont "スタジアムをたのし"
	cont "んで"
	cont "ください。"

	para ""
	done

_MainMenuTimeUnknownText::
	text "じこくが"
	line "ふめいです。"
	done

_DeleteSavedLoginPasswordText::
	text "保存したパスワード"
	line "を けしますか？"
	done

_DeletedTheLoginPasswordText::
	text "パスワードをけしま"
	line "した"
	done

_MobilePickThreeMonForBattleText::
	text "対戦に だす"
	line "3びきを えらんでね"
	cont "。"
	prompt

_MobileUseTheseThreeMonText::
	text_ram wMobileParticipant1Nickname
	text "、"
	line "@"
	text_ram wMobileParticipant2Nickname
	text "と"
	cont "@"
	text_ram wMobileParticipant3Nickname
	text "。"

	para "この 3びきで"
	line "いい？"
	cont "？"
	done

_MobileOnlyThreeMonMayEnterText::
	text "3びき しか"
	line "だせません。"
	prompt

_MobileCardFolderIntro1Text::
	text "カードフォルダには"
	line "自分と 友達の"

	para "カードを"
	line "しまえます。"
	cont "名前や電話番号"
	cont "などが かいて"
	cont "あります"

	para ""
	done

_MobileCardFolderIntro2Text::
	text "これがあなたのカー"
	line "ド。"

	para "電話番号をいれて"
	line "友達と カードを"
	cont "効果ん できます。"

	para ""
	done

_MobileCardFolderIntro3Text::
	text "友達の カードで"
	line "ポケモンセンター2"
	cont "かい"
	cont "電話 から"
	cont "かけることができま"
	cont "す。"

	para ""
	done

_MobileCardFolderIntro4Text::
	text "カードを"
	line "守るため、"
	cont "フォルダにパスワー"
	cont "ドを"
	cont "つけて ください。"
	cont "。"

	para ""
	done

_MobileCardFolderAskDeleteText::
	text "フォルダを"
	line "けすと、"
	cont "なかの カードと"
	cont "パスワードも"
	cont "きえて しまいます"
	cont "。"

	para "いちど けすと"
	line "もどせません。"
	cont "注意してください。"

	para "フォルダをけします"
	line "か？"
	done

_MobileCardFolderDeleteAreYouSureText::
	text "本当にけしますか？"
	done

_MobileCardFolderDeletedText::
	text "フォルダをけしまし"
	line "た。"

	para ""
	done

_MobileCardFolderAskOpenOldText::
	text "まえの ぼうけんの"
	line "フォルダが"
	cont "あります。"

	para "ひらきますか？"
	done

_MobileCardFolderAskDeleteOldText::
	text "ふるい フォルダを"
	line "けしますか？"
	done

_MobileCardFolderFinishRegisteringCardsText::
	text "とうろくを終わりま"
	line "すか"
	cont "？"
	done

_PhoneWrongNumberText::
	text "あれ？ ごめんなさ"
	line "い"
	cont "かけまちがえ"
	cont "ました！"
	done

_PhoneClickText::
	text "ガチャッ！"
	done

_PhoneEllipseText::
	text "<……>"
	done

_PhoneOutOfAreaText::
	text "おかけの 番号は"
	line "つうじません。"
	done

_PhoneJustTalkToThemText::
	text "ちょくせつ"
	line "はなして"
	cont "みよう！"
	done

_PhoneThankYouText::
	text "ありがとう！"
	done

_SpaceSpaceColonText:: ; unreferenced
	text " :"
	done

_PasswordAskResetText::
	text "パスワード"
	line "せいかい！"
	cont "続きから を"
	cont "えらんで"
	cont "設定をなおしてね。"
	prompt

_PasswordWrongText::
	text "パスワードが"
	line "ちがう！"
	prompt

_PasswordAskResetClockText::
	text "時計をなおしますか"
	line "？"
	done

_PasswordAskEnterText::
	text "パスワードをいれて"
	line "ね。"
	done

_ClearAllSaveDataText::
	text "レポートを すべて"
	line "けしますか？"
	done

_LearnedMoveText::
	text_ram wMonOrItemNameBuffer
	text "を 覚えた！"
	line "@"
	text_ram wStringBuffer2
	text "！@"
	sound_dex_fanfare_50_79
	text_promptbutton
	text_end

_MoveAskForgetText::
	text "どの わざを"
	next "わすれさせますか？"
	done

_StopLearningMoveText::
	text "覚えるのを"
	line "@"
	text_ram wStringBuffer2
	text "やめますか？"
	done

_DidNotLearnMoveText::
	text_ram wMonOrItemNameBuffer
	text_start
	line "は おぼえなかった"
	cont "。"
	cont "@"
	text_ram wStringBuffer2
	text "。"
	prompt

_AskForgetMoveText::
	text_ram wMonOrItemNameBuffer
	text_start
	line "を おぼえさせたい"
	cont "！"
	cont "@"
	text_ram wStringBuffer2
	text "。"
	para "しかし @"
	text_ram wMonOrItemNameBuffer
	text_start
	line "は わざを 4つしか"
	cont "覚えられない。"
	para "どれか わすれさせ"
	line "て"
	cont "@"
	text_ram wStringBuffer2
	text "を おぼえますか？"
	done

Text_MoveForgetCount::
	text "1、2……@"
	text_pause
	text_end

	text_end ; unreferenced

_MoveForgotText::
	text "ポカン！ @"
	text_pause
	text_start
	para "@"
	text_ram wMonOrItemNameBuffer
	text "を 忘れた！"
	line "@"
	text_ram wStringBuffer1
	text "。"
	para "そして…"
	prompt

_MoveCantForgetHMText::
	text "ひ電話ざは いま"
	line "わすれられません。"
	prompt

_CardFlipPlayWithThreeCoinsText::
	text "コイン3まいで"
	line "1かい"
	cont "あそびますか？"
	done

_CardFlipNotEnoughCoinsText::
	text "コインが"
	line "たりません…"
	prompt

_CardFlipChooseACardText::
	text "カードを"
	line "えらんでね。"
	done

_CardFlipPlaceYourBetText::
	text "かけて ください。"
	done

_CardFlipPlayAgainText::
	text "もういちど 遊ぶ？"
	done

_CardFlipShuffledText::
	text "カードを切りなおし"
	line "た。"
	prompt

_CardFlipYeahText::
	text "やったね！"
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
	text "けんがい です。"
	prompt

_PokegearAskWhoCallText::
	text "だれに 電話を"
	line "かけますか？"
	done

_PokegearPressButtonText::
	text "なにか ボタンを"
	line "おして"
	done

_PokegearAskDeleteText::
	text "この 番号を"
	line "けしますか？"
	done

_BuenaAskWhichPrizeText::
	text "どの けいひんと"
	line "効果ん しますか？"
	done

_BuenaIsThatRightText::
	text "@"
	text_ram wStringBuffer1
	text_start
	line "で よろしい"
	cont "ですか？"
	done

_BuenaHereYouGoText::
	text "はい どうぞ！"

	para ""
	done

_BuenaNotEnoughPointsText::
	text "ポイントがたりませ"
	line "ん。"

	para ""
	done

_BuenaNoRoomText::
	text "これいじょう"
	line "もてません。"

	para ""
	done

_BuenaComeAgainText::
	text "また おこしくださ"
	line "い！"
	cont "！"
	done

_BTExcuseMeText::
	text "すみません！"

	para ""
	done

_ExcuseMeYoureNotReadyText::
	text "すみません。準備が"
	line "できて いないよう"
	cont "です"

	para ""
	done

_BattleTowerReturnWhenReadyText::
	text "準備が できたら"
	line "また きてください"
	cont "ね。"
	done

_NeedAtLeastThreeMonText::
	text "さんかには 3びき"
	line "いじょうひつようで"
	cont "す。"

	para ""
	done

_EggDoesNotQualifyText::
	text "タマゴは さんか"
	line "できません。"

	para ""
	done

_OnlyThreeMonMayBeEnteredText::
	text "3びき しか"
	line "さんか できません"
	cont "。"

	para ""
	done

_TheMonMustAllBeDifferentKindsText::
	text "この @"
	text_ram wStringBuffer2
	text "びきの ポケモンは"
	line "ぜんぶ ちがう"
	cont "種類にしてください"

	para ""
	done

_TheMonMustNotHoldTheSameItemsText::
	text "この @"
	text_ram wStringBuffer2
	text "びきの ポケモンは"
	line "おなじ 道具を"
	cont "もたせられません。"

	para ""
	done

_YouCantTakeAnEggText::
	text "タマゴは"
	line "ダメですよ！"

	para ""
	done

_BallDodgedText::
	text "ボールを"
	line "かわされた！"
	cont "この ポケモンは"
	cont "つかまえられない！"
	prompt

_BallMissedText::
	text "うまく あたらなか"
	line "った"
	cont "ぞ！"
	prompt

_BallBrokeFreeText::
	text "だめだ！"
	line "ポケモンが"
	cont "ボールから"
	cont "でてきた！"
	prompt

_BallAppearedCaughtText::
	text "ああ！ つかまえた"
	line "と"
	cont "おもった のに！"
	prompt

_BallAlmostHadItText::
	text "ざんねん！"
	line "もうすこし"
	cont "だったのに"
	prompt

_BallSoCloseText::
	text "くそっ！"
	line "もうすこしで…！"
	prompt

Text_BallCaught::
	text "やったー！"
	line "つかまえた"
	cont "@"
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
	text "は マサキの"
	line "パソコンに"
	cont "てんそう された。"
	prompt

_NewDexDataText::
	text_ram wEnemyMonNickname
	text "の データが"
	line "ずかんに"
	cont "とうろく された！@"
	sound_slot_machine_start
	text_promptbutton
	text_end
	text_end ; unreferenced

_AskGiveNicknameText::
	text "@"
	text_ram wStringBuffer1
	text_start
	line "にニックネームつけ"
	cont "る？"
	done

_ItemStatRoseText::
	text_ram wStringBuffer1
	text "の"
	line "@"
	text_ram wStringBuffer2
	text "が あがった。"
	prompt

_ItemCantUseOnMonText::
	text "この ポケモンには"
	line "つかえません。"
	prompt

_RepelUsedEarlierIsStillInEffectText::
	text "まえに つかった"
	line "むしよけスプレーの"
	cont "効果が のこってい"
	cont "る"
	prompt

_PlayedFluteText::
	text "ポケモンのふえを"
	line "ふく"
	para "うーん、いい"
	line "ねいろだ"
	cont "なぁ！"
	prompt

_FluteWakeUpText::
	text "ねていた"
	line "ポケモンが"
	cont "みんな おきた！"
	prompt

Text_PlayedPokeFlute::
	text "<PLAYER>は"
	line "ポケモンのふえを"
	cont "ふく@"
	text_promptbutton
	text_end
	text_end ; unreferenced

_BlueCardBalanceText::
	text "げんざいの"
	line "@"
	text_decimal wBlueCardBalance, 1, 2
	text "ポイント です。"
	done

_CoinCaseCountText::
	text "コイン:"
	line "@"
	text_decimal wCoins, 2, 4
	text_end

	text_end ; unreferenced

_RaiseThePPOfWhichMoveText::
	text "どの わざの"
	line "ピーピーを"
	cont "あげますか？"
	done

_RestoreThePPOfWhichMoveText::
	text "どの わざの"
	line "ピーピーを"
	cont "回復 しますか？"
	done

_PPIsMaxedOutText::
	text_ram wStringBuffer2
	text "の ピーピーは"
	line "もう いっぱいだ。"
	prompt

_PPsIncreasedText::
	text_ram wStringBuffer2
	text "の ピーピーが"
	line "ふえた。"
	prompt

_PPRestoredText::
	text "ピーピーが"
	line "回復した。"
	prompt

_SentTrophyHomeText::
	text "トロフィーが"
	line "ある！@"
	sound_dex_fanfare_50_79
	text_start

	para "@"
	text_ram wPlayerName
	text "トロフィーを"
	line "いえに おくった。"
	prompt

_ItemLooksBitterText::
	text "にがそう だなぁ…"
	prompt

_ItemCantUseOnEggText::
	text "タマゴには"
	line "つかえません。"
	prompt

_ItemOakWarningText::
	text "オーキド「<PLAYER>"
	line "！"
	cont "いまは"
	cont "使うときではないぞ"
	cont "！"
	prompt

_ItemBelongsToSomeoneElseText::
	text "それは ほかの人の"
	line "もの だぞ！"
	prompt

_ItemWontHaveEffectText::
	text "使っても"
	line "効果が ないよ。"
	prompt

_BallBlockedText::
	text "トレーナーに"
	line "ボールを"
	cont "はじかれた！"
	prompt

_BallDontBeAThiefText::
	text "どろぼうはいけませ"
	line "ん！"
	prompt

_NoCyclingText::
	text "ここでは 自転車に"
	line "のれません。"
	prompt

_ItemCantGetOnText::
	text "いまは のれない。"
	line "@"
	text_ram wStringBuffer1
	text "。"
	prompt

_BallBoxFullText::
	text "ボックスが"
	line "いっぱいで"
	cont "いまは"
	cont "つかえません。"
	prompt

_ItemUsedText::
	text "<PLAYER>は @"
	text_low
	text_ram wStringBuffer2
	text "。"
	done

_ItemGotOnText::
	text "<PLAYER>は @"
	text_low
	text_ram wStringBuffer2
	text "。"
	prompt

_ItemGotOffText::
	text "<PLAYER>は @"
	text_low
	text_ram wStringBuffer2
	text "。"
	prompt

_KnowsMoveText::
	text_ram wStringBuffer1
	text_start
	line "は すでに @"
	text_ram wStringBuffer2
	text "を おぼえている。"
	prompt

_MoveKnowsOneText::
	text "この ポケモンは"
	line "わざを 1つしかおぼ"
	cont "えぬ"
	done

_AskDeleteMoveText::
	text "おお、それを"
	line "@"
	text_ram wStringBuffer1
	text "わすれさせますか？"
	done

_DeleterForgotMoveText::
	text "よし！ ポケモンは"
	line "そのわざを"
	cont "忘れた！"
	done

_DeleterEggText::
	text "タマゴは わざを"
	line "おぼえて"
	cont "いないぞ！"
	done

_DeleterNoComeAgainText::
	text "そうか？"
	line "また きてくれよ。"
	done

_DeleterAskWhichMoveText::
	text "どの わざを"
	line "わすれさせるんじゃ"
	cont "？"
	prompt

_DeleterIntroText::
	text "うーん…"
	line "そうじゃ、"
	cont "わしは わすれおや"
	cont "じ。"
	para "ポケモンの わざを"
	line "わすれさせられる。"
	para "わざを"
	line "わすれさせますか？"
	done

_DeleterAskWhichMonText::
	text "どの ポケモンじゃ"
	line "？"
	prompt

_DSTIsThatOKText::
	text " サマータイムに"
	line "なります。"
	cont "いいですか？"
	done

_TimeAskOkayText::
	text "、"
	line "これで いいですか"
	cont "？"
	done

_TimesetAskDSTText::
	text "サマータイムに"
	line "かえますか？"
	done

_TimesetDSTText::
	text "時計を 1時間"
	line "すすめて"
	cont "おきました。"
	prompt

_TimesetAskNotDSTText::
	text "サマータイムは"
	line "終わりましたか？"
	done

_TimesetNotDSTText::
	text "時計を 1時間"
	line "もどして"
	cont "おきました。"
	prompt

_TimesetAskAdjustDSTText::
	text "サマータイムに"
	line "あわせますか？"
	done

_MomLostGearBookletText::
	text "ポケギアの 説明書"
	line "なくしちゃったんだ"
	cont "。"

	para "もうすこし あとで"
	line "また きてね。"
	prompt
