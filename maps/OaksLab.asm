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
	text "オーキド「さあ、"
	line "<PLAYER>。"
	para "これが さっきの"
	line "ピカチュウ だ。"
	done

OaksLabOakTakePikachuText:
	text "オーキド「もってい"
	line "け、"
	cont "きみの ものだ！"
	done

OaksLabOakAfterGiveText:
	text "オーキド「野生の"
	line "ポケモンが"
	cont "でたら、"
	para "きみの ポケモンで"
	line "たた変える ぞ！"

	para "そして つぎの"
	line "まちへ"
	cont "すすむ のだ。"
	done

OaksLabRivalWantsOneText:
	text "？？？「じいちゃん"
	line "！"
	cont "まちくたびれた"
	cont "ぞ！"

	para "おれにも"
	line "ポケモンを"
	cont "くれよ！"
	done

OaksLabOakWhoIsHeText:
	text "オーキド「おお、"
	line "これは"
	cont "わしの まごじゃ。"

	para "名前は なんといっ"
	line "た"
	cont "かな？"
	done

OaksLabOakRivalNamedText:
	text "オーキド「そうだ、"
	line "<RIVAL> だ！"

	para "この イーブイは"
	line "<RIVAL> に"
	cont "やろう。"
	done

OaksLabRivalTakesEeveeText:
	text "<RIVAL>「やったぜ"
	line "！"
	cont "イーブイ"
	cont "もらうぞ！"

	para "<PLAYER>、"
	line "じゃまするな よ！"
	done

OaksLabRivalChallengeText:
	text "<RIVAL>「まてよ、"
	line "<PLAYER>！"

	para "どっちの"
	line "ポケモンが"
	cont "強いか"
	cont "くらべて"
	cont "みようぜ！"
	done

OaksLabRivalWinText:
	text "なんだと！？"
	line "イーブイが"
	cont "まけた？"
	done

OaksLabRivalLossText:
	text "ハハッ！"
	line "イーブイの"
	cont "ほうが強い"
	done

OaksLabRivalAfterWinText:
	text "<RIVAL>「くそっ！"

	para "たくさん 戦って"
	line "もっと つよく"
	cont "してやる ぜ！"

	para "<PLAYER> じいちゃ"
	line "ん！"
	cont "またな！"
	done

OaksLabRivalAfterLossText:
	text "<RIVAL>「どうだ！"
	line "おれの ポケモンの"
	cont "ほうが 強いだろ！"

	para "たくさん 戦って"
	line "もっと つよくする"
	cont "ぜ！"

	para "<PLAYER> じいちゃ"
	line "ん！"
	cont "またな！"
	done

OaksLabOakGoToViridianText:
	text "オーキド「きたのト"
	line "キワ"
	cont "へ いって"
	cont "見るのだ。"
	done

OaksLabOakBeforeStarterText:
	text "オーキド「草むらは"
	line "あぶない ぞ。"

	para "あとで はなしが"
	line "ある のだ。"
	done

OaksLabDeliverParcelText1:
	text "オーキド「おお、"
	line "<PLAYER>！"

	para "わしの あいぼうも"
	line "きみが すき"
	cont "みたいだ。"

	para "トレーナーのさいの"
	line "うが"
	cont "ある ぞ！"

	para "なに？ わしに"
	line "わたすもの が"
	cont "ある？"

	para "<PLAYER>は"
	line "おとどけものを"
	cont "オーキドに わたした"
	done

OaksLabDeliverParcelText2:
	text "おお！ たのんでお"
	line "いた"
	cont "とくせい"
	cont "ボールだ！"
	para "ありがとう"
	line "<PLAYER>！"
	done

OaksLabGivePokedexText:
	text "そうだ、ひとつ"
	line "たのみが ある。"

	para "これがポケモンずか"
	line "ん。"
	cont "見つけた"
	cont "ポケモンや"
	para "つかまえた"
	line "ポケモンが"
	cont "記録 される。"

	para "この み完成の"
	line "ずかんを完成させて"
	done

