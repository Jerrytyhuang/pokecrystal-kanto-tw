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
	line "トレードコーナーで"
	cont "す"
	para "遠くの人とポケモン"
	line "を効果んできますよ"
	cont "。"
	done

GoldenrodPokecomCenterWeMustHoldYourMonText: ; unreferenced
	text "効果んのため一度"
	line "お預かりしますが"
	cont "よろしいですか？"
	done

GoldenrodPokecomCenterWhatMonDoYouWantText: ; unreferenced
	text "どのポケモンを"
	line "効果んしますか？"
	done

GoldenrodPokecomCenterWeWillTradeYourMonForMonText: ; unreferenced
	text "ではあなたの"
	line "@"
	text_ram wStringBuffer3
	text_start
	cont "を相手の@"
	text_ram wStringBuffer4
	text "。"
	para "効果んの間お預かり"
	line "します。部屋の準備"
	cont "が"
	cont "できるまでしょうし"
	cont "ょうお待ち"
	done

GoldenrodPokecomCenterWeWillTradeYourMonForNewText: ; unreferenced
	text "ではあなたの"
	line "@"
	text_ram wStringBuffer3
	text_start
	para "をまだ見ぬポケモン"
	line "と"
	cont "効果んします。"
	para "効果んの間お預かり"
	line "します。部屋の準備"
	cont "が"
	cont "できるまでしょうし"
	cont "ょうお待ち"
	done

GoldenrodPokecomCenterYourMonHasBeenReceivedText: ; unreferenced
	text "効果んするポケモン"
	line "を"
	cont "お預かりしました。"
	para "相手が見つかるまで"
	line "少し時間がかかりま"
	cont "す"
	cont "またおこしください"
	cont "。"
	done

GoldenrodPokecomCenterYouHaveOnlyOneMonText: ; unreferenced
	text "おや？手持ちが"
	line "1ひきだけですよ。"
	para "もう少し連れて"
	line "また来てくださいね"
	cont "。"
	done

GoldenrodPokecomCenterWeHopeToSeeYouAgainText: ; unreferenced
	text "またどうぞ！"
	done

GoldenrodPokecomCenterCommunicationErrorText: ; unreferenced
	text "通信エラーです……"
	done

GoldenrodPokecomCenterCantAcceptLastMonText: ; unreferenced
	text "この子をわたすと"
	line "戦えるポケモンが"
	cont "いなくなりますよ？"
	done

GoldenrodPokecomCenterCantAcceptEggText: ; unreferenced
	text "すみません、"
	line "タマゴは"
	cont "お預かりできません"
	cont "。"
	done

GoldenrodPokecomCenterCantAcceptAbnormalMonText: ; unreferenced
	text "おや？このポケモン"
	line "は"
	cont "少し異常があるため"
	cont "お預かりできません"
	cont "。"
	done

GoldenrodPokecomCenterAlreadyHoldingMonText: ; unreferenced
	text "おや？すでにお預か"
	line "り"
	cont "しているポケモンが"
	cont "いますよ？"
	done

GoldenrodPokecomCenterCheckingTheRoomsText: ; unreferenced
	text "効果ん部屋を確認中"
	line "です"
	cont "しょうしょうお待ち"
	cont "ください。"
	done

GoldenrodPokecomCenterTradePartnerHasBeenFoundText: ; unreferenced
	text "お待たせしました！"
	line "相手が見つかりまし"
	cont "た"
	done

GoldenrodPokecomCenterItsYourNewPartnerText: ; unreferenced
	text "新しい仲間です。"
	para "可愛がってあげてね"
	line "！"
	para "またどうぞ！"
	done

GoldenrodPokecomCenterYourPartyIsFullText: ; unreferenced
	text "あら、手持ちが"
	line "いっぱいですよ。"
	para "空けてからまた"
	line "来てくださいね。"
	done

GoldenrodPokecomCenterNoTradePartnerFoundText: ; unreferenced
	text "残念ながらまだ相手"
	line "が"
	cont "見使っていません。"
	para "ポケモンを引き取り"
	line "ますか？"
	done

GoldenrodPokecomCenterReturnedYourMonText: ; unreferenced
	text "お預かりした子を"
	line "お返しします。"
	done

GoldenrodPokecomCenterYourMonIsLonelyText: ; unreferenced
	text "残念ながら効果ん相"
	line "手が"
	cont "現れませんでした。"
	para "長く預かっていて"
	line "さびしそうでしたよ"
	cont "。"
	para "いったんお返し"
	line "しますね。"
	done

GoldenrodPokecenter1FWeHopeToSeeYouAgainText_2: ; unreferenced
	text "またどうぞ！"
	done

GoldenrodPokecomCenterContinueToHoldYourMonText: ; unreferenced
	text "はい、引き続き"
	line "お預かりします。"
	done

GoldenrodPokecomCenterRecentlyLeftYourMonText: ; unreferenced
	text "おや？まだ預けて"
	line "間もないようです。"
	cont "しばらくしてからど"
	cont "うぞ"
	cont "。"
	done

