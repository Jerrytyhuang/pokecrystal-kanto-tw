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
	text "オーキド「さあ "
	line "<PLAYER>。"
	para "これが さっきの"
	line "ピカチュウ だ。"
	done

OaksLabOakTakePikachuText:
	text "オーキド「もっていけ "
	line "きみの ものだ！"
	done

OaksLabOakAfterGiveText:
	text "オーキド「やせいの"
	line "ポケモンが でたら "
	para "きみの ポケモンで"
	line "たたかえる ぞ！"

	para "そして つぎの まちへ"
	line "すすむ のだ。"
	done

OaksLabRivalWantsOneText:
	text "？？？「じいちゃん！"
	line "まちくたびれた ぞ！"

	para "おれにも ポケモンを"
	line "くれよ！"
	done

OaksLabOakWhoIsHeText:
	text "オーキド「おお これは"
	line "わしの まごじゃ。"

	para "なまえは なんといった"
	line "かな？"
	done

OaksLabOakRivalNamedText:
	text "オーキド「そうだ "
	line "<RIVAL> だ！"

	para "この イーブイは"
	line "<RIVAL> に やろう。"
	done

OaksLabRivalTakesEeveeText:
	text "<RIVAL>「やったぜ！"
	line "イーブイ もらうぞ！"

	para "<PLAYER> "
	line "じゃまするな よ！"
	done

OaksLabRivalChallengeText:
	text "<RIVAL>「まてよ "
	line "<PLAYER>！"

	para "どっちの ポケモンが"
	line "つよいか"
	cont "くらべて みようぜ！"
	done

OaksLabRivalWinText:
	text "なんだと！？"
	line "イーブイが まけた？"
	done

OaksLabRivalLossText:
	text "ハハッ！"
	line "イーブイの ほうがつよい"
	done

OaksLabRivalAfterWinText:
	text "<RIVAL>「くそっ！"

	para "たくさん たたかって"
	line "もっと つよく"
	cont "してやる ぜ！"

	para "<PLAYER> じいちゃん！"
	line "またな！"
	done

OaksLabRivalAfterLossText:
	text "<RIVAL>「どうだ！"
	line "おれの ポケモンの"
	cont "ほうが つよいだろ！"

	para "たくさん たたかって"
	line "もっと つよくするぜ！"

	para "<PLAYER> じいちゃん！"
	line "またな！"
	done

OaksLabOakGoToViridianText:
	text "オーキド「きたのトキワ"
	line "へ いって みるのだ。"
	done

OaksLabOakBeforeStarterText:
	text "オーキド「くさむらは"
	line "あぶない ぞ。"

	para "あとで はなしが"
	line "ある のだ。"
	done

OaksLabDeliverParcelText1:
	text "オーキド「おお "
	line "<PLAYER>！"

	para "わしの あいぼうも"
	line "きみが すき みたいだ。"

	para "トレーナーのさいのうが"
	line "ある ぞ！"

	para "なに？ わしに"
	line "わたすもの が ある？"

	para "<PLAYER>はおとどけ"
	line "を オーキドに わたした"
	done

OaksLabDeliverParcelText2:
	text "おお！ たのんでおいた"
	line "とくせい ボールだ！"
	para "ありがとう <PLAYER>！"
	done

OaksLabGivePokedexText:
	text "そうだ ひとつ"
	line "たのみが ある。"

	para "これがポケモンずかん。"
	line "みつけた ポケモンや"
	para "つかまえた ポケモンが"
	line "きろく される。"

	para "この みかんせいの"
	line "ずかんをかんせいさせて"
	done

OaksLabGotPokedexText:
	text "<PLAYER>は"
	line "ずかんを もらった！"
	done

OaksLabGiveBallsText:
	text "オーキド「ボールも"
	line "わけて やろう。"

	para "やせいの ポケモンに"
	line "なげて つかまえろ。"
	done

OaksLabAfterBallsText:
	text "オーキド「ゆけ "
	line "<PLAYER>！"

	para "すごい ぼうけんに"
	line "なる はずだ！"
	done

OaksLabOakCallsPlayerText:
	text "オーキド「おお "
	line "<PLAYER>！"
	cont "ちょうど よかった！"
	done

OaksLabOakChampionText:
	text "オーキド「<PLAYER> "
	line "でんどういり"
	cont "おめでとう！"

	para "きみと ピカチュウは"
	line "ほんとうに すごいぞ！"

	para "わしの でしの"
	line "ウツギはかせがジョウト"
	cont "の ワカバに いる。"

	para "ジョウトにはカントーに"
	line "いない ポケモンが"
	cont "たくさん いるぞ！"

	para "ジョウトへいってみろ！"
	line "これを やろう！"
	done

OaksLabOakWaterfallText:
	text "たきのぼり じゃ。"
	line "たきを のぼれるぞ。"

	para "22ばんどうろの"
	line "うけつけから みなみへ"
	cont "むかうと "

	para "トージョウのたき を"
	line "こえて ジョウトの"
	cont "ワカバタウン じゃ！"

	para "ウツギにも はなして"
	line "おいて やろう！"
	done

OaksLabOakGoToJohtoText:
	text "オーキド「22ばんから"
	line "みなみへ すすめば"
	cont "ジョウト じゃ！"

	para "ウツギはかせが"
	line "ワカバで まってるぞ！"
	done

OaksLabOakCheckDexText:
	text "オーキド「そうじゃ "
	line "ずかんの ぐあいは"
	cont "どうじゃ？"

	para "みせて くれるかな？"
	done

OaksLabOakAfterDexText:
	text "オーキド「やせいの"
	line "ポケモンが でたら "
	para "きみの ポケモンで"
	line "たたかえる ぞ！"

	para "ずかんの こと "
	line "たのんだ ぞ。"
	done

OaksLabRivalWaitingText:
	text "<RIVAL>「おい "
	line "<PLAYER>！"
	para "じいちゃん まだかよ！"
	done

OaksLabRivalAfterText:
	text "<RIVAL>："
	line "おれの ポケモンの"
	cont "ほうが つよそうだぜ！"
	done

OaksAssistant1Text:
	text "はかせの ポケモンこうざ"
	line "カントーでは ほうそう してません"
	cont "ききたいのに ざんねんです"
	done

OaksAssistant2Text:
	text "<PLAY_G>が"
	line "ずかんを つくって くれてるので"
	cont "はかせの けんきゅうが"
	cont "はかどってますよ！"
	done

OaksAssistant3Text:
	text "<……>ここだけの はなし ですよ！"

	para "オーキドはかせの ポケモンこうざは"
	line "なまほうそう じゃ ないのです！"
	done

OaksLabPoster1Text:
	text "スタート ボタンを プシュ！"
	line "おすと メニューが ひらくなり"
	done

OaksLabPoster2Text:
	text "セーブするには ポケモン レポート"
	line "こまめに かくと いいなり"
	done

OaksLabTrashcanText:
	text "なかは からっぽ<……>"
	done

OaksLabPCText:
	text "パソコンを みると"
	line "なんと でんしメールが きていた！"

	para "<……> <……> <……>"

	para "オーキドはかせの けんきゅうは"
	line "すすんで いますか？"

	para "わたしの ほうは<……>"
	line "がんばっている さいちゅう です！"

	para "ところで <PLAY_G>が"
	line "がんばっていると うわさに きいて"
	cont "とても うれしいです！"

	para "<……> ワカバタウン ウツギ より"
	line "<……> <……> <……>"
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
