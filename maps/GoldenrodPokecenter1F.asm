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
	line "トレードコーナーです"
	para "とおくのひととポケモン"
	line "をこうかんできますよ。"
	done

GoldenrodPokecomCenterWeMustHoldYourMonText: ; unreferenced
	text "こうかんのためいちど"
	line "おあずかりしますが"
	cont "よろしいですか？"
	done

GoldenrodPokecomCenterWhatMonDoYouWantText: ; unreferenced
	text "どのポケモンを"
	line "こうかんしますか？"
	done

GoldenrodPokecomCenterWeWillTradeYourMonForMonText: ; unreferenced
	text "ではあなたの"
	line "@"
	text_ram wStringBuffer3
	text_start
	cont "をあいての@"
	text_ram wStringBuffer4
	text "。"
	para "こうかんのあいだおあずかり"
	line "します。へやのじゅんびが"
	cont "できるまでしょうしょうおまち"
	done

GoldenrodPokecomCenterWeWillTradeYourMonForNewText: ; unreferenced
	text "ではあなたの"
	line "@"
	text_ram wStringBuffer3
	text_start
	para "をまだみぬポケモンと"
	line "こうかんします。"
	para "こうかんのあいだおあずかり"
	line "します。へやのじゅんびが"
	cont "できるまでしょうしょうおまち"
	done

GoldenrodPokecomCenterYourMonHasBeenReceivedText: ; unreferenced
	text "こうかんするポケモンを"
	line "おあずかりしました。"
	para "あいてがみつかるまで"
	line "すこしじかんがかかります"
	cont "またおこしください。"
	done

GoldenrodPokecomCenterYouHaveOnlyOneMonText: ; unreferenced
	text "おや？てもちが"
	line "1ひきだけですよ。"
	para "もうすこしつれて"
	line "またきてくださいね。"
	done

GoldenrodPokecomCenterWeHopeToSeeYouAgainText: ; unreferenced
	text "またどうぞ！"
	done

GoldenrodPokecomCenterCommunicationErrorText: ; unreferenced
	text "つうしんエラーです……"
	done

GoldenrodPokecomCenterCantAcceptLastMonText: ; unreferenced
	text "このこをわたすと"
	line "たたかえるポケモンが"
	cont "いなくなりますよ？"
	done

GoldenrodPokecomCenterCantAcceptEggText: ; unreferenced
	text "すみません タマゴは"
	line "おあずかりできません。"
	done

GoldenrodPokecomCenterCantAcceptAbnormalMonText: ; unreferenced
	text "おや？このポケモンは"
	line "すこしいじょうがあるため"
	cont "おあずかりできません。"
	done

GoldenrodPokecomCenterAlreadyHoldingMonText: ; unreferenced
	text "おや？すでにおあずかり"
	line "しているポケモンが"
	cont "いますよ？"
	done

GoldenrodPokecomCenterCheckingTheRoomsText: ; unreferenced
	text "こうかんへやをかくにんちゅうです"
	line "しょうしょうおまちください。"
	done

GoldenrodPokecomCenterTradePartnerHasBeenFoundText: ; unreferenced
	text "おまたせしました！"
	line "あいてがみつかりました"
	done

GoldenrodPokecomCenterItsYourNewPartnerText: ; unreferenced
	text "あたらしいなかまです。"
	para "かわいがってあげてね！"
	para "またどうぞ！"
	done

GoldenrodPokecomCenterYourPartyIsFullText: ; unreferenced
	text "あら てもちが"
	line "いっぱいですよ。"
	para "そらけてからまた"
	line "きてくださいね。"
	done

GoldenrodPokecomCenterNoTradePartnerFoundText: ; unreferenced
	text "ざんねんながらまだあいてが"
	line "みつかっていません。"
	para "ポケモンをひきとり"
	line "ますか？"
	done

GoldenrodPokecomCenterReturnedYourMonText: ; unreferenced
	text "おあずかりしたこを"
	line "おかえしします。"
	done

GoldenrodPokecomCenterYourMonIsLonelyText: ; unreferenced
	text "ざんねんながらこうかんあいてが"
	line "あらわれませんでした。"
	para "ながくあずかっていて"
	line "さびしそうでしたよ。"
	para "いったんおかえし"
	line "しますね。"
	done

GoldenrodPokecenter1FWeHopeToSeeYouAgainText_2: ; unreferenced
	text "またどうぞ！"
	done

GoldenrodPokecomCenterContinueToHoldYourMonText: ; unreferenced
	text "はい ひきつづき"
	line "おあずかりします。"
	done