GoldenrodPokecomCenterSaveBeforeTradeCornerText: ; unreferenced
	text "通信センター接続前"
	line "に"
	cont "レポートを書きます"
	cont "。"
	cont "よろしいですか？"
	done

GoldenrodPokecomCenterWhichMonToTradeText: ; unreferenced
	text "どのポケモンを"
	line "効果んしますか？"
	done

GoldenrodPokecomCenterTradeCanceledText: ; unreferenced
	text "残念ですが効果んを"
	line "中止します。"
	done

GoldenrodPokecomCenterEggTicketText: ; unreferenced
	text "あっ！"
	para "タマゴけんをお持ち"
	line "！"
	para "特別なポケモンと"
	line "効果んできる特別な"
	cont "チケットですよ！"
	done

GoldenrodPokecomCenterOddEggBriefingText: ; unreferenced
	text "少し説明しますね。"
	para "効果んは知らない相"
	line "手と"
	cont "行うので、"
	cont "時間がかかります。"
	para "でも今回は特別に"
	line "すぐおわたしできる"
	para "不思議なタマゴを"
	line "ご用意してあります"
	cont "！"
	cont "今すぐわたせますよ"
	cont "！"
	para "おくの部屋から選ん"
	line "で"
	cont "ください。タマゴが"
	cont "届きますよ。"
	done

GoldenrodPokecomCenterPleaseWaitAMomentText: ; unreferenced
	text "しょうしょうお待ち"
	line "ください。"
	done

GoldenrodPokecomCenterHereIsYourOddEggText: ; unreferenced
	text "お待たせしました！"
	line "不思議なタマゴです"
	cont "！"
	para "どうぞお受け取りを"
	line "！"
	para "愛情たっぷりに"
	line "育ててくださいね。"
	done

GoldenrodPokecomCenterNoEggTicketServiceText: ; unreferenced
	text "申し訳ありません。"
	line "ただいま準備中です"
	cont "。"
	done

GoldenrodPokecomCenterNewsMachineText: ; unreferenced
	text "ポケモンニュース"
	line "マシンだ。"
	done

GoldenrodPokecomCenterWhatToDoText: ; unreferenced
	text "どうしますか？"
	done

GoldenrodPokecomCenterNewsMachineExplanationText: ; unreferenced
	text "ポケモンニュースは"
	line "トレーナーのレポー"
	cont "ト"
	cont "から集めたニュース"
	cont "。"
	para "よみこむとあなたの"
	line "データも送信される"
	cont "ことがあります。"
	para "ぼうけんの記録や"
	line "プロフィールは送ら"
	cont "れ"
	cont "ますが電話番号は"
	cont "送られません。"
	para "みんなの記録次第で"
	line "ニュースが変わるの"
	cont "で"
	cont "あなたものるかも"
	cont "しれませんよ！"
	done

GoldenrodPokecomCenterWouldYouLikeTheNewsText: ; unreferenced
	text "最新のニュースを"
	line "よみこみますか？"
	done

GoldenrodPokecomCenterReadingTheLatestNewsText: ; unreferenced
	text "よみこみ中です……"
	line "しょうしょうお待ち"
	cont "ください。"
	done

GoldenrodPokecomCenterNoOldNewsText: ; unreferenced
	text "古いニュースはない"
	line "…"
	done

GoldenrodPokecomCenterCorruptedNewsDataText: ; unreferenced
	text "データがこわれてい"
	line "ます"
	cont "再取得してください"
	cont "。"
	done

GoldenrodPokecomCenterMakingPreparationsText: ; unreferenced
	text "ただいま準備中です"
	line "。"
	cont "またおこしください"
	cont "。"
	done

GoldenrodPokecomCenterSaveBeforeNewsMachineText: ; unreferenced
	text "起動前にレポートを"
	line "書きます。"
	cont "。"
	done

GoldenrodPokecomCenterPerson1Text: ; unreferenced
	text "わあ、このセンター"
	line "すごく大きいね！"
	para "新しくできて機械も"
	line "たくさんあるんだ！"
	done

GoldenrodPokecomCenterPerson2Text: ; unreferenced
	text "トレードコーナーで"
	line "面白い思いつき！"
	para "ポッポにメールを持"
	line "た"
	cont "せて効果んに出すの"
	cont "！"
	cont "！"
	para "みんながやれば"
	line "いろんな人とメール"
	cont "効果んできるわ！"
	para "名付けてポッポメー"
	line "ル"
	cont "！"
	para "流行ったら友達が"
	line "たくさんできそう！"
	cont "！"
	done

GoldenrodPokecomCenterPerson3Text: ; unreferenced
	text "知らない人と効果ん"
	line "が"
	cont "できるって"
	cont "聞いたんだけどな。"
	para "まだ調整中みたい"
	line "なんだよね。"
	done

GoldenrodPokecomCenterPerson4Text: ; unreferenced
	text "知らない女の子から"
	line "ハネッコをもらった"
	cont "よ"
	cont "きみも欲しい子を"
	cont "効果んしてみなよ。"
	done

