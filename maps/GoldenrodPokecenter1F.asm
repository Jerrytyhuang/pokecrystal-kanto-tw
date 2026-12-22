	object_const_def
	const GOLDENRODPOKECENTER1F_NURSE
	const GOLDENRODPOKECENTER1F_PCC_TRADE_CORNER_RECEPTIONIST
	const GOLDENRODPOKECENTER1F_GAMEBOY_KID
	const GOLDENRODPOKECENTER1F_LASS
	const GOLDENRODPOKECENTER1F_POKEFAN_F

GoldenrodPokecenter1F_MapScripts:
	def_scene_scripts
	scene_const SCENE_GOLDENRODPOKECENTER1F_GS_BALL

	def_callbacks

GoldenrodPokecenter1FNurseScript:
	jumpstd PokecenterNurseScript

GoldenrodPokecenter1F_GSBallSceneLeft:
	setval BATTLETOWERACTION_GSBALL
	special BattleTowerAction
	ifequal GS_BALL_AVAILABLE, .gsball
	end

.gsball
	checkevent EVENT_GOT_GS_BALL_FROM_GOLDENROD_POKEMON_CENTER
	iftrue .cancel
	playsound SFX_EXIT_BUILDING
	moveobject GOLDENRODPOKECENTER1F_PCC_TRADE_CORNER_RECEPTIONIST, 0, 7
	disappear GOLDENRODPOKECENTER1F_PCC_TRADE_CORNER_RECEPTIONIST
	appear GOLDENRODPOKECENTER1F_PCC_TRADE_CORNER_RECEPTIONIST
	playmusic MUSIC_SHOW_ME_AROUND
	applymovement GOLDENRODPOKECENTER1F_PCC_TRADE_CORNER_RECEPTIONIST, GoldenrodPokeCenter1FLinkReceptionistApproachPlayerAtLeftDoorwayTileMovement
	turnobject PLAYER, UP
	opentext
	writetext GoldenrodPokeCenter1FLinkReceptionistPleaseAcceptGSBallText
	waitbutton
	verbosegiveitem GS_BALL
	setevent EVENT_GOT_GS_BALL_FROM_GOLDENROD_POKEMON_CENTER
	setevent EVENT_CAN_GIVE_GS_BALL_TO_KURT
	writetext GoldenrodPokeCenter1FLinkReceptionistPleaseDoComeAgainText
	waitbutton
	closetext
	applymovement GOLDENRODPOKECENTER1F_PCC_TRADE_CORNER_RECEPTIONIST, GoldenrodPokeCenter1FLinkReceptionistWalkToStairsFromLeftDoorwayTileMovement
	special RestartMapMusic
	disappear GOLDENRODPOKECENTER1F_PCC_TRADE_CORNER_RECEPTIONIST
	playsound SFX_EXIT_BUILDING
.cancel
	end

GoldenrodPokecenter1F_GSBallSceneRight:
	setval BATTLETOWERACTION_GSBALL
	special BattleTowerAction
	ifequal GS_BALL_AVAILABLE, .gsball
	end

.gsball
	checkevent EVENT_GOT_GS_BALL_FROM_GOLDENROD_POKEMON_CENTER
	iftrue .cancel
	playsound SFX_EXIT_BUILDING
	moveobject GOLDENRODPOKECENTER1F_PCC_TRADE_CORNER_RECEPTIONIST, 0, 7
	disappear GOLDENRODPOKECENTER1F_PCC_TRADE_CORNER_RECEPTIONIST
	appear GOLDENRODPOKECENTER1F_PCC_TRADE_CORNER_RECEPTIONIST
	playmusic MUSIC_SHOW_ME_AROUND
	applymovement GOLDENRODPOKECENTER1F_PCC_TRADE_CORNER_RECEPTIONIST, GoldenrodPokeCenter1FLinkReceptionistApproachPlayerAtRightDoorwayTileMovement
	turnobject PLAYER, UP
	opentext
	writetext GoldenrodPokeCenter1FLinkReceptionistPleaseAcceptGSBallText
	waitbutton
	verbosegiveitem GS_BALL
	setevent EVENT_GOT_GS_BALL_FROM_GOLDENROD_POKEMON_CENTER
	setevent EVENT_CAN_GIVE_GS_BALL_TO_KURT
	writetext GoldenrodPokeCenter1FLinkReceptionistPleaseDoComeAgainText
	waitbutton
	closetext
	applymovement GOLDENRODPOKECENTER1F_PCC_TRADE_CORNER_RECEPTIONIST, GoldenrodPokeCenter1FLinkReceptionistWalkToStairsFromRightDoorwayTileMovement
	special RestartMapMusic
	disappear GOLDENRODPOKECENTER1F_PCC_TRADE_CORNER_RECEPTIONIST
	playsound SFX_EXIT_BUILDING
