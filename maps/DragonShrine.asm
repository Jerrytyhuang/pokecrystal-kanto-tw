	object_const_def
	const DRAGONSHRINE_ELDER1
	const DRAGONSHRINE_ELDER2
	const DRAGONSHRINE_ELDER3
	const DRAGONSHRINE_CLAIR

DragonShrine_MapScripts:
	def_scene_scripts
	scene_script DragonShrineTakeTestScene, SCENE_DRAGONSHRINE_TAKE_TEST
	scene_script DragonShrineNoopScene,     SCENE_DRAGONSHRINE_NOOP

	def_callbacks

DragonShrineTakeTestScene:
	sdefer DragonShrineTakeTestScript
	end

DragonShrineNoopScene:
	end

DragonShrineTakeTestScript:
	applymovement PLAYER, DragonShrinePlayerWalkInMovement
	applymovement DRAGONSHRINE_ELDER1, DragonShrineElderStepDownMovement
	opentext
	writetext DragonShrineElderGreetingText
	promptbutton
.Question1:
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2
	writetext DragonShrineQuestion1Text
	promptbutton
	loadmenu DragonShrineQuestion1_MenuHeader
	verticalmenu
	closewindow
	ifequal 1, .RightAnswer
	ifequal 2, .WrongAnswer
	ifequal 3, .RightAnswer
	end

.Question2:
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_3
	writetext DragonShrineQuestion2Text
	promptbutton
	loadmenu DragonShrineQuestion2_MenuHeader
	verticalmenu
	closewindow
	ifequal 1, .RightAnswer
	ifequal 2, .RightAnswer
	ifequal 3, .WrongAnswer
.Question3:
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_4
	writetext DragonShrineQuestion3Text
	promptbutton
	loadmenu DragonShrineQuestion3_MenuHeader
	verticalmenu
	closewindow
	ifequal 1, .WrongAnswer
	ifequal 2, .RightAnswer
	ifequal 3, .RightAnswer
.Question4:
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_5
	writetext DragonShrineQuestion4Text
	promptbutton
	loadmenu DragonShrineQuestion4_MenuHeader
	verticalmenu
	closewindow
	ifequal 1, .RightAnswer
	ifequal 2, .WrongAnswer
	ifequal 3, .RightAnswer
.Question5:
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_6
	writetext DragonShrineQuestion5Text
	promptbutton
	loadmenu DragonShrineQuestion5_MenuHeader
	verticalmenu
	closewindow
	ifequal 1, .WrongAnswer
	ifequal 2, .RightAnswer
	ifequal 3, .WrongAnswer
.RightAnswer:
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_6
	iftrue .PassedTheTest
	writetext DragonShrineRightAnswerText
	promptbutton
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_5
	iftrue .Question5
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_4
	iftrue .Question4
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_3
	iftrue .Question3
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2
	iftrue .Question2
.WrongAnswer:
	closetext
	turnobject DRAGONSHRINE_ELDER1, LEFT
	opentext
	writetext DragonShrineWrongAnswerText1
	waitbutton
	closetext
	turnobject DRAGONSHRINE_ELDER1, DOWN
	opentext
	writetext DragonShrineWrongAnswerText2
	waitbutton
	closetext
	setevent EVENT_ANSWERED_DRAGON_MASTER_QUIZ_WRONG
	opentext
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_6
	iftrue .Question5
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_5
	iftrue .Question4
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_4
	iftrue .Question3
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_3
	iftrue .Question2
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2
	iftrue .Question1
