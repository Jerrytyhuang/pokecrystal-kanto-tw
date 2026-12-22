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
	text "<POKEMON>も人も"
	line "いき<WATASHI>といろい"
	cont "ろある"

	para "私もいろいろつらい"
	line "ことをあじわ<KOUGEKI>"

	para "じんせいのせん"
	line "ぱいとしてそれを"
	cont "教えてやろう"

	para "きみがうまれるまえ"
	line "から<POKEMON>といっ"
	cont "しょにいるおいそれ"
	cont "と負けたりはせん"

	para "ふゆのヤナギと"
	line "よばれるその実力見"
	cont "せてやろうかの"

	para "ふゆの ヤナギ、"
	line "力を みせよう！"
	done

PryceText_Impressed:
	text "うんうんみごとなた"
	line "高いっぷり"

	para "その強い気持ちがあ"
	line "ればなにがあ<TM>も"
	cont "のりこえていけるだ"
	cont "ろうよ"

	para "うむ！このバッジを"
	line "持<TM>いきなさい"

	para "バッジを"
	line "うけとれ！"
	done

Text_ReceivedGlacierBadge:
	text "<PLAYER>はヤナギ"
	line "からアイスバッジを"
	cont "もら<KOUGEKI>！"
	done

PryceText_GlacierBadgeSpeech:
	text "それを持<TM>おると"
	line "とくしゅ能力がたか"
	cont "くなる"

	para "それからあれくるう"
	line "うずの上をすすめる"
	cont "うずしおなるわざも"
	cont "つかえる"

	para "それからこいつは"
	line "わしからのせんべ"
	cont "つだよ"
	done

PryceText_IcyWindSpeech:
	text "そいつはこごえ"
	line "るかぜ"

	para "ダメージをあた"
	line "えつつ素早さを"
	cont "さげる<……>"

	para "まさにふゆのきび"
	line "しさをかんじさせる"
	cont "わざよ"
	done

PryceText_CherishYourPokemon:
	text "こおりとゆきがとけ"
	line "れば<……>はるになる"

	para "きみはこれから"
	line "長い時間<POKEMON>と"
	cont "いっしょにいられる"
	cont "それを大切にな"

	para "いっしょの 時間を"
	line "大事に せいよ！"
	done

BoarderRonaldSeenText:
	text "きみの<POKEMON>"
	line "こおらせてなにもで"
	cont "きなくしてやるぜ！"
	done

BoarderRonaldBeatenText:
	text "こっちがなにもで"
	line "きなか<KOUGEKI>か"
	done

BoarderRonaldAfterBattleText:
	text "そういえば<……>こお"
	line "らされてもつかえる"
	cont "わざもあるらしいな"
	done

BoarderBradSeenText:
	text "このチョウジジムは"
	line "つるつるすべ<TM>"
	cont "楽しいだろ？"

	para "だから<TM>オレたち"
	line "遊んでるわけじゃな"
	cont "いぜ！"

	para "でも あそびで"
	line "や<TM>るわけじゃな"
	cont "い！"
	done

BoarderBradBeatenText:
	text "すこしはオレたちの"
	line "ほんきわか<TM>くれ"
	cont "たか？"
	done

BoarderBradAfterBattleText:
	text "このジムはいいぜい"
	line "つだ<TM><POKEMON>と"
	cont "いっしょにすべ<TM>"
	cont "いられるもんな！"
	done

BoarderDouglasSeenText:
	text "おれはヤナギさんの"
	line "強さその秘密を"
	cont "知っ<WATASHI>ぜ！"
	done

BoarderDouglasBeatenText:
	text "しょうがない秘密を"
	line "教えてやろう"
	done

BoarderDouglasAfterBattleText:
	text "ヤナギさんが強い"
	line "理由<……>"

	para "それは毎日冷たい"
	line "たきにうたれてみも"
	cont "心もきたえてるか"
	cont "らだ！"
	done

SkierRoxanneSeenText:
	text "ジムりーダーの"
	line "ヤナギさんにあいた"
	cont "いなら考えてすべる"
	cont "必要があるわよ！"
	done

SkierRoxanneBeatenText:
	text "もおースキーだ<KOUGEKI>"
	line "ら負けてないの"
	cont "に<……>"
	done

SkierRoxanneAfterBattleText:
	text "きちんとすべらない"
	line "といきたいところへ"
	cont "いけないのがこの"
	cont "ジムのだいごみな"
	cont "のよね"
	done

SkierClarissaSeenText:
	text "見てよ！かれいな"
	line "シュプール！！"
	done

SkierClarissaBeatenText:
	text "いやん！びっくり"
	line "してしりもちつい"
	cont "ちゃ<KOUGEKI>"
	done

SkierClarissaAfterBattleText:
	text "<POKEMON>勝負なのに"
	line "スキーのうでまえじ"
	cont "まんしちゃ<KOUGEKI>"
	done

MahoganyGymGuideText:
	text "ヤナギさんは"
	line "<POKEMON>と50ねんも"
	cont "つきあっ<WATASHI>つわ"
	cont "もの！"

	para "こおりタイプのわざ"
	line "で相手の<POKEMON>を"
	cont "こおらせるのがと"
	cont "くいという！"

	para "だ<KOUGEKI>らこっちはも"
	line "えるじょうねつでと"
	cont "かしてやれ！"
	done

MahoganyGymGuideWinText:
	text "ヤナギさんもすご"
	line "いがか<KOUGEKI>おまえも"
	cont "すごか<KOUGEKI>ぞ！"

	para "ねんれいをこえ"
	line "たあついバトル"
	cont "だ<KOUGEKI>ぜ！"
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
