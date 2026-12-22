_FruitBearingTreeText::
	text "きのみがなるきだ。"
	line "しらべてみる？"
	done

_HeyItsFruitText::
	text "あっ！@"
	text_ram wStringBuffer3
	text "！"
	done

_ObtainedFruitText::
	text "を手に入れた！@"
	text_ram wStringBuffer3
	text "！"
	done

_FruitPackIsFullText::
	text "しかしリュックが"
	line "いっぱいだ<KOUGEKI>…"
	done

_NothingHereText::
	text "なにもなか<KOUGEKI>…"
	done

_WhichApricornText::
	text "どのぼんぐりをつか"
	line "いますか？"
	done

_HowManyShouldIMakeText::
	text "いくつつくり"
	line "ますか？"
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
	line "のどくがきえた。"
	done

_RidOfParalysisText::
	text_ram wStringBuffer1
	text_start
	line "のまひがとけた。"
	done

_BurnWasHealedText::
	text_ram wStringBuffer1
	text_start
	line "のやけどがな"
	line "お<KOUGEKI>。"
	done

_WasDefrostedText::
	text_ram wStringBuffer1
	text_start
	line "のこおりがとけた。"
	done

_WokeUpText::
	text_ram wStringBuffer1
	text_start
	line "はめをさました。"
	done

_HealthReturnedText::
	text_ram wStringBuffer1
	text_start
	line "は元気にな<KOUGEKI>。"
	done

_RevitalizedText::
	text_ram wStringBuffer1
	text_start
	line "は元気をとりもどす"
	done

_GrewToLevelText::
	text_ram wStringBuffer1
	text_start
	line "レベルが@"
	text_decimal wCurPartyLevel, 1, 3
	text "！@"
	sound_dex_fanfare_50_79 ; plays SFX_DEX_FANFARE_50_79, identical to SFX_LEVEL_UP
	text_promptbutton
	text_end

_CameToItsSensesText::
	text_ram wStringBuffer1
	text_start
	line "はしょうきをも"
	line "どす。"
	done

_EnterNewPasscodeText::
	text "すきな4けたの"
	line "すうじをいれてくだ"
	cont "さい。"
	done

_ConfirmPasscodeText::
	text "かくにんのためも"
	line "ういちどいれてね。"
	done

_PasscodesNotSameText::
	text "前にいれたすうじと"
	line "ちがいます。"
	done

_PasscodeSetText::
	text "パスワードが"
	line "きま<KOUGEKI>"

	para "つぎからフォルダを"
	line "ひらくときいれ"
	cont "てね。"

	para ""
	done

_FourZerosInvalidText::
	text "0000はつかえ"
	line "ません！"

	para ""
	done

_EnterPasscodeText::
	text "カードフォルダの"
	line "パスワードを"
	cont "いれてね"
	done

_IncorrectPasscodeText::
	text "パスワードが"
	line "ちがう！"

	para ""
	done

_CardFolderOpenText::
	text "フォルダがひら"
	line "いた。@"
	text_end

_OakTimeWokeUpText::
	text "<……><……><……><……>…"
	line "<……><……><……><……>…"
	cont "<……><……><……>"

	para "ふぁーあ…ん？"
	line "なに？おこさないで"
	cont "くれよ！"

	para "今なんじかみてくれ"
	line "ないか？"
	prompt

_OakTimeWhatTimeIsItText::
	text "今なんじ？"
	done

_OakTimeWhatHoursText::
	text "えっ？@"
	text_end

_OakTimeHoursQuestionMarkText::
	text "？"
	done

_OakTimeHowManyMinutesText::
	text "それでなんぷん？"
	done

_OakTimeWhoaMinutesText::
	text "えっ@"
	text_end

_OakTimeMinutesQuestionMarkText::
	text "？"
	done

_OakTimeOversleptText::
	text "！ねすぎた！"
	done

_OakTimeYikesText::
	text "！しま<KOUGEKI>！"
	line "ねすぎた！"
	done

_OakTimeSoDarkText::
	text "！どうりで暗い"
	line "はずだ"
	done

_OakTimeWhatDayIsItText::
	text "今日はなん曜日？"
	done

_OakTimeIsItText::
	text "だよね？"
	done

; Mobile Adapter

