_FruitBearingTreeText::
	text "きのみが なるきだ。"
	line "しらべて みる？"
	done

_HeyItsFruitText::
	text "あっ！"
	line "@"
	text_ram wStringBuffer3
	text "！"
	done

_ObtainedFruitText::
	text "を てにいれた！"
	line "@"
	text_ram wStringBuffer3
	text "！"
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
	text "いくつ つくりますか？"
	done

_RecoveredSomeHPText::
	text_ram wStringBuffer1
	text_start
	line "かいふくした！@"
	text_decimal wCurHPAnimDeltaHP, 2, 3
	text "たいりょく！"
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
	line "の やけどが なおった。"
	done

_WasDefrostedText::
	text_ram wStringBuffer1
	text_start
	line "の こおりが とけた。"
	done

_WokeUpText::
	text_ram wStringBuffer1
	text_start
	line "は めを さました。"
	done

_HealthReturnedText::
	text_ram wStringBuffer1
	text_start
	line "は げんきに なった。"
	done

_RevitalizedText::
	text_ram wStringBuffer1
	text_start
	line "は げんきを とりもどす"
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
	line "は しょうきを もどす。"
	done

_EnterNewPasscodeText::
	text "すきな 4けたの すうじを"
	line "いれて ください。"
	done

_ConfirmPasscodeText::
	text "かくにん の ため "
	line "もういちど いれてね。"
	done

_PasscodesNotSameText::
	text "まえに いれた すうじと"
	line "ちがいます。"
	done

_PasscodeSetText::
	text "パスワードが きまった"

	para "つぎから フォルダを"
	line "ひらくとき いれてね。"
	cont "。"

	para ""
	done

_FourZerosInvalidText::
	text "0000は つかえません！"

	para ""
	done

_EnterPasscodeText::
	text "カードフォルダの"
	next "パスワードを いれてね"
	done

_IncorrectPasscodeText::
	text "パスワードが ちがう！"

	para ""
	done

_CardFolderOpenText::
	text "フォルダが ひらいた。@"
	text_end

_OakTimeWokeUpText::
	text "<……><……><……><……><……><……>"
	line "<……><……><……><……><……><……>"

	para "ふぁーあ… ん？なに？"
	line "おこさないで くれよ！"

	para "いま なんじか"
	line "みてくれないか？"
	prompt

_OakTimeWhatTimeIsItText::
	text "いま なんじ？"
	done

_OakTimeWhatHoursText::
	text "えっ？ @"
	text_end

_OakTimeHoursQuestionMarkText::
	text "？"
	done

_OakTimeHowManyMinutesText::
	text "それで なんぷん？"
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
	line "しまった！ ねすぎた！"
	done

_OakTimeSoDarkText::
	text "！"
	line "どうりで くらいはずだ"
	done

_OakTimeWhatDayIsItText::
	text "きょうは なんようび？"
	done

_OakTimeIsItText::
	text " だよね？"
	done

; Mobile Adapter

_ThereIsNothingConnectedText:: ; unreferenced
	text "なにも つながってない"
	line "。"
	done

_CheckCellPhoneAdapterText:: ; unreferenced
	text "けいたいアダプタを"
	line "。"
	done

_CheckCDMAAdapterText:: ; unreferenced
	text "シーディーエムエーアダプタを"
	line "。"
	done

_CheckDOCOMOPHSAdapterText:: ; unreferenced
	text "ドコモピーエイチエスアダプタを"
	line "かくにんしてください。"
	done

_CheckDDIPHSAdapterText:: ; unreferenced
	text "ディーディーアイ ピーエイチエスア"
	line "ダプタをかくにんしてください。"
	done

_CheckMobileAdapterText:: ; unreferenced
	text "モバイルアダプタを"
	line "かくにんしてください。"
	done

; Mobile Adapter End

_ThePasswordIsText:: ; unreferenced
	text "パスワードは："
	line ""
	done

_IsThisOKText:: ; unreferenced
	text "これで いいですか？"
	done

_EnterTheIDNoText:: ; unreferenced
	text "アイディーナンバーを いれてね"
	done

_EnterTheAmountText:: ; unreferenced
	text "きんがくを いれてね。"
	done

