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
	text "エりカ「は"
	line "あーい<……>よいお"
	cont "天気ですね<……>つい"
	cont "ウトウトねむ<TM>し"
	cont "まいそうだわ<……>"

	para "わたくし"
	line "タマムシジムのエり"
	cont "カともうします"

	para "<……><……>まあ！"
	line "ジョウトからは"
	cont "るばると"

	para "<……>えっしあいのも"
	line "うしこみですの？"

	para "そんな<……>わたくし"
	line "まけませんわよ"

	para "でも、私も負けませ"
	line "ん"
	cont "わよ。"
	done

ErikaBeatenText:
	text "エりカ「<……>！"
	line "まいりましたわ"

	para "お強いですのね<……>"

	para "この"
	line "レインボーバッジ"
	cont "さしあげますわ"
	done

PlayerReceivedRainbowBadgeText:
	text "<PLAYER>は"
	line "レインボーバッジを"
	cont "もら<KOUGEKI>！"
	done

ErikaExplainTMText:
	text "エりカ「素晴らし"
	line "いしあいでしたわ"
	cont "わたくしかんどう"
	cont "いたしましたこの"
	cont "わざマシンをさしあ"
	cont "げますわ"

	para "ギガドレインと"
	line "い<TM>あたえた"
	cont "ダメージのは"
	cont "んぶんが<POKEMON>の"
	cont "えいようになる"
	cont "素晴らしいわざです"

	para "よろしか<KOUGEKI>らおつ"
	line "かいにな<TM>"

	para "あたえたダメージの"
	line "半分を吸い取<TM>"
	cont "<POKEMON>の体力を"
	cont "回復する技です。"

	para "よろしければ"
	line "使<TM>くださいね…"
	done

ErikaAfterBattleText:
	text "エりカ「負けると"
	line "いうのはくやしいも"
	cont "のですね<……>"

	para "しかし強いかたがい"
	line "らっしゃることはは"
	cont "げみにもなりますわ"

	para "私も強くなろうと"
	line "思えますわ…"
	done

LassMichelleSeenText:
	text "あらなにかしら？"
	line "女の子ばかりの"
	cont "ジムがそんなに"
	cont "めずらしい？"
	done

LassMichelleBeatenText:
	text "ああんくやしい！"
	done

LassMichelleAfterBattleText:
	text "ちょっとゆだんした"
	line "だけよ！"
	done

PicnickerTanyaSeenText:
	text "えーっ<POKEMON>"
	line "勝負なの？どきどき"
	cont "するけどや<TM>みよ"
	cont "うかな"
	done

PicnickerTanyaBeatenText:
	text "えーっウソでしょー"
	done

PicnickerTanyaAfterBattleText:
	text "えーっそんなに"
	line "バッジ持<TM>るの"
	cont "だ<KOUGEKI>らかてな"
	cont "いよお"
	done

BeautyJuliaSeenText:
	text "あら？おはなと"
	line "私どっちにみと"
	cont "れたの？"
	done

BeautyJuliaBeatenText:
	text "やあねえもう！"
	done

BeautyJuliaAfterBattleText:
	text "どうしたらエりカ"
	line "さんみたいにおしと"
	cont "やかになれるのか"
	cont "しら？"
	done

TwinsJoAndZoe1SeenText:
	text "エりカおねえちゃ"
	line "んにおそわ<KOUGEKI>"
	cont "<POKEMON>のわざ"
	cont "見せるでしゅ！"
	done

TwinsJoAndZoe1BeatenText:
	text "まけち<KOUGEKI>"
	line "でしゅ<……>"
	done

TwinsJoAndZoe1AfterBattleText:
	text "エりカおねえちゃ"
	line "んにしかえししても"
	cont "らうでしゅ！"
	done

TwinsJoAndZoe2SeenText:
	text "エりカおねえちゃ"
	line "んはわたちたちが"
	cont "守るでしゅ！"
	done

TwinsJoAndZoe2BeatenText:
	text "かてなか<KOUGEKI>"
	line "でしゅ<……>"
	done

TwinsJoAndZoe2AfterBattleText:
	text "エりカおねえちゃ"
	line "んはもっと強い"
	cont "でしゅ！"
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