_ThereIsNothingConnectedText:: ; unreferenced
	text "なにもつなが<TM>"
	line "ない。"
	done

_CheckCellPhoneAdapterText:: ; unreferenced
	text "けいたい"
	line "アダプタを。"
	done

_CheckCDMAAdapterText:: ; unreferenced
	text "シーディーエ"
	line "ムエーアダプタを。"
	done

_CheckDOCOMOPHSAdapterText:: ; unreferenced
	text "ドコモピーエイ"
	line "チエスアダプタを"
	cont "かくにんしてくだ"
	cont "さい。"
	done

_CheckDDIPHSAdapterText:: ; unreferenced
	text "ディーディーアイピ"
	line "ーエイチエスアダプ"
	cont "タをかくにんしてく"
	cont "ださい。"
	done

_CheckMobileAdapterText:: ; unreferenced
	text "モバイルアダプタを"
	line "かくにんしてくだ"
	cont "さい。"
	done

; Mobile Adapter End

_ThePasswordIsText:: ; unreferenced
	text "パスワードは："
	done

_IsThisOKText:: ; unreferenced
	text "これでいいですか？"
	done

_EnterTheIDNoText:: ; unreferenced
	text "アイディーナンバー"
	line "をいれてね"
	done

_EnterTheAmountText:: ; unreferenced
	text "きんがくをいれ"
	line "てね。"
	done

_NothingToChooseText::
	text "えらべるものが"
	line "ありません。"
	prompt

_WhichSidePutOnText::
	text "どちらにおきます"
	line "か？？"
	done

_WhichSidePutAwayText::
	text "どちらをしまい"
	line "ますか？えらんで"
	cont "ください。"
	done

_PutAwayTheDecoText::
	text "をしま<KOUGEKI>。@"
	text_ram wStringBuffer3
	text "。"
	prompt

_NothingToPutAwayText::
	text "しまうものがあり"
	line "ません。"
	prompt

_SetUpTheDecoText::
	text "をおいた。@"
	text_ram wStringBuffer3
	text "。"
	prompt

_PutAwayAndSetUpText::
	text "をしま<TM>@"
	text_ram wStringBuffer3
	text ""

	para "をおいた。@"
	text_ram wStringBuffer4
	text "。"
	prompt

_AlreadySetUpText::
	text "もうおいてあり"
	line "ます。"
	prompt

_LookTownMapText::
	text "タウンマップだ。"
	done

_LookPikachuPosterText::
	text "かわいいピカチュウ"
	line "のポスターだ。"
	done

_LookClefairyPosterText::
	text "かわいいピッピの"
	line "ポスターだ。"
	done

_LookJigglypuffPosterText::
	text "かわいいプリンの"
	line "ポスターだ。"
	done

_LookAdorableDecoText::
	text "かわいい@"
	text_ram wStringBuffer3
	text "。"
	done

_LookGiantDecoText::
	text "大きなぬいぐる"
	line "みだ！フワフワで"
	cont "気持ちいい！"
	done

_MomHiHowAreYouText::
	text "やあ<PLAYER>！"
	line "元気してる？"
	prompt

_MomFoundAnItemText::
	text "かいもののとちゅう"
	line "で便利な道具を"
	prompt

_MomBoughtWithYourMoneyText::
	text "ちょきんか"
	line "らか<TM>おいたよ。"
	cont "ごめんね！"
	prompt

_MomItsInPCText::
	text "<PC>におくるよ"
	line "きっとよろこぶよ！"
	done

_MomFoundADollText::
	text "今日かいものでか"
	line "わいいぬいぐるみを"
	prompt

_MomItsInYourRoomText::
	text "へやにおいておい"
	line "たよきっとよろこ"
	cont "ぶよ！"
	done

_MonWasSentToText::
	text_ram wPlayerTrademonSpeciesName
	text "が@"
	text_ram wOTTrademonSenderName
	text "におくられた。"
	done

_MonNameSentToText::
	text_start
	done

_BidsFarewellToMonText::
	text_ram wOTTrademonSenderName
	text "とわかれた。"
	done

_MonNameBidsFarewellText::
	text_ram wOTTrademonSpeciesName
	text "."
	done

_TakeGoodCareOfMonText::
	text "をよろしくね。@"
	text_ram wOTTrademonSpeciesName
	text "。"
	done

