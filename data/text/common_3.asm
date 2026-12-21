_OakText6::
	text "きみの なまえは？"
	prompt

_OakText7::
	text "<PLAYER> "
	line "じゅんびは いいか？"

	para "きみだけの ポケモン"
	line "ものがたりが "
	para "いま はじまる。"

	para "うれしい ことも"
	line "くるしい ことも"
	para "あるだろう。"

	para "ゆめと ぼうけんの"
	line "ポケモンの せかいへ"
	para "いざしゅっぱつ！"

	para "いってらっしゃい！"
	line "また あとで あおう！"
	done

_ClockTimeMayBeWrongText::
	text "とけいが くるっている"
	line "かも しれません。"

	para "じこくをあわせなおして"
	prompt

_ClockSetWithControlPadText::
	text "じゅうじキーでせってい"

	para "けってい：エーボタン"
	line "やめる：ビーボタン"
	done

_ClockIsThisOKText::
	text "これで いいですか？"
	done

_ClockHasResetText::
	text "とけいをあわせました。"
	done

_LinkTimeoutText::
	text "じかんがたちすぎました"
	line "もういちどためしてね。"
	prompt

_LinkTradeCantBattleText::
	text "この ポケモンを"
	line "こうかん すると"
	cont "たたかえなく なるよ。"
	prompt

_LinkAbnormalMonText::
	text "ともだちの @"
	text_ram wStringBuffer1
	text_start
	line "が おかしい みたいだ！"
	prompt

_LinkAskTradeForText::
	text "@"
	text_ram wBufferTrademonNickname
	text_start
	line "と @"
	text_ram wStringBuffer1
	text "を こうかんしますか？"
	done

_MobileBattleMustPickThreeMonText::
	text "モバイル たいせんでは"
	line "3びき えらんで"
	cont "たたかいます。"

	para "これで いいですか？"
	done

_MobileBattleMoreInfoText::
	text "モバイル たいせんの"
	line "せつめいをききますか？"
	cont "？"
	done

_MobileBattleRulesText::
	text "モバイル たいせんは"
	line "3びきを えらびます。"

	para "1にちに 10ぷんまで"
	line "たいせん できます。"
	cont "。"

	para "じかんないにきまらぬとき"
	line "たおれたかずが すくない"
	cont "ほうが かち です。"
	cont "。"

	para "おなじ かずの ときは"
	line "へった たいりょくが すくない"
	cont "。"
	done

_WouldYouLikeToMobileBattleText::
	text "きょうの のこり"
	line "たいせん じかん @"
	text_decimal wStringBuffer2, 1, 2
	text "ふん。"

	para "たいせん しますか？"
	done

_WantAQuickMobileBattleText::
	text "きょうは あと @"
	text_decimal wStringBuffer2, 1, 2
	text "ふん"
	line "しか ありません。"

	para "いそいで やりますか？"
	done

_WantToRushThroughAMobileBattleText::
	text "きょうは あと 1ぷん"
	line "しか ありません！"

	para "いそいで やりますか？"
	done

_PleaseTryAgainTomorrowText::
	text "きょうののこりじかんは"
	line "1ぷんを きりました！"

	para "また あした ためしてね"
	done

_TryAgainUsingSameSettingsText::
	text "おなじ せっていで"
	line "もういちどためしますか"
	done

_MobileBattleLessThanOneMinuteLeftText::
	text "きょうののこりじかんは"
	line "1ぷんを きりました！"
	done

_MobileBattleNoTimeLeftForLinkingText::
	text "きょうのつうしんじかん"
	line "は もう ありません。"
	done

_PickThreeMonForMobileBattleText::
	text "たいせんに だす"
	line "3びきを えらんでね。"
	done

_MobileBattleRemainingTimeText::
	text "きょうの のこり"
	line "たいせん じかん @"
	text_decimal wStringBuffer2, 1, 2
	text "ふん。"
	done

_WouldYouLikeToSaveTheGameText::
	text "レポートにかきますか？"
	done

_SavingDontTurnOffThePowerText::
	text "レポートかきこみちゅう…"
	line "でんげんをきらないで！"
	done

_SavedTheGameText::
	text "<PLAYER>は レポートに"
	line "しっかり かきこんだ！"
	done

