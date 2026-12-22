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
	text "ききみは！たすけに"
	line "きてくれたのか<……>"
	done

FakeDirectorTextBefore2:
	text "なんていわれるとで"
	line "も思<KOUGEKI>か！おれさ"
	cont "まはにせものだ！"
	para "ほんもののふりを"
	line "してのっとる準備を"
	cont "していたのだ"
	para "はーははきょく"
	line "ちょうのい場所を"
	cont "しりたいか！"
	para "いいぜ教えてやろう"
	line "ただしおれさまにか"
	cont "てたらな！"
	para "教えてや<TM>もいい"
	line "が"
	cont "おれに勝<TM>体な！"
	done

FakeDirectorWinText:
	text "わわか<KOUGEKI><……>"
	line "きょくちょうのい"
	cont "場所教える"
	done

FakeDirectorTextAfter:
	text "ほんもののきょく"
	line "ちょうは<……>"
	para "ちかそうこにと"
	line "じこめ<WATASHI>！"
	para "ちかそうこわか"
	line "るか？地下通路のお"
	cont "くのさらにおくそこ"
	cont "までたどりつけるか"
	cont "な<……>"
	done

Executivef1SeenText:
	text "あら？チョウジの"
	line "アジトであ<KOUGEKI>わね"
	para "あのときは負けた"
	line "けどこんどはそうは"
	cont "いかないわよ"
	done

Executivef1BeatenText:
	text "<……>！"
	para "全力で戦<KOUGEKI>の"
	line "に<……>まさか負ける"
	cont "だなんて<……>"
	done

Executivef1AfterBattleText:
	text "<PLAYER><TM>"
	line "い<KOUGEKI>わね"
	para "あなたのような"
	line "子供にはわたくした"
	cont "ちのすばらしさりか"
	cont "いできないようね"
	para "残念だわあなたの"
	line "強さきにい<TM>"
	cont "たのに"
	done

RadioTower5FRocketBossBeforeText:
	text "おやおやここまで"
	line "きましたか"
	para "なかなかゆうしゅ"
	line "うな<TRAINER>の"
	cont "ようですね"
	para "われわれはラジオ"
	line "きょくをのっと"
	cont "りぜんこくに復活せ"
	cont "んげんをするのです"
	para "そうすればどこかで"
	line "修行ちゅうのサカキ"
	cont "さまももどられるに"
	cont "ちがいない"
	para "あの昔のえいこうを"
	line "とりもどすの"
	cont "です<……>そのじゃま"
	cont "はさせませんよ！"
	para "だれにもわれわれの"
	line "計画をじゃまさせは"
	cont "しない！"
	done

RadioTower5FRocketBossWinText:
	text "<……>ぐうサカキ"
	line "さまおゆるしくださ"
	cont "い<……>"
	done

RadioTower5FRocketBossAfterText:
	text "<……>ああなんと"
	line "いうことだ"
	para "すべての夢がいま"
	line "終わりましたよや"
	cont "はり私ではむり"
	cont "でしたか"
	para "わかりました"
	line "サカキさまがそう"
	cont "したように私たち"
	cont "<ROCKET>はここで"
	cont "かいさんしましょう"
	para "さらばです"
	para "さらばだ。"
	done

RadioTower5FDirectorThankYouText:
	text "きょくちょう「おお"
	line "<PLAY_G>ほんと"
	cont "ありがとうれいを"
	cont "いうよ"
	para "きみの勇気ある"
	line "こうどうがぜん"
	cont "こくの<POKEMON>を"
	cont "すく<KOUGEKI>んだ"
	para "これはわずか"
	line "ばかりだけど私の"
	cont "気持ちだよ"
	done

RadioTower5FDirectorDescribeClearBellText:
	text "コガネにもとうが"
	line "あ<KOUGEKI>がふるくて"
	cont "たおれそうだ<KOUGEKI>か"
	cont "らラジオとうに"
	cont "したんだよ"
	para "そのこうじのとき"
	line "地面をほ<TM>いたら"
	cont "みつか<KOUGEKI>のがその"
	cont "スズなんだ"
	para "昔はコガネにも"
	line "いろいろな<POKEMON>"
	cont "がすんでいたと"
	cont "いうからね"
	para "ひょっとしたら…"
	para "エンジュにあるスズ"
	line "のとうとなにかか"
	cont "んけいがあるスズか"
	cont "もしれないね"
	para "あ！"
	para "そういえば<……>"
	para "さっき<ROCKET>が"
	line "うわさをしていた"
	cont "んだが"
	para "スズのとうでなにや"
	line "らじけんが起きてい"
	cont "るらしい"
	para "よくはわからんが"
	line "い<TM>みるといいか"
	cont "もしれない"
	para "では私はきょくちょ"
	line "うしつにもどるよ"
	para "では局長室へ"
	line "もどるとしよう。"
	done

RadioTower5FDirectorText:
	text "きょくちょう"
	line "「<PLAY_G>私は"
	cont "<POKEMON>がすきです"
	cont "きでその気持ちを"
	cont "つたえたくて"
	cont "ラジオほうそうを"
	cont "始めたんだ！"
	para "みんながばんぐみを"
	line "たのしんでくれると"
	cont "うれしいね"
	para "この愛を伝えたくて"
	line "ラジオとうを建てた"
	cont "のさ。"
	para "みんなに番組を"
	line "好きにな<TM>も"
	cont "らいたいね。"
	done

BenText:
	text "セージ「音楽きい"
	line "てる？"
	done

RadioTower5FDirectorsOfficeSignText:
	text "5かい<……>きょく"
	line "ちょうしつ"
	done

RadioTower5FStudio1SignText:
	text "5かい<……>だい1"
	line "スタジオ"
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