.cancel
	end

GoldenrodPokecenter1FGameboyKidScript:
	jumptextfaceplayer GoldenrodPokecenter1FGameboyKidText

GoldenrodPokecenter1FLassScript:
	jumptextfaceplayer GoldenrodPokecenter1FLassText

GoldenrodPokecenter1FPokefanF:
	faceplayer
	opentext
	writetext GoldenrodPokecenter1FPokefanFDoYouHaveEonMailText
	waitbutton
	writetext GoldenrodPokecenter1FAskGiveAwayAnEonMailText
	yesorno
	iffalse .NoEonMail
	takeitem EON_MAIL
	iffalse .NoEonMail
	writetext GoldenrodPokecenter1FPlayerGaveAwayTheEonMailText
	waitbutton
	writetext GoldenrodPokecenter1FPokefanFThisIsForYouText
	waitbutton
	verbosegiveitem REVIVE
	iffalse .NoRoom
	writetext GoldenrodPokecenter1FPokefanFDaughterWillBeDelightedText
	waitbutton
	closetext
	end

.NoEonMail:
	writetext GoldenrodPokecenter1FPokefanFTooBadText
	waitbutton
	closetext
	end

.NoRoom:
	giveitem EON_MAIL
	writetext GoldenrodPokecenter1FPokefanFAnotherTimeThenText
	waitbutton
	closetext
	end

GoldenrodPokeCenter1FLinkReceptionistApproachPlayerAtLeftDoorwayTileMovement:
	step UP
	step RIGHT
	step RIGHT
	step RIGHT
	turn_head DOWN
	step_end

GoldenrodPokeCenter1FLinkReceptionistWalkToStairsFromLeftDoorwayTileMovement:
	step LEFT
	step LEFT
	step LEFT
	step DOWN
	step_end

GoldenrodPokeCenter1FLinkReceptionistApproachPlayerAtRightDoorwayTileMovement:
	step UP
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	turn_head DOWN
	step_end

GoldenrodPokeCenter1FLinkReceptionistWalkToStairsFromRightDoorwayTileMovement:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step DOWN
	step_end

GoldenrodPokecomCenterWelcomeToTradeCornerText: ; unreferenced
	text "いらっしゃいませ！"
	line "トレードコーナー"
	cont "です"
	para "遠くのひとと"
	line "<POKEMON>を交換で"
	cont "きますよ。"
	done

GoldenrodPokecomCenterWeMustHoldYourMonText: ; unreferenced
	text "交換のためいちど"
	line "おあずかりしますが"
	cont "よろしいですか？"
	done

GoldenrodPokecomCenterWhatMonDoYouWantText: ; unreferenced
	text "どの<POKEMON>を"
	line "交換しますか？"
	done

GoldenrodPokecomCenterWeWillTradeYourMonForMonText: ; unreferenced
	text "ではあなたの@"
	text_ram wStringBuffer3
	text_start
	cont "を相手の@"
	text_ram wStringBuffer4
	text "。"
	para "交換のあいだお"
	line "あずかりします。"
	cont "へやの準備がで"
	cont "きるまでしょうしょ"
	cont "うおまち"
	done

