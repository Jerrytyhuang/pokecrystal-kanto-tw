_FruitBearingTreeText::
	text "きのみが"
	line "なる木だ。"
	cont "しらべて 見る？"
	done

_HeyItsFruitText::
	text "あっ！"
	line "@"
	text_ram wStringBuffer3
	text "！"
	done

_ObtainedFruitText::
	text "@"
	text_ram wStringBuffer3
	text "を"
	line "手に入れた！"
	done

_FruitPackIsFullText::
	text "しかし リュックが"
	line "いっぱい だった…"
	done

_NothingHereText::
	text "なにも"
	line "なかった…"
	done

_WhichApricornText::
	text "どの ぼんぐりを"
	line "つかいますか？"
	done

_HowManyShouldIMakeText::
	text "いくつ つくります"
	line "か？"
	done

_RecoveredSomeHPText::
	text_ram wStringBuffer1
	text_start
	line "回復した！@"
	text_decimal wCurHPAnimDeltaHP, 2, 3
	text "体力！"
	done

_CuredOfPoisonText::
	text_ram wStringBuffer1
	text_start
	line "の どくが きえた。"
	done

_RidOfParalysisText::
	text_ram wStringBuffer1
	text_start
	line "の まひが とけた。"
	done

_BurnWasHealedText::
	text_ram wStringBuffer1
	text_start
	line "の やけどが"
	cont "なおった。"
	done

_WasDefrostedText::
	text_ram wStringBuffer1
	text_start
	line "の 氷が とけた。"
	done

_WokeUpText::
	text_ram wStringBuffer1
	text_start
	line "は 目を さました。"
	done

_HealthReturnedText::
	text_ram wStringBuffer1
	text_start
	line "は 元気に なった。"
	done

_RevitalizedText::
	text_ram wStringBuffer1
	text_start
	line "は 元気を"
	cont "とりもどす"
	done

_GrewToLevelText::
	text_ram wStringBuffer1
	text_start
	line "レベルが @"
	text_decimal wCurPartyLevel, 1, 3
	text "！@"
	sound_dex_fanfare_50_79 ; plays SFX_DEX_FANFARE_50_79, identical to SFX_LEVEL_UP
	text_promptbutton
	text_end

_CameToItsSensesText::
	text_ram wStringBuffer1
	text_start
	line "は しょうきを"
	cont "もどす。"
	done

_EnterNewPasscodeText::
	text "すきな 4けたの"
	line "数字を"
	cont "いれて ください。"
	done

_ConfirmPasscodeText::
	text "かくにん の ため、"
	line "もういちど"
	cont "いれてね。"
	done

_PasscodesNotSameText::
	text "まえに いれた"
	line "数字と"
	cont "ちがいます。"
	done

_PasscodeSetText::
	text "パスワードが"
	line "きまった"

	para "つぎから"
	line "フォルダを"
	cont "ひらくとき"
	cont "いれてね。"

	para ""
	done

_FourZerosInvalidText::
	text "0000は"
	line "つかえません！"

	para ""
	done

_EnterPasscodeText::
	text "カードフォルダの"
	next "パスワードを いれてね"
	done

_IncorrectPasscodeText::
	text "パスワードが"
	line "ちがう！"

	para ""
	done

_CardFolderOpenText::
	text "フォルダが"
	line "ひらいた。@"
	text_end

_OakTimeWokeUpText::
	text "<……><……><……><……>"
	line "<……><……>"
	cont "<……><……><……><……>"
	cont "<……><……>"

	para "ふぁーあ…ん？"
	line "起こさないでくれ！"

	para "いま 何時か"
	line "みてくれないか？"
	prompt

_OakTimeWhatTimeIsItText::
	text "いま 何時？"
	done

_OakTimeWhatHoursText::
	text "えっ？ @"
	text_end

_OakTimeHoursQuestionMarkText::
	text "？"
	done

_OakTimeHowManyMinutesText::
	text "それで 何分？"
	done

_OakTimeWhoaMinutesText::
	text "えっ @"
	text_end

_OakTimeMinutesQuestionMarkText::
	text "？"
	done

_OakTimeOversleptText::
	text "！"
	line "ねすぎた！"
	done

_OakTimeYikesText::
	text "！"
	line "しまった！"
	cont "ねすぎた！"
	done

_OakTimeSoDarkText::
	text "！"
	line "どうりで"
	cont "くらいはずだ"
	done

_OakTimeWhatDayIsItText::
	text "今日は なん曜日？"
	done

_OakTimeIsItText::
	text "、だよね？"
	done

; Mobile Adapter

_ThereIsNothingConnectedText:: ; unreferenced
	text "なにも つながって"
	line "ない。"
	done

_CheckCellPhoneAdapterText:: ; unreferenced
	text "けいたいアダプ"
	line "タを。"
	done

_CheckCDMAAdapterText:: ; unreferenced
	text "シーディーエムエー"
	line "アダプタを。"
	done

