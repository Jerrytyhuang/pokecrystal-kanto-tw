	object_const_def
	const OAKSLAB_OAK
	const OAKSLAB_SCIENTIST1
	const OAKSLAB_SCIENTIST2
	const OAKSLAB_SCIENTIST3
	const OAKSLAB_RIVAL
	const OAKSLAB_PIKACHU

OaksLab_MapScripts:
	def_scene_scripts
	scene_script OaksLabNoopScene, SCENE_OAKSLAB_NOOP
	scene_script OaksLabIntroScene, SCENE_OAKSLAB_INTRO
	scene_script OaksLabRivalBattleSceneScript, SCENE_OAKSLAB_RIVAL_BATTLE

	def_callbacks
	callback MAPCALLBACK_OBJECTS, OaksLabFollowPikachuCallback

OaksLabNoopScene:
; Kanto TW round 2: after the Kanto Hall of Fame, Oak calls the player over and gives HM07
	checkevent EVENT_KANTO_HALL_OF_FAME_G1
	iffalse .done
	checkevent EVENT_GOT_HM07_FROM_OAK_TW
	iftrue .done
	sdefer OaksLabWaterfallSceneScript
.done
	end

OaksLabWaterfallSceneScript:
	turnobject OAKSLAB_OAK, DOWN
	showemote EMOTE_SHOCK, OAKSLAB_OAK, 15
	opentext
	writetext OaksLabOakCallsPlayerText
	waitbutton
	closetext
	applymovement PLAYER, OaksLabPlayerWalksToOakMovement
	turnobject PLAYER, UP
OaksLabOakWaterfallScript:
	opentext
	writetext OaksLabOakChampionText
	promptbutton
	verbosegiveitem HM_WATERFALL
	setevent EVENT_GOT_HM07_FROM_OAK_TW
	setevent EVENT_GOT_HM07_WATERFALL ; the Ice Path ball is not needed any more
	writetext OaksLabOakWaterfallText
	waitbutton
	closetext
	end

OaksLabIntroScene:
	sdefer OaksLabTryIntroScript
	end

OaksLabRivalBattleSceneScript:
	end

OaksLabFollowPikachuCallback:
	special InitFollowerPikachu
	endcallback

OaksLabTryIntroScript:
	checkevent EVENT_GOT_STARTER_PIKACHU
	iftrue .Skip
	sjump OaksLabIntroScript
.Skip:
	setscene SCENE_OAKSLAB_NOOP
	end

; Yellow order: Oak hands over Pikachu at his table at the back of the lab,
; the rival demands his own Pokemon (Eevee), and he challenges you at the
; door when you try to leave.  Oak stands at (4, 2); the player walks up
; the aisle to (4, 3) so that Oak is right in front of him.
OaksLabIntroScript:
	applymovement PLAYER, OaksLabPlayerWalksToOakMovement
	turnobject PLAYER, UP
	turnobject OAKSLAB_OAK, DOWN
	opentext
	writetext OaksLabOakThisIsTheOneText
	waitbutton
	closetext
	clearevent EVENT_HIDE_FOLLOWER_PIKACHU
	moveobject OAKSLAB_PIKACHU, 5, 3
	appear OAKSLAB_PIKACHU
	cry PIKACHU
	turnobject OAKSLAB_OAK, DOWN
	turnobject PLAYER, UP
	opentext
	writetext OaksLabOakTakePikachuText
	promptbutton
	; Keep the text window open (as in pret ElmsLab) so the nickname
	; prompt uses the text font, not the overworld sign font.
	givepoke PIKACHU, 5
	closetext
	setevent EVENT_GOT_STARTER_PIKACHU
	special InitFollowerPikachu
	turnobject PLAYER, UP
	opentext
	writetext OaksLabOakAfterGiveText
	waitbutton
	closetext
	; the rival walks over from the table and stands below the player
	applymovement OAKSLAB_RIVAL, OaksLabRivalWalksToPlayerMovement
	turnobject OAKSLAB_RIVAL, UP
	turnobject PLAYER, DOWN
	opentext
	writetext OaksLabRivalWantsOneText
	waitbutton
	closetext
	turnobject PLAYER, UP
	opentext
	writetext OaksLabOakWhoIsHeText
	promptbutton
	checkevent EVENT_NAMED_RIVAL_KANTO
	iftrue .Named
	special NameRival
	setevent EVENT_NAMED_RIVAL_KANTO