.PassedTheTest:
	writetext DragonShrinePassedTestText
	waitbutton
	closetext
	playsound SFX_ENTER_DOOR
	showemote EMOTE_SHOCK, PLAYER, 15
	playmusic MUSIC_CLAIR
	appear DRAGONSHRINE_CLAIR
	waitsfx
	turnobject PLAYER, DOWN
	pause 30
	applymovement DRAGONSHRINE_CLAIR, DragonShrineClairWalkInMovement
	turnobject DRAGONSHRINE_CLAIR, RIGHT
	turnobject PLAYER, LEFT
	turnobject DRAGONSHRINE_ELDER1, LEFT
	opentext
	writetext DragonShrineClairYouPassedText
	waitbutton
	closetext
	special FadeOutMusic
	applymovement DRAGONSHRINE_CLAIR, DragonShrineClairBigStepLeftMovement
	opentext
	writetext DragonShrineClairThatCantBeText
	waitbutton
	closetext
	applymovement DRAGONSHRINE_CLAIR, DragonShrineClairSlowStepLeftMovement
	opentext
	writetext DragonShrineClairYoureLyingText
	waitbutton
	closetext
	applymovement DRAGONSHRINE_ELDER1, DragonShrineElderWalkToClairMovement
	turnobject DRAGONSHRINE_CLAIR, UP
	opentext
	writetext DragonShrineMustIInformLanceText
	waitbutton
	closetext
	showemote EMOTE_SHOCK, DRAGONSHRINE_CLAIR, 15
	opentext
	writetext DragonShrineIUnderstandText
	waitbutton
	closetext
	applymovement DRAGONSHRINE_CLAIR, DragonShrineClairTwoSlowStepsRightMovement
	opentext
	writetext DragonShrineHereRisingBadgeText
	waitbutton
	setflag ENGINE_RISINGBADGE
	playsound SFX_GET_BADGE
	waitsfx
	special RestartMapMusic
	specialphonecall SPECIALCALL_MASTERBALL
	setscene SCENE_DRAGONSHRINE_NOOP
	setmapscene DRAGONS_DEN_B1F, SCENE_DRAGONSDENB1F_CLAIR_GIVES_TM
	writetext DragonShrinePlayerReceivedRisingBadgeText
	promptbutton
	writetext DragonShrineRisingBadgeExplanationText
	waitbutton
	closetext
	applymovement DRAGONSHRINE_ELDER1, DragonShrineElderWalkAway1Movement
	turnobject DRAGONSHRINE_CLAIR, UP
	applymovement DRAGONSHRINE_ELDER1, DragonShrineElderWalkAway2Movement
	turnobject PLAYER, UP
	opentext
	writetext DragonShrineElderScoldsClairText
	waitbutton
	closetext
	opentext
	writetext DragonShrineSpeechlessText
	waitbutton
	closetext
	applymovement DRAGONSHRINE_CLAIR, DragonShrineClairWalkOutMovement
	playsound SFX_ENTER_DOOR
	disappear DRAGONSHRINE_CLAIR
	waitsfx
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	end

DragonShrineElder1Script:
	faceplayer
	opentext
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	iftrue .DontGiveDratiniYet
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_7
	iftrue .ReceivedDratini
	checkevent EVENT_GOT_DRATINI
	iffalse .GiveDratini
	checkevent EVENT_BEAT_RIVAL_IN_MT_MOON
	iftrue .BeatRivalInMtMoon
	writetext DragonShrineClairsGrandfatherText
	waitbutton
	closetext
	end

.GiveDratini:
	writetext DragonShrineTakeThisDratiniText
	waitbutton
	readvar VAR_PARTYCOUNT
	ifequal PARTY_LENGTH, .PartyFull
	writetext DragonShrinePlayerReceivedDratiniText
	playsound SFX_CAUGHT_MON
	waitsfx
	givepoke DRATINI, 15
	checkevent EVENT_ANSWERED_DRAGON_MASTER_QUIZ_WRONG
	special GiveDratini
	setevent EVENT_GOT_DRATINI
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_7
	writetext DragonShrineSymbolicDragonText
	waitbutton
	closetext
	end

.PartyFull:
	writetext DragonShrinePartyFullText
	waitbutton
	closetext
	end

.BeatRivalInMtMoon:
	writetext DragonShrineRivalIsInTrainingText
	waitbutton
	closetext
	end

.DontGiveDratiniYet:
	writetext DragonShrineComeAgainText
	waitbutton
	closetext
	end

.ReceivedDratini:
	writetext DragonShrineSymbolicDragonText
	waitbutton
	closetext
	end

DragonShrineElder2Script:
	faceplayer
	opentext
	writetext DragonShrineElder2Text
	waitbutton
	closetext
	end

DragonShrineElder3Script:
	faceplayer
	opentext
	writetext DragonShrineElder3Text
	waitbutton
	closetext
	end

DragonShrineQuestion1_MenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 8, 4, SCREEN_WIDTH - 1, TEXTBOX_Y - 1
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR | STATICMENU_DISABLE_B ; flags
	db 3 ; items
	db "あいぼう@"
	db "ぶか@"
	db "友達@"

DragonShrineQuestion2_MenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 9, 4, SCREEN_WIDTH - 1, TEXTBOX_Y - 1
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR | STATICMENU_DISABLE_B ; flags
	db 3 ; items
	db "さくせん@"
	db "そだてかた@"
	db "ずる@"

DragonShrineQuestion3_MenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 5, 4, SCREEN_WIDTH - 1, TEXTBOX_Y - 1
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR | STATICMENU_DISABLE_B ; flags
	db 3 ; items
	db "弱いひと@"
	db "強いひと@"
	db "だれでも@"

DragonShrineQuestion4_MenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 8, 4, SCREEN_WIDTH - 1, TEXTBOX_Y - 1
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR | STATICMENU_DISABLE_B ; flags
	db 3 ; items
	db "あいじょう@"
	db "ぼうりょく@"
	db "ちしき@"