_AlreadyASaveFileText::
	text "まえに かかれた"
	line "レポートが あります。"
	done

_AnotherSaveFileText::
	text "べつの レポートが"
	line "あり。うわがきする？"
	done

_SaveFileCorruptedText::
	text "レポートがこわれてる！"
	prompt

_ChangeBoxSaveText::
	text "ボックスを かえるとき"
	line "レポートを かきますが"
	cont "よろしい ですか？"
	done

_MoveMonWOMailSaveText::
	text "ポケモンをうごかすたび"
	line "レポートを かきますが"
	cont "よろしい ですか？"
	done

_WindowAreaExceededErrorText:: ; unreferenced
	text "ウィンドウ ほぞん"
	line "じょうげんをこえました"
	done

_WindowPoppingErrorText::
	text "とじる ウィンドウが"
	line "ありません。"
	done

_CorruptedEventText:: ; unreferenced
	text "イベントデータいじょう"
	prompt

_ObjectEventText::
	text "オブジェクト イベント"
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
	line "なんでも しってる…"

	para "きみのポケモンのことも"
	line "もちろんおみとおしだ！"
	cont "！"
	done

_SeerCantTellAThingText::
	text "な なにい？"
	line "まったく みえない！"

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
	text "に あったのじゃな！"
	prompt

_SeerTimeLevelText::
	text "そのときの じかんは"
	line "@"
	text_ram wSeerTimeOfDay
	text "！"

	para "そのときの レベルは"
	line "@"
	text_ram wSeerCaughtLevelString
	text "！"

	para "どうじゃ？あたりかの？"
	line "？"
	prompt

_SeerTradeText::
	text "ふむ… @"
	text_ram wSeerNickname
	text "は"
	line "@"
	text_ram wSeerOT
	text "と"
	cont "こうかんしたのじゃな？"

	para "@"
	text_ram wSeerOT
	text "は"
	line "@"
	text_ram wSeerCaughtLocation
	text_start
	cont "で @"
	text_ram wSeerNickname
	text "に あったのじゃな！"
	prompt

_SeerNoLocationText::
	text "なんと！ おどろいた！"
	line "！"

	para "りゆうは わからぬが"
	line "すごい ことじゃ！"
	cont "とくべつな こ じゃな。"

	para "あった ばしょは"
	line "わからぬが そのときの"
	cont "レベルは @"
	text_ram wSeerCaughtLevelString
	text "。"

	para "どうじゃ？あたりかの？"
	line "？"
	prompt

_SeerEggText::
	text "こらっ！"

	para "それは タマゴ じゃ！"

	para "まだ あったとは"
	line "いえぬぞ…"
	done

_SeerDoNothingText::
	text "ふふふ！ なにもしない"
	line "のも おみとおしじゃ！"
	done

_SeerMoreCareText::
	text "そうそう…"

	para "もっと たいせつに"
	line "そだててやるんじゃぞ。"
	cont "。"
	done

_SeerMoreConfidentText::
	text "そうそう…"

	para "すこし せいちょう"
	line "した ようじゃな。"

	para "@"
	text_ram wSeerNickname
	text "まえより じしんが"
	line "ついた みたいじゃ。"
	done

_SeerMuchStrengthText::
	text "そうそう…"

	para "@"
	text_ram wSeerNickname
	text "そだって"
	line "だいぶつよくなったな。"
	cont "。"
	done

_SeerMightyText::
	text "そうそう…"

	para "たしかに かなり"
	line "つよく なったのう！"

	para "この @"
	text_ram wSeerNickname
	text_start
	line "は たくさんの しょうぶ"
	cont "を くぐりぬけたな。"

	para "とても じしんに"
	line "あふれて おる。"
	done

_SeerImpressedText::
	text "そうそう…"

	para "きみの ねっしんさには"
	line "かんしん するぞ。"

	para "こんなに"
	line "つよい @"
	text_ram wSeerNickname
	text_start
	cont "ひさしぶり じゃ。"
	cont "。"

	para "だれが みても"
	line "@"
	text_ram wSeerNickname
	text "しょうぶに"
	cont "もえる はずじゃ。"
	done