_ForYourMonSendsText::
	text "@"
	text_ram wPlayerTrademonSenderName
	text "の@"
	text_ram wPlayerTrademonSpeciesName
	text ""
	done

_OTSendsText::
	text "と@"
	text_ram wOTTrademonSenderName
	text "の@"
	text_ram wOTTrademonSpeciesName
	text "。"
	done

_WillTradeText::
	text_ram wOTTrademonSenderName
	text "が@"
	text_ram wOTTrademonSpeciesName
	text_end

	text_end ; unreferenced

_ForYourMonWillTradeText::
	text "と@"
	text_ram wPlayerTrademonSenderName
	text "の@"
	text_ram wPlayerTrademonSpeciesName
	text "。"
	done

_MobilePlayerWillTradeMonText::
	text_ram wPlayerTrademonSenderName
	text "が@"
	text_ram wPlayerTrademonSpeciesName
	text_end

	text_end ; unreferenced

_MobileForPartnersMonText::
	text "と@"
	text_ram wOTTrademonSenderName
	text "の@"
	text_ram wOTTrademonSpeciesName
	text "。"
	done

_MobilePlayersMonTradeText::
	text_ram wPlayerTrademonSenderName
	text "の@"
	text_ram wPlayerTrademonSpeciesName
	text "交換ちゅう…"
	done

_MobileTakeGoodCareOfMonText::
	text "を大事にしてね@"
	text_ram wOTTrademonSpeciesName
	text "よ。"
	done

_MobilePlayersMonTrade2Text::
	text_ram wPlayerTrademonSenderName
	text "の@"
	text_ram wPlayerTrademonSpeciesName
	text "交換ちゅう…"
	done

_MobileTakeGoodCareOfText::
	text "を大事にしてね@"
	text_ram wOTTrademonSpeciesName
	text "よ。"
	done

_MobileTradeCameBackText::
	text_ram wOTTrademonSpeciesName
	text "がもど<TM>きた！"
	done

; Oak's Pokémon Talk

_OPT_IntroText1::
	text_start
	line "クルミ「オーキドの"
	done

_OPT_IntroText2::
	text_start
	line "<POKEMON>こうざ！"
	done

_OPT_IntroText3::
	text_start
	line "相手はクルミです！"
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
	text "のあたりにいるぞ。"
	done

_OPT_MaryText1::
	text_start
	line "クルミ「@"
	text_ram wStringBuffer1
	text "ね！"
	done

_OPT_SweetAdorablyText::
	text_start
	line "あまくてかわいいし"
	done

_OPT_WigglySlicklyText::
	text_start
	line "つるつるできびきび"
	done

_OPT_AptlyNamedText::
	text_start
	line "まさになまえどおり"
	done

_OPT_UndeniablyKindOfText::
	text_start
	line "やっぱりちょっと"
	done

_OPT_UnbearablyText::
	text_start
	line "もうたまらないほど"
	done

_OPT_WowImpressivelyText::
	text_start
	line "わあいんしょうてき"
	done

_OPT_AlmostPoisonouslyText::
	text_start
	line "どくがあるみたいに"
	done

_OPT_SensuallyText::
	text_start
	line "まあセクシーで"
	done

_OPT_MischievouslyText::
	text_start
	line "こんなにいたずらで"
	done

_OPT_TopicallyText::
	text_start
	line "とてもわだいてきで"
	done

_OPT_AddictivelyText::
	text_start
	line "クセになりそうで"
	done

_OPT_LooksInWaterText::
	text_start
	line "水の中では"
	done

_OPT_EvolutionMustBeText::
	text_start
	line "しんかしたらきっと"
	done

_OPT_ProvocativelyText::
	text_start
	line "やりがいがあ<TM>"
	done

_OPT_FlippedOutText::
	text_start
	line "おどろくほど"
	done

_OPT_HeartMeltinglyText::
	text_start
	line "心がとろけそう"
	done

_OPT_CuteText::
	text_start
	line "かわいいの！"
	done

_OPT_WeirdText::
	text_start
	line "へんなのね。"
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
	line "ようじんぶか"
	line "いわね。"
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
	text "<POKEMON>"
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
	line "ベン「<POKEMON>音楽"
	done

_BenIntroText2::
	text_start
	line "チャンネル！"
	done