GoldenrodPokecomCenterPerson5Text: ; unreferenced
	text "メスのハネッコを"
	line "もらったんだけど、"
	cont "名前がスタンリーな"
	cont "の"
	para "パパと同じ名前だわ"
	line "！"
	cont "！"
	done

GoldenrodPokecomCenterPerson6Text: ; unreferenced
	text "ニュースマシンって"
	line "何"
	para "ラジオよりも広い"
	line "ニュースがとどくの"
	cont "？"
	done

GoldenrodPokecomCenterPerson7Text: ; unreferenced
	text "無線ネットワークで"
	line "世界中のセンターが"
	cont "つながっているの。"
	para "つまりいろんな人と"
	line "通信できるってこと"
	cont "なのよね。"
	done

GoldenrodPokecomCenterPerson8Text: ; unreferenced
	text "まだ使えないみたい"
	line "。"
	cont "。"
	para "でも最せんたんの場"
	line "所に"
	cont "いち早く来られて"
	cont "いい気分だわ。"
	done

GoldenrodPokecomCenterPerson9Text: ; unreferenced
	text "友達がこの前ニュー"
	line "ス"
	cont "にのったの！"
	cont "すごくびっくりした"
	cont "！"
	done

GoldenrodPokecomCenterPerson10Text: ; unreferenced
	text "最新ニュースを見な"
	line "い"
	cont "となんだか落ち着か"
	cont "ないんだよね！"
	done

GoldenrodPokecomCenterPerson11Text: ; unreferenced
	text "ニュースにのって有"
	line "名"
	cont "になったらみんなに"
	cont "あこがれられるかな"
	cont "あ。"
	para "どうやったらのれる"
	line "？"
	cont "？"
	done

GoldenrodPokecenter1FGameboyKidText:
	text "2階のコロシアムで"
	line "通信対戦できるぞ。"
	para "戦績がかべに出るか"
	line "ら"
	cont "絶対負けられないぞ"
	cont "。"
	done

GoldenrodPokecomCenterPerson12Text: ; unreferenced
	text "コガネのセンターに"
	line "すごい新機械が"
	cont "入ったと聞いて"
	cont "わざわざ来たんだが"
	para "まだ準備中みたいだ"
	line "なあ……"
	done

GoldenrodPokecomCenterPerson13Text: ; unreferenced
	text "こんなに新しいもの"
	line "ばかり見てると"
	cont "若返った気分じゃ！"
	done

GoldenrodPokecenter1FLassText:
	text "レベルが高くても"
	line "必ず勝てるわけじゃ"
	para "ないんだよね。"
	line "タイプの相性がある"
	para "から、絶対無敵の"
	line "ポケモンはいないの"
	cont "さ"
	cont "。"
	done

GoldenrodPokeCenter1FLinkReceptionistPleaseAcceptGSBallText:
	text "<PLAYER>さんですね"
	para "おめでとうございま"
	line "す"
	para "特別なプレゼント、"
	line "ジーエスボールが届"
	cont "いてます"
	cont "！"
	para "どうぞお受け取りを"
	line "！"
	done

GoldenrodPokeCenter1FLinkReceptionistPleaseDoComeAgainText:
	text "またおこしください"
	line "！"
	done

GoldenrodPokecomCenterSignText: ; unreferenced
	text "1階 フロアガイド"
	para "左:受付カウンター"
	para "中:トレードコーナ"
	line "ー"
	para "右:ポケモンニュー"
	line "ス"
	done

GoldenrodPokecomCenterNewsMachineNotYetText: ; unreferenced
	text "ニュースマシンだ！"
	para "まだかどうしていな"
	line "い"
	cont "ようだ……"
	done

GoldenrodPokecenter1FPokefanFDoYouHaveEonMailText:
	text "あら、バッグが"
	line "パンパンみたいね！"
	para "イーブイメールを"
	line "お持ちかしら？"
	para "むすめがずっと欲し"
	line "がって"
	cont "るの。分けてくれな"
	cont "い"
	cont "？"
	done

GoldenrodPokecenter1FAskGiveAwayAnEonMailText:
	text "イーブイメールを"
	done

GoldenrodPokecenter1FPokefanFThisIsForYouText:
	text "あら、ありがとう！"
	line "いい子ね！"
	para "これ、お礼よ！"
	line "受け取ってちょうだ"
	cont "い"
	done

GoldenrodPokecenter1FPokefanFDaughterWillBeDelightedText:
	text "むすめが大喜びする"
	line "わ！"
	cont "本当にありがとう！"
	done

GoldenrodPokecenter1FPokefanFTooBadText:
	text "あら、持ってないの"
	line "？"
	cont "残念だわ。"
	done

GoldenrodPokecenter1FPokefanFAnotherTimeThenText:
	text "そう……また今度ね"
	line "。"
	cont "バイバイ！"
	done

GoldenrodPokecenter1FPlayerGaveAwayTheEonMailText:
	text "<PLAYER>はイーブイ"
	line "メールをわたした。"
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
