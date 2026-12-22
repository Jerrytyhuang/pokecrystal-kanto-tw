	object_const_def
	const UNIONCAVE1F_POKEFAN_M1
	const UNIONCAVE1F_SUPER_NERD
	const UNIONCAVE1F_POKEFAN_M2
	const UNIONCAVE1F_FISHER1
	const UNIONCAVE1F_FISHER2
	const UNIONCAVE1F_POKE_BALL1
	const UNIONCAVE1F_POKE_BALL2
	const UNIONCAVE1F_POKE_BALL3
	const UNIONCAVE1F_POKE_BALL4

UnionCave1F_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerPokemaniacLarry:
	trainer POKEMANIAC, LARRY, EVENT_BEAT_POKEMANIAC_LARRY, PokemaniacLarrySeenText, PokemaniacLarryBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PokemaniacLarryAfterBattleText
	waitbutton
	closetext
	end

TrainerHikerRussell:
	trainer HIKER, RUSSELL, EVENT_BEAT_HIKER_RUSSELL, HikerRussellSeenText, HikerRussellBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext HikerRussellAfterBattleText
	waitbutton
	closetext
	end

TrainerHikerDaniel:
	trainer HIKER, DANIEL, EVENT_BEAT_HIKER_DANIEL, HikerDanielSeenText, HikerDanielBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext HikerDanielAfterBattleText
	waitbutton
	closetext
	end

TrainerFirebreatherBill:
	trainer FIREBREATHER, BILL, EVENT_BEAT_FIREBREATHER_BILL, FirebreatherBillSeenText, FirebreatherBillBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext FirebreatherBillAfterBattleText
	waitbutton
	closetext
	end

TrainerFirebreatherRay:
	trainer FIREBREATHER, RAY, EVENT_BEAT_FIREBREATHER_RAY, FirebreatherRaySeenText, FirebreatherRayBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext FirebreatherRayAfterBattleText
	waitbutton
	closetext
	end

UnionCave1FGreatBall:
	itemball GREAT_BALL

UnionCave1FXAttack:
	itemball X_ATTACK

UnionCave1FPotion:
	itemball POTION

UnionCave1FAwakening:
	itemball AWAKENING

UnionCave1FUnusedSign: ; unreferenced
	jumptext UnionCave1FUnusedSignText

HikerRussellSeenText:
	text "ヒワダタウンに"
	line "むかうのか？"
	cont "ここをぬけられるか"
	cont "わしの<POKEMON>で"
	cont "ためしてやろう！"
	para "勝負する資格が"
	line "あるかおれのポケモ"
	cont "ンで"
	cont "試してやるぜ！"
	done

HikerRussellBeatenText:
	text "ありゃりゃ<……>"
	done

HikerRussellAfterBattleText:
	text "おーしっ！"
	line "きめたっ！"
	para "わしの<POKEMON>が"
	line "強くなるまでここか"
	cont "らでないっ！"
	done

PokemaniacLarrySeenText:
	text "<POKEMON>探してに"
	line "し東きみも<POKEMON>"
	cont "さがしにきたの？"
	para "じゃあぼくの"
	line "コレクションのきょ"
	cont "うそう相手だな！"
	para "なら収集のライバル"
	line "<TM>わけだね！"
	done

PokemaniacLarryBeatenText:
	text "ああぼくの<POKEMON>"
	line "ちゃん<……>"
	done

PokemaniacLarryAfterBattleText:
	text "金曜日になるたびに"
	line "どうくつのおくか"
	cont "ら<POKEMON>のなきご"
	cont "えがきこえるんだ"
	done

HikerDanielSeenText:
	text "おっとびっくりどっ"
	line "きりこんなところに"
	cont "人がいるなんて！"
	para "こんな所に人が"
	line "いるとはな！"
	done

HikerDanielBeatenText:
	text "おっとびっくりどっ"
	line "きりこんなに強いひ"
	cont "とがいるなんて！"
	done

HikerDanielAfterBattleText:
	text "だまされたのか"
	line "うっかりヤドンの"
	cont "シッポか<TM>し"
	cont "ま<KOUGEKI>よなーんか"
	cont "ヤドンかわいそうだ"
	para "あの<POKEMON>が"
	line "かわいそうだよ。"
	done

FirebreatherBillSeenText:
	text "ズバットのちょうお"
	line "んぱでこんらんさせ"
	cont "られてばかりなんだ"
	cont "か頭にきたぞ！"
	para "ムカつくぜ！"
	done

FirebreatherBillBeatenText:
	text "もえつきた"
	done

FirebreatherBillAfterBattleText:
	text "しゅうまつになると"
	line "どうくつのおくから"
	cont "不思議ななきごえが"
	cont "きこえるぞ"
	done

FirebreatherRaySeenText:
	text "あかるければどう"
	line "くつこわくないつ"
	cont "よければ<POKEMON>"
	cont "こわくない"
	para "強ければ<POKEMON>も"
	line "こわくないんだ。"
	done

FirebreatherRayBeatenText:
	text "ふらーっしゅ！！"
	done

FirebreatherRayAfterBattleText:
	text "おれの<POKEMON>が"
	line "ほのおでてらしてる"
	cont "からこのどうくつは"
	cont "明るいんだぞ！"
	done

UnionCave1FUnusedSignText:
	text "つながりのどうくつ"
	done

UnionCave1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  5, 19, UNION_CAVE_B1F, 3
	warp_event  3, 33, UNION_CAVE_B1F, 4
	warp_event 17, 31, ROUTE_33, 1
	warp_event 17,  3, ROUTE_32, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  6, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 2, TrainerHikerDaniel, -1
	object_event  4, 21, SPRITE_SUPER_NERD, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerPokemaniacLarry, -1
	object_event 11,  8, SPRITE_POKEFAN_M, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 1, TrainerHikerRussell, -1
	object_event 15, 27, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 4, TrainerFirebreatherRay, -1
	object_event 14, 19, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 4, TrainerFirebreatherBill, -1
	object_event 17, 21, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, UnionCave1FGreatBall, EVENT_UNION_CAVE_1F_GREAT_BALL
	object_event  4,  2, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, UnionCave1FXAttack, EVENT_UNION_CAVE_1F_X_ATTACK
	object_event  4, 17, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, UnionCave1FPotion, EVENT_UNION_CAVE_1F_POTION
	object_event 12, 33, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, UnionCave1FAwakening, EVENT_UNION_CAVE_1F_AWAKENING
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