_NothingToChooseText::
	text "えらべる ものが"
	line "ありません。"
	prompt

_WhichSidePutOnText::
	text "どちらに おきますか？"
	line "？"
	done

_WhichSidePutAwayText::
	text "どちらをしまいますか？"
	line "えらんで ください。"
	done

_PutAwayTheDecoText::
	text "を しまった。"
	line "@"
	text_ram wStringBuffer3
	text "。"
	prompt

_NothingToPutAwayText::
	text "しまう ものが"
	line "ありません。"
	prompt

_SetUpTheDecoText::
	text "を おいた。"
	line "@"
	text_ram wStringBuffer3
	text "。"
	prompt

_PutAwayAndSetUpText::
	text "を しまって "
	line "@"
	text_ram wStringBuffer3
	text " "

	para "を おいた。"
	line "@"
	text_ram wStringBuffer4
	text "。"
	prompt

_AlreadySetUpText::
	text "もう おいて あります。"
	prompt

_LookTownMapText::
	text "タウンマップ だ。"
	done

_LookPikachuPosterText::
	text "かわいい ピカチュウの"
	line "ポスター だ。"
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
	text "おおきな ぬいぐるみだ！"
	line "フワフワできもちいい！"
	cont "。"
	done

_MomHiHowAreYouText::
	text "やあ <PLAYER>！"
	line "げんき してる？"
	prompt

_MomFoundAnItemText::
	text "かいものの とちゅうで"
	line "べんりな どうぐを"
	prompt

_MomBoughtWithYourMoneyText::
	text "ちょきん から かって"
	line "おいたよ。ごめんね！"
	prompt

_MomItsInPCText::
	text "パソコンに おくるよ"
	line "きっと よろこぶよ！"
	done

_MomFoundADollText::
	text "きょう かいもので"
	line "かわいい ぬいぐるみを"
	prompt

_MomItsInYourRoomText::
	text "へやに おいておいたよ"
	line "きっと よろこぶよ！"
	done

_MonWasSentToText::
	text_ram wPlayerTrademonSpeciesName
	text "が"
	line "@"
	text_ram wOTTrademonSenderName
	text "に おくられた。"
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
	text " "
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
	text "こうかん ちゅう…"
	done

_MobileTakeGoodCareOfMonText::
	text "を だいじに してね"
	line "@"
	text_ram wOTTrademonSpeciesName
	text "よ。"
	done

_MobilePlayersMonTrade2Text::
	text_ram wPlayerTrademonSenderName
	text "の"
	line "@"
	text_ram wPlayerTrademonSpeciesName
	text "こうかん ちゅう…"
	done

_MobileTakeGoodCareOfText::
	text "を だいじに してね"
	line "@"
	text_ram wOTTrademonSpeciesName
	text "よ。"
	done

_MobileTradeCameBackText::
	text_ram wOTTrademonSpeciesName
	text "が もどってきた！"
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
	line "あいては クルミです！"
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
	text "の あたりに いるぞ。"
	done

_OPT_MaryText1::
	text_start
	line "クルミ「@"
	text_ram wStringBuffer1
	text "ね！"
	done

_OPT_SweetAdorablyText::
	text_start
	line "あまくて かわいいし "
	done

_OPT_WigglySlicklyText::
	text_start
	line "つるつるで きびきび "
	done

_OPT_AptlyNamedText::
	text_start
	line "まさに なまえどおり"
	done

_OPT_UndeniablyKindOfText::
	text_start
	line "やっぱり ちょっと"
	done

_OPT_UnbearablyText::
	text_start
	line "もう たまらないほど"
	done

_OPT_WowImpressivelyText::
	text_start
	line "わあ いんしょうてき"
	done

_OPT_AlmostPoisonouslyText::
	text_start
	line "どくが あるみたいに"
	done

_OPT_SensuallyText::
	text_start
	line "まあ セクシーで"
	done

_OPT_MischievouslyText::
	text_start
	line "こんなに いたずらで"
	done

_OPT_TopicallyText::
	text_start
	line "とても わだいてきで"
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
	line "しんか したら きっと"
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
	line "こころが とろけそう"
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
	line "きもちいいわ。"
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
	line "ようこころぶかいわね。"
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
	line "ベン「ポケモンおんがく"
	done