_BenIntroText3::
	text_start
	line "ディージェイベン"
	line "です！"
	done

_FernIntroText1::
	text_start
	line "ファーン"
	line "「<POKEMON>音楽"
	done

_FernIntroText2::
	text_start
	line "ディージェ"
	line "イファーンです！"
	done

_BenFernText1::
	text_start
	line "今日は@"
	text_today
	text ""
	done

_BenFernText2A::
	text_start
	line "リズムにの<TM>"
	done

_BenFernText2B::
	text_start
	line "リラックスしながら"
	done

_BenFernText3A::
	text_start
	line "<POKEMON>マーチだ！"
	done

_BenFernText3B::
	text_start
	line "<POKEMON>こもりう"
	line "ただ！"
	done

; Lucky Channel

_LC_Text1::
	text_start
	line "リード「やっほー！"
	done

_LC_Text2::
	text_start
	line "今日も元気？"
	done

_LC_Text3::
	text_start
	line "うれしいときも"
	done

_LC_Text4::
	text_start
	line "おちこむときも"
	done

_LC_Text5::
	text_start
	line "こんしゅうの"
	line "ラッキー"
	done

_LC_Text6::
	text_start
	line "ナンバーショー！"
	done

_LC_Text7::
	text_start
	line "こんしゅうの番号"
	done

_LC_Text8::
	text_start
	line "は@"
	text_pause
	text_ram wStringBuffer1
	text "！"
	done

_LC_Text9::
	text_start
	line "もういちどいい"
	line "ます！"
	done

_LC_Text10::
	text_start
	line "あた<KOUGEKI>らラジオ"
	line "とうへ"
	done

_LC_Text11::
	text_start
	line "きてくださいね！"
	done

_LC_DragText1::
	text_start
	line "…なんどもいうの"
	done

_LC_DragText2::
	text_start
	line "つかれちゃうよ…"
	done

; Places and People

_PnP_Text1::
	text_start
	line "まちと人！"
	done

_PnP_Text2::
	text_start
	line "お相手は"
	done

_PnP_Text3::
	text_start
	line "ディージェイリリー"
	line "です！"
	done

_PnP_Text4::
	text_start
	line "@"
	text_ram wStringBuffer2
	text "@"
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
	line "いつもたのしそう。"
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
	line "じつはすごいわ。"
	done

_PnP_MyTypeText::
	text_start
	line "私のタイプ。"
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
	line "ちょっとへんね。"
	done

_PnP_RightForMeText::
	text_start
	line "私ににあう？"
	done

_PnP_OddText::
	text_start
	line "絶対へんだよ！"
	done

_PnP_Text5::
	text_start
	line "@"
	text_ram wStringBuffer1
	text_end

	text_end ; unreferenced

_RocketRadioText1::
	text_start
	line "…コホンわれわれは"
	done

_RocketRadioText2::
	text_start
	line "<ROCKET>！"
	done

_RocketRadioText3::
	text_start
	line "3ねんの準備をへて"
	done

_RocketRadioText4::
	text_start
	line "いよいよさいかいを"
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
	line "きこえていますか？@"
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
	text "ボスはどこだ？"
	done

_RocketRadioText10::
	text_start
	line "@"
	text_pause
	text "聞い<WATASHI>かな？"
	done

_BuenaRadioText1::
	text_start
	line "アオイ「アオイ"
	line "です！"
	done

_BuenaRadioText2::
	text_start
	line "今日のあい言葉は"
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
	line "コガネのラジオ"
	line "とうで"
	done

_BuenaRadioText7::
	text_start
	line "ま<TM>るよ！"
	done

_BuenaRadioMidnightText1::
	text_start
	line "アオイ「あれっ…"
	done

_BuenaRadioMidnightText2::
	text_start
	line "もうよなか12じだ！"
	done

_BuenaRadioMidnightText3::
	text_start
	line "そろそろ終わり！"
	done

_BuenaRadioMidnightText4::
	text_start
	line "最後まできいて"
	line "くれて"
	done

_BuenaRadioMidnightText5::
	text_start
	line "ありがとう！でも"
	done

_BuenaRadioMidnightText6::
	text_start
	line "よふかしはダメ"
	line "だよ！"
	done