GoldenrodPokecomCenterWeWillTradeYourMonForNewText: ; unreferenced
	text "ではあなたの@"
	text_ram wStringBuffer3
	text_start
	para "をまだみぬ<POKEMON>"
	line "と交換します。"
	para "交換のあいだお"
	line "あずかりします。"
	cont "へやの準備がで"
	cont "きるまでしょうしょ"
	cont "うおまち"
	done

GoldenrodPokecomCenterYourMonHasBeenReceivedText: ; unreferenced
	text "交換する<POKEMON>を"
	line "おあずかりし"
	cont "ました。"
	para "相手がみつかるま"
	line "ですこし時間がかか"
	cont "りますまたおこしく"
	cont "ださい。"
	done

GoldenrodPokecomCenterYouHaveOnlyOneMonText: ; unreferenced
	text "おや？てもちが"
	line "1ひきだけですよ。"
	para "もうすこしつれてま"
	line "たきてくださいね。"
	done

GoldenrodPokecomCenterWeHopeToSeeYouAgainText: ; unreferenced
	text "またどうぞ！"
	done

GoldenrodPokecomCenterCommunicationErrorText: ; unreferenced
	text "通信エラーです<……>"
	done

GoldenrodPokecomCenterCantAcceptLastMonText: ; unreferenced
	text "このこをわたすとた"
	line "たかえる<POKEMON>が"
	cont "いなくなりますよ？"
	done

GoldenrodPokecomCenterCantAcceptEggText: ; unreferenced
	text "すみませんタマゴは"
	line "おあずかりで"
	cont "きません。"
	done

GoldenrodPokecomCenterCantAcceptAbnormalMonText: ; unreferenced
	text "おや？この<POKEMON>"
	line "はすこし以上が"
	cont "あるためおあずか"
	cont "りできません。"
	done

GoldenrodPokecomCenterAlreadyHoldingMonText: ; unreferenced
	text "おや？すでに"
	line "おあずかりして"
	cont "いる<POKEMON>が"
	cont "いますよ？"
	done

GoldenrodPokecomCenterCheckingTheRoomsText: ; unreferenced
	text "交換へやをかくに"
	line "んちゅうですしょ"
	cont "うしょうおまちくだ"
	cont "さい。"
	done

GoldenrodPokecomCenterTradePartnerHasBeenFoundText: ; unreferenced
	text "おまたせしました！"
	line "相手がみつか"
	cont "りました"
	done

GoldenrodPokecomCenterItsYourNewPartnerText: ; unreferenced
	text "新しい仲間です。"
	para "かわいが<TM>あげ"
	line "てね！"
	para "またどうぞ！"
	done

GoldenrodPokecomCenterYourPartyIsFullText: ; unreferenced
	text "あらてもちがいっぱ"
	line "いですよ。"
	para "あけてからまたきて"
	line "くださいね。"
	done

GoldenrodPokecomCenterNoTradePartnerFoundText: ; unreferenced
	text "残念ながらまだ"
	line "相手がみつか<TM>い"
	cont "ません。"
	para "<POKEMON>をひきと"
	line "りますか？"
	done

GoldenrodPokecomCenterReturnedYourMonText: ; unreferenced
	text "おあずかりしたこを"
	line "おかえしします。"
	done

GoldenrodPokecomCenterYourMonIsLonelyText: ; unreferenced
	text "残念ながら"
	line "交換相手があらわれ"
	cont "ませんでした。"
	para "ながくあずか<TM>"
	line "いてさびしそう"
	cont "でしたよ。"
	para "い<KOUGEKI>んおかえしし"
	line "ますね。"
	done

GoldenrodPokecenter1FWeHopeToSeeYouAgainText_2: ; unreferenced
	text "またどうぞ！"
	done

GoldenrodPokecomCenterContinueToHoldYourMonText: ; unreferenced
	text "はいひきつづきおあ"
	line "ずかりします。"
	done