_BenIntroText2::
	text_start
	line "チャンネル！"
	done

_BenIntroText3::
	text_start
	line "ディージェイ ベン です！"
	done

_FernIntroText1::
	text_start
	line "ファーン「ポケモンおんがく"
	done

_FernIntroText2::
	text_start
	line "ディージェイ ファーン です！"
	done

_BenFernText1::
	text_start
	line "きょうは @"
	text_today
	text " "
	done

_BenFernText2A::
	text_start
	line "リズムに のって"
	done

_BenFernText2B::
	text_start
	line "リラックス しながら"
	done

_BenFernText3A::
	text_start
	line "ポケモン マーチだ！"
	done

_BenFernText3B::
	text_start
	line "ポケモンこもりうただ！"
	done

; Lucky Channel

_LC_Text1::
	text_start
	line "リード「やっほー！"
	done

_LC_Text2::
	text_start
	line "きょうも げんき？"
	done

_LC_Text3::
	text_start
	line "うれしい ときも"
	done

_LC_Text4::
	text_start
	line "おちこむ ときも "
	done

_LC_Text5::
	text_start
	line "こんしゅうの ラッキー"
	done

_LC_Text6::
	text_start
	line "ナンバーショー！"
	done

_LC_Text7::
	text_start
	line "こんしゅうの ばんごう"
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
	line "もういちど いいます！"
	done

_LC_Text10::
	text_start
	line "あたったらラジオとうへ"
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
	line "おあいては"
	done

_PnP_Text3::
	text_start
	line "ディージェイ リリー です！"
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
	line "いつも たのしそう。"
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
	line "わたしに にあう？"
	done

_PnP_OddText::
	text_start
	line "ぜったい へんだよ！"
	done

_PnP_Text5::
	text_start
	line "@"
	text_ram wStringBuffer1
	text_end

	text_end ; unreferenced

_RocketRadioText1::
	text_start
	line "…コホン われわれは"
	done

_RocketRadioText2::
	text_start
	line "ロケットだん！"
	done

_RocketRadioText3::
	text_start
	line "3ねんの じゅんびをへて"
	done

_RocketRadioText4::
	text_start
	line "いよいよ さいかいを"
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
	line "きこえて いますか？@"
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
	line "アオイ「アオイです！"
	done

_BuenaRadioText2::
	text_start
	line "きょうの あいことばは"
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
	line "コガネの ラジオとうで"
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
	line "もう よなか 12じだ！"
	done

_BuenaRadioMidnightText3::
	text_start
	line "そろそろ おわり！"
	done

_BuenaRadioMidnightText4::
	text_start
	line "さいごまできいてくれて"
	done

_BuenaRadioMidnightText5::
	text_start
	line "ありがとう！でも"
	done

_BuenaRadioMidnightText6::
	text_start
	line "よふかしは ダメだよ！"
	done

_BuenaRadioMidnightText7::
	text_start
	line "おあいては"
	done

_BuenaRadioMidnightText8::
	text_start
	line "ディージェイ アオイでした！"
	done

_BuenaRadioMidnightText9::
	text "それじゃあ またね！"
	done

_BuenaRadioMidnightText10::
	text "……"
	done

_BuenaOffTheAirText::
	text_start
	line ""
	done

_EnemyWithdrewText::
	text "<ENEMY>"
	line "を しまった。"
	cont "@"
	text_ram wEnemyMonNickname
	text "！"
	prompt

_EnemyUsedOnText::
	text "<ENEMY>は"
	line "@"
	text_ram wEnemyMonNickname
	text "に つかった！"
	cont "@"
	text_ram wMonOrItemNameBuffer
	text "！"
	prompt

_ThatCantBeUsedRightNowText:: ; unreferenced
	text "いまは つかえない。"
	line "。"
	prompt

_ThatItemCantBePutInThePackText:: ; unreferenced
	text "この どうぐは"
	line "リュックにいれられない"
	done

_TheItemWasPutInThePackText:: ; unreferenced
	text "@"
	text_ram wStringBuffer1
	text_start
	line "を リュックに しまった"
	done