_CheckDOCOMOPHSAdapterText:: ; unreferenced
	text "ドコモピーエイチエ"
	line "スアダプタを"
	cont "かくにんしてくださ"
	cont "い。"
	done

_CheckDDIPHSAdapterText:: ; unreferenced
	text "ディーディーアイ"
	line "ピーエイチエスア"
	cont "ダプタをかくにんし"
	cont "てください。"
	done

_CheckMobileAdapterText:: ; unreferenced
	text "モバイルアダプタを"
	line "かくにんしてくださ"
	cont "い。"
	done

; Mobile Adapter End

_ThePasswordIsText:: ; unreferenced
	text "パスワードは:"
	line ""
	done

_IsThisOKText:: ; unreferenced
	text "これで"
	line "いいですか？"
	done

_EnterTheIDNoText:: ; unreferenced
	text "アイディーナンバー"
	line "を いれてね"
	done

_EnterTheAmountText:: ; unreferenced
	text "きんがくを"
	line "いれてね。"
	done

_NothingToChooseText::
	text "えらべる ものが"
	line "ありません。"
	prompt

_WhichSidePutOnText::
	text "どちらに"
	line "おきますか？"
	done

_WhichSidePutAwayText::
	text "どちらをしまいます"
	line "か？"
	cont "えらんで"
	cont "ください。"
	done

_PutAwayTheDecoText::
	text "@"
	text_ram wStringBuffer3
	text "を"
	line "しまった。"
	prompt

_NothingToPutAwayText::
	text "しまう ものが"
	line "ありません。"
	prompt

_SetUpTheDecoText::
	text "@"
	text_ram wStringBuffer3
	text "を"
	line "おいた。"
	prompt

_PutAwayAndSetUpText::
	text "@"
	text_ram wStringBuffer3
	text "を"
	line "しまって、"

	para "@"
	text_ram wStringBuffer4
	text "を"
	line "おいた。"
	prompt

_AlreadySetUpText::
	text "もう おいて"
	line "あります。"
	prompt

_LookTownMapText::
	text "タウンマップ だ。"
	done

_LookPikachuPosterText::
	text "かわいい"
	line "ピカチュウの"
	cont "ポスター だ。"
	done

_LookClefairyPosterText::
	text "かわいい ピッピの"
	line "ポスター だ。"
	done

_LookJigglypuffPosterText::
	text "かわいい プリンの"
	line "ポスター だ。"
	done

_LookAdorableDecoText::
	text "かわいい"
	line "@"
	text_ram wStringBuffer3
	text "。"
	done

_LookGiantDecoText::
	text "大きな ぬいぐるみ"
	line "だ！"
	cont "フワフワで気持ちい"
	cont "い！。"
	done

_MomHiHowAreYouText::
	text "やあ <PLAYER>！"
	line "元気 してる？"
	prompt

_MomFoundAnItemText::
	text "かいものの"
	line "とちゅうで"
	cont "べんりな 道具を"
	prompt

_MomBoughtWithYourMoneyText::
	text "ちょきん から"
	line "かって"
	cont "おいたよ。"
	cont "ごめんね！"
	prompt

_MomItsInPCText::
	text "パソコンに"
	line "おくるよ"
	cont "きっと"
	cont "よろこぶよ！"
	done

_MomFoundADollText::
	text "今日 かいもので"
	line "かわいい"
	cont "ぬいぐるみを"
	prompt

_MomItsInYourRoomText::
	text "へやに おいておい"
	line "たよ"
	cont "きっと"
	cont "よろこぶよ！"
	done

_MonWasSentToText::
	text_ram wPlayerTrademonSpeciesName
	text "が"
	line "@"
	text_ram wOTTrademonSenderName
	text "に おく"
	cont "られた。"
	done

_MonNameSentToText::
	text_start
	done

_BidsFarewellToMonText::
	text_ram wOTTrademonSenderName
	text "と"
	line "わかれた。"
	done

_MonNameBidsFarewellText::
	text_ram wOTTrademonSpeciesName
	text "."
	done

_TakeGoodCareOfMonText::
	text "を よろしくね。"
	line "@"
	text_ram wOTTrademonSpeciesName
	text "。"
	done

_ForYourMonSendsText::
	text "@"
	text_ram wPlayerTrademonSenderName
	text "の"
	line "@"
	text_ram wPlayerTrademonSpeciesName
	text "、"
	done

_OTSendsText::
	text "と @"
	text_ram wOTTrademonSenderName
	text "の"
	line "@"
	text_ram wOTTrademonSpeciesName
	text "。"
	done

_WillTradeText::
	text_ram wOTTrademonSenderName
	text "が"
	line "@"
	text_ram wOTTrademonSpeciesName
	text_end

	text_end ; unreferenced

_ForYourMonWillTradeText::
	text "と @"
	text_ram wPlayerTrademonSenderName
	text "の"
	line "@"
	text_ram wPlayerTrademonSpeciesName
	text "。"
	done