GoldenrodPokecomCenterRecentlyLeftYourMonText: ; unreferenced
	text "おや？まだあずけて"
	line "まもないようです。"
	cont "しばらくしてか"
	cont "らどうぞ。"
	done

GoldenrodPokecomCenterSaveBeforeTradeCornerText: ; unreferenced
	text "通信センターせつぞ"
	line "くまえにレポートを"
	cont "かきます。よろしい"
	cont "ですか？"
	done

GoldenrodPokecomCenterWhichMonToTradeText: ; unreferenced
	text "どの<POKEMON>を"
	line "交換しますか？"
	done

GoldenrodPokecomCenterTradeCanceledText: ; unreferenced
	text "残念ですが交換を"
	line "ちゅうしします。"
	done

GoldenrodPokecomCenterEggTicketText: ; unreferenced
	text "あっ！"
	para "タマゴけんを"
	line "おもち！"
	para "特別な<POKEMON>と"
	line "交換できる特別な"
	cont "チケットですよ！"
	done

GoldenrodPokecomCenterOddEggBriefingText: ; unreferenced
	text "すこし説明し"
	line "ますね。"
	para "交換は知らない"
	line "相手とおこなうので"
	cont "時間がかかります。"
	para "でも今回は特別に"
	line "すぐおわたしできる"
	para "不思議なタマゴを"
	line "ごよういしてあり"
	cont "ます！今すぐわたせ"
	cont "ますよ！"
	para "おくのへやからえ"
	line "らんでください。"
	cont "タマゴがとどき"
	cont "ますよ。"
	done

GoldenrodPokecomCenterPleaseWaitAMomentText: ; unreferenced
	text "しょうしょうおまち"
	line "ください。"
	done

GoldenrodPokecomCenterHereIsYourOddEggText: ; unreferenced
	text "おまたせしました！"
	line "不思議なタマゴ"
	cont "です！"
	para "どうぞおうけと"
	line "りを！"
	para "あ以上たっぷりに"
	line "育ててくださいね。"
	done

GoldenrodPokecomCenterNoEggTicketServiceText: ; unreferenced
	text "申し訳ありません。"
	line "ただいま準備ちゅう"
	cont "です。"
	done

GoldenrodPokecomCenterNewsMachineText: ; unreferenced
	text "<POKEMON>ニュー"
	line "スマシンだ。"
	done

GoldenrodPokecomCenterWhatToDoText: ; unreferenced
	text "どうしますか？"
	done

GoldenrodPokecomCenterNewsMachineExplanationText: ; unreferenced
	text "<POKEMON>ニュースは"
	line "<TRAINER>の"
	cont "レポートからあつめ"
	cont "たニュース。"
	para "よみこむとあなたの"
	line "データもそうし"
	cont "んされることが"
	cont "あります。"
	para "ぼうけんの記録や"
	line "プロフィールは"
	cont "おくられますが"
	cont "電話番号はおくられ"
	cont "ません。"
	para "みんなの記録しだい"
	line "でニュースがかわる"
	cont "のであなたものるか"
	cont "もしれませんよ！"
	done

GoldenrodPokecomCenterWouldYouLikeTheNewsText: ; unreferenced
	text "さいしんのニュース"
	line "をよみこみますか？"
	done

GoldenrodPokecomCenterReadingTheLatestNewsText: ; unreferenced
	text "よみこみちゅう"
	line "です<……>しょうしょ"
	cont "うおまちください。"
	done

GoldenrodPokecomCenterNoOldNewsText: ; unreferenced
	text "古いニュースは"
	line "ない…"
	done

GoldenrodPokecomCenterCorruptedNewsDataText: ; unreferenced
	text "データがこわれて"
	line "いますさいしゅと"
	cont "くしてください。"
	done

GoldenrodPokecomCenterMakingPreparationsText: ; unreferenced
	text "ただいま準備ちゅう"
	line "です。またおこしく"
	cont "ださい。"
	done

