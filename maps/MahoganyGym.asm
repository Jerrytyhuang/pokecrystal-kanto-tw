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
	text "ポケモンも ひとも"
	line "いきていると いろいろ ある"

	para "わたしも いろいろ"
	line "つらいことを あじわった"

	para "じんせいの せんぱい として"
	line "それを おしえて やろう"

	para "きみが うまれるまえから"
	line "ポケモンと いっしょに いる"
	cont "おいそれと まけたりは せん"

	para "ふゆの ヤナギと よばれる"
	line "その じつりょく みせてやろうかの"
	done

PryceText_Impressed:
	text "うんうん"
	line "みごとな たたかいっぷり"

	para "その つよい きもちが あれば"
	line "なにが あっても"
	cont "のりこえて いけるだろうよ"

	para "うむ！"
	line "この バッジを もっていきなさい"
	done

Text_ReceivedGlacierBadge:
	text "<PLAYER>は ヤナギから"
	line "アイスバッジを もらった！"
	done

PryceText_GlacierBadgeSpeech:
	text "それを もっておると"
	line "とくしゅのうりょくが たかくなる"

	para "それから"
	line "あれくるう うずの うえを すすめる"
	cont "うずしお なる わざも つかえる"

	para "それから こいつは"
	line "わしからの せんべつ だよ"
	done

PryceText_IcyWindSpeech:
	text "そいつは こごえるかぜ"

	para "ダメージを あたえつつ"
	line "すばやさを さげる<……>"

	para "まさに ふゆの きびしさを"
	line "かんじさせる わざ よ"
	done

PryceText_CherishYourPokemon:
	text "こおりと ゆきが とければ<……>"
	line "はるに なる"

	para "きみは これから ながいじかん"
	line "ポケモンと いっしょに いられる"
	cont "それを たいせつ にな"
	done

BoarderRonaldSeenText:
	text "きみの ポケモン こおらせて"
	line "なにも できなく してやるぜ！"
	done

BoarderRonaldBeatenText:
	text "こっちが なにも できなかったか"
	done

BoarderRonaldAfterBattleText:
	text "そういえば<……> こおらされても"
	line "つかえる わざも あるらしいな"
	done

BoarderBradSeenText:
	text "この チョウジジムは"
	line "つるつる すべって たのしいだろ？"

	para "だからって オレたち"
	line "あそんでるわけじゃ ないぜ！"
	done

BoarderBradBeatenText:
	text "すこしは オレたちの ほんき"
	line "わかってくれたか？"
	done

BoarderBradAfterBattleText:
	text "この ジムは いいぜ"
	line "いつだって ポケモンと いっしょに"
	cont "すべって いられるもんな！"
	done

BoarderDouglasSeenText:
	text "おれは ヤナギさんの つよさ"
	line "その ひみつを しっているぜ！"
	done

BoarderDouglasBeatenText:
	text "しょうがない"
	line "ひみつを おしえて やろう"
	done

BoarderDouglasAfterBattleText:
	text "ヤナギさんが つよい りゆう<……>"

	para "それは まいにち"
	line "つめたい たきに うたれて"
	cont "みも こころも きたえてるからだ！"
	done

SkierRoxanneSeenText:
	text "ジムりーダーの ヤナギさんに"
	line "あいたいなら かんがえて"
	cont "すべる ひつようが あるわよ！"
	done

SkierRoxanneBeatenText:
	text "もおー"
	line "スキーだったら まけてないのに<……>"
	done

SkierRoxanneAfterBattleText:
	text "きちんと すべらないと"
	line "いきたいところへ いけないのが"
	cont "このジムの だいごみ なのよね"
	done

SkierClarissaSeenText:
	text "みてよ！ かれいな シュプール！！"
	done

SkierClarissaBeatenText:
	text "いやん！"
	line "びっくりして しりもち ついちゃった"
	done

SkierClarissaAfterBattleText:
	text "ポケモンしょうぶ なのに"
	line "スキーのうでまえ じまん しちゃった"
	done

MahoganyGymGuideText:
	text "ヤナギさんは ポケモンと ５０ねんも"
	line "つきあっている つわもの！"

	para "こおりタイプの わざで"
	line "あいての ポケモンを"
	cont "こおらせるのが とくい という！"

	para "だったら こっちは"
	line "もえる じょうねつで とかしてやれ！"
	done

MahoganyGymGuideWinText:
	text "ヤナギさんも すごいが"
	line "かった おまえも すごかったぞ！"

	para "ねんれいを こえた"
	line "あつい バトル だったぜ！"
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