_CongratulationsYourPokemonText::
	text "おめでとう！ きみの"
	line "@"
	text_ram wStringBuffer2
	text_end

	text_end ; unreferenced

_EvolvedIntoText::
	text_start
	para "@"
	text_ram wStringBuffer1
	text "に"
	line "しんか した！"
	done

_StoppedEvolvingText::
	text "あれ？ @"
	text_ram wStringBuffer2
	text_start
	line "は しんかを やめた！"
	prompt

_EvolvingText::
	text "おや！？ @"
	text_ram wStringBuffer2
	text_start
	line "の ようすが…！"
	done

_MartHowManyText::
	text "いくつ かいますか？"
	done

_MartFinalPriceText::
	text_decimal wItemQuantityChange, 1, 2
	text "こ @"
	text_ram wStringBuffer2
	text_start
	line "ごうけい @"
	text_decimal hMoneyTemp, 3, 6
	text "えん です。"
	done

_HerbShopLadyIntroText::
	text "ようこそ ぼうや。"

	para "やすく て よくきく"
	line "かんぽうやく だよ。"

	para "ききめは ばつぐんだが"
	line "すこし にがいからね。"

	para "ポケモンはいやがるかも"
	line "しれないよ。"

	para "ふぉっふぉっふぉ…"
	done

_HerbalLadyHowManyText::
	text "いくつ かいますか？"
	done

_HerbalLadyFinalPriceText::
	text_decimal wItemQuantityChange, 1, 2
	text "こ @"
	text_ram wStringBuffer2
	text_start
	line "ごうけい @"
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
	line "おかねが たりないよ。"
	done

_HerbalLadyComeAgainText::
	text "また おいでね。"
	line "ふぉっふぉっふぉ…"
	done

_BargainShopIntroText::
	text "ねえ おかいどくひんを"
	line "みて いかないか？"

	para "よそでは かえない"
	line "めずらしいどうぐだよ。"

	para "ただし 1こずつ"
	line "しか ないからね。"
	done

_BargainShopFinalPriceText::
	text_ram wStringBuffer2
	text_start
	line "は @"
	text_decimal hMoneyTemp, 3, 6
	text "えん。かうかい？"
	done

_BargainShopThanksText::
	text "まいど あり。"
	done

_BargainShopPackFullText::
	text "おっと リュックが"
	line "いっぱい みたいだな。"
	done

_BargainShopSoldOutText::
	text "それは もう うりきれ。"
	line "ほかを みてくれ。"
	done

_BargainShopNoFundsText::
	text "おっと おかねが"
	line "たりない みたいだな。"
	done

_BargainShopComeAgainText::
	text "また こんど"
	line "のぞいて くれよ。"
	done

_PharmacyIntroText::
	text "どうした？ くすりが"
	line "ひつよう なのか？"
	done

_PharmacyHowManyText::
	text "いくつ かいますか？"
	done

_PharmacyFinalPriceText::
	text_decimal wItemQuantityChange, 1, 2
	text "こ @"
	text_ram wStringBuffer2
	text_start
	line "ごうけい @"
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
	line "たりない ようじゃ。"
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
	text "いくつ うりますか？"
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
	line "なにか ごようですか？"
	done

_MartThanksText::
	text "はい どうぞ。"
	line "ありがとうございます！"
	done

_MartNoMoneyText::
	text "おかねが"
	line "たりない ようです。"
	done

_MartPackFullText::
	text "これいじょう どうぐを"
	line "もてない ようです。"
	done

_MartCantBuyText::
	text "その どうぐは"
	line "かいとれません。"
	prompt

_MartComeAgainText::
	text "また おこしください！"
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
	text "コインを なんまい？"
	done

_SlotsStartText::
	text "スタート！"
	done

_SlotsNotEnoughCoinsText::
	text "コインが たりません。"
	prompt

_SlotsRanOutOfCoinsText::
	text "くそっ… コインぎれだ"
	line "……"
	done

_SlotsPlayAgainText::
	text "もういちど あそぶ？"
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
	text "エヌ64 ポケモンスタジアム"
	line "きんぎんの モバイル"
	cont "スタジアムをよみます。"
	cont "。"

	para "よみこみますか？"
	done