GoldenrodPokecomCenterSaveBeforeNewsMachineText: ; unreferenced
	text "きどうまえに"
	line "レポートをか"
	cont "きます。"
	done

GoldenrodPokecomCenterPerson1Text: ; unreferenced
	text "わあこのセンター"
	line "すごく大きいね！"
	para "新しくできてきか"
	line "いもたくさんある"
	cont "んだ！"
	done

GoldenrodPokecomCenterPerson2Text: ; unreferenced
	text "トレードコーナーで"
	line "めんしろいおも"
	cont "いつき！"
	para "ポッポにメールを"
	line "もたせて交換に"
	cont "だすの！！"
	para "みんながやればい"
	line "ろんなひととメール"
	cont "交換できるわ！"
	para "なづけて"
	line "ポッポメール！"
	para "はや<KOUGEKI>ら友達がた"
	line "くさんできそう！！"
	done

GoldenrodPokecomCenterPerson3Text: ; unreferenced
	text "知らないひとと"
	line "交換ができる<TM>き"
	cont "いたんだけどな。"
	para "まだちょうせい"
	line "ちゅうみたいなんだ"
	cont "よね。"
	done

GoldenrodPokecomCenterPerson4Text: ; unreferenced
	text "知らない女の子から"
	line "ハネッコをもら<KOUGEKI>"
	cont "よきみもほしいこを"
	cont "交換してみなよ。"
	done

GoldenrodPokecomCenterPerson5Text: ; unreferenced
	text "メスのハネッコを"
	line "もら<KOUGEKI>ん"
	cont "だけど名前が"
	cont "スタンリーなの"
	para "パパとおなじなまえ"
	line "だわ！！"
	done

GoldenrodPokecomCenterPerson6Text: ; unreferenced
	text "ニュースマシン<TM>"
	line "なん"
	para "ラジオよりも"
	line "広いニュースがと"
	cont "どくの？"
	done

GoldenrodPokecomCenterPerson7Text: ; unreferenced
	text "むせんネットワーク"
	line "でせかいちゅうの"
	cont "センターがつな"
	cont "がっ<WATASHI>の。"
	para "つまりいろんなひと"
	line "と通信できる<TM>こ"
	cont "となのよね。"
	done

GoldenrodPokecomCenterPerson8Text: ; unreferenced
	text "まだつかえないみ"
	line "たい。"
	para "でもさいせんたんの"
	line "場所にいちはや"
	cont "くこられていいきぶ"
	cont "んだわ。"
	done

GoldenrodPokecomCenterPerson9Text: ; unreferenced
	text "友達がこのぜん"
	line "ニュースにの<KOUGEKI>"
	cont "の！すごくびっくり"
	cont "した！"
	done

GoldenrodPokecomCenterPerson10Text: ; unreferenced
	text "さいしんニュースを"
	line "みないとなんだか"
	cont "おちつかないんだ"
	cont "よね！"
	done

GoldenrodPokecomCenterPerson11Text: ; unreferenced
	text "ニュースにの<TM>"
	line "ゆうめいにな<KOUGEKI>"
	cont "らみんなにあこが"
	cont "れられるかなあ。"
	para "どうや<KOUGEKI>らの"
	line "れる？？"
	done

GoldenrodPokecenter1FGameboyKidText:
	text "2かいのコロシアム"
	line "で通信対戦で"
	cont "きるぞ。"
	para "せんせきがかべにで"
	line "るから絶対まけられ"
	cont "ないぞ。"
	done

GoldenrodPokecomCenterPerson12Text: ; unreferenced
	text "コガネのセンターに"
	line "すごいしんきかいが"
	cont "入<KOUGEKI>ときいてわざ"
	cont "わざきたんだが"
	para "まだ準備ちゅうみた"
	line "いだなあ<……>"
	done

GoldenrodPokecomCenterPerson13Text: ; unreferenced
	text "こんなに新しいも"
	line "のばかりみてると"
	cont "わかがえ<KOUGEKI>きぶん"
	cont "じゃ！"
	done

