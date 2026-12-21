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
	db "氷@"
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
	text "はじめ、ワタシ！"
	para "ポケモンすてき、"
	line "ハイ！"
	para "アナタをもっとよい"
	line "トレーナーに"
	cont "教える、ワタシ！"
	para "なに知りたいアナタ"
	line "？"
	cont "かちたいと"
	cont "おもってる？"
	done

AcademyEarlTeachHowToWinText:
	text "ヨシ！"
	line "教える、ワタシ！"
	para "戦うとき、"
	line "リストの一番上の"
	cont "ポケモンが先に出る"
	cont "！"
	para "順番を変えると"
	line "らくに勝てる、"
	cont "かも！"
	para "もっとききたい"
	line "かアナタ？"
	done

AcademyEarlTeachMoreText:
	text "では、じょうずな"
	line "ポケモンの育て方"
	cont "しりたいか？"
	done

AcademyEarlTeachHowToRaiseWellText:
	text "ヨシ！"
	line "教える、ワタシ！"
	para "ポケモンは"
	line "すこしでも戦えば"
	cont "経験値を"
	cont "もらえる！"
	para "リストの上には"
	line "弱いポケモンおく。"
	para "すぐこうたいする！"
	para "そうすれば弱い"
	line "ポケモンも"
	cont "つよくなる！"
	done

AcademyEarlNoMoreToTeachText:
	text "おお！かしこい"
	line "せいと、アナタ！"
	cont "もう教えること"
	cont "ない、ワタシ！"
	para "ポケモンを大切に"
	line "する、ゼッタイ！"
	done

EarlsPokemonAcademyYoungster1Text:
	text "先生のノートの"
	line "メモをとってるんだ"
	cont "。"
	para "黒板のことも"
	line "写さないとな。"
	done

EarlsPokemonAcademyGameboyKid1Text:
	text "一番強いポケモンを"
	line "となりの人に"
	cont "効果んしたんだ。"
	done

EarlsPokemonAcademyGameboyKid2Text:
	text "あれ？"
	line "もらったポケモンが"
	cont "道具を持ってる！"
	done

EarlsPokemonAcademyYoungster2Text:
	text "木の実を持たせると"
	line "戦いの最中に"
	cont "自分で回復するよ。"
	para "他にもいろいろ"
	line "持たせられるけど…"
	para "ノートを取るのは"
	line "大変だよ…"
	done

AcademyBlackboardText:
	text "黒板にポケモンの"
	line "状態異常について"
	cont "書いてある。"
	done

AcademyBlackboardText2: ; unreferenced
	text "どれを読む？"
	done

AcademyPoisonText:
	text "どく状態だと"
	line "どんどん体力が"
	cont "減っていく。"
	para "戦いの後も"
	line "消えないし"
	cont "歩くたびに"
	cont "体力が減る。"
	para "治すには"
	line "どくけしを使おう。"
	done

AcademyParalysisText:
	text "まひは素早さが下が"
	line "り"
	cont "動けないこともある"
	cont "。"
	para "戦いの後も消えない"
	line "。"
	cont "治すには"
	cont "まひなおしを使おう"
	cont "。"
	done

AcademySleepText:
	text "ねむっていると"
	line "ポケモンは"
	cont "動けない。"
	para "戦いの後も"
	line "起きたりしない。"
	cont "ねむけざましで"
	para "起こそう。"
	line "すぐに起きるぞ。"
	done

AcademyBurnText:
	text "やけどはどんどん"
	line "体力が減る。"
	para "こうげき力も下がる"
	line "ぞ。"
	para "戦いの後も"
	line "消えない。"
	para "治すには"
	line "やけどなおしだ。"
	done

AcademyFreezeText:
	text "氷状態になると"
	line "何もできない。"
	para "戦いの後も"
	line "こおったままだ。"
	para "氷なおしで"
	line "とかそう。"
	done

AcademyNotebookText:
	text "この子のノートだ…"
	line "のぞいてみよう。"
	para "モンスターボールで"
	line "ポケモンをつかまえ"
	cont "る。"
	para "手持ちは6ひきまで"
	line "持てる。"
	para "続きを読む？"
	done

AcademyNotebookText1:
	text "ボールを投げる前に"
	line "相手を弱らせる。"
	para "どくややけどなら"
	line "もっとつかまえ"
	cont "やすい。"
	para "続きを読む？"
	done

AcademyNotebookText2:
	text "相手をこんらん"
	line "させる技もある。"
	para "こんらんすると"
	line "自分をこうげきする"
	para "こともある。"
	line "戦いから出ると治る"
	cont "。"
	para "続きを読む？"
	done

AcademyNotebookText3:
	text "ポケモンをつかまえ"
	line "戦わせる人が"
	cont "ポケモントレーナー"
	cont "。"
	para "ジムに行って"
	line "他のトレーナーを"
	cont "たおすべき。"
	para "次のページは…"
	line "真っ白だ！"
	para "男の子:えへへ…"
	para "まだそこまで"
	line "書いてないんだ…"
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
