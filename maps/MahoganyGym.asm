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
	text "ポケモンは われわれと"
	line "おなじように"
	cont "いろいろけいけんする。"

	para "わしも これまでに"
	line "おおくの くるしみを"

	para "せんぱい と して"
	line "その いみを"
	cont "おしえて やろう。"

	para "きみがうまれるまえから"
	line "わしは ポケモンと"
	cont "ともに あった。"

	para "かんたんには まけんぞ"

	para "ふゆの ヤナギ、"
	line "ちからを みせよう！"
	done

PryceText_Impressed:
	text "ほう、その じつりょく"
	line "みごと じゃ。"

	para "その つよい いしなら"
	line "きみは きっと"

	para "じんせいのどんなかべも"
	line "のりこえられるだろう。"

	para "バッジを うけとれ！"
	done

Text_ReceivedGlacierBadge:
	text "<PLAYER>は"
	line "アイスバッジをもらった"
	done

PryceText_GlacierBadgeSpeech:
	text "その バッジは"
	line "とくこう と とくぼうを"
	cont "たかめる ぞ。"

	para "さらに うずしお を"
	line "つかえるようになるぞ。"

	para "これも うけとれ…"
	line "おくりもの じゃ！"
	done

PryceText_IcyWindSpeech:
	text "その わざマシンは"
	line "こごえるかぜ じゃ。"

	para "ダメージと ともに"
	line "すばやさを さげるぞ。"

	para "ふゆの きびしさを"
	line "あらわす わざじゃ。"
	done

PryceText_CherishYourPokemon:
	text "こおりが とければ"
	line "はるが くる。"

	para "きみと ポケモンの"
	line "みらいは まだまだ"
	cont "ながい。"

	para "いっしょの じかんを"
	line "だいじに せいよ！"
	done

BoarderRonaldSeenText:
	text "こおりづけ に して"
	line "なにも できないように"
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

	para "たのしい だろ？"

	para "でも あそびで"
	line "やってるわけじゃない！"
	done

BoarderBradBeatenText:
	text "ほんきなのが"
	line "わかった か？"
	done

BoarderBradAfterBattleText:
	text "いい ジムだよな。"
	line "ポケモンと すべるのが"
	cont "すき なんだ！"
	done

BoarderDouglasSeenText:
	text "ヤナギのひみつしってる"
	done

BoarderDouglasBeatenText:
	text "よし、おしえてやるよ"
	line "ヤナギの ひみつをな。"
	done

BoarderDouglasAfterBattleText:
	text "ヤナギのつよさのひみつ"

	para "まいにちたきにうたれて"
	line "こころと からだを"
	cont "きたえて いるのさ。"
	done

SkierRoxanneSeenText:
	text "ヤナギに あうには"
	line "すべるまえに あたまを"
	cont "つかわないと な。"
	done

SkierRoxanneBeatenText:
	text "すべる うでは"
	line "まけない ぜ！"
	done

SkierRoxanneAfterBattleText:
	text "せいかくにすべらないと"
	line "この ジムでは"
	cont "すすめない ぞ。"
	done

SkierClarissaSeenText:
	text "ぼくの ターンをみろ！"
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
	line "ベテラントレーナーだ。"

	para "こおり タイプの わざで"
	line "あいてをこおらせるのが"
	cont "とくい らしい。"

	para "あつい とうしで"
	line "とかして やれ！"
	done

MahoganyGymGuideWinText:
	text "ヤナギも すごいが"
	line "きみは もっとすごい！"

	para "せだいを こえた"
	line "あつい しょうぶだ！"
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