GoldenrodPokecenter1FLassText:
	text "レベルがたかくても"
	line "かならずかてるわ"
	cont "けじゃ"
	para "ないんだよね。"
	line "タイプのあいしょう"
	cont "がある"
	para "から絶対むてきの"
	line "<POKEMON>はいない"
	cont "のさ。"
	done

GoldenrodPokeCenter1FLinkReceptionistPleaseAcceptGSBallText:
	text "<PLAYER>さん"
	line "ですね"
	para "おめでとうござ"
	line "います"
	para "特別な"
	line "プレゼントジー"
	cont "エスボールがと"
	cont "どいてます！"
	para "どうぞおうけと"
	line "りを！"
	done

GoldenrodPokeCenter1FLinkReceptionistPleaseDoComeAgainText:
	text "またおこしくだ"
	line "さい！"
	done

GoldenrodPokecomCenterSignText: ; unreferenced
	text "1かいフロアガイド"
	para "左：うけつけ"
	line "カウンター"
	para "ちゅう："
	line "トレードコーナー"
	para "みぎ："
	line "<POKEMON>ニュース"
	done

GoldenrodPokecomCenterNewsMachineNotYetText: ; unreferenced
	text "ニュースマシンだ！"
	para "まだかどうしていな"
	line "いようだ<……>"
	done

GoldenrodPokecenter1FPokefanFDoYouHaveEonMailText:
	text "あらバッグが"
	line "パンパンみたいね！"
	para "イーブイメールを"
	line "おもちかしら？"
	para "むすめがずっと"
	line "ほしが<TM>るの。"
	cont "わけてくれない？"
	done

GoldenrodPokecenter1FAskGiveAwayAnEonMailText:
	text "イーブイメールを"
	line "あげますか？"
	done

GoldenrodPokecenter1FPokefanFThisIsForYouText:
	text "あらありがとう！"
	line "いいこね！"
	para "これおれいよ！うけ"
	line "と<TM>ちょうだい"
	done

GoldenrodPokecenter1FPokefanFDaughterWillBeDelightedText:
	text "むすめがおおよろ"
	line "こびするわ！本当に"
	cont "ありがとう！"
	done

GoldenrodPokecenter1FPokefanFTooBadText:
	text "あら持<TM>ないの？"
	line "残念だわ。"
	done

GoldenrodPokecenter1FPokefanFAnotherTimeThenText:
	text "そう<……>またこんど"
	line "ね。バイバイ！"
	done

GoldenrodPokecenter1FPlayerGaveAwayTheEonMailText:
	text "<PLAYER>は"
	line "イーブイメールを"
	cont "私た。"
	done

GoldenrodPokecenter1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  3,  7, GOLDENROD_CITY, 15
	warp_event  4,  7, GOLDENROD_CITY, 15
	warp_event  0,  6, POKECOM_CENTER_ADMIN_OFFICE_MOBILE, 1
	warp_event  0,  7, POKECENTER_2F, 1

	def_coord_events
	coord_event  3,  7, SCENE_GOLDENRODPOKECENTER1F_GS_BALL, GoldenrodPokecenter1F_GSBallSceneLeft
	coord_event  4,  7, SCENE_GOLDENRODPOKECENTER1F_GS_BALL, GoldenrodPokecenter1F_GSBallSceneRight

	def_bg_events

	def_object_events
	object_event  3,  1, SPRITE_NURSE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, GoldenrodPokecenter1FNurseScript, -1
	object_event 16,  8, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ObjectEvent, -1
	object_event  6,  1, SPRITE_GAMEBOY_KID, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, GoldenrodPokecenter1FGameboyKidScript, -1
	object_event  1,  4, SPRITE_LASS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, GoldenrodPokecenter1FLassScript, -1
	object_event  7,  5, SPRITE_POKEFAN_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, GoldenrodPokecenter1FPokefanF, -1