_MobilePlayerWillTradeMonText::
	text_ram wPlayerTrademonSenderName
	text "が"
	line "@"
	text_ram wPlayerTrademonSpeciesName
	text_end

	text_end ; unreferenced

_MobileForPartnersMonText::
	text "と @"
	text_ram wOTTrademonSenderName
	text "の"
	line "@"
	text_ram wOTTrademonSpeciesName
	text "。"
	done

_MobilePlayersMonTradeText::
	text_ram wPlayerTrademonSenderName
	text "の"
	line "@"
	text_ram wPlayerTrademonSpeciesName
	text "交換"
	cont "ちゅう…"
	done

_MobileTakeGoodCareOfMonText::
	text "を 大事に してね"
	line "@"
	text_ram wOTTrademonSpeciesName
	text "よ。"
	done

_MobilePlayersMonTrade2Text::
	text_ram wPlayerTrademonSenderName
	text "の"
	line "@"
	text_ram wPlayerTrademonSpeciesName
	text "交換"
	cont "ちゅう…"
	done

_MobileTakeGoodCareOfText::
	text "を 大事に してね"
	line "@"
	text_ram wOTTrademonSpeciesName
	text "よ。"
	done

_MobileTradeCameBackText::
	text_ram wOTTrademonSpeciesName
	text "が も"
	line "どってきた！"
	done

; Oak's Pokémon Talk

_OPT_IntroText1::
	text_start
	line "クルミ「オーキドの"
	done

_OPT_IntroText2::
	text_start
	line "ポケモン こうざ！"
	done

_OPT_IntroText3::
	text_start
	line "相手は"
	cont "クルミです！"
	done

_OPT_OakText1::
	text_start
	line "オーキド「@"
	text_ram wMonOrItemNameBuffer
	text_end

	text_end ; unreferenced

_OPT_OakText2::
	text_start
	line "は"
	done

_OPT_OakText3::
	text_start
	line "@"
	text_ram wStringBuffer1
	text "の あた"
	line "りにいるぞ。"
	done

_OPT_MaryText1::
	text_start
	line "クルミ「@"
	text_ram wStringBuffer1
	text "ね！"
	done

_OPT_SweetAdorablyText::
	text_start
	line "あまくて"
	cont "かわいいし、"
	done

_OPT_WigglySlicklyText::
	text_start
	line "つるつるで"
	cont "きびきび、"
	done

_OPT_AptlyNamedText::
	text_start
	line "まさに 名前どおり"
	done

_OPT_UndeniablyKindOfText::
	text_start
	line "やっぱり ちょっと"
	done

_OPT_UnbearablyText::
	text_start
	line "もう たまらないほ"
	cont "ど"
	done

_OPT_WowImpressivelyText::
	text_start
	line "わあ いんしょうて"
	cont "き"
	done

_OPT_AlmostPoisonouslyText::
	text_start
	line "どくが あるみたい"
	cont "に"
	done

_OPT_SensuallyText::
	text_start
	line "まあ セクシーで"
	done

_OPT_MischievouslyText::
	text_start
	line "こんなに"
	cont "いたずらで"
	done

_OPT_TopicallyText::
	text_start
	line "とても わだいてき"
	cont "で"
	done

_OPT_AddictivelyText::
	text_start
	line "クセに なりそうで"
	done

_OPT_LooksInWaterText::
	text_start
	line "みずの なかでは"
	done

_OPT_EvolutionMustBeText::
	text_start
	line "進化 したら きっと"
	done

_OPT_ProvocativelyText::
	text_start
	line "やりがいが あって"
	done

_OPT_FlippedOutText::
	text_start
	line "おどろくほど"
	done

_OPT_HeartMeltinglyText::
	text_start
	line "心が とろけそう"
	done

_OPT_CuteText::
	text_start
	line "かわいいの！"
	done

_OPT_WeirdText::
	text_start
	line "へん なのね。"
	done

_OPT_PleasantText::
	text_start
	line "気持ちいいわ。"
	done

_OPT_BoldSortOfText::
	text_start
	line "だいたんだわ。"
	done

_OPT_FrighteningText::
	text_start
	line "こわいのね。"
	done

_OPT_SuaveDebonairText::
	text_start
	line "エレガントだわ！"
	done

_OPT_PowerfulText::
	text_start
	line "いきおいがあるわ！"
	done

_OPT_ExcitingText::
	text_start
	line "スリルあるわ！"
	done

_OPT_GroovyText::
	text_start
	line "おしゃれだわ！"
	done

_OPT_InspiringText::
	text_start
	line "はげまされるわ！"
	done

_OPT_FriendlyText::
	text_start
	line "しんせつだわ！"
	done

_OPT_HotHotHotText::
	text_start
	line "あつあつだわ！"
	done

_OPT_StimulatingText::
	text_start
	line "しげきてきだわ！"
	done