DragonShrineQuestion5_MenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 12, 4, SCREEN_WIDTH - 1, TEXTBOX_Y - 1
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR | STATICMENU_DISABLE_B ; flags
	db 3 ; items
	db "強いほう@"
	db "どちらも@"
	db "弱いほう@"

DragonShrinePlayerWalkInMovement:
	slow_step UP
	slow_step UP
	slow_step UP
	slow_step RIGHT
	slow_step UP
	slow_step UP
	slow_step UP
	step_end

DragonShrineElderStepDownMovement:
	slow_step DOWN
	step_end

DragonShrineElderWalkToClairMovement:
	slow_step LEFT
	slow_step LEFT
	slow_step LEFT
	turn_head DOWN
	step_end

DragonShrineElderWalkAway1Movement:
	slow_step RIGHT
	slow_step RIGHT
	step_end

DragonShrineElderWalkAway2Movement:
	slow_step RIGHT
	turn_head DOWN
	step_end

DragonShrineClairWalkInMovement:
	slow_step UP
	slow_step UP
	slow_step UP
	slow_step UP
	slow_step UP
	step_end

DragonShrineClairBigStepLeftMovement:
	fix_facing
	big_step LEFT
	step_end

DragonShrineClairSlowStepLeftMovement:
	slow_step LEFT
	remove_fixed_facing
	step_end

DragonShrineClairTwoSlowStepsRightMovement:
	slow_step RIGHT
	slow_step RIGHT
	step_end

DragonShrineClairWalkOutMovement:
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step_end

DragonShrineElderGreetingText:
	text "ふむ…よくきたのう"

	para "なーに心配するで"
	line "ないなにもいわなく"
	cont "てもわか<TM>おる！"
	cont "イブキのやつにいわ"
	cont "れてこのほこらまで"
	cont "きたのじゃろう？"

	para "あのむすめにも"
	line "こま<KOUGEKI>ものじゃ…"

	para "まぁ…おぬしに"
	line "は申し訳ないが"
	cont "すこしばかりためさ"
	cont "せてもらうぞなーに"
	cont "わしのしつもんに"
	cont "すこしこたえても"
	cont "らうだけじゃよ"

	para "ではいくぞ…"

	para "いくつか質問に"
	line "答えるだけでよい。"

	para "よいかな？"
	done

DragonShrineQuestion1Text:
	text "おぬしにと<TM>"
	line "<POKEMON>とはどの"
	cont "ようなそんざいなの"
	cont "かな？"
	done

DragonShrineQuestion2Text:
	text "<POKEMON>勝負で勝つ"
	line "ために必要なことと"
	cont "はなにかな？"
	done

DragonShrineQuestion3Text:
	text "どんな"
	line "<POKEMON><TRAINER>"
	cont "と戦<TM>みたいと"
	cont "思う？"
	done

DragonShrineQuestion4Text:
	text "<POKEMON>を育てるの"
	line "に一番大事なことは"
	cont "なんじゃ？"
	done

DragonShrineQuestion5Text:
	text "強い<POKEMON>と弱い"
	line "<POKEMON>どっちの"
	cont "ほうがだいじなのか"
	cont "のう？"

	para "どちらが大事じゃ？"
	done

DragonShrinePassedTestText:
	text "ふむなるほど…"

	para "おぬしは<POKEMON>を"
	line "とてもだいじに"
	cont "思っ<WATASHI>よう"
	cont "じゃな…"

	para "かんしんかんしん"
	line "その心が大切なの"
	cont "じゃ！"

	para "<PLAYER>よいまの"
	line "気持ちを忘れるで"
	cont "ないぞその気持ちを"
	cont "わすれなければ"
	cont "<POKEMON>りーグに"
	cont "い<TM>も十分つうよ"
	cont "うするじゃろう！"

	para "<PLAYER>よ、"
	line "それを忘れるな。"

	para "<POKEMON>リーグでも"
	line "かならず力になる。"
	done

DragonShrineMustIInformLanceText:
	text "こりゃイブキ！"

	para "このものわざも心も"
	line "みごとなものじゃか"
	cont "んねんしてさっさと"
	cont "ライジングバッジを"
	cont "わたさんか！"

	para "さもないと…"
	line "このことをワタルに"
	cont "いいつけるぞ！"

	para "…それともワタルに"
	line "い<TM>お効果の？"
	done

DragonShrineElderScoldsClairText:
	text "イブキよ…"

	para "おまえになくてこの"
	line "ものにあるもの…"
	cont "よく考えることじゃ"
	done

DragonShrineComeAgainText:
	text "きがむいたらまたく"
	line "るがよい"
	done