_BuenaRadioMidnightText7::
	text_start
	line "お相手は"
	done

_BuenaRadioMidnightText8::
	text_start
	line "ディージェイアオイ"
	line "でした！"
	done

_BuenaRadioMidnightText9::
	text "それじゃあまたね！"
	done

_BuenaRadioMidnightText10::
	text "<……>"
	done

_BuenaOffTheAirText::
	text_start
	line ""
	done

_EnemyWithdrewText::
	text "<ENEMY>を"
	line "しま<KOUGEKI>。@"
	text_ram wEnemyMonNickname
	text "！"
	prompt

_EnemyUsedOnText::
	text "<ENEMY>は@"
	text_ram wEnemyMonNickname
	text "につか<KOUGEKI>！@"
	text_ram wMonOrItemNameBuffer
	text "！"
	prompt

_ThatCantBeUsedRightNowText:: ; unreferenced
	text "今はつかえない。"
	prompt

_ThatItemCantBePutInThePackText:: ; unreferenced
	text "この道具はリュック"
	line "にいれられない"
	done

_TheItemWasPutInThePackText:: ; unreferenced
	text "@"
	text_ram wStringBuffer1
	text_start
	line "をリュックに"
	line "しま<KOUGEKI>"
	done

_RemainingTimeText:: ; unreferenced
	text "のこり時間"
	done

_YourMonsHPWasHealedText:: ; unreferenced
	text "<POKEMON>の"
	line "体力回復！"
	prompt

_WarpingText:: ; unreferenced
	text "てんそうちゅう…"
	done

_ChangeWhichNumberText:: ; unreferenced
	text "どのすうじをか"
	line "える？？"
	done

_WillYouPlayWithMonText:: ; unreferenced
	text "@"
	text_ram wStringBuffer2
	text_start
	line "とあそびますか？"
	done

_YouNeedTwoMonForBreedingText:: ; unreferenced
	text "2ひきいないと"
	line "そだてられないよ。"
	prompt

_BreedingIsNotPossibleText:: ; unreferenced
	text "そだてられないよ。"
	prompt

_CompatibilityShouldTheyBreedText:: ; unreferenced
	text "あいしょうは@"
	text_decimal wBreedingCompatibility, 1, 3
	text "。そだてますか？"
	done

_ThereIsNoEggText:: ; unreferenced
	text "タマゴはあり"
	line "ません。"
	prompt

_ItsGoingToHatchText:: ; unreferenced
	text "もうすぐうまれ"
	line "そう！"
	prompt

_TestEventText:: ; unreferenced
	text "テストイベント@"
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
	text "男の子よう！"
	done

_ForAGirlText:: ; unreferenced
	text "女の子よう！"
	done

_DoesntConcernABoyText:: ; unreferenced
	text "男の子にむかんけ"
	done

_TheBoxIsFullText:: ; unreferenced
	text "ボックスがいっぱ"
	line "いだ！"
	done

; Mobile Adapter

_NewCardArrivedText::
	text "新しいカードをも"
	line "ら<KOUGEKI>！@"
	text_ram wStringBuffer2
	text "。"
	done

_PutCardInCardFolderText::
	text "カードをフォルダに"
	line "いれますか？"
	done

_CardWasListedText::
	text_ram wStringBuffer2
	text "のカードはだい@"
	text_decimal wStringBuffer1, 1, 2
	text "ごうにとうろく。"
	prompt

_StartingLinkText::
	text "通信かいし。"
	done

_LinkTerminatedText::
	text "通信がきれた。"
	done

_ClosingLinkText::
	text "通信を終わります。"
	done

_ClearTimeLimitText:: ; unreferenced
	text "時間せいげんを"
	line "けす？？"
	done

_TimeLimitWasClearedText:: ; unreferenced
	text "せいげんをけし"
	line "ました。"
	done

_PickErrorPacketText:: ; unreferenced
	text "どのパケットを"
	line "エラーにしますか？"
	done

_TradingMonForOTMonText::
	text "@"
	text_ram wStringBuffer2
	text_start
	line "を交換ちゅう@"
	text_ram wStringBuffer1
	text "<……>"
	done

; Mobile Adapter End

_ObtainedTheVoltorbBadgeText:: ; unreferenced
	text "ビリリダマバッジを"
	line "手に入れた！"
	done