_OPT_GuardedText::
	text_start
	line "用心ぶかいわね。"
	done

_OPT_LovelyText::
	text_start
	line "みりょくてきだわ！"
	done

_OPT_SpeedyText::
	text_start
	line "すばやいのね！"
	done

_OPT_PokemonChannelText::
	text "ポケモン"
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
	line "ベン「ポケモン音楽"
	done

_BenIntroText2::
	text_start
	line "チャンネル！"
	done

_BenIntroText3::
	text_start
	line "ディージェイ ベン"
	cont "です！"
	done

_FernIntroText1::
	text_start
	line "ファーン「ポケモン"
	cont "音楽"
	done

_FernIntroText2::
	text_start
	line "ディージェイ"
	cont "ファーン です！"
	done

_BenFernText1::
	text_start
	line "今日は @"
	text_today
	text "、"
	done

_BenFernText2A::
	text_start
	line "リズムに のって"
	done

_BenFernText2B::
	text_start
	line "リラックス"
	cont "しながら"
	done

_BenFernText3A::
	text_start
	line "ポケモン"
	cont "マーチだ！"
	done

_BenFernText3B::
	text_start
	line "ポケモンこもりうた"
	cont "だ！"
	done

; Lucky Channel

_LC_Text1::
	text_start
	line "リード「やっほー！"
	done

_LC_Text2::
	text_start
	line "今日も 元気？"
	done

_LC_Text3::
	text_start
	line "うれしい ときも"
	done

_LC_Text4::
	text_start
	line "おちこむ ときも、"
	done

_LC_Text5::
	text_start
	line "こんしゅうの"
	cont "ラッキー"
	done

_LC_Text6::
	text_start
	line "ナンバーショー！"
	done

_LC_Text7::
	text_start
	line "こんしゅうの 番号"
	done

_LC_Text8::
	text_start
	line "は @"
	text_pause
	text_ram wStringBuffer1
	text "！"
	done

_LC_Text9::
	text_start
	line "もういちど"
	cont "いいます！"
	done

_LC_Text10::
	text_start
	line "あたったらラジオと"
	cont "うへ"
	done

_LC_Text11::
	text_start
	line "きて くださいね！"
	done

_LC_DragText1::
	text_start
	line "…なんども いうの"
	done

_LC_DragText2::
	text_start
	line "つかれちゃうよ…"
	done

; Places and People

_PnP_Text1::
	text_start
	line "まちと ひと！"
	done

_PnP_Text2::
	text_start
	line "お相手は"
	done

_PnP_Text3::
	text_start
	line "ディージェイ"
	cont "リリー です！"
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
	line "かわいいわ。"
	done

_PnP_LazyText::
	text_start
	line "のんびりね。"
	done

_PnP_HappyText::
	text_start
	line "いつも"
	cont "たのしそう。"
	done

_PnP_NoisyText::
	text_start
	line "にぎやかね。"
	done

_PnP_PrecociousText::
	text_start
	line "おませさんね。"
	done

_PnP_BoldText::
	text_start
	line "だいたんだわ。"
	done

_PnP_PickyText::
	text_start
	line "こだわりすぎ！"
	done

_PnP_SortOfOKText::
	text_start
	line "なかなかいいわ。"
	done

_PnP_SoSoText::
	text_start
	line "まあまあね。"
	done

_PnP_GreatText::
	text_start
	line "じつは すごいわ。"
	done

_PnP_MyTypeText::
	text_start
	line "わたしの タイプ。"
	done

_PnP_CoolText::
	text_start
	line "カッコいいよね？"
	done

_PnP_InspiringText::
	text_start
	line "わくわくするわ！"
	done

_PnP_WeirdText::
	text_start
	line "ちょっと へんね。"
	done

_PnP_RightForMeText::
	text_start
	line "わたしに 似合う？"
	done

_PnP_OddText::
	text_start
	line "ぜったい"
	cont "へんだよ！"
	done

_PnP_Text5::
	text_start
	line "@"
	text_ram wStringBuffer1
	text_end

	text_end ; unreferenced

_RocketRadioText1::
	text_start
	line "…コホン、"
	cont "われわれは"
	done

_RocketRadioText2::
	text_start
	line "ロケットだん！"
	done

_RocketRadioText3::
	text_start
	line "3ねんの 準備をへて"
	done

_RocketRadioText4::
	text_start
	line "いよいよ"
	cont "さいかいを"
	done

_RocketRadioText5::
	text_start
	line "はたしたぞ！"
	done

_RocketRadioText6::
	text_start
	line "サカキさま！"
	done

_RocketRadioText7::
	text_start
	line "きこえて"
	cont "いますか？@"
	text_pause
	done

_RocketRadioText8::
	text_start
	line "やりましたぞ！@"
	text_pause
	done

_RocketRadioText9::
	text_start
	line "@"
	text_pause
	text "ボスは どこだ？"
	done

_RocketRadioText10::
	text_start
	line "@"
	text_pause
	text "きいているかな？"
	done