DragonShrineTakeThisDratiniText:
	text "ふむ…よくきたのう"

	para "ちょうどよか<KOUGEKI>お"
	line "ぬしにわたすものが"
	cont "あるのじゃ！"

	para "わしにみとめられ"
	line "たあかしとしてこの"
	cont "ミニりュウつれてゆ"
	cont "くがよい！"

	para "このミニリュウを"
	line "みとめたあかしとし"
	cont "て"
	cont "うけ取るがよい。"
	done

DragonShrinePlayerReceivedDratiniText:
	text "<PLAYER>はちょう"
	line "ろうからミニりュウ"
	cont "をもら<KOUGEKI>！"
	done

DragonShrinePartyFullText:
	text "なんじゃ？<POKEMON>"
	line "がいっぱいのよう"
	cont "じゃぞ"
	done

DragonShrineSymbolicDragonText:
	text "ドラゴン<POKEMON>は"
	line "われらいちぞくの"
	cont "しょうちょう！"

	para "おぬしにならまか"
	line "せられる"
	done

DragonShrineClairsGrandfatherText:
	text "おぬしとのであいで"
	line "イブキはなにかを"
	cont "かんじと<KOUGEKI>よう"
	cont "じゃ…"

	para "そふとしてかんしゃ"
	line "するぞ"
	done

DragonShrineRivalIsInTrainingText:
	text "今おぬしとおなじと"
	line "しごろの少年が"
	cont "修行にきておる"

	para "昔のイブキにに"
	line "ていてちょっと"
	cont "心配じゃのう…"
	done

DragonShrineWrongAnswerText1:
	text "はぁ？よくきこえな"
	line "か<KOUGEKI>のう<……>"
	done

DragonShrineWrongAnswerText2:
	text "なんとい<KOUGEKI>ん"
	line "じゃ？"
	done

DragonShrineRightAnswerText:
	text "ふむなるほど…"
	done

DragonShrineElder2Text:
	text "ちょうろうさまにみ"
	line "とめられたものをみ"
	cont "るのはワタルさまい"
	cont "らいひさしぶりじゃ"

	para "ワタルさまいらい"
	line "だろうな。"
	done

DragonShrineElder3Text:
	text "ワタルさまを知<TM>"
	line "いるのか？"

	para "ワタルさまはわか"
	line "いころのちょうろう"
	cont "さまにそっくりじゃ"
	cont "ちはあらそえないも"
	cont "のじゃのう…"

	para "ちはあらそえぬな。"
	done

DragonShrineClairYouPassedText:
	text "結果はどうかしら？"

	para "きくまでもないと思"
	line "うけど…あなたでは"
	cont "むりだ<KOUGEKI>でしょう"
	cont "？<……><……><……><……>"
	cont "<……><……><……>え！ご"
	cont "うかく？"

	para "だめだ<KOUGEKI>ん"
	line "でしょ？"

	para "<……><……><……><……>"
	line "<……><……>"

	para "…えっ？ごうかく？"
	done

DragonShrineClairThatCantBeText:
	text "そんな！"
	done

DragonShrineClairYoureLyingText:
	text "うそでしょ！わっ"
	line "私だ<TM>まだみと"
	cont "めてもら<TM>ない"
	cont "のに！"

	para "あたしだ<TM>まだ"
	line "みとめられてないの"
	cont "に！"
	done

DragonShrineIUnderstandText:
	text "わっわかり"
	line "ましたわ…"
	done

DragonShrineHereRisingBadgeText:
	text "さあこれが"
	line "ライジングバッジ"
	cont "よ…さっさとうけと"
	cont "りなさい！"

	para "はやくうけとりなさ"
	line "い！"
	done

DragonShrinePlayerReceivedRisingBadgeText:
	text "<PLAYER>は"
	line "イブキから"
	cont "ライジングバッジを"
	cont "もら<KOUGEKI>！"
	done

DragonShrineRisingBadgeExplanationText:
	text "ライジングバッジを"
	line "持<TM>いればど"
	cont "んなたきでもの"
	cont "ぼることができる…"
	cont "そしてすべての"
	cont "<POKEMON>があなたを"
	cont "<TRAINER>としてみ"
	cont "とめどんなめいれい"
	cont "にも下がうわ…"

	para "それにすべての"
	line "<POKEMON>があなたの"
	cont "いうことを聞くわ。"
	done

DragonShrineSpeechlessText:
	text "<……><……><……><……>…"
	line "<……>…"
	done

DragonShrine_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4,  9, DRAGONS_DEN_B1F, 2
	warp_event  5,  9, DRAGONS_DEN_B1F, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  1, SPRITE_ELDER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, DragonShrineElder1Script, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	object_event  2,  4, SPRITE_ELDER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, DragonShrineElder2Script, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	object_event  7,  4, SPRITE_ELDER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, DragonShrineElder3Script, EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	object_event  4,  8, SPRITE_CLAIR, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_DRAGON_SHRINE_CLAIR