OaksLabGotPokedexText:
	text "<PLAYER>は"
	line "ずかんを"
	cont "もらった！"
	done

OaksLabGiveBallsText:
	text "オーキド「ボールも"
	line "わけて やろう。"

	para "野生の ポケモンに"
	line "なげて つかまえろ"
	cont "。"
	done

OaksLabAfterBallsText:
	text "オーキド「ゆけ、"
	line "<PLAYER>！"

	para "すごい ぼうけんに"
	line "なる はずだ！"
	done

OaksLabOakCallsPlayerText:
	text "オーキド「おお、"
	line "<PLAYER>！"
	cont "ちょうど"
	cont "よかった！"
	done

OaksLabOakChampionText:
	text "オーキド「<PLAYER>"
	line "、"
	cont "でんどういり"
	cont "おめでとう！"

	para "きみと ピカチュウ"
	line "は"
	cont "本当に すごいぞ！"

	para "わしの でしの"
	line "ウツギ博士がジョウ"
	cont "ト"
	cont "の ワカバに いる。"

	para "ジョウトにはカント"
	line "ーに"
	cont "いない ポケモンが"
	cont "たくさん いるぞ！"

	para "ジョウトへいってみ"
	line "ろ！"
	cont "これを やろう！"
	done

OaksLabOakWaterfallText:
	text "たきのぼり じゃ。"
	line "たきを のぼれるぞ"
	cont "。"

	para "22ばん道路の"
	line "うけつけから"
	cont "みなみへ"
	cont "むかうと、"

	para "トージョウのたき"
	line "を"
	cont "こえて ジョウトの"
	cont "ワカバタウン"
	cont "じゃ！"

	para "ウツギにも"
	line "はなして"
	cont "おいて やろう！"
	done

OaksLabOakGoToJohtoText:
	text "オーキド「22ばんか"
	line "ら"
	cont "みなみへ すすめば"
	cont "ジョウト じゃ！"

	para "ウツギ博士が"
	line "ワカバで"
	cont "まってるぞ！"
	done

OaksLabOakCheckDexText:
	text "オーキド「そうじゃ"
	line "、"
	cont "ずかんの ぐあいは"
	cont "どうじゃ？"

	para "みせて くれるかな"
	line "？"
	done

OaksLabOakAfterDexText:
	text "オーキド「野生の"
	line "ポケモンが"
	cont "でたら、"
	para "きみの ポケモンで"
	line "たた変える ぞ！"

	para "ずかんの こと、"
	line "たのんだ ぞ。"
	done

OaksLabRivalWaitingText:
	text "<RIVAL>「おい、"
	line "<PLAYER>！"
	para "じいちゃん"
	line "まだかよ！"
	done

OaksLabRivalAfterText:
	text "<RIVAL>:"
	line "おれの ポケモンの"
	cont "ほうが つよそうだ"
	cont "ぜ！"
	done

OaksAssistant1Text:
	text "博士の ラジオは"
	line "ここでは"
	cont "きけません。"

	para "ききたかった"
	line "のになあ"
	cont "ざんねん。"
	done

OaksAssistant2Text:
	text "ずかんの"
	line "しりょうが"
	cont "あつまって、"
	para "博士の 研究が"
	line "はかどって"
	cont "います。"
	done

OaksAssistant3Text:
	text "ないしょ だけど、"
	line "オーキド博士の"
	para "ラジオは じつは"
	line "なまほうそうじゃな"
	cont "い。"
	done

OaksLabPoster1Text:
	text "スタートボタンで"
	line "メニューが"
	cont "ひらくぞ。"
	done

OaksLabPoster2Text:
	text "なかにレポートがあ"
	line "る。"

	para "こまめに かいて"
	line "おこう な。"
	done

OaksLabTrashcanText:
	text "なにも ない…"
	done

OaksLabPCText:
	text "パソコンに"
	line "メールが"
	cont "とどいて いる。"

	para "……"

	para "オーキド博士、"
	line "研究は順調か？"

	para "こちらもがんばって"
	line "る。"
	cont "ナナミ"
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