_BuenaRadioText1::
	text_start
	line "アオイ「アオイ"
	cont "です！"
	done

_BuenaRadioText2::
	text_start
	line "今日の あい言葉は"
	done

_BuenaRadioText3::
	text_start
	line "えーっと…"
	done

_BuenaRadioText4::
	text_start
	line "@"
	text_ram wStringBuffer1
	text "！"
	done

_BuenaRadioText5::
	text_start
	line "わすれないでね！"
	done

_BuenaRadioText6::
	text_start
	line "コガネの"
	cont "ラジオとうで"
	done

_BuenaRadioText7::
	text_start
	line "まってるよ！"
	done

_BuenaRadioMidnightText1::
	text_start
	line "アオイ「あれっ…"
	done

_BuenaRadioMidnightText2::
	text_start
	line "もう よなか"
	cont "12じだ！"
	done

_BuenaRadioMidnightText3::
	text_start
	line "そろそろ 終わり！"
	done

_BuenaRadioMidnightText4::
	text_start
	line "最後まできいてくれ"
	cont "て"
	done

_BuenaRadioMidnightText5::
	text_start
	line "ありがとう！でも"
	done

_BuenaRadioMidnightText6::
	text_start
	line "よふかしは"
	cont "ダメだよ！"
	done

_BuenaRadioMidnightText7::
	text_start
	line "お相手は"
	done

_BuenaRadioMidnightText8::
	text_start
	line "ディージェイ"
	cont "アオイでした！"
	done

_BuenaRadioMidnightText9::
	text "それじゃあ"
	line "またね！"
	done

_BuenaRadioMidnightText10::
	text "……"
	done

_BuenaOffTheAirText::
	text_start
	line ""
	done

_EnemyWithdrewText::
	text "<ENEMY>は"
	line "@"
	text_ram wEnemyMonNickname
	text "を"
	cont "ひっこめた！"
	prompt

_EnemyUsedOnText::
	text "<ENEMY>は"
	line "@"
	text_ram wEnemyMonNickname
	text "に"
	cont "@"
	text_ram wMonOrItemNameBuffer
	text "を"
	cont "つかった！"
	prompt

_ThatCantBeUsedRightNowText:: ; unreferenced
	text "いまは"
	line "つかえない。"
	cont "。"
	prompt

_ThatItemCantBePutInThePackText:: ; unreferenced
	text "この 道具は"
	line "リュックにいれられ"
	cont "ない"
	done

_TheItemWasPutInThePackText:: ; unreferenced
	text "@"
	text_ram wStringBuffer1
	text_start
	line "を リュックに"
	cont "しまった"
	done

_RemainingTimeText:: ; unreferenced
	text "のこり 時間"
	done

_YourMonsHPWasHealedText:: ; unreferenced
	text "ポケモンの"
	line "体力回復！。"
	prompt

_WarpingText:: ; unreferenced
	text "てんそう ちゅう…"
	done

_ChangeWhichNumberText:: ; unreferenced
	text "どの すうじを"
	line "変える？"
	done

_WillYouPlayWithMonText:: ; unreferenced
	text "@"
	text_ram wStringBuffer2
	text_start
	line "と あそびますか？"
	done

_YouNeedTwoMonForBreedingText:: ; unreferenced
	text "2ひき いないと"
	line "そだてられないよ。"
	prompt

_BreedingIsNotPossibleText:: ; unreferenced
	text "そだてられないよ。"
	prompt

_CompatibilityShouldTheyBreedText:: ; unreferenced
	text "あいしょうは @"
	text_decimal wBreedingCompatibility, 1, 3
	text "。"
	line "そだてますか？"
	done

_ThereIsNoEggText:: ; unreferenced
	text "タマゴは"
	line "ありません。"
	cont ""
	prompt

_ItsGoingToHatchText:: ; unreferenced
	text "もうすぐ"
	line "うまれそう！"
	prompt

_TestEventText:: ; unreferenced
	text "テストイベント @"
	text_decimal wStringBuffer2, 1, 2
	text "？"
	done

_StartText:: ; unreferenced
	text "かいし！"
	done

_EndText:: ; unreferenced
	text "しゅうりょう！"
	done

_ForABoyText:: ; unreferenced
	text "男の子 よう！"
	done

_ForAGirlText:: ; unreferenced
	text "女の子 よう！"
	done

_DoesntConcernABoyText:: ; unreferenced
	text "男の子に むかんけ"
	done

_TheBoxIsFullText:: ; unreferenced
	text "ボックスがいっぱい"
	line "だ！"
	done

; Mobile Adapter

_NewCardArrivedText::
	text "新しい カードを"
	line "もらった！ @"
	text_ram wStringBuffer2
	text "。"
	done

_PutCardInCardFolderText::
	text "カードをフォルダに"
	line "いれますか？"
	done