_AskFloorElevatorText::
	text "なんかいへいき"
	line "ますか？"
	done

_BugCatchingContestTimeUpText::
	text "アナウンス"
	line "「ピーッ！"

	para "しゅうりょう！"
	done

_BugCatchingContestIsOverText::
	text "アナウンス「むしと"
	line "り大会しゅう"
	cont "りょう！"
	done

_RepelWoreOffText::
	text "むしよけスプレーの"
	line "こうかがきれた。"
	done

_PlayerFoundItemText::
	text "<PLAYER>は@"
	text_ram wStringBuffer3
	text "！"
	done

_ButNoSpaceText::
	text "しかし<PLAYER>は"
	line "これ以上もてない…"
	done

_JustSawSomeRareMonText::
	text "さっき@"
	text_ram wStringBuffer2
	text "でめずらしい@"
	text_ram wStringBuffer1
	text "。"

	para "またみかけたらすぐ"
	line "に電話するよ！"
	prompt

_SavingRecordText::
	text "レポートかきこみ"
	line "ちゅう…でんげんを"
	cont "きらないで！"
	done

_ReceiveItemText::
	text_ram wPlayerName
	text "を手に入れた！@"
	text_ram wStringBuffer1
	text "！@"
	sound_item
	text_promptbutton
	text_end

	text_end ; unreferenced

_NoCoinsText::
	text "コインがあり"
	line "ません。"
	prompt

_NoCoinCaseText::
	text "コインケースを"
	line "持<TM>いません。"
	prompt

_NPCTradeCableText::
	text "それでは通信"
	line "ケーブルをつない"
	cont "でね。"
	prompt

Text_NPCTraded::
	text "<PLAYER>は@"
	text_ram wMonOrItemNameBuffer
	text_start
	line "を交換した@"
	text_ram wStringBuffer2
	text "。@"
	text_end

_NPCTradeFanfareText::
	sound_dex_fanfare_80_109
	text_pause
	text_end

	text_end ; unreferenced

_NPCTradeIntroText1::
	text "<POKEMON>あつめてる"
	line "んだきみは@"
	text_ram wStringBuffer1
	text "？"

	para "ぼくの@"
	text_ram wStringBuffer2
	text "と交換しない？"
	done

_NPCTradeCancelText1::
	text "交換しないのか？"
	line "ちぇっ…"
	done

_NPCTradeWrongText1::
	text "あれ？これ@"
	text_ram wStringBuffer1
	text "。じゃないよ…"
	line "がっかり"
	done

_NPCTradeCompleteText1::
	text "や<KOUGEKI>！@"
	text_ram wStringBuffer1
	text "！ありがとう！"
	done

_NPCTradeAfterText1::
	text "やあ！ぼくの@"
	text_ram wStringBuffer2
	text "元気してる？"
	done

_NPCTradeIntroText2::
	text "ねえ探してる"
	line "<POKEMON>がいる"
	cont "んだ。"

	para "もし@"
	text_ram wStringBuffer1
	text ""

	para "ぼくの@"
	text_ram wStringBuffer2
	text "と交換しない？"
	done

_NPCTradeCancelText2::
	text "持<TM>ないのか？"

	para "うーん…それは"
	line "残念だなぁ…"
	done

_NPCTradeWrongText2::
	text "きみは@"
	text_ram wStringBuffer1
	text "持<TM>ないの？"
	line "残念。"
	done

_NPCTradeCompleteText2::
	text "や<KOUGEKI>！ありが"
	line "とう！"

	para "とうとう@"
	text_ram wStringBuffer1
	text "。"
	done

_NPCTradeAfterText2::
	text "やあ！きみの@"
	text_ram wMonOrItemNameBuffer
	text_start
	cont "元気にしてるよ！"
	done

_NPCTradeIntroText3::
	text_ram wMonOrItemNameBuffer
	text "かわいいけど持<TM>"
	line "ないんだ。"

	para "きみは@"
	text_ram wStringBuffer1
	text "持<TM>る？"

	para "ぼくの@"
	text_ram wStringBuffer2
	text "と交換しない？"
	done

_NPCTradeCancelText3::
	text "交換しないの？"
	line "残念だなぁ…"
	done