_RemainingTimeText:: ; unreferenced
	text "のこり じかん"
	done

_YourMonsHPWasHealedText:: ; unreferenced
	text "ポケモンの たいりょくかいふく！"
	line "。"
	prompt

_WarpingText:: ; unreferenced
	text "てんそう ちゅう…"
	done

_ChangeWhichNumberText:: ; unreferenced
	text "どの すうじを かえる？"
	line "？"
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
	text "タマゴは ありません。"
	line ""
	prompt

_ItsGoingToHatchText:: ; unreferenced
	text "もうすぐ うまれそう！"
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
	text "おとこのこ よう！"
	done

_ForAGirlText:: ; unreferenced
	text "おんなのこ よう！"
	done

_DoesntConcernABoyText:: ; unreferenced
	text "おとこのこに むかんけ"
	done

_TheBoxIsFullText:: ; unreferenced
	text "ボックスがいっぱいだ！"
	done

; Mobile Adapter

_NewCardArrivedText::
	text "あたらしい カードを"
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
	text "の カードは"
	line "だい @"
	text_decimal wStringBuffer1, 1, 2
	text "ごうに とうろく。"
	prompt

_StartingLinkText::
	text "つうしん かいし。"
	done

_LinkTerminatedText::
	text "つうしんが きれた。"
	done

_ClosingLinkText::
	text "つうしんをおわります。"
	done

_ClearTimeLimitText:: ; unreferenced
	text "じかんせいげんをけす？"
	line "？"
	done

_TimeLimitWasClearedText:: ; unreferenced
	text "せいげんをけしました。"
	done

_PickErrorPacketText:: ; unreferenced
	text "どの パケットを"
	line "エラーに しますか？"
	done

_TradingMonForOTMonText::
	text "@"
	text_ram wStringBuffer2
	text_start
	line "を こうかんちゅう @"
	text_ram wStringBuffer1
	text "……"
	done

; Mobile Adapter End

_ObtainedTheVoltorbBadgeText:: ; unreferenced
	text "ビリリダマ バッジを"
	line "てにいれた！"
	done

_AskFloorElevatorText::
	text "なんかいへいきますか？"
	done

_BugCatchingContestTimeUpText::
	text "アナウンス「ピーッ！"

	para "しゅうりょう！"
	done

_BugCatchingContestIsOverText::
	text "アナウンス「むしとり"
	line "たいかいしゅうりょう！"
	done

_RepelWoreOffText::
	text "むしよけスプレーの"
	line "こうかが きれた。"
	done

_PlayerFoundItemText::
	text "<PLAYER>は"
	line "@"
	text_ram wStringBuffer3
	text "！"
	done

_ButNoSpaceText::
	text "しかし <PLAYER>は"
	line "これいじょう もてない…"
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
	line "すぐに でんわ"
	cont "するよ！"
	prompt

_SavingRecordText::
	text "レポートかきこみちゅう…"
	line "でんげんをきらないで！"
	done

_ReceiveItemText::
	text_ram wPlayerName
	text "を てにいれた！"
	line "@"
	text_ram wStringBuffer1
	text "！@"
	sound_item
	text_promptbutton
	text_end

	text_end ; unreferenced

_NoCoinsText::
	text "コインが ありません。"
	prompt

_NoCoinCaseText::
	text "コインケースを"
	line "もって いません。"
	prompt

_NPCTradeCableText::
	text "それでは つうしん"
	line "ケーブルをつないでね。"
	prompt

Text_NPCTraded::
	text "<PLAYER>は @"
	text_ram wMonOrItemNameBuffer
	text_start
	line "を こうかんした @"
	text_ram wStringBuffer2
	text "。@"
	text_end

_NPCTradeFanfareText::
	sound_dex_fanfare_80_109
	text_pause
	text_end

	text_end ; unreferenced

_NPCTradeIntroText1::
	text "ポケモンあつめてるんだ"
	line "きみは"
	cont "@"
	text_ram wStringBuffer1
	text "？"

	para "ぼくの"
	line "@"
	text_ram wStringBuffer2
	text "と こうかんしない？"
	done

_NPCTradeCancelText1::
	text "こうかん しないのか？"
	line "ちぇっ…"
	done