_CardWasListedText::
	text_ram wStringBuffer2
	text "の カー"
	line "ドは第@"
	text_decimal wStringBuffer1, 1, 2
	text "ごうに"
	cont "とうろく。"
	prompt

_StartingLinkText::
	text "通信 かいし。"
	done

_LinkTerminatedText::
	text "通信が きれた。"
	done

_ClosingLinkText::
	text "通信を終わります。"
	done

_ClearTimeLimitText:: ; unreferenced
	text "時間せいげんを"
	line "けす？"
	cont "？"
	done

_TimeLimitWasClearedText:: ; unreferenced
	text "せいげんをけしまし"
	line "た。"
	done

_PickErrorPacketText:: ; unreferenced
	text "どの パケットを"
	line "エラーに"
	cont "しますか？"
	done

_TradingMonForOTMonText::
	text "@"
	text_ram wStringBuffer2
	text_start
	line "を 交換ちゅう @"
	text_ram wStringBuffer1
	text "……"
	done

; Mobile Adapter End

_ObtainedTheVoltorbBadgeText:: ; unreferenced
	text "ビリリダマ"
	line "バッジを"
	cont "てにいれた！"
	done

_AskFloorElevatorText::
	text "なんかいへいきます"
	line "か？"
	done

_BugCatchingContestTimeUpText::
	text "アナウンス「ピ"
	line "ーッ！"

	para "しゅうりょう！"
	done

_BugCatchingContestIsOverText::
	text "アナウンス「むしと"
	line "り"
	cont "たいかいしゅうりょ"
	cont "う！"
	done

_RepelWoreOffText::
	text "むしよけスプレーの"
	line "効果が きれた。"
	done

_PlayerFoundItemText::
	text "<PLAYER>は"
	line "@"
	text_ram wStringBuffer3
	text "を"
	cont "見つけた！"
	done

_ButNoSpaceText::
	text "しかし <PLAYER>は"
	line "これ以上"
	cont "もてない…"
	done

_JustSawSomeRareMonText::
	text "さっき"
	line "@"
	text_ram wStringBuffer2
	text "で"
	cont "めずらしい @"
	text_ram wStringBuffer1
	text "。"

	para "また みかけたら"
	line "すぐに 電話"
	cont "するよ！"
	prompt

_SavingRecordText::
	text "レポートかきこ"
	line "み中…"
	cont "でんげんをきらない"
	cont "で！"
	done

_ReceiveItemText::
	text_ram wPlayerName
	text "は"
	line "@"
	text_ram wStringBuffer1
	text "を"
	cont "手に入れた！@"
	sound_item
	text_promptbutton
	text_end

	text_end ; unreferenced

_NoCoinsText::
	text "コインが"
	line "ありません。"
	prompt

_NoCoinCaseText::
	text "コインケースを"
	line "もって いません。"
	prompt

_NPCTradeCableText::
	text "それでは 通信"
	line "ケーブルをつないで"
	cont "ね。"
	prompt

Text_NPCTraded::
	text "<PLAYER>は @"
	text_ram wMonOrItemNameBuffer
	text_start
	line "を 交換した @"
	text_ram wStringBuffer2
	text "。@"
	text_end

_NPCTradeFanfareText::
	sound_dex_fanfare_80_109
	text_pause
	text_end

	text_end ; unreferenced

_NPCTradeIntroText1::
	text "ポケモンあつめてる"
	line "んだ"
	cont "きみは"
	cont "@"
	text_ram wStringBuffer1
	text "？"

	para "ぼくの"
	line "@"
	text_ram wStringBuffer2
	text "と 交換"
	cont "しない？"
	done

_NPCTradeCancelText1::
	text "交換"
	line "しないのか？"
	cont "ちぇっ…"
	done

_NPCTradeWrongText1::
	text "あれ？ これ"
	line "@"
	text_ram wStringBuffer1
	text "。"
	cont "じゃないよ…"
	cont "がっかり"
	done

_NPCTradeCompleteText1::
	text "やった！"
	line "@"
	text_ram wStringBuffer1
	text "！"
	cont "ありがとう！"
	done

_NPCTradeAfterText1::
	text "やあ！ ぼくの"
	line "@"
	text_ram wStringBuffer2
	text "元気 し"
	cont "てる？"
	done

_NPCTradeIntroText2::
	text "ねえ、探してる"
	line "ポケモンが"
	cont "いるんだ。"

	para "もし"
	line "@"
	text_ram wStringBuffer1
	text "、"

	para "ぼくの"
	line "@"
	text_ram wStringBuffer2
	text "と 交換"
	cont "しない？"
	done

_NPCTradeCancelText2::
	text "もってないのか？"

	para "うーん… それは"
	line "ざんねん だなぁ…"
	done

_NPCTradeWrongText2::
	text "きみは"
	line "@"
	text_ram wStringBuffer1
	text "もってな"
	cont "いの？ざんねん。"
	done

_NPCTradeCompleteText2::
	text "やった！"
	line "ありがとう！"

	para "とうとう"
	line "@"
	text_ram wStringBuffer1
	text "。"
	done