_MobileStadiumSuccessText::
	text "てんそう かんりょう。"

	para "エヌ64 ポケモンスタジアム"
	line "きんぎんで モバイル"
	cont "スタジアムをたのしんで"
	cont "ください。"

	para ""
	done

_MainMenuTimeUnknownText::
	text "じこくが ふめいです。"
	done

_DeleteSavedLoginPasswordText::
	text "ほぞんしたパスワード"
	line "を けしますか？"
	done

_DeletedTheLoginPasswordText::
	text "パスワードをけしました"
	done

_MobilePickThreeMonForBattleText::
	text "たいせんに だす"
	line "3びきを えらんでね。"
	prompt

_MobileUseTheseThreeMonText::
	text_ram wMobileParticipant1Nickname
	text " "
	line "@"
	text_ram wMobileParticipant2Nickname
	text "と"
	cont "@"
	text_ram wMobileParticipant3Nickname
	text "。"

	para "この 3びきで いい？"
	line "？"
	done

_MobileOnlyThreeMonMayEnterText::
	text "3びき しか"
	line "だせません。"
	prompt

_MobileCardFolderIntro1Text::
	text "カードフォルダには"
	line "じぶんと ともだちの"

	para "カードを しまえます。"
	line "なまえやでんわばんごう"
	cont "などが かいて あります"

	para ""
	done

_MobileCardFolderIntro2Text::
	text "これがあなたのカード。"

	para "でんわばんごうをいれて"
	line "ともだちと カードを"
	cont "こうかん できます。"

	para ""
	done

_MobileCardFolderIntro3Text::
	text "ともだちの カードで"
	line "ポケモンセンター2かい"
	cont "でんわ から"
	cont "かけることができます。"

	para ""
	done

_MobileCardFolderIntro4Text::
	text "カードを まもるため "
	line "フォルダにパスワードを"
	cont "つけて ください。"
	cont "。"

	para ""
	done

_MobileCardFolderAskDeleteText::
	text "フォルダを けすと "
	line "なかの カードと"
	cont "パスワードも"
	cont "きえて しまいます。"

	para "いちど けすと"
	line "もどせません。"
	cont "ちゅういしてください。"

	para "フォルダをけしますか？"
	done

_MobileCardFolderDeleteAreYouSureText::
	text "ほんとうにけしますか？"
	done

_MobileCardFolderDeletedText::
	text "フォルダをけしました。"

	para ""
	done

_MobileCardFolderAskOpenOldText::
	text "まえの ぼうけんの"
	line "フォルダが あります。"

	para "ひらきますか？"
	done

_MobileCardFolderAskDeleteOldText::
	text "ふるい フォルダを"
	line "けしますか？"
	done

_MobileCardFolderFinishRegisteringCardsText::
	text "とうろくをおわりますか"
	line "？"
	done

_PhoneWrongNumberText::
	text "あれ？ ごめんなさい"
	line "かけまちがえ ました！"
	done

_PhoneClickText::
	text "ガチャッ！"
	done

_PhoneEllipseText::
	text "<……>"
	done

_PhoneOutOfAreaText::
	text "おかけの ばんごうは"
	line "つうじません。"
	done

_PhoneJustTalkToThemText::
	text "ちょくせつ はなして"
	line "みよう！"
	done

_PhoneThankYouText::
	text "ありがとう！"
	done

_SpaceSpaceColonText:: ; unreferenced
	text " :"
	done

_PasswordAskResetText::
	text "パスワード せいかい！"
	line "つづきから を えらんで"
	cont "せっていをなおしてね。"
	prompt

_PasswordWrongText::
	text "パスワードが ちがう！"
	prompt

_PasswordAskResetClockText::
	text "とけいをなおしますか？"
	done

_PasswordAskEnterText::
	text "パスワードをいれてね。"
	done

_ClearAllSaveDataText::
	text "レポートを すべて"
	line "けしますか？"
	done

_LearnedMoveText::
	text_ram wMonOrItemNameBuffer
	text "を おぼえた！"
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
	text "おぼえるのを"
	line "@"
	text_ram wStringBuffer2
	text "やめますか？"
	done