GoldenrodPokecomCenterRecentlyLeftYourMonText: ; unreferenced
	text "おや？まだあずけて"
	line "まもないようです。"
	cont "しばらくしてからどうぞ"
	cont "。"
	done

GoldenrodPokecomCenterSaveBeforeTradeCornerText: ; unreferenced
	text "つうしんセンターせつぞくまえに"
	line "レポートをかきます。"
	cont "よろしいですか？"
	done

GoldenrodPokecomCenterWhichMonToTradeText: ; unreferenced
	text "どのポケモンを"
	line "こうかんしますか？"
	done

GoldenrodPokecomCenterTradeCanceledText: ; unreferenced
	text "ざんねんですがこうかんを"
	line "ちゅうしします。"
	done

GoldenrodPokecomCenterEggTicketText: ; unreferenced
	text "あっ！"
	para "タマゴけんをおもち！"
	para "とくべつなポケモンと"
	line "こうかんできるとくべつな"
	cont "チケットですよ！"
	done

GoldenrodPokecomCenterOddEggBriefingText: ; unreferenced
	text "すこしせつめいしますね。"
	para "こうかんはしらないあいてと"
	line "おこなうので "
	cont "じかんがかかります。"
	para "でもいまかいはとくべつに"
	line "すぐおわたしできる"
	para "ふしぎなタマゴを"
	line "ごよういしてあります！"
	cont "いますぐわたせますよ！"
	para "おくのへやからえらんで"
	line "ください。タマゴが"
	cont "とどきますよ。"
	done

GoldenrodPokecomCenterPleaseWaitAMomentText: ; unreferenced
	text "しょうしょうおまちください。"
	done

GoldenrodPokecomCenterHereIsYourOddEggText: ; unreferenced
	text "おまたせしました！"
	line "ふしぎなタマゴです！"
	para "どうぞおうけとりを！"
	para "あいじょうたっぷりに"
	line "そだててくださいね。"
	done

GoldenrodPokecomCenterNoEggTicketServiceText: ; unreferenced
	text "もうしわけありません。"
	line "ただいまじゅんびちゅうです。"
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
	line "トレーナーのレポート"
	cont "からあつめたニュース。"
	para "よみこむとあなたの"
	line "データもそうしんされる"
	cont "ことがあります。"
	para "ぼうけんのきろくや"
	line "プロフィールはおくられ"
	cont "ますがでんわばんごうは"
	cont "おくられません。"
	para "みんなのきろくしだいで"
	line "ニュースがかわるので"
	cont "あなたものるかも"
	cont "しれませんよ！"
	done

GoldenrodPokecomCenterWouldYouLikeTheNewsText: ; unreferenced
	text "さいしんのニュースを"
	line "よみこみますか？"
	done

GoldenrodPokecomCenterReadingTheLatestNewsText: ; unreferenced
	text "よみこみちゅうです……"
	line "しょうしょうおまちください。"
	done

GoldenrodPokecomCenterNoOldNewsText: ; unreferenced
	text "ふるいニュースはない…"
	done

GoldenrodPokecomCenterCorruptedNewsDataText: ; unreferenced
	text "データがこわれています"
	line "さいしゅとくしてください。"
	done

GoldenrodPokecomCenterMakingPreparationsText: ; unreferenced
	text "ただいまじゅんびちゅうです。"
	line "またおこしください。"
	done

GoldenrodPokecomCenterSaveBeforeNewsMachineText: ; unreferenced
	text "きどうまえにレポートを"
	line "かきます。"
	cont "。"
	done

GoldenrodPokecomCenterPerson1Text: ; unreferenced
	text "わあ このセンター"
	line "すごくおおきいね！"
	para "あたらしくできてきかいも"
	line "たくさんあるんだ！"
	done

GoldenrodPokecomCenterPerson2Text: ; unreferenced
	text "トレードコーナーで"
	line "めんしろいおもいつき！"
	para "ポッポにメールをもた"
	line "せてこうかんにだすの！"
	cont "！"
	para "みんながやれば"
	line "いろんなひととメール"
	cont "こうかんできるわ！"
	para "なづけてポッポメール"
	line "！"
	para "はやったらともだちが"
	line "たくさんできそう！"
	cont "！"
	done

GoldenrodPokecomCenterPerson3Text: ; unreferenced
	text "しらないひととこうかんが"
	line "できるって"
	cont "きいたんだけどな。"
	para "まだちょうせいちゅうみたい"
	line "なんだよね。"
	done

GoldenrodPokecomCenterPerson4Text: ; unreferenced
	text "しらないおんなのこから"
	line "ハネッコをもらったよ"
	cont "きみもほしいこを"
	cont "こうかんしてみなよ。"
	done

