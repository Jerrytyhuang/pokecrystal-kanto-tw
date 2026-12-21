	object_const_def
	const CELADONGYM_ERIKA
	const CELADONGYM_LASS1
	const CELADONGYM_LASS2
	const CELADONGYM_BEAUTY
	const CELADONGYM_TWIN1
	const CELADONGYM_TWIN2

CeladonGym_MapScripts:
	def_scene_scripts

	def_callbacks

CeladonGymErikaScript:
	faceplayer
	opentext
	checkflag ENGINE_RAINBOWBADGE
	iftrue .FightDone
	writetext ErikaBeforeBattleText
	waitbutton
	closetext
	winlosstext ErikaBeatenText, 0
	loadtrainer ERIKA, ERIKA1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_ERIKA
	setevent EVENT_BEAT_LASS_MICHELLE
	setevent EVENT_BEAT_PICNICKER_TANYA
	setevent EVENT_BEAT_BEAUTY_JULIA
	setevent EVENT_BEAT_TWINS_JO_AND_ZOE
	opentext
	writetext PlayerReceivedRainbowBadgeText
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_RAINBOWBADGE
.FightDone:
	checkevent EVENT_GOT_TM19_GIGA_DRAIN
	iftrue .GotGigaDrain
	writetext ErikaExplainTMText
	promptbutton
	verbosegiveitem TM_GIGA_DRAIN
	iffalse .GotGigaDrain
	setevent EVENT_GOT_TM19_GIGA_DRAIN
.GotGigaDrain:
	writetext ErikaAfterBattleText
	waitbutton
	closetext
	end

TrainerLassMichelle:
	trainer LASS, MICHELLE, EVENT_BEAT_LASS_MICHELLE, LassMichelleSeenText, LassMichelleBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext LassMichelleAfterBattleText
	waitbutton
	closetext
	end

TrainerPicnickerTanya:
	trainer PICNICKER, TANYA, EVENT_BEAT_PICNICKER_TANYA, PicnickerTanyaSeenText, PicnickerTanyaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PicnickerTanyaAfterBattleText
	waitbutton
	closetext
	end

TrainerBeautyJulia:
	trainer BEAUTY, JULIA, EVENT_BEAT_BEAUTY_JULIA, BeautyJuliaSeenText, BeautyJuliaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BeautyJuliaAfterBattleText
	waitbutton
	closetext
	end

TrainerTwinsJoAndZoe1:
	trainer TWINS, JOANDZOE1, EVENT_BEAT_TWINS_JO_AND_ZOE, TwinsJoAndZoe1SeenText, TwinsJoAndZoe1BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext TwinsJoAndZoe1AfterBattleText
	waitbutton
	closetext
	end

TrainerTwinsJoAndZoe2:
	trainer TWINS, JOANDZOE2, EVENT_BEAT_TWINS_JO_AND_ZOE, TwinsJoAndZoe2SeenText, TwinsJoAndZoe2BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext TwinsJoAndZoe2AfterBattleText
	waitbutton
	closetext
	end

CeladonGymStatue:
	checkflag ENGINE_RAINBOWBADGE
	iftrue .Beaten
	jumpstd GymStatue1Script
.Beaten:
	gettrainername STRING_BUFFER_4, ERIKA, ERIKA1
	jumpstd GymStatue2Script

ErikaBeforeBattleText:
	text "エリカ:こんにちは"
	line "…"
	cont "いいお天気ですね、"

	para "気持ちよくて…"
	line "ねむくなりますね…"

	para "私はエリカ、"
	line "タマムシジムの"
	cont "リーダーです。"

	para "…あら？ジョウトか"
	line "ら"
	cont "いらっしゃったの？"
	cont "めずらしいですね…"

	para "あら、ごめんなさい"
	line "。"
	cont "ちょうせんにいらし"
	cont "たのに"
	cont "気づきませんでした"
	cont "。"

	para "でも、私も負けませ"
	line "ん"
	cont "わよ。"
	done

ErikaBeatenText:
	text "エリカ:あらあ！"
	line "負けましたわ…"

	para "本当に強いですね…"

	para "レインボーバッジを"
	line "差し上げますね…"
	done

PlayerReceivedRainbowBadgeText:
	text "<PLAYER>は"
	line "レインボーバッジ入"
	cont "手"
	done

ErikaExplainTMText:
	text "エリカ:楽しい"
	line "試合でしたわ。"

	para "私もしげきを受けま"
	line "した"
	cont "このわざマシンを"
	cont "どうぞ。"

	para "ギガドレインです。"

	para "あたえたダメージの"
	line "半分を吸い取って"
	cont "ポケモンの体力を"
	cont "回復する技です。"

	para "よろしければ"
	line "使ってくださいね…"
	done

ErikaAfterBattleText:
	text "エリカ:負けるのは"
	line "くやしいですね…"

	para "でもこんなに強い"
	line "トレーナーがいると"

	para "私も強くなろうと"
	line "思えますわ…"
	done

LassMichelleSeenText:
	text "女の子だけのジムは"
	line "めずらしいですか？"
	done

LassMichelleBeatenText:
	text "もう、いやだわ！"
	done

LassMichelleAfterBattleText:
	text "ちょっと油断"
	line "しただけですわ！"
	done

PicnickerTanyaSeenText:
	text "あら、勝負ですか？"
	line "ちょっとこわいけど"
	cont "いいですよ！"
	done

PicnickerTanyaBeatenText:
	text "あら、もう終わり？"
	done

PicnickerTanyaAfterBattleText:
	text "まあ、バッジが"
	line "たくさん！どうりで"
	cont "勝てないわけですわ"
	cont "！"
	done

BeautyJuliaSeenText:
	text "今、花を見てました"
	line "？"
	cont "それとも私？"
	done

BeautyJuliaBeatenText:
	text "もう、いやだわ！"
	done

BeautyJuliaAfterBattleText:
	text "どうすればエリカ様"
	line "みたいに上品な"
	cont "女性になれるかしら"
	cont "？"
	done

TwinsJoAndZoe1SeenText:
	text "エリカ様に習った"
	line "ポケモンの技を"
	done

TwinsJoAndZoe1BeatenText:
	text "ああ…負けたわ…"
	done

TwinsJoAndZoe1AfterBattleText:
	text "エリカ様があだを"
	line "討ってくださるわ！"
	done

TwinsJoAndZoe2SeenText:
	text "私たちはエリカ様を"
	line "お守りしますの！"
	done

TwinsJoAndZoe2BeatenText:
	text "勝てませんでした…"
	done

TwinsJoAndZoe2AfterBattleText:
	text "エリカ様は私たちよ"
	line "り"
	cont "ずっとお強いのよ！"
	done

CeladonGym_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 17, CELADON_CITY, 8
	warp_event  5, 17, CELADON_CITY, 8

	def_coord_events

	def_bg_events
	bg_event  3, 15, BGEVENT_READ, CeladonGymStatue
	bg_event  6, 15, BGEVENT_READ, CeladonGymStatue

	def_object_events
	object_event  5,  3, SPRITE_ERIKA, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, CeladonGymErikaScript, -1
	object_event  7,  8, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 2, TrainerLassMichelle, -1
	object_event  2,  8, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 2, TrainerPicnickerTanya, -1
	object_event  3,  5, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 2, TrainerBeautyJulia, -1
	object_event  4, 10, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerTwinsJoAndZoe1, -1
	object_event  5, 10, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerTwinsJoAndZoe2, -1