_DidNotLearnMoveText::
	text_ram wMonOrItemNameBuffer
	text_start
	line "は おぼえなかった。"
	cont "@"
	text_ram wStringBuffer2
	text "。"
	prompt

_AskForgetMoveText::
	text_ram wMonOrItemNameBuffer
	text_start
	line "を おぼえさせたい！"
	cont "@"
	text_ram wStringBuffer2
	text "。"
	para "しかし @"
	text_ram wMonOrItemNameBuffer
	text_start
	line "は わざを 4つしか"
	cont "おぼえられない。"
	para "どれか わすれさせて"
	line "@"
	text_ram wStringBuffer2
	text "を おぼえますか？"
	done

Text_MoveForgetCount::
	text "１ ２……@"
	text_pause
	text_end

	text_end ; unreferenced

_MoveForgotText::
	text "ポカン！ @"
	text_pause
	text_start
	para "@"
	text_ram wMonOrItemNameBuffer
	text "を わすれた！"
	line "@"
	text_ram wStringBuffer1
	text "。"
	para "そして…"
	prompt

_MoveCantForgetHMText::
	text "ひでんわざは いま"
	line "わすれられません。"
	prompt

_CardFlipPlayWithThreeCoinsText::
	text "コイン3まいで 1かい"
	line "あそびますか？"
	done

_CardFlipNotEnoughCoinsText::
	text "コインが たりません…"
	prompt

_CardFlipChooseACardText::
	text "カードを えらんでね。"
	done

_CardFlipPlaceYourBetText::
	text "かけて ください。"
	done

_CardFlipPlayAgainText::
	text "もういちど あそぶ？"
	done

_CardFlipShuffledText::
	text "カードをきりなおした。"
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
	text "だれに でんわを"
	line "かけますか？"
	done

_PokegearPressButtonText::
	text "なにか ボタンを おして"
	done

_PokegearAskDeleteText::
	text "この ばんごうを"
	line "けしますか？"
	done

_BuenaAskWhichPrizeText::
	text "どの けいひんと"
	line "こうかん しますか？"
	done

_BuenaIsThatRightText::
	text "@"
	text_ram wStringBuffer1
	text_start
	line "で よろしい ですか？"
	done

_BuenaHereYouGoText::
	text "はい どうぞ！"

	para ""
	done

_BuenaNotEnoughPointsText::
	text "ポイントがたりません。"

	para ""
	done

_BuenaNoRoomText::
	text "これいじょう"
	line "もてません。"

	para ""
	done

_BuenaComeAgainText::
	text "また おこしください！"
	line "！"
	done

_BTExcuseMeText::
	text "すみません！"

	para ""
	done

_ExcuseMeYoureNotReadyText::
	text "すみません。じゅんびが"
	line "できて いないようです"

	para ""
	done

_BattleTowerReturnWhenReadyText::
	text "じゅんびが できたら"
	line "また きてくださいね。"
	done

_NeedAtLeastThreeMonText::
	text "さんかには 3びき"
	line "いじょうひつようです。"

	para ""
	done

_EggDoesNotQualifyText::
	text "タマゴは さんか"
	line "できません。"

	para ""
	done

_OnlyThreeMonMayBeEnteredText::
	text "3びき しか"
	line "さんか できません。"

	para ""
	done

_TheMonMustAllBeDifferentKindsText::
	text "この @"
	text_ram wStringBuffer2
	text "びきの ポケモンは"
	line "ぜんぶ ちがう"
	cont "しゅるいにしてください"

	para ""
	done

_TheMonMustNotHoldTheSameItemsText::
	text "この @"
	text_ram wStringBuffer2
	text "びきの ポケモンは"
	line "おなじ どうぐを"
	cont "もたせられません。"

	para ""
	done

_YouCantTakeAnEggText::
	text "タマゴは ダメですよ！"

	para ""
	done

_BallDodgedText::
	text "ボールを かわされた！"
	line "この ポケモンは"
	cont "つかまえられない！"
	prompt

_BallMissedText::
	text "うまく あたらなかった"
	line "ぞ！"
	prompt

_BallBrokeFreeText::
	text "だめだ！ ポケモンが"
	line "ボールから でてきた！"
	prompt