.Named:
	writetext OaksLabOakRivalNamedText
	waitbutton
	closetext
	turnobject PLAYER, DOWN
	opentext
	writetext OaksLabRivalTakesEeveeText
	waitbutton
	closetext
	applymovement OAKSLAB_RIVAL, OaksLabRivalReturnsToTableMovement
	turnobject OAKSLAB_RIVAL, UP
	turnobject PLAYER, UP
	opentext
	writetext OaksLabOakGoToViridianText
	waitbutton
	closetext
	setscene SCENE_OAKSLAB_RIVAL_BATTLE
	end

; Leaving the lab: the rival runs in from the door and battles you.
OaksLabRivalBattleWest:
	disappear OAKSLAB_RIVAL
	moveobject OAKSLAB_RIVAL, 4, 11
	sjump OaksLabRivalBattleScript

OaksLabRivalBattleEast:
	disappear OAKSLAB_RIVAL
	moveobject OAKSLAB_RIVAL, 5, 11
OaksLabRivalBattleScript:
	turnobject PLAYER, DOWN
	appear OAKSLAB_RIVAL
	playsound SFX_ENTER_DOOR
	waitsfx
	turnobject OAKSLAB_RIVAL, UP
	turnobject PLAYER, DOWN
	special FadeOutMusic
	playmusic MUSIC_RIVAL_ENCOUNTER
	opentext
	writetext OaksLabRivalChallengeText
	waitbutton
	closetext
	winlosstext OaksLabRivalWinText, OaksLabRivalLossText
	setlasttalked OAKSLAB_RIVAL
	loadtrainer RIVAL1, RIVAL1_EEVEE
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	startbattle
	dontrestartmapmusic
	reloadmap
	iftrue .Won
	playmusic MUSIC_RIVAL_AFTER
	opentext
	writetext OaksLabRivalAfterLossText
	sjump .Finish
.Won:
	setevent EVENT_RIVAL_LAB_WON_G1 ; Yellow wRivalStarter: Flareon/Jolteon instead of Vaporeon
	playmusic MUSIC_RIVAL_AFTER
	opentext
	writetext OaksLabRivalAfterWinText
.Finish:
	waitbutton
	closetext
	turnobject OAKSLAB_RIVAL, UP
	playsound SFX_EXIT_BUILDING
	disappear OAKSLAB_RIVAL
	special HealParty
	setscene SCENE_OAKSLAB_NOOP
	playmapmusic
	end

Oak:
	faceplayer
	checkevent EVENT_KANTO_HALL_OF_FAME_G1
	iffalse .NotChampion
	checkevent EVENT_GOT_HM07_FROM_OAK_TW
	iffalse OaksLabOakWaterfallScript
	opentext
	writetext OaksLabOakGoToJohtoText
	promptbutton
	sjump .Dex
.NotChampion:
	opentext
	checkevent EVENT_DELIVERED_OAKS_PARCEL
	iftrue .AfterParcel
	checkevent EVENT_GOT_OAKS_PARCEL
	iftrue .HasParcel
	checkevent EVENT_GOT_STARTER_PIKACHU
	iftrue .AfterStarter
	writetext OaksLabOakBeforeStarterText
	waitbutton
	closetext
	end

.AfterStarter:
	writetext OaksLabOakGoToViridianText
	waitbutton
	closetext
	end