_NPCTradeWrongText1::
	text "あれ？ これ"
	line "@"
	text_ram wStringBuffer1
	text "。"
	cont "じゃないよ… がっかり"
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
	text "げんき してる？"
	done

_NPCTradeIntroText2::
	text "ねえ さがしてる"
	line "ポケモンが いるんだ。"

	para "もし"
	line "@"
	text_ram wStringBuffer1
	text " "

	para "ぼくの"
	line "@"
	text_ram wStringBuffer2
	text "と こうかんしない？"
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
	text "もってないの？"
	cont "ざんねん。"
	done

_NPCTradeCompleteText2::
	text "やった！ ありがとう！"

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
	cont "げんきに してるよ！"
	done

_NPCTradeIntroText3::
	text_ram wMonOrItemNameBuffer
	text "かわいいけど"
	line "もって ないんだ。"

	para "きみは"
	line "@"
	text_ram wStringBuffer1
	text "もってる？"

	para "ぼくの"
	line "@"
	text_ram wStringBuffer2
	text "と こうかんしない？"
	done

_NPCTradeCancelText3::
	text "こうかん しないの？"
	line "ざんねん だなぁ…"
	done

_NPCTradeWrongText3::
	text "これは"
	line "@"
	text_ram wStringBuffer1
	text "。"

	para "もし もっていたら"
	line "こうかん してね。"
	done

_NPCTradeCompleteText3::
	text "わあ！ ありがとう！"
	line "ずっと ほしかったんだ"
	cont "@"
	text_ram wMonOrItemNameBuffer
	text "！"
	done

_NPCTradeAfterText3::
	text "ぼくが あげた"
	line "@"
	text_ram wStringBuffer2
	text_start
	cont "げんき してる？"

	para "きみの @"
	text_ram wMonOrItemNameBuffer
	text "かわいいね！"
	done

_NPCTradeCompleteText4::
	text "あれ？ どうしたの？"
	done

_NPCTradeAfterText4::
	text "こうかんって ふしぎ…"

	para "まだまだ"
	line "おぼえることいっぱい"
	done

_MomLeavingText1::
	text "まあ かわいい"
	line "ポケモンだこと。"

	para "どこで みつけたの？"
	line "のね？"

	para "……"

	para "そう ぼうけんに"
	line "でかけるのね…"

	para "よし！ おかあさんも"
	line "てつだおうかな。"

	para "でも なにを"
	line "てつだおうかしら？"

	para "そうだ！ おかねを"
	line "あずかって あげよう。"

	para "ながい たびには"
	line "おかねが だいじだもの"

	para "おかあさんに ちょきん"
	line "していく？"
	done

_MomLeavingText2::
	text "わかったわ。"
	line "あずかって おくね。"

	para "<……><……><……>"
	prompt

_MomLeavingText3::
	text "きをつけて ね。"

	para "ポケモンは パートナー"
	line "ちからを あわせてね。"
	cont "。"

	para "さあいってらっしゃい！"
	done

_MomIsThisAboutYourMoneyText::
	text "おかえりなさい！"
	line "がんばってる みたいね"

	para "おへやは いつも"
	line "きれいに してるわよ。"

	para "それとも ちょきんの"
	line "ことで きたの？"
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
	text "おかあさんに ちょきん"
	line "して いく？"
	done

_MomHaventSavedThatMuchText::
	text "そんなに ちょきんは"
	line "ないわよ。"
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
	text "わかったわ。だいじに"
	line "あずかって おくね！"

	para "<PLAYER> がんばって"
	line "ね！"
	done

_MomStoredMoneyText::
	text "おかねはだいじょうぶ。"
	line "いってらっしゃい！"
	done

_MomTakenMoneyText::
	text "<PLAYER> あきらめず"
	line "にね！"
	done

_MomJustDoWhatYouCanText::
	text "むりは しないでね。"
	done

_DaycareDummyText::
	text_start
	done

_DayCareManIntroText::
	text "そだてや じいさんじゃ"
	line "ポケモンを あずかって"
	cont "そだてて やろうか？"
	done