_BallAppearedCaughtText::
	text "ああ！ つかまえたと"
	line "おもった のに！"
	prompt

_BallAlmostHadItText::
	text "ざんねん！"
	line "もうすこし だったのに"
	prompt

_BallSoCloseText::
	text "くそっ！"
	line "もうすこしで…！"
	prompt

Text_BallCaught::
	text "やったー！ つかまえた"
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
	text "は マサキの パソコンに"
	line "てんそう された。"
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
	line "にニックネームつける？"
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
	cont "こうかが のこっている"
	prompt

_PlayedFluteText::
	text "ポケモンのふえを ふく"
	para "うーん いい ねいろだ"
	line "なぁ！"
	prompt

_FluteWakeUpText::
	text "ねていた ポケモンが"
	line "みんな おきた！"
	prompt

Text_PlayedPokeFlute::
	text "<PLAYER>は"
	line "ポケモンのふえを ふく@"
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
	text "コイン："
	line "@"
	text_decimal wCoins, 2, 4
	text_end

	text_end ; unreferenced

_RaiseThePPOfWhichMoveText::
	text "どの わざの ピーピーを"
	line "あげますか？"
	done

_RestoreThePPOfWhichMoveText::
	text "どの わざの ピーピーを"
	line "かいふく しますか？"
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
	text "ピーピーが かいふくした。"
	prompt

_SentTrophyHomeText::
	text "トロフィーが ある！@"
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
	text "オーキド「<PLAYER>！"
	line "いまは"
	cont "つかうときではないぞ！"
	prompt

_ItemBelongsToSomeoneElseText::
	text "それは ほかのひとの"
	line "もの だぞ！"
	prompt

_ItemWontHaveEffectText::
	text "つかっても"
	line "こうかが ないよ。"
	prompt

_BallBlockedText::
	text "トレーナーに ボールを"
	line "はじかれた！"
	prompt

_BallDontBeAThiefText::
	text "どろぼうはいけません！"
	prompt

_NoCyclingText::
	text "ここでは じてんしゃに"
	line "のれません。"
	prompt

_ItemCantGetOnText::
	text "いまは のれない。"
	line "@"
	text_ram wStringBuffer1
	text "。"
	prompt

_BallBoxFullText::
	text "ボックスが いっぱいで"
	line "いまは"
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
	line "わざを 1つしかおぼえぬ"
	done

_AskDeleteMoveText::
	text "おお それを"
	line "@"
	text_ram wStringBuffer1
	text "わすれさせますか？"
	done

_DeleterForgotMoveText::
	text "よし！ ポケモンは"
	line "そのわざを わすれた！"
	done

_DeleterEggText::
	text "タマゴは わざを"
	line "おぼえて いないぞ！"
	done

_DeleterNoComeAgainText::
	text "そうか？"
	line "また きてくれよ。"
	done

_DeleterAskWhichMoveText::
	text "どの わざを"
	line "わすれさせるんじゃ？"
	prompt

_DeleterIntroText::
	text "うーん… そうじゃ "
	line "わしは わすれおやじ。"
	para "ポケモンの わざを"
	line "わすれさせられる。"
	para "わざを"
	line "わすれさせますか？"
	done

_DeleterAskWhichMonText::
	text "どの ポケモンじゃ？"
	prompt

_DSTIsThatOKText::
	text " サマータイムに"
	line "なります。いいですか？"
	done

_TimeAskOkayText::
	text " "
	line "これで いいですか？"
	done

_TimesetAskDSTText::
	text "サマータイムに"
	line "かえますか？"
	done

_TimesetDSTText::
	text "とけいを 1じかん"
	line "すすめて おきました。"
	prompt

_TimesetAskNotDSTText::
	text "サマータイムは"
	line "おわりましたか？"
	done

_TimesetNotDSTText::
	text "とけいを 1じかん"
	line "もどして おきました。"
	prompt

_TimesetAskAdjustDSTText::
	text "サマータイムに"
	line "あわせますか？"
	done

_MomLostGearBookletText::
	text "ポケギアの せつめいしょ"
	line "なくしちゃったんだ。"

	para "もうすこし あとで"
	line "また きてね。"
	prompt
