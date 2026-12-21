	object_const_def
	const RADIOTOWER5F_DIRECTOR
	const RADIOTOWER5F_ROCKET
	const RADIOTOWER5F_ROCKET_GIRL
	const RADIOTOWER5F_ROCKER
	const RADIOTOWER5F_POKE_BALL

RadioTower5F_MapScripts:
	def_scene_scripts
	scene_script RadioTower5FNoop1Scene, SCENE_RADIOTOWER5F_FAKE_DIRECTOR
	scene_script RadioTower5FNoop2Scene, SCENE_RADIOTOWER5F_ROCKET_BOSS
	scene_script RadioTower5FNoop3Scene, SCENE_RADIOTOWER5F_NOOP

	def_callbacks

RadioTower5FNoop1Scene:
	end

RadioTower5FNoop2Scene:
	end

RadioTower5FNoop3Scene:
	end

FakeDirectorScript:
	turnobject RADIOTOWER5F_DIRECTOR, UP
	showemote EMOTE_SHOCK, RADIOTOWER5F_DIRECTOR, 15
	opentext
	writetext FakeDirectorTextBefore1
	waitbutton
	closetext
	applymovement RADIOTOWER5F_DIRECTOR, FakeDirectorMovement
	playmusic MUSIC_ROCKET_ENCOUNTER
	opentext
	writetext FakeDirectorTextBefore2
	waitbutton
	closetext
	winlosstext FakeDirectorWinText, 0
	setlasttalked RADIOTOWER5F_DIRECTOR
	loadtrainer EXECUTIVEM, EXECUTIVEM_3
	startbattle
	reloadmapafterbattle
	opentext
	writetext FakeDirectorTextAfter
	promptbutton
	verbosegiveitem BASEMENT_KEY
	closetext
	setscene SCENE_RADIOTOWER5F_ROCKET_BOSS
	setevent EVENT_BEAT_ROCKET_EXECUTIVEM_3
	end

Director:
	faceplayer
	opentext
	checkevent EVENT_CLEARED_RADIO_TOWER
	iftrue .TrueDirector
	writetext FakeDirectorTextAfter
	waitbutton
	closetext
	end

.TrueDirector:
	writetext RadioTower5FDirectorText
	waitbutton
	closetext
	end

TrainerExecutivef1:
	trainer EXECUTIVEF, EXECUTIVEF_1, EVENT_BEAT_ROCKET_EXECUTIVEF_1, Executivef1SeenText, Executivef1BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext Executivef1AfterBattleText
	waitbutton
	closetext
	end

RadioTower5FRocketBossScript:
	applymovement PLAYER, RadioTower5FPlayerTwoStepsLeftMovement
	playmusic MUSIC_ROCKET_ENCOUNTER
	turnobject RADIOTOWER5F_ROCKET, RIGHT
	opentext
	writetext RadioTower5FRocketBossBeforeText
	waitbutton
	closetext
	winlosstext RadioTower5FRocketBossWinText, 0
	setlasttalked RADIOTOWER5F_ROCKET
	loadtrainer EXECUTIVEM, EXECUTIVEM_1
	startbattle
	reloadmapafterbattle
	opentext
	writetext RadioTower5FRocketBossAfterText
	waitbutton
	closetext
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	disappear RADIOTOWER5F_ROCKET
	disappear RADIOTOWER5F_ROCKET_GIRL
	pause 15
	special FadeInFromBlack
	setevent EVENT_BEAT_ROCKET_EXECUTIVEM_1
	setevent EVENT_CLEARED_RADIO_TOWER
	clearflag ENGINE_ROCKETS_IN_RADIO_TOWER
	setevent EVENT_GOLDENROD_CITY_ROCKET_SCOUT
	setevent EVENT_GOLDENROD_CITY_ROCKET_TAKEOVER
	setevent EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	clearevent EVENT_MAHOGANY_MART_OWNERS
	clearflag ENGINE_ROCKETS_IN_MAHOGANY
	clearevent EVENT_GOLDENROD_CITY_CIVILIANS
	clearevent EVENT_RADIO_TOWER_CIVILIANS_AFTER
	setevent EVENT_BLACKTHORN_CITY_SUPER_NERD_BLOCKS_GYM
	clearevent EVENT_BLACKTHORN_CITY_SUPER_NERD_DOES_NOT_BLOCK_GYM
	special PlayMapMusic
	disappear RADIOTOWER5F_DIRECTOR
	moveobject RADIOTOWER5F_DIRECTOR, 12, 0
	appear RADIOTOWER5F_DIRECTOR
	applymovement RADIOTOWER5F_DIRECTOR, RadioTower5FDirectorWalksIn
	turnobject PLAYER, RIGHT
	opentext
	writetext RadioTower5FDirectorThankYouText
	promptbutton
	verbosegiveitem CLEAR_BELL
	writetext RadioTower5FDirectorDescribeClearBellText
	waitbutton
	closetext
	setscene SCENE_RADIOTOWER5F_NOOP
	setmapscene ECRUTEAK_TIN_TOWER_ENTRANCE, SCENE_ECRUTEAKTINTOWERENTRANCE_SAGE_BLOCKS
	setevent EVENT_GOT_CLEAR_BELL
	setevent EVENT_TEAM_ROCKET_DISBANDED
	sjump .UselessJump