_DayCareManIntroEggText::
	text "そだてや じいさんじゃ"
	line "タマゴの ことは"
	cont "？"

	para "ばあさんと ふたりで"
	line "そだてて おったらな "

	para "タマゴをみつけたのじゃ"
	line "もう おどろいたのう！"
	cont "まったく びっくらじゃ"

	para "ふしぎじゃろう？"
	line "そうじゃろう？"

	para "さて ポケモンを"
	line "あずけて いくかな？"
	done

_DayCareLadyIntroText::
	text "そだてや ばあさんじゃ"
	line "。"

	para "ポケモンを あずかって"
	line "そだてて やろうか？"
	done

_DayCareLadyIntroEggText::
	text "そだてや ばあさんじゃ"
	line "タマゴの ことは"
	cont "？"

	para "じいさんと ふたりで"
	line "そだてて おったらな "

	para "タマゴをみつけたのじゃ"
	line "もう おどろいたわい！"
	cont "まったく びっくらじゃ"

	para "ふしぎ じゃろう？"
	line "そうじゃろう？"

	para "ポケモンを あずけて"
	line "いくかな？"
	done

_WhatShouldIRaiseText::
	text "どの ポケモンを"
	line "あずけて いくかな？"
	prompt

_OnlyOneMonText::
	text "おや 1ぴきしか"
	line "もって おらんのか。"
	prompt

_CantAcceptEggText::
	text "タマゴはあずかれんのう"
	line "ごめんよ。"
	prompt

_RemoveMailText::
	text "メールを はずしてから"
	line "また きておくれ。"
	prompt

_LastHealthyMonText::
	text "そのこを あずけたら"
	line "たたかえん じゃろう？"
	prompt

_IllRaiseYourMonText::
	text "よし それでは"
	line "@"
	text_ram wStringBuffer1
	text "を あずかるぞ。"
	prompt

_ComeBackLaterText::
	text "あとで むかえに おいで"
	done

_AreWeGeniusesText::
	text "わしらてんさいじゃな！"
	line "みて いくか？"
	cont "@"
	text_ram wStringBuffer1
	text "を"
	done

_YourMonHasGrownText::
	text "きみの @"
	text_ram wStringBuffer1
	text_start
	line "ぐんと そだったぞ。"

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
	line "きみの ポケモンじゃ。"
	prompt

_GotBackMonText::
	text "<PLAYER>は"
	line "@"
	text_ram wStringBuffer1
	text "。"
	prompt

_BackAlreadyText::
	text "おや？ もう むかえに"
	line "きたのか？ きみの"
	cont "@"
	text_ram wStringBuffer1
	text_start

	para "は もうすこし"
	line "あずかりたいところじゃ"

	para "ひきとるなら"
	line "りょうきんは 円100じゃ"
	done

_HaveNoRoomText::
	text "これいじょう"
	line "もてない ぞ。"
	prompt

_NotEnoughMoneyText::
	text "おかねが たりんのう。"
	prompt

_OhFineThenText::
	text "そうか わかった。"
	prompt

_ComeAgainText::
	text "また おいで。"
	done

_NotYetText::
	text "まだ じゃな…"
	done

_FoundAnEggText::
	text "おお きたか！"

	para "ポケモンを あずかって"
	line "そだてて おったらな "
	cont "おどろいた ことに！"

	para "きみのポケモンのそばに"
	line "タマゴがあったのじゃ！"

	para "どうやって できたかは"
	line "わからんが たしかに"
	cont "あったんじゃ。いるか？"
	done

_ReceivedEggText::
	text "<PLAYER>は タマゴを"
	line "もらった！"
	done

_TakeGoodCareOfEggText::
	text "だいじにそだてるんじゃ"
	done

_IllKeepItThanksText::
	text "では わしが もらおう。"
	line "ありがとうよ！"
	done

_NoRoomForEggText::
	text "てもちがいっぱいじゃ。"
	line "あとで きておくれ。"
	cont "。"
	done

_WhichMonPhotoText::
	text "どの ポケモンを"
	line "とるんだい？"
	prompt

_HoldStillText::
	text "よし ちょっと"
	line "うごかないで ね。"
	prompt

_PrestoAllDoneText::
	text "カシャッ！ とれたぞ。"
	line "また きてね！"
	done