_NPCTradeWrongText3::
	text "これは@"
	text_ram wStringBuffer1
	text "。"

	para "もし持<TM>いたら"
	line "交換してね。"
	done

_NPCTradeCompleteText3::
	text "わあ！ありがと"
	line "う！ずっとほし"
	cont "か<KOUGEKI>んだ@"
	text_ram wMonOrItemNameBuffer
	text "！"
	done

_NPCTradeAfterText3::
	text "ぼくがあげた@"
	text_ram wStringBuffer2
	text_start
	cont "元気してる？"

	para "きみの@"
	text_ram wMonOrItemNameBuffer
	text "かわいいね！"
	done

_NPCTradeCompleteText4::
	text "あれ？どうしたの？"
	done

_NPCTradeAfterText4::
	text "交換<TM>不思議…"

	para "まだまだ覚えること"
	line "いっぱい"
	done

_MomLeavingText1::
	text "まあかわいい"
	line "<POKEMON>だこと。"

	para "どこで見つけたの？"
	line "のね？"

	para "<……>"

	para "そうぼうけんにでか"
	line "けるのね…"

	para "よし！お母さんも"
	line "てつだおうかな。"

	para "でもなにをてつだお"
	line "うかしら？"

	para "そうだ！おかねをあ"
	line "ずか<TM>あげよう。"

	para "長いたびにはおか"
	line "ねが大事だもの"

	para "お母さんにちょきん"
	line "していく？"
	done

_MomLeavingText2::
	text "わか<KOUGEKI>わ。"
	line "あずか<TM>おくね。"

	para "<……><……><……>"
	prompt

_MomLeavingText3::
	text "きをつけてね。"

	para "<POKEMON>は"
	line "パートナー力を"
	cont "あわせてね。"

	para "さあい<TM>らっ"
	line "しゃい！"
	done

_MomIsThisAboutYourMoneyText::
	text "おかえりなさい！が"
	line "んば<TM>るみたいね"

	para "おへやはいつもきれ"
	line "いにしてるわよ。"

	para "それともちょきんの"
	line "ことできたの？"
	done

_MomBankWhatDoYouWantToDoText::
	text "なにをするの？"
	done

_MomStoreMoneyText::
	text "いくらあずける？"
	done

_MomTakeMoneyText::
	text "いくらおろす？"
	done

_MomSaveMoneyText::
	text "お母さんにちょきん"
	line "していく？"
	done

_MomHaventSavedThatMuchText::
	text "そんなにちょきんは"
	line "ないわよ。"
	prompt

_MomNotEnoughRoomInWalletText::
	text "そんなにおかねをも"
	line "てないわよ。"
	prompt

_MomInsufficientFundsInWalletText::
	text "そんなにおかねを"
	line "持<TM>ないわよ。"
	prompt

_MomNotEnoughRoomInBankText::
	text "これ以上はあずか"
	line "れないわ。"
	prompt

_MomStartSavingMoneyText::
	text "わか<KOUGEKI>わ。大事に"
	line "あずか<TM>おくね！"

	para "<PLAYER>が"
	line "んば<TM>ね！"
	done

_MomStoredMoneyText::
	text "おかねはだいじょ"
	line "うぶ。い<TM>らっ"
	cont "しゃい！"
	done

_MomTakenMoneyText::
	text "<PLAYER>あきらめ"
	line "ずにね！"
	done

_MomJustDoWhatYouCanText::
	text "むりはしないでね。"
	done

_DaycareDummyText::
	text_start
	done

_DayCareManIntroText::
	text "そだてやじいさ"
	line "んじゃ<POKEMON>を"
	cont "あずか<TM>育ててや"
	cont "ろうか？"
	done

_DayCareManIntroEggText::
	text "そだてやじいさ"
	line "んじゃタマゴの"
	cont "ことは？"

	para "ばあさんと二人で"
	line "育ててお<KOUGEKI>らな"

	para "タマゴを見つけたの"
	line "じゃもうおどろいた"
	cont "のう！ま<KOUGEKI>くびっ"
	cont "くらじゃ"

	para "不思議じゃろう？"
	line "そうじゃろう？"

	para "さて<POKEMON>を"
	line "あずけていくかな？"
	done

_DayCareLadyIntroText::
	text "そだてやばあさん"
	line "じゃ。"

	para "<POKEMON>をあず"
	line "か<TM>育ててや"
	cont "ろうか？"
	done

