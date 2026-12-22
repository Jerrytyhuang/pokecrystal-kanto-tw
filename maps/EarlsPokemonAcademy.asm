	object_const_def
	const EARLSPOKEMONACADEMY_EARL
	const EARLSPOKEMONACADEMY_YOUNGSTER1
	const EARLSPOKEMONACADEMY_GAMEBOY_KID1
	const EARLSPOKEMONACADEMY_GAMEBOY_KID2
	const EARLSPOKEMONACADEMY_YOUNGSTER2
	const EARLSPOKEMONACADEMY_POKEDEX

EarlsPokemonAcademy_MapScripts:
	def_scene_scripts

	def_callbacks

AcademyEarl:
	applymovement EARLSPOKEMONACADEMY_EARL, AcademyEarlSpinMovement
	faceplayer
	opentext
	writetext AcademyEarlIntroText
	yesorno
	iffalse .Part1
	writetext AcademyEarlTeachHowToWinText
	yesorno
	iffalse .Done
.Part1:
	writetext AcademyEarlTeachMoreText
	yesorno
	iffalse .Done
	writetext AcademyEarlTeachHowToRaiseWellText
	waitbutton
	closetext
	end

.Done:
	writetext AcademyEarlNoMoreToTeachText
	waitbutton
	closetext
	end

EarlsPokemonAcademyYoungster1Script:
	jumptextfaceplayer EarlsPokemonAcademyYoungster1Text

EarlsPokemonAcademyGameboyKid1Script:
	faceplayer
	opentext
	writetext EarlsPokemonAcademyGameboyKid1Text
	waitbutton
	closetext
	turnobject EARLSPOKEMONACADEMY_GAMEBOY_KID1, DOWN
	end

EarlsPokemonAcademyGameboyKid2Script:
	faceplayer
	opentext
	writetext EarlsPokemonAcademyGameboyKid2Text
	waitbutton
	closetext
	turnobject EARLSPOKEMONACADEMY_GAMEBOY_KID2, DOWN
	end

EarlsPokemonAcademyYoungster2Script:
	jumptextfaceplayer EarlsPokemonAcademyYoungster2Text

AcademyBlackboard:
	opentext
	writetext AcademyBlackboardText
.Loop:
	loadmenu .BlackboardMenuHeader
	_2dmenu
	closewindow
	ifequal 1, .Poison
	ifequal 2, .Paralysis
	ifequal 3, .Sleep
	ifequal 4, .Burn
	ifequal 5, .Freeze
	closetext
	end

.Poison:
	writetext AcademyPoisonText
	waitbutton
	sjump .Loop

.Paralysis:
	writetext AcademyParalysisText
	waitbutton
	sjump .Loop

.Sleep:
	writetext AcademySleepText
	waitbutton
	sjump .Loop

.Burn:
	writetext AcademyBurnText
	waitbutton
	sjump .Loop

.Freeze:
	writetext AcademyFreezeText
	waitbutton
	sjump .Loop

.BlackboardMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 0, 11, 8
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR ; flags
	dn 3, 2 ; rows, columns
	db 5 ; spacing
	dba .Text
	dbw BANK(@), NULL

.Text:
	db "どく@"
	db "まひ@"
	db "ねむり@"
	db "やけど@"
	db "こおり@"
	db "やめる@"

AcademyNotebook:
	opentext
	writetext AcademyNotebookText
	yesorno
	iffalse .Done
	writetext AcademyNotebookText1
	yesorno
	iffalse .Done
	writetext AcademyNotebookText2
	yesorno
	iffalse .Done
	writetext AcademyNotebookText3
	waitbutton
.Done:
	closetext
	end

AcademyStickerMachine: ; unreferenced
	jumptext AcademyStickerMachineText

AcademyBookshelf:
	jumpstd DifficultBookshelfScript

AcademyEarlSpinMovement:
	turn_head DOWN
	turn_head LEFT
	turn_head UP
	turn_head RIGHT
	turn_head DOWN
	turn_head LEFT
	turn_head UP
	turn_head RIGHT
	turn_head DOWN
	turn_head LEFT
	turn_head UP
	turn_head RIGHT
	turn_head DOWN
	step_end

AcademyEarlIntroText:
	text "はじめワタシ！"
	para "<POKEMON>すてき"
	line "ハイ！"
	para "アナタをもっとよい"
	line "<TRAINER>に教える"
	cont "ワタシ！"
	para "なにしりたい"
	line "アナタ？かちたいと"
	cont "思<TM>る？"
	done

AcademyEarlTeachHowToWinText:
	text "ヨシ！教える"
	line "ワタシ！"
	para "戦うときリストの"
	line "一番うえの<POKEMON>"
	cont "がさきにでる！"
	para "じゅんばんを"
	line "変えるとらくにか"
	cont "てるかも！"
	para "もっとききたいか"
	line "アナタ？"
	done

AcademyEarlTeachMoreText:
	text "ではじょうずな"
	line "<POKEMON>のそだてか"
	cont "たしりたいか？"
	done

AcademyEarlTeachHowToRaiseWellText:
	text "ヨシ！教える"
	line "ワタシ！"
	para "<POKEMON>はすこしで"
	line "もたたかえば"
	cont "経験値をもらえる！"
	para "リストのうえには"
	line "弱い<POKEMON>おく。"
	para "すぐこうたいする！"
	para "そうすれば弱い"
	line "<POKEMON>も強く"
	cont "なる！"
	done