.UselessJump:
	applymovement RADIOTOWER5F_DIRECTOR, RadioTower5FDirectorWalksOut
	playsound SFX_EXIT_BUILDING
	disappear RADIOTOWER5F_DIRECTOR
	end

Ben:
	jumptextfaceplayer BenText

RadioTower5FUltraBall:
	itemball ULTRA_BALL

RadioTower5FDirectorsOfficeSign:
	jumptext RadioTower5FDirectorsOfficeSignText

RadioTower5FStudio1Sign:
	jumptext RadioTower5FStudio1SignText

RadioTower5FBookshelf:
	jumpstd MagazineBookshelfScript

FakeDirectorMovement:
	step LEFT
	step LEFT
	step LEFT
	step UP
	step UP
	step_end

RadioTower5FDirectorWalksIn:
	step DOWN
	step DOWN
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step DOWN
	step DOWN
	step DOWN
	step LEFT
	step_end

RadioTower5FDirectorWalksOut:
	step RIGHT
	step UP
	step UP
	step UP
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step UP
	step UP
	step_end

RadioTower5FPlayerTwoStepsLeftMovement:
	step LEFT
	step LEFT
	step_end

FakeDirectorTextBefore1:
	text "き、きみ！助けに"
	line "来てくれたのか？"
	done

FakeDirectorTextBefore2:
	text "とでも思ったか？"
	para "ざんねん！"
	line "にせものさ！"
	para "乗っ取りの準備のた"
	line "め"
	cont "局長に化けていた"
	cont "のさ。"
	para "本物の局長がどこに"
	line "いるか知りたいか？"
	para "教えてやってもいい"
	line "が"
	cont "おれに勝って体な！"
	done

FakeDirectorWinText:
	text "わ、分かった。"
	line "教えてやるよ。"
	done

FakeDirectorTextAfter:
	text "本物の局長は"
	line "地下倉庫にとじこめ"
	cont "た"
	para "地下通路の一番おく"
	line "にあるぜ。"
	para "そこまで行けるかな"
	line "？"
	cont "ま、無理だろうがな"
	cont "。"
	done

Executivef1SeenText:
	text "チョウジのアジトで"
	line "戦ったの覚えてるか"
	cont "？"
	para "あのときは負けたが"
	line "今度は絶対に負けぬ"
	cont "！"
	done

Executivef1BeatenText:
	text "そんなばかな！"
	para "あれほど全力で"
	line "戦ったのに……"
	done

Executivef1AfterBattleText:
	text "<PLAYER>だったな？"
	para "お前みたいなガキに"
	line "は"
	cont "ロケット団の素晴ら"
	cont "し"
	cont "さは分かるまい。"
	para "お前の実力は"
	line "おしいものだな。"
	done

