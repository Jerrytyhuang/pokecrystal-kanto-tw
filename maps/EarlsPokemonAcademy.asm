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
	text "はじめ ワタシ！"
	para "ポケモンすてき "
	line "ハイ！"
	para "アナタをもっとよい"
	line "トレーナーに"
	cont "おしえる ワタシ！"
	para "なにしりたいアナタ？"
	line "かちたいと"
	cont "おもってる？"
	done

AcademyEarlTeachHowToWinText:
	text "ヨシ！"
	line "おしえる ワタシ！"
	para "たたかうとき "
	line "リストのいちばんうえの"
	cont "ポケモンがさきにでる！"
	para "じゅんばんをかえると"
	line "らくにかてる "
	cont "かも！"
	para "もっとききたい"
	line "かアナタ？"
	done

AcademyEarlTeachMoreText:
	text "では じょうずな"
	line "ポケモンのそだてかた"
	cont "しりたいか？"
	done

AcademyEarlTeachHowToRaiseWellText:
	text "ヨシ！"
	line "おしえる ワタシ！"
	para "ポケモンは"
	line "すこしでもたたかえば"
	cont "けいけんちを"
	cont "もらえる！"
	para "リストのうえには"
	line "よわいポケモンおく。"
	para "すぐこうたいする！"
	para "そうすればよわい"
	line "ポケモンも"
	cont "つよくなる！"
	done

AcademyEarlNoMoreToTeachText:
	text "おお！かしこい"
	line "せいと アナタ！"
	cont "もうおしえること"
	cont "ない ワタシ！"
	para "ポケモンをたいせつに"
	line "する ゼッタイ！"
	done

EarlsPokemonAcademyYoungster1Text:
	text "せんせいのノートの"
	line "メモをとってるんだ。"
	para "こくばんのことも"
	line "うつさないとな。"
	done

EarlsPokemonAcademyGameboyKid1Text:
	text "いちばんつよいポケモンを"
	line "となりのひとに"
	cont "こうかんしたんだ。"
	done

EarlsPokemonAcademyGameboyKid2Text:
	text "あれ？"
	line "もらったポケモンが"
	cont "どうぐをもってる！"
	done

EarlsPokemonAcademyYoungster2Text:
	text "きのみを もたせると"
	line "たたかいのさいちゅうに"
	cont "じぶんでかいふくするよ。"
	para "ほかにもいろ"
	line "もたせられるけど…"
	para "ノートをとるのは"
	line "たいへんだよ…"
	done

AcademyBlackboardText:
	text "こくばんにポケモンの"
	line "じょうたいいじょうについて"
	cont "かいてある。"
	done

AcademyBlackboardText2: ; unreferenced
	text "どれをよむ？"
	done

AcademyPoisonText:
	text "どくじょうたいだと"
	line "どんどんたいりょくが"
	cont "へっていく。"
	para "たたかいのあとも"
	line "きえないし"
	cont "あるくたびに"
	cont "たいりょくがへる。"
	para "なおすには"
	line "どくけしをつかおう。"
	done

AcademyParalysisText:
	text "まひはすばやさがさがり"
	line "うごけないこともある。"
	para "たたかいのあともきえない。"
	line "なおすには"
	cont "まひなおしをつかおう。"
	done

AcademySleepText:
	text "ねむっていると"
	line "ポケモンは"
	cont "うごけない。"
	para "たたかいのあとも"
	line "おきたりしない。"
	cont "ねむけざましで"
	para "おこそう。"
	line "すぐにおきるぞ。"
	done

AcademyBurnText:
	text "やけどはどんどん"
	line "たいりょくがへる。"
	para "こうげきりょくもさがるぞ。"
	para "たたかいのあとも"
	line "きえない。"
	para "なおすには"
	line "やけどなおしだ。"
	done

AcademyFreezeText:
	text "こおりじょうたいになると"
	line "なんもできない。"
	para "たたかいのあとも"
	line "こおったままだ。"
	para "こおりなおしで"
	line "とかそう。"
	done

AcademyNotebookText:
	text "このこのノートだ…"
	line "のぞいてみよう。"
	para "モンスターボールで"
	line "ポケモンをつかまえる。"
	para "てもちは6ひきまで"
	line "もてる。"
	para "つづきをよむ？"
	done

AcademyNotebookText1:
	text "ボールをなげるまえに"
	line "あいてをよわらせる。"
	para "どくややけどなら"
	line "もっとつかまえ"
	cont "やすい。"
	para "つづきをよむ？"
	done

AcademyNotebookText2:
	text "あいてをこんらん"
	line "させるわざもある。"
	para "こんらんすると"
	line "じぶんをこうげきする"
	para "こともある。"
	line "たたかいからでるとなおる。"
	para "つづきをよむ？"
	done

AcademyNotebookText3:
	text "ポケモンをつかまえ"
	line "たたかわせるひとが"
	cont "ポケモントレーナー。"
	para "ジムにいって"
	line "ほかのトレーナーを"
	cont "たおすべき。"
	para "つぎのページは…"
	line "まっしろだ！"
	para "おとこのこ：えへへ…"
	para "まだそこまで"
	line "かいてないんだ…"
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