AcademyEarlNoMoreToTeachText:
	text "おお！かしこいせい"
	line "とアナタ！もう教え"
	cont "ることないワタシ！"
	para "<POKEMON>を大切に"
	line "するゼッタイ！"
	done

EarlsPokemonAcademyYoungster1Text:
	text "先生のノートのメモ"
	line "をと<TM>るんだ。"
	para "こくばんのことも"
	line "うつさないとな。"
	done

EarlsPokemonAcademyGameboyKid1Text:
	text "一番強い<POKEMON>を"
	line "となりのひとに"
	cont "交換したんだ。"
	done

EarlsPokemonAcademyGameboyKid2Text:
	text "あれ？もら<KOUGEKI>"
	line "<POKEMON>が道具を"
	cont "持<TM>る！"
	done

EarlsPokemonAcademyYoungster2Text:
	text "きのみをもたせると"
	line "た高いのさいちゅ"
	cont "うに自分で回復す"
	cont "るよ。"
	para "ほかにもいろも"
	line "たせられるけど…"
	para "ノートをとるのは"
	line "大変だよ…"
	done

AcademyBlackboardText:
	text "こくばんに<POKEMON>"
	line "の状態以上について"
	cont "かいてある。"
	done

AcademyBlackboardText2: ; unreferenced
	text "どれをよむ？"
	done

AcademyPoisonText:
	text "どく状態だと"
	line "どんどん体力が"
	cont "へ<TM>いく。"
	para "た高いのあともき"
	line "えないし歩くたびに"
	cont "体力がへる。"
	para "なおすにはどくけし"
	line "をつかおう。"
	done

AcademyParalysisText:
	text "まひは素早さがさが"
	line "りうごけないことも"
	cont "ある。"
	para "た高いのあとも"
	line "きえない。なおすに"
	cont "はまひなおしをつか"
	cont "おう。"
	done

AcademySleepText:
	text "ねむっ<WATASHI>と"
	line "<POKEMON>はうごけ"
	cont "ない。"
	para "た高いのあとも"
	line "起きたりしない。"
	cont "ねむけざましで"
	para "おこそう。すぐに"
	line "起きるぞ。"
	done

AcademyBurnText:
	text "やけどはどんどん"
	line "体力がへる。"
	para "こうげきりょくも"
	line "さがるぞ。"
	para "た高いのあとも"
	line "きえない。"
	para "なおすにはやけどな"
	line "おしだ。"
	done

AcademyFreezeText:
	text "こおり状態になると"
	line "なんもできない。"
	para "た高いのあとも"
	line "こお<KOUGEKI>ままだ。"
	para "こおりなおしでとか"
	line "そう。"
	done

AcademyNotebookText:
	text "このこのノートだ…"
	line "のぞいてみよう。"
	para "モンスターボールで"
	line "<POKEMON>をつか"
	cont "まえる。"
	para "てもちは6ひきまで"
	line "もてる。"
	para "つづきをよむ？"
	done

AcademyNotebookText1:
	text "ボールをなげるま"
	line "えに相手をよわら"
	cont "せる。"
	para "どくややけどな"
	line "らもっとつかまえ"
	cont "安い。"
	para "つづきをよむ？"
	done

AcademyNotebookText2:
	text "相手をこんらんさせ"
	line "るわざもある。"
	para "こんらんすると"
	line "自分をこうげきする"
	para "こともある。た高い"
	line "からでるとなおる。"
	para "つづきをよむ？"
	done

AcademyNotebookText3:
	text "<POKEMON>をつかまえ"
	line "たたかわせるひとが"
	cont "<POKEMON><TRAINER>"
	cont "。"
	para "ジムにい<TM>ほか"
	line "の<TRAINER>を"
	cont "たおすべき。"
	para "次のページは…"
	line "まっしろだ！"
	para "男の子：えへへ…"
	para "まだそこまでか"
	line "いてないんだ…"
	done

AcademyStickerMachineText:
	text "データをシールに"
	line "できるすごい"
	cont "マシンだ！"
	done

EarlsPokemonAcademy_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  3, 15, VIOLET_CITY, 3
	warp_event  4, 15, VIOLET_CITY, 3

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_READ, AcademyBookshelf
	bg_event  1,  1, BGEVENT_READ, AcademyBookshelf
	bg_event  3,  0, BGEVENT_READ, AcademyBlackboard
	bg_event  4,  0, BGEVENT_READ, AcademyBlackboard

	def_object_events
	object_event  4,  2, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, AcademyEarl, EVENT_EARLS_ACADEMY_EARL
	object_event  2,  5, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, EarlsPokemonAcademyYoungster1Script, -1
	object_event  3, 11, SPRITE_GAMEBOY_KID, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, EarlsPokemonAcademyGameboyKid1Script, -1
	object_event  4, 11, SPRITE_GAMEBOY_KID, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, EarlsPokemonAcademyGameboyKid2Script, -1
	object_event  4,  7, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, EarlsPokemonAcademyYoungster2Script, -1
	object_event  2,  4, SPRITE_POKEDEX, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, AcademyNotebook, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