.HasParcel:
	writetext OaksLabDeliverParcelText1
	playsound SFX_ITEM
	waitsfx
	takeitem OAKS_PARCEL
	setevent EVENT_DELIVERED_OAKS_PARCEL
	clearevent EVENT_HIDE_VIRIDIAN_OLD_MAN_AWAKE
	setmapscene VIRIDIAN_CITY, SCENE_VIRIDIANCITY_NOOP
	writetext OaksLabDeliverParcelText2
	waitbutton
	writetext OaksLabGivePokedexText
	waitbutton
	closetext
	setflag ENGINE_POKEDEX
	loadmem wLastDexMode, DEXMODE_OLD ; Kanto: national (old) order
	setevent EVENT_GOT_POKEDEX_KANTO
	opentext
	writetext OaksLabGotPokedexText
	playsound SFX_ITEM
	waitsfx
	waitbutton
	writetext OaksLabGiveBallsText
	waitbutton
	verbosegiveitem POKE_BALL, 5
	writetext OaksLabAfterBallsText
	waitbutton
	closetext
	clearevent EVENT_HIDE_OAKS_ASSISTANTS
	end

.AfterParcel:
	checkevent EVENT_GOT_POKEDEX_KANTO
	iftrue .Dex
	writetext OaksLabGivePokedexText
	waitbutton
	closetext
	end

.Dex:
	writetext OaksLabOakCheckDexText
	yesorno
	iffalse .DeclinedDex
	special ProfOaksPCBoot
	closetext
	end
.DeclinedDex:
	writetext OaksLabOakAfterDexText
	waitbutton
	closetext
	end

OaksAssistant1Script:
	jumptextfaceplayer OaksAssistant1Text

OaksAssistant2Script:
	jumptextfaceplayer OaksAssistant2Text

OaksAssistant3Script:
	jumptextfaceplayer OaksAssistant3Text

OaksLabRivalScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_STARTER_PIKACHU
	iftrue .After
	writetext OaksLabRivalWaitingText
	waitbutton
	closetext
	end
.After:
	writetext OaksLabRivalAfterText
	waitbutton
	closetext
	end

OaksLabBookshelf:
	jumpstd DifficultBookshelfScript

OaksLabPoster1:
	jumptext OaksLabPoster1Text

OaksLabPoster2:
	jumptext OaksLabPoster2Text

OaksLabTrashcan:
	jumptext OaksLabTrashcanText

OaksLabPC:
	jumptext OaksLabPCText

OaksLabPlayerWalksToOakMovement:
	rept 8
	step UP
	endr
	step_end

OaksLabRivalWalksToPlayerMovement:
	step LEFT
	step LEFT
	step_end

OaksLabRivalReturnsToTableMovement:
	step RIGHT
	step RIGHT
	step_end

OaksLabOakThisIsTheOneText:
	text "オーキド「さあ"
	line "<PLAYER>。"
	para "これがさっきの"
	line "ピカチュウだ。"
	done

OaksLabOakTakePikachuText:
	text "オーキド「持<TM>い"
	line "けきみのものだ！"
	done

OaksLabOakAfterGiveText:
	text "オーキド「野生の"
	line "<POKEMON>がでたら"
	para "きみの<POKEMON>で"
	line "たたかえるぞ！"

	para "そして次の町へ"
	line "すすむのだ。"
	done

OaksLabRivalWantsOneText:
	text "？？？「じいちゃ"
	line "ん！まちくたびれ"
	cont "たぞ！"

	para "おれにも<POKEMON>を"
	line "くれよ！"
	done

OaksLabOakWhoIsHeText:
	text "オーキド「おおこれ"
	line "はわしのまごじゃ。"

	para "名前はなんとい<KOUGEKI>"
	line "かな？"
	done

OaksLabOakRivalNamedText:
	text "オーキド「そうだ"
	line "<RIVAL>だ！"

	para "このイーブイは"
	line "<RIVAL>にや"
	cont "ろう。"
	done

OaksLabRivalTakesEeveeText:
	text "<RIVAL>「や<KOUGEKI>"
	line "ぜ！イーブイも"
	cont "らうぞ！"

	para "<PLAYER>じゃます"
	line "るなよ！"
	done

OaksLabRivalChallengeText:
	text "<RIVAL>「まてよ"
	line "<PLAYER>！"

	para "どっちの<POKEMON>が"
	line "強いかくらべてみよ"
	cont "うぜ！"
	done