RadioTower5FRocketBossBeforeText:
	text "ほう、ここまで"
	line "たどり着いたか？"
	para "たいしたトレーナー"
	line "だ"
	cont "な。"
	para "このラジオ局をうば"
	line "い、"
	cont "全国に向けてわれわ"
	cont "れの"
	cont "復活を宣言する。"
	para "そうすれば修行中の"
	line "サカキ様もきっと"
	cont "おもどりになる。"
	para "かつての栄光を再び"
	line "！"
	cont "。"
	para "だれにもわれわれの"
	line "計画を"
	cont "じゃまさせはしない"
	cont "！"
	done

RadioTower5FRocketBossWinText:
	text "ああ…サカキ様、"
	line "お許しください！"
	done

RadioTower5FRocketBossAfterText:
	text "こんなことに……"
	para "われわれの夢も"
	line "あわと消えたか。"
	para "しょせんわしには"
	line "荷が重すぎたな。"
	para "かつてサカキ様が"
	line "されたように今日こ"
	cont "こ"
	cont "で解散を宣言しよう"
	cont "。"
	para "さらばだ。"
	done

RadioTower5FDirectorThankYouText:
	text "局長「<PLAY_G>、"
	line "ありがとう！」"
	para "きみの勇気が全国の"
	line "ポケモンを救った！"
	para "つまらないものだが"
	line "これを受け取ってく"
	cont "れ"
	cont "。"
	done

RadioTower5FDirectorDescribeClearBellText:
	text "昔このコガネにも"
	line "古いとうがあったの"
	cont "だ。"
	para "だがろうきゅう化し"
	line "て"
	cont "とりこわし、"
	cont "ラジオとうを"
	cont "建てたのさ。"
	para "工事のときに地下か"
	line "ら"
	cont "あのすずが出土した"
	cont "。"
	para "昔のコガネには"
	line "いろんなポケモンが"
	cont "。"
	para "いたそうだ……"
	para "あのすずもエンジュ"
	line "の"
	cont "スズのとうと関係が"
	cont "……"
	para "あっ！"
	para "そういえば……"
	para "ロケット団の話を"
	line "ぬすみぎきしたのだ"
	cont "が。"
	para "スズのとうで何か"
	line "異変が起きてるらし"
	cont "い"
	para "くわしくは分からぬ"
	line "が"
	cont "様子を見に行って"
	cont "見るといい。"
	para "では局長室へ"
	line "もどるとしよう。"
	done

RadioTower5FDirectorText:
	text "局長「やあ、"
	line "<PLAY_G>！"
	para "私はポケモンが"
	line "大好きなんだよ。」"
	para "この愛を伝えたくて"
	line "ラジオとうを建てた"
	cont "のさ。"
	para "みんなに番組を好き"
	line "に"
	cont "なってもらいたいね"
	cont "。"
	done

BenText:
	text "ベン「ぼくの音楽、"
	line "聞いてくれてるかい"
	cont "？」"
	done

RadioTower5FDirectorsOfficeSignText:
	text "5階 局長室"
	done

RadioTower5FStudio1SignText:
	text "5階 第1スタジオ"
	done

RadioTower5F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  0,  0, RADIO_TOWER_4F, 1
	warp_event 12,  0, RADIO_TOWER_4F, 3

	def_coord_events
	coord_event  0,  3, SCENE_RADIOTOWER5F_FAKE_DIRECTOR, FakeDirectorScript
	coord_event 16,  5, SCENE_RADIOTOWER5F_ROCKET_BOSS, RadioTower5FRocketBossScript

	def_bg_events
	bg_event  3,  0, BGEVENT_READ, RadioTower5FDirectorsOfficeSign
	bg_event 11,  0, BGEVENT_READ, RadioTower5FStudio1Sign
	bg_event 15,  0, BGEVENT_READ, RadioTower5FStudio1Sign
	bg_event 16,  1, BGEVENT_READ, RadioTower5FBookshelf
	bg_event 17,  1, BGEVENT_READ, RadioTower5FBookshelf

	def_object_events
	object_event  3,  6, SPRITE_GENTLEMAN, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Director, -1
	object_event 13,  5, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event 17,  2, SPRITE_ROCKET_GIRL, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerExecutivef1, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event 13,  5, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, Ben, EVENT_RADIO_TOWER_CIVILIANS_AFTER
	object_event  8,  5, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, RadioTower5FUltraBall, EVENT_RADIO_TOWER_5F_ULTRA_BALL