_NPCTradeAfterText2::
	text "やあ！ きみの"
	line "@"
	text_ram wMonOrItemNameBuffer
	text_start
	cont "元気に してるよ！"
	done

_NPCTradeIntroText3::
	text_ram wMonOrItemNameBuffer
	text "かわいい"
	line "けどもって"
	cont "ないんだ。"

	para "きみは"
	line "@"
	text_ram wStringBuffer1
	text "もって"
	cont "る？"

	para "ぼくの"
	line "@"
	text_ram wStringBuffer2
	text "と 交換"
	cont "しない？"
	done

_NPCTradeCancelText3::
	text "交換 しないの？"
	line "ざんねん だなぁ…"
	done

_NPCTradeWrongText3::
	text "これは"
	line "@"
	text_ram wStringBuffer1
	text "。"

	para "もし もっていたら"
	line "交換 してね。"
	done

_NPCTradeCompleteText3::
	text "わあ！"
	line "ありがとう！"
	cont "ずっと ほしかった"
	cont "んだ"
	cont "@"
	text_ram wMonOrItemNameBuffer
	text "！"
	done

_NPCTradeAfterText3::
	text "ぼくが あげた"
	line "@"
	text_ram wStringBuffer2
	text_start
	cont "元気 してる？"

	para "きみの @"
	text_ram wMonOrItemNameBuffer
	text "かわいい"
	line "ね！"
	done

_NPCTradeCompleteText4::
	text "あれ？"
	line "どうしたの？"
	done

_NPCTradeAfterText4::
	text "交換って"
	line "不思議…"

	para "まだまだ"
	line "覚えることいっぱい"
	done

_MomLeavingText1::
	text "まあ、かわいい"
	line "ポケモンだこと。"

	para "どこで"
	line "見つけたの？"
	cont "のね？"

	para "……"

	para "そう、ぼうけんに"
	line "でかけるのね…"

	para "よし！ お母さんも"
	line "てつだおうかな。"

	para "でも なにを"
	line "てつだおうかしら？"

	para "そうだ！ おかねを"
	line "あずかって"
	cont "あげよう。"

	para "ながい たびには"
	line "おかねが"
	cont "大事だもの"

	para "お母さんに"
	line "ちょきん"
	cont "していく？"
	done

_MomLeavingText2::
	text "わかったわ。"
	line "あずかって"
	cont "おくね。"

	para "<……><……><……>"
	prompt

_MomLeavingText3::
	text "きをつけて ね。"

	para "ポケモンは"
	line "パートナー"
	cont "力を あわせてね。"

	para "さあいってらっしゃ"
	line "い！"
	done

_MomIsThisAboutYourMoneyText::
	text "おかえりなさい！"
	line "がんばってる"
	cont "みたいね"

	para "おへやは いつも"
	line "きれいに"
	cont "してるわよ。"

	para "それとも"
	line "ちょきんの"
	cont "ことで きたの？"
	done

_MomBankWhatDoYouWantToDoText::
	text "なにを するの？"
	done

_MomStoreMoneyText::
	text "いくら あずける？"
	done

_MomTakeMoneyText::
	text "いくら おろす？"
	done

_MomSaveMoneyText::
	text "お母さんに"
	line "ちょきん"
	cont "して いく？"
	done

_MomHaventSavedThatMuchText::
	text "そんなに"
	line "ちょきんは"
	cont "ないわよ。"
	prompt

_MomNotEnoughRoomInWalletText::
	text "そんなに おかねを"
	line "もてないわよ。"
	prompt

_MomInsufficientFundsInWalletText::
	text "そんなに おかねを"
	line "もってないわよ。"
	prompt

_MomNotEnoughRoomInBankText::
	text "これいじょうは"
	line "あずかれないわ。"
	prompt

_MomStartSavingMoneyText::
	text "わかったわ。大事に"
	line "あずかって"
	cont "おくね！"

	para "<PLAYER>、がんばっ"
	line "て"
	cont "ね！"
	done

_MomStoredMoneyText::
	text "おかねは大事ょ"
	line "うぶ。"
	cont "いってらっしゃい！"
	done

_MomTakenMoneyText::
	text "<PLAYER>、あきらめ"
	line "ず"
	cont "にね！"
	done

_MomJustDoWhatYouCanText::
	text "むりは"
	line "しないでね。"
	done

_DaycareDummyText::
	text_start
	done

_DayCareManIntroText::
	text "そだてや"
	line "じいさんじゃ"
	cont "ポケモンを"
	cont "あずかって"
	cont "育てて やろうか？"
	done

_DayCareManIntroEggText::
	text "そだてや"
	line "じいさんじゃ"
	cont "タマゴの ことは？"

	para "ばあさんと 二人で"
	line "育てて おったらな"
	cont "、"

	para "タマゴを見つけたの"
	line "じゃ"
	cont "もう おどろいたの"
	cont "う！"
	cont "まったく"
	cont "びっくらじゃ"

	para "不思議じゃろう？"
	line "そうじゃろう？"

	para "さて、ポケモンを"
	line "あずけて"
	cont "いくかな？"
	done