OaksLabRivalWinText:
	text "なんだと！？"
	line "イーブイが負けた？"
	done

OaksLabRivalLossText:
	text "ハハッ！イーブイの"
	line "ほうが強い"
	done

OaksLabRivalAfterWinText:
	text "<RIVAL>「く"
	line "そっ！"

	para "たくさん戦<TM>"
	line "もっと強くしてや"
	cont "るぜ！"

	para "<PLAYER>じいちゃ"
	line "ん！またな！"
	done

OaksLabRivalAfterLossText:
	text "<RIVAL>「どう"
	line "だ！おれの<POKEMON>"
	cont "のほうが強いだろ！"

	para "たくさん戦<TM>"
	line "もっと強くするぜ！"

	para "<PLAYER>じいちゃ"
	line "ん！またな！"
	done

OaksLabOakGoToViridianText:
	text "オーキド「きたの"
	line "トキワへい<TM>みる"
	cont "のだ。"
	done

OaksLabOakBeforeStarterText:
	text "オーキド「草むらは"
	line "あぶないぞ。"

	para "あとではなしが"
	line "あるのだ。"
	done

OaksLabDeliverParcelText1:
	text "オーキド「おお"
	line "<PLAYER>！"

	para "わしのあいぼうもき"
	line "みがすきみたいだ。"

	para "<TRAINER>のさいの"
	line "うがあるぞ！"

	para "なに？わしにわたす"
	line "ものがある？"

	para "<PLAYER>はおとど"
	line "けをオーキドに私た"
	done

OaksLabDeliverParcelText2:
	text "おお！たのんで"
	line "おいたとくせい"
	cont "ボールだ！"
	para "ありがとう"
	line "<PLAYER>！"
	done

OaksLabGivePokedexText:
	text "そうだひとつたの"
	line "みがある。"

	para "これが<POKEMON>ずか"
	line "ん。見つけた"
	cont "<POKEMON>や"
	para "つかまえた<POKEMON>"
	line "が記録される。"

	para "このみ完成のずか"
	line "んを完成させて"
	done

OaksLabGotPokedexText:
	text "<PLAYER>はずか"
	line "んをもら<KOUGEKI>！"
	done

OaksLabGiveBallsText:
	text "オーキド「ボールも"
	line "わけてやろう。"

	para "野生の<POKEMON>に"
	line "なげてつかまえろ。"
	done

OaksLabAfterBallsText:
	text "オーキド「ゆけ"
	line "<PLAYER>！"

	para "すごいぼうけんに"
	line "なるはずだ！"
	done

OaksLabOakCallsPlayerText:
	text "オーキド「おお"
	line "<PLAYER>！"
	cont "ちょうどよか<KOUGEKI>！"
	done

OaksLabOakChampionText:
	text "オーキド"
	line "「<PLAYER>でんど"
	cont "ういりおめでとう！"

	para "きみとピカチュウは"
	line "本当にすごいぞ！"

	para "わしのでしのウツギ"
	line "博士がジョウトの"
	cont "ワカバにいる。"

	para "ジョウトには"
	line "カントーにいない"
	cont "<POKEMON>がたくさん"
	cont "いるぞ！"

	para "ジョウトへい<TM>み"
	line "ろ！これをやろう！"
	done

OaksLabOakWaterfallText:
	text "たきのぼりじゃ。"
	line "たきをのぼれるぞ。"

	para "22<ROUTE>のうけつけ"
	line "から南へむかうと"

	para "トージョウのたきを"
	line "こえてジョウトの"
	cont "ワカバタウンじゃ！"

	para "ウツギにも話してお"
	line "いてやろう！"
	done

OaksLabOakGoToJohtoText:
	text "オーキド「22ばんか"
	line "ら南へすすめば"
	cont "ジョウトじゃ！"

	para "ウツギ博士がワカバ"
	line "でま<TM>るぞ！"
	done

OaksLabOakCheckDexText:
	text "オーキド「そうじゃ"
	line "ずかんのぐあいは"
	cont "どうじゃ？"

	para "見せてくれるかな？"
	done