_DayCareLadyIntroEggText::
	text "そだてやばあさ"
	line "んじゃタマゴの"
	cont "ことは？"

	para "じいさんと二人で"
	line "育ててお<KOUGEKI>らな"

	para "タマゴを見つけたの"
	line "じゃもうおどろいた"
	cont "わい！ま<KOUGEKI>くびっ"
	cont "くらじゃ"

	para "不思議じゃろう？"
	line "そうじゃろう？"

	para "<POKEMON>をあずけて"
	line "いくかな？"
	done

_WhatShouldIRaiseText::
	text "どの<POKEMON>を"
	line "あずけていくかな？"
	prompt

_OnlyOneMonText::
	text "おや1ぴきしか"
	line "持<TM>おらんのか。"
	prompt

_CantAcceptEggText::
	text "タマゴはあずか"
	line "れんのうごめんよ。"
	prompt

_RemoveMailText::
	text "メールをはずしてか"
	line "らまたきておくれ。"
	prompt

_LastHealthyMonText::
	text "そのこをあずけた"
	line "らたたかえんじゃ"
	cont "ろう？"
	prompt

_IllRaiseYourMonText::
	text "よしそれでは@"
	text_ram wStringBuffer1
	text "をあずかるぞ。"
	prompt

_ComeBackLaterText::
	text "あとでむかえに"
	line "おいで"
	done

_AreWeGeniusesText::
	text "わしらてんさいじゃ"
	line "な！見ていくか？@"
	text_ram wStringBuffer1
	text "を"
	done

_YourMonHasGrownText::
	text "きみの@"
	text_ram wStringBuffer1
	text_start
	line "ぐんとそだ<KOUGEKI>ぞ。"

	para "レベルが@"
	text_decimal wStringBuffer2 + 1, 1, 3
	text "あが<KOUGEKI>ぞ。"

	para "ひきとるならりょう"
	line "きんは円@"
	text_decimal wStringBuffer2 + 2, 3, 4
	text "。"
	done

_PerfectHeresYourMonText::
	text "よし！ほれきみの"
	line "<POKEMON>じゃ。"
	prompt

_GotBackMonText::
	text "<PLAYER>は@"
	text_ram wStringBuffer1
	text "。"
	prompt

_BackAlreadyText::
	text "おや？もうむかえに"
	line "きたのか？きみの@"
	text_ram wStringBuffer1
	text_start

	para "はもうすこしあずか"
	line "りたいところじゃ"

	para "ひきとるならりょう"
	line "きんは100円じゃ"
	done

_HaveNoRoomText::
	text "これ以上もてな"
	line "いぞ。"
	prompt

_NotEnoughMoneyText::
	text "おかねがたりん"
	line "のう。"
	prompt

_OhFineThenText::
	text "そうかわか<KOUGEKI>。"
	prompt

_ComeAgainText::
	text "またおいで。"
	done

_NotYetText::
	text "まだじゃな…"
	done

_FoundAnEggText::
	text "おおきたか！"

	para "<POKEMON>をあず"
	line "か<TM>育ててお<KOUGEKI>"
	cont "らなおどろいたこ"
	cont "とに！"

	para "きみの<POKEMON>の"
	line "そばにタマゴが"
	cont "あ<KOUGEKI>のじゃ！"

	para "どうや<TM>できたか"
	line "はわからんがたしか"
	cont "にあ<KOUGEKI>んじゃ。"
	cont "いるか？"
	done

_ReceivedEggText::
	text "<PLAYER>はタマゴ"
	line "をもら<KOUGEKI>！"
	done

_TakeGoodCareOfEggText::
	text "大事に育てるんじゃ"
	done

_IllKeepItThanksText::
	text "ではわしがもらお"
	line "う。ありがとうよ！"
	done

_NoRoomForEggText::
	text "てもちがいっぱい"
	line "じゃ。あとできてお"
	cont "くれ。"
	done

_WhichMonPhotoText::
	text "どの<POKEMON>をと"
	line "るんだい？"
	prompt

_HoldStillText::
	text "よしちょっとうごか"
	line "ないでね。"
	prompt

_PrestoAllDoneText::
	text "カシャッ！とれた"
	line "ぞ。またきてね！"
	done