_DayCareLadyIntroText::
	text "そだてや"
	line "ばあさんじゃ。"

	para "ポケモンを"
	line "あずかって"
	cont "育てて やろうか？"
	done

_DayCareLadyIntroEggText::
	text "そだてや"
	line "ばあさんじゃ"
	cont "タマゴの ことは？"

	para "じいさんと 二人で"
	line "育てて おったらな"
	cont "、"

	para "タマゴを見つけたの"
	line "じゃ"
	cont "もう おどろいたわ"
	cont "い！"
	cont "まったく"
	cont "びっくらじゃ"

	para "不思議 じゃろう？"
	line "そうじゃろう？"

	para "ポケモンを"
	line "あずけて"
	cont "いくかな？"
	done

_WhatShouldIRaiseText::
	text "どの ポケモンを"
	line "あずけて"
	cont "いくかな？"
	prompt

_OnlyOneMonText::
	text "おや、1ぴきしか"
	line "もって"
	cont "おらんのか。"
	prompt

_CantAcceptEggText::
	text "タマゴはあずかれん"
	line "のう"
	cont "ごめんよ。"
	prompt

_RemoveMailText::
	text "メールを"
	line "はずしてから"
	cont "また きておくれ。"
	prompt

_LastHealthyMonText::
	text "そのこを"
	line "あずけたら"
	cont "たたかえん"
	cont "じゃろう？"
	prompt

_IllRaiseYourMonText::
	text "よし、それでは"
	line "@"
	text_ram wStringBuffer1
	text "を あず"
	cont "かるぞ。"
	prompt

_ComeBackLaterText::
	text "あとで むかえに"
	line "おいで"
	done

_AreWeGeniusesText::
	text "わしらてんさいじゃ"
	line "な！"
	cont "みて いくか？"
	cont "@"
	text_ram wStringBuffer1
	text "を"
	done

_YourMonHasGrownText::
	text "きみの @"
	text_ram wStringBuffer1
	text_start
	line "ぐんと"
	cont "そだったぞ。"

	para "レベルが"
	line "@"
	text_decimal wStringBuffer2 + 1, 1, 3
	text "あがったぞ。"

	para "ひきとるなら"
	line "りょうきんは 円@"
	text_decimal wStringBuffer2 + 2, 3, 4
	text "。"
	done

_PerfectHeresYourMonText::
	text "よし！ ほれ"
	line "きみの ポケモンじ"
	cont "ゃ。"
	prompt

_GotBackMonText::
	text "<PLAYER>は"
	line "@"
	text_ram wStringBuffer1
	text "。"
	prompt

_BackAlreadyText::
	text "おや？ もう"
	line "むかえに"
	cont "きたのか？ きみの"
	cont "@"
	text_ram wStringBuffer1
	text_start

	para "は もうすこし"
	line "あずかりたいところ"
	cont "じゃ"

	para "ひきとるなら"
	line "りょうきんは"
	cont "円100じゃ"
	done

_HaveNoRoomText::
	text "これいじょう"
	line "もてない ぞ。"
	prompt

_NotEnoughMoneyText::
	text "おかねが"
	line "たりんのう。"
	prompt

_OhFineThenText::
	text "そうか、わかった。"
	prompt

_ComeAgainText::
	text "また おいで。"
	done

_NotYetText::
	text "まだ じゃな…"
	done

_FoundAnEggText::
	text "おお、きたか！"

	para "ポケモンを"
	line "あずかって"
	cont "育てて おったらな"
	cont "、"
	cont "おどろいた"
	cont "ことに！"

	para "きみのポケモンのそ"
	line "ばに"
	cont "タマゴがあったのじ"
	cont "ゃ！"

	para "どうやって"
	line "できたかは"
	cont "わからんが、"
	cont "たしかに"
	cont "あったんじゃ。"
	cont "いるか？"
	done

_ReceivedEggText::
	text "<PLAYER>は タマゴ"
	line "を"
	cont "もらった！"
	done

_TakeGoodCareOfEggText::
	text "大事に育てるんじゃ"
	done

_IllKeepItThanksText::
	text "では わしが"
	line "もらおう。"
	cont "ありがとうよ！"
	done

_NoRoomForEggText::
	text "てもちがいっぱいじ"
	line "ゃ。"
	cont "あとで"
	cont "きておくれ。"
	cont "。"
	done

_WhichMonPhotoText::
	text "どの ポケモンを"
	line "取るんだい？"
	prompt

_HoldStillText::
	text "よし、ちょっと"
	line "うごかないで ね。"
	prompt

_PrestoAllDoneText::
	text "カシャッ！"
	line "とれたぞ。"
	cont "また きてね！"
	done