OaksLabOakAfterDexText:
	text "オーキド「野生の"
	line "<POKEMON>がでたら"
	para "きみの<POKEMON>で"
	line "たたかえるぞ！"

	para "ずかんのことたの"
	line "んだぞ。"
	done

OaksLabRivalWaitingText:
	text "<RIVAL>「おい"
	line "<PLAYER>！"
	para "じいちゃんまだ"
	line "かよ！"
	done

OaksLabRivalAfterText:
	text "<RIVAL>：おれの"
	line "<POKEMON>のほうが"
	cont "つよそうだぜ！"
	done

OaksAssistant1Text:
	text "博士の<POKEMON>こう"
	line "ざカントーではほう"
	cont "そうしてませんきき"
	cont "たいのに残念です"

	para "ききたか<KOUGEKI>"
	line "のになあ"
	cont "ざんねん。"
	done

OaksAssistant2Text:
	text "<PLAY_G>がずかん"
	line "を作<TM>くれてるの"
	cont "で博士の研究がはか"
	cont "ど<TM>ますよ！"
	para "博士の 研究が"
	line "はかど<TM>"
	cont "います。"
	done

OaksAssistant3Text:
	text "<……>ここだけのは"
	line "なしですよ！"
	para "オーキド博士の"
	line "<POKEMON>こうざは"
	cont "なまほうそうじゃな"
	cont "いのです！"
	done

OaksLabPoster1Text:
	text "スタートボタンを"
	line "プシュ！おすと"
	cont "メニューがひら"
	cont "くなり"
	done

OaksLabPoster2Text:
	text "セーブするには"
	line "<POKEMON>レポート"
	cont "こまめにかくと"
	cont "いいなり"

	para "こまめに かいて"
	line "おこう な。"
	done

OaksLabTrashcanText:
	text "中はからっぽ<……>"
	done

OaksLabPCText:
	text "<PC>をみると"
	line "なんとでんしメール"
	cont "がきていた！"

	para "<……><……><……>"

	para "オーキド博士の"
	line "研究はすすんで"
	cont "いますか？"

	para "私のほうは<……>"
	line "がんばっ<WATASHI>さい"
	cont "ちゅうです！"
	done

OaksLab_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 11, PALLET_TOWN, 3
	warp_event  5, 11, PALLET_TOWN, 3

	def_coord_events
	coord_event  4, 10, SCENE_OAKSLAB_RIVAL_BATTLE, OaksLabRivalBattleWest
	coord_event  5, 10, SCENE_OAKSLAB_RIVAL_BATTLE, OaksLabRivalBattleEast

	def_bg_events
	bg_event  6,  1, BGEVENT_READ, OaksLabBookshelf
	bg_event  7,  1, BGEVENT_READ, OaksLabBookshelf
	bg_event  8,  1, BGEVENT_READ, OaksLabBookshelf
	bg_event  9,  1, BGEVENT_READ, OaksLabBookshelf
	bg_event  0,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  1,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  2,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  3,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  6,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  7,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  8,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  9,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  4,  0, BGEVENT_READ, OaksLabPoster1
	bg_event  5,  0, BGEVENT_READ, OaksLabPoster2
	bg_event  9,  3, BGEVENT_READ, OaksLabTrashcan
	bg_event  0,  1, BGEVENT_READ, OaksLabPC

	def_object_events
	object_event  4,  2, SPRITE_OAK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Oak, -1
	object_event  1,  8, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, OaksAssistant1Script, EVENT_HIDE_OAKS_ASSISTANTS
	object_event  8,  9, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, OaksAssistant2Script, EVENT_HIDE_OAKS_ASSISTANTS
	object_event  1,  4, SPRITE_SCIENTIST, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, OaksAssistant3Script, EVENT_HIDE_OAKS_ASSISTANTS
	object_event  6,  4, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, OaksLabRivalScript, EVENT_HIDE_OAKS_LAB_RIVAL
	object_event  5,  3, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