GoldenrodPokecomCenterPerson5Text: ; unreferenced
	text "メスのハネッコを"
	line "もらったんだけど "
	cont "なまえがスタンリーなの"
	para "パパとおなじなまえだわ！"
	line "！"
	done

GoldenrodPokecomCenterPerson6Text: ; unreferenced
	text "ニュースマシンってなん"
	para "ラジオよりもひろい"
	line "ニュースがとどくの？"
	done

GoldenrodPokecomCenterPerson7Text: ; unreferenced
	text "むせんネットワークで"
	line "せかいちゅうのセンターが"
	cont "つながっているの。"
	para "つまりいろんなひとと"
	line "つうしんできるってこと"
	cont "なのよね。"
	done

GoldenrodPokecomCenterPerson8Text: ; unreferenced
	text "まだつかえないみたい。"
	line "。"
	para "でもさいせんたんのばしょに"
	line "いちはやくこられて"
	cont "いいきぶんだわ。"
	done

GoldenrodPokecomCenterPerson9Text: ; unreferenced
	text "ともだちがこのぜんニュース"
	line "にのったの！"
	cont "すごくびっくりした！"
	done

GoldenrodPokecomCenterPerson10Text: ; unreferenced
	text "さいしんニュースをみない"
	line "となんだかおちつか"
	cont "ないんだよね！"
	done

GoldenrodPokecomCenterPerson11Text: ; unreferenced
	text "ニュースにのってゆうめい"
	line "になったらみんなに"
	cont "あこがれられるかなあ。"
	para "どうやったらのれる？"
	line "？"
	done

GoldenrodPokecenter1FGameboyKidText:
	text "2かいのコロシアムで"
	line "つうしんたいせんできるぞ。"
	para "せんせきがかべにでるから"
	line "ぜったいまけられないぞ。"
	done

GoldenrodPokecomCenterPerson12Text: ; unreferenced
	text "コガネのセンターに"
	line "すごいしんきかいが"
	cont "はいったときいて"
	cont "わざわざきたんだが"
	para "まだじゅんびちゅうみたいだ"
	line "なあ……"
	done

GoldenrodPokecomCenterPerson13Text: ; unreferenced
	text "こんなにあたらしいもの"
	line "ばかりみてると"
	cont "わかがえったきぶんじゃ！"
	done

GoldenrodPokecenter1FLassText:
	text "レベルがたかくても"
	line "かならずかてるわけじゃ"
	para "ないんだよね。"
	line "タイプのあいしょうがある"
	para "から ぜったいむてきの"
	line "ポケモンはいないのさ"
	cont "。"
	done

GoldenrodPokeCenter1FLinkReceptionistPleaseAcceptGSBallText:
	text "<PLAYER>さんですね"
	para "おめでとうございます"
	para "とくべつなプレゼント "
	line "ジーエスボールがとどいてます"
	cont "！"
	para "どうぞおうけとりを！"
	done

GoldenrodPokeCenter1FLinkReceptionistPleaseDoComeAgainText:
	text "またおこしください！"
	done

GoldenrodPokecomCenterSignText: ; unreferenced
	text "１かい フロアガイド"
	para "ひだり：うけつけカウンター"
	para "ちゅう：トレードコーナー"
	para "みぎ：ポケモンニュース"
	done

GoldenrodPokecomCenterNewsMachineNotYetText: ; unreferenced
	text "ニュースマシンだ！"
	para "まだかどうしていない"
	line "ようだ……"
	done

GoldenrodPokecenter1FPokefanFDoYouHaveEonMailText:
	text "あら バッグが"
	line "パンパンみたいね！"

	para "イーブイメールを"
	line "おもちかしら？"

	para "むすめが ずっと"
	line "ほしがってるの。"
	cont "わけてくれない？"
	done

GoldenrodPokecenter1FAskGiveAwayAnEonMailText:
	text "イーブイメールを"
	line "あげますか？"
	done

GoldenrodPokecenter1FPokefanFThisIsForYouText:
	text "あら ありがとう！"
	line "いいこね！"
	para "これ おれいよ！"
	line "うけとってちょうだい"
	done

GoldenrodPokecenter1FPokefanFDaughterWillBeDelightedText:
	text "むすめがおおよろこびするわ！"
	line "ほんとうにありがとう！"
	done

GoldenrodPokecenter1FPokefanFTooBadText:
	text "あら もってないの？"
	line "ざんねんだわ。"
	done

GoldenrodPokecenter1FPokefanFAnotherTimeThenText:
	text "そう……また こんどね。"
	line "バイバイ！"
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
