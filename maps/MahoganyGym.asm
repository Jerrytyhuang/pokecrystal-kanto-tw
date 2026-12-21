	object_const_def
	const MAHOGANYGYM_PRYCE
	const MAHOGANYGYM_BEAUTY1
	const MAHOGANYGYM_ROCKER1
	const MAHOGANYGYM_BEAUTY2
	const MAHOGANYGYM_ROCKER2
	const MAHOGANYGYM_ROCKER3
	const MAHOGANYGYM_GYM_GUIDE

MahoganyGym_MapScripts:
	def_scene_scripts

	def_callbacks

MahoganyGymPryceScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_PRYCE
	iftrue .FightDone
	writetext PryceText_Intro
	waitbutton
	closetext
	winlosstext PryceText_Impressed, 0
	loadtrainer PRYCE, PRYCE1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_PRYCE
	opentext
	writetext Text_ReceivedGlacierBadge
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_GLACIERBADGE
	readvar VAR_BADGES
	scall MahoganyGymActivateRockets
.FightDone:
	checkevent EVENT_GOT_TM16_ICY_WIND
	iftrue PryceScript_Defeat
	setevent EVENT_BEAT_SKIER_ROXANNE
	setevent EVENT_BEAT_SKIER_CLARISSA
	setevent EVENT_BEAT_BOARDER_RONALD
	setevent EVENT_BEAT_BOARDER_BRAD
	setevent EVENT_BEAT_BOARDER_DOUGLAS
	writetext PryceText_GlacierBadgeSpeech
	promptbutton
	verbosegiveitem TM_ICY_WIND
	iffalse MahoganyGym_NoRoomForIcyWind
	setevent EVENT_GOT_TM16_ICY_WIND
	writetext PryceText_IcyWindSpeech
	waitbutton
	closetext
	end

PryceScript_Defeat:
	writetext PryceText_CherishYourPokemon
	waitbutton
MahoganyGym_NoRoomForIcyWind:
	closetext
	end

MahoganyGymActivateRockets:
	ifequal 7, .RadioTowerRockets
	ifequal 6, .GoldenrodRockets
	end

.GoldenrodRockets:
	jumpstd GoldenrodRocketsScript

.RadioTowerRockets:
	jumpstd RadioTowerRocketsScript

TrainerSkierRoxanne:
	trainer SKIER, ROXANNE, EVENT_BEAT_SKIER_ROXANNE, SkierRoxanneSeenText, SkierRoxanneBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SkierRoxanneAfterBattleText
	waitbutton
	closetext
	end

TrainerSkierClarissa:
	trainer SKIER, CLARISSA, EVENT_BEAT_SKIER_CLARISSA, SkierClarissaSeenText, SkierClarissaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SkierClarissaAfterBattleText
	waitbutton
	closetext
	end

TrainerBoarderRonald:
	trainer BOARDER, RONALD, EVENT_BEAT_BOARDER_RONALD, BoarderRonaldSeenText, BoarderRonaldBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BoarderRonaldAfterBattleText
	waitbutton
	closetext
	end

TrainerBoarderBrad:
	trainer BOARDER, BRAD, EVENT_BEAT_BOARDER_BRAD, BoarderBradSeenText, BoarderBradBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BoarderBradAfterBattleText
	waitbutton
	closetext
	end

TrainerBoarderDouglas:
	trainer BOARDER, DOUGLAS, EVENT_BEAT_BOARDER_DOUGLAS, BoarderDouglasSeenText, BoarderDouglasBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BoarderDouglasAfterBattleText
	waitbutton
	closetext
	end

MahoganyGymGuideScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_PRYCE
	iftrue .MahoganyGymGuideWinScript
	writetext MahoganyGymGuideText
	waitbutton
	closetext
	end

.MahoganyGymGuideWinScript:
	writetext MahoganyGymGuideWinText
	waitbutton
	closetext
	end

MahoganyGymStatue:
	checkflag ENGINE_GLACIERBADGE
	iftrue .Beaten
	jumpstd GymStatue1Script
.Beaten:
	gettrainername STRING_BUFFER_4, PRYCE, PRYCE1
	jumpstd GymStatue2Script

PryceText_Intro:
	text "ポケモンは"
	line "われわれと"
	cont "おなじように"
	cont "いろいろけいけんす"
	cont "る。"

	para "わしも これまでに"
	line "おおくの"
	cont "くるしみを"

	para "せんぱい と して"
	line "その いみを"
	cont "教えて やろう。"

	para "きみがうまれるまえ"
	line "から"
	cont "わしは ポケモンと"
	cont "ともに あった。"

	para "かんたんには"
	line "まけんぞ"

	para "ふゆの ヤナギ、"
	line "力を みせよう！"
	done

PryceText_Impressed:
	text "ほう、その"
	line "じつりょく"
	cont "みごと じゃ。"

	para "その 強い いしなら"
	line "きみは きっと"

	para "じんせいのどんなか"
	line "べも"
	cont "のりこえられるだろ"
	cont "う。"

	para "バッジを"
	line "うけとれ！"
	done

Text_ReceivedGlacierBadge:
	text "<PLAYER>は"
	line "アイスバッジをもら"
	cont "った"
	done

PryceText_GlacierBadgeSpeech:
	text "その バッジは"
	line "とくこう と"
	cont "とくぼうを"
	cont "たかめる ぞ。"

	para "さらに うずしお を"
	line "つ変えるようになる"
	cont "ぞ。"

	para "これも うけとれ…"
	line "おくりもの じゃ！"
	done

PryceText_IcyWindSpeech:
	text "その わざマシンは"
	line "こごえるかぜ"
	cont "じゃ。"

	para "ダメージと ともに"
	line "すばやさを"
	cont "さげるぞ。"

	para "ふゆの きびしさを"
	line "あらわす"
	cont "わざじゃ。"
	done

PryceText_CherishYourPokemon:
	text "氷が とければ"
	line "はるが くる。"

	para "きみと ポケモンの"
	line "みらいは まだまだ"
	cont "ながい。"

	para "いっしょの 時間を"
	line "大事に せいよ！"
	done

BoarderRonaldSeenText:
	text "氷づけ に して"
	line "なにも できないよ"
	cont "うに"
	cont "して やるぞ！"
	done

BoarderRonaldBeatenText:
	text "くそっ、なにも"
	line "できねえ…"
	done

BoarderRonaldAfterBattleText:
	text "こおって いても"
	line "だせる わざが"
	cont "ある はずだ。"
	done

BoarderBradSeenText:
	text "この ジムの ゆかは"
	line "よく すべる ぞ。"

	para "楽しい だろ？"

	para "でも あそびで"
	line "やってるわけじゃな"
	cont "い！"
	done

BoarderBradBeatenText:
	text "ほんきなのが"
	line "わかった か？"
	done

BoarderBradAfterBattleText:
	text "いい ジムだよな。"
	line "ポケモンと"
	cont "すべるのが"
	cont "すき なんだ！"
	done

BoarderDouglasSeenText:
	text "ヤナギの秘密しって"
	line "る"
	done

BoarderDouglasBeatenText:
	text "よし、教えてやるよ"
	line "ヤナギの"
	cont "秘密をな。"
	done

BoarderDouglasAfterBattleText:
	text "ヤナギのつよさの秘"
	line "密"

	para "毎日たきにうたれて"
	line "心と 体を"
	cont "きたえて"
	cont "いるのさ。"
	done

SkierRoxanneSeenText:
	text "ヤナギに あうには"
	line "すべるまえに 頭を"
	cont "つかわないと な。"
	done

SkierRoxanneBeatenText:
	text "すべる うでは"
	line "まけない ぜ！"
	done

SkierRoxanneAfterBattleText:
	text "せいかくにすべらな"
	line "いと"
	cont "この ジムでは"
	cont "すすめない ぞ。"
	done

SkierClarissaSeenText:
	text "ぼくの ターンをみ"
	line "ろ！"
	done

SkierClarissaBeatenText:
	text "うわっ！ すべって"
	line "ころんだ ぜ！"
	done

SkierClarissaAfterBattleText:
	text "じまん しなければ"
	line "よかった な…"
	done

MahoganyGymGuideText:
	text "ヤナギは 50ねんの"
	line "ベテラントレーナー"
	cont "だ。"

	para "氷 タイプの わざで"
	line "相手をこおらせるの"
	cont "が"
	cont "とくい らしい。"

	para "あつい とうしで"
	line "とかして やれ！"
	done

MahoganyGymGuideWinText:
	text "ヤナギも すごいが"
	line "きみは もっとすご"
	cont "い！"

	para "せだいを こえた"
	line "あつい 勝負だ！"
	done

MahoganyGym_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 17, MAHOGANY_TOWN, 3
	warp_event  5, 17, MAHOGANY_TOWN, 3

	def_coord_events

	def_bg_events
	bg_event  3, 15, BGEVENT_READ, MahoganyGymStatue
	bg_event  6, 15, BGEVENT_READ, MahoganyGymStatue

	def_object_events
	object_event  5,  3, SPRITE_PRYCE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, MahoganyGymPryceScript, -1
	object_event  4,  6, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerSkierRoxanne, -1
	object_event  0, 17, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerBoarderRonald, -1
	object_event  9, 17, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerSkierClarissa, -1
	object_event  5,  9, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerBoarderBrad, -1
	object_event  2,  4, SPRITE_ROCKER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerBoarderDouglas, -1
	object_event  7, 15, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, MahoganyGymGuideScript, -1
