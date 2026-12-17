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
	text "莉佳：妳好……"
	line "今天天氣真好呢，"

	para "好舒服喔……"
	line "讓人好想打瞌睡…"

	para "我叫做莉佳，"
	line "是玉蟲道館的"
	cont "道館館主。"

	para "……哎呀？你是"
	line "從城都遠道而來的"
	cont "嗎？真難得呢……"

	para "喔，抱歉，我沒有"
	line "注意到你想來"
	cont "挑戰我呢。"

	para "好吧，但我是不會"
	line "輸的喔。"
	done

ErikaBeatenText:
	text "莉佳：哎呀！"
	line "我認輸了……"

	para "你真的非常強呢…"

	para "這個彩虹徽章"
	line "就送給你吧……"
	done

PlayerReceivedRainbowBadgeText:
	text "<PLAYER>獲得了"
	line "彩虹徽章！"
	done

ErikaExplainTMText:
	text "莉佳：這是一場"
	line "很愉快的對戰呢。"

	para "我也受到激勵了。"
	line "請收下這個"
	cont "招式學習器吧。"

	para "裡面是終極吸取。"

	para "它可以吸取對手"
	line "一半的傷害，"
	cont "來回復寶可夢的"
	cont "體力喔。"

	para "如果你喜歡的話，"
	line "請拿去用吧……"
	done

ErikaAfterBattleText:
	text "莉佳：輸了的感覺"
	line "真不好受呢……"

	para "但知道這世上有"
	line "這麼強的訓練家，"

	para "也會激勵我變得"
	line "更強喔……"
	done

LassMichelleSeenText:
	text "你覺得只有女生的"
	line "道館很稀奇嗎？"
	done

LassMichelleBeatenText:
	text "啊，討厭啦！"
	done

LassMichelleAfterBattleText:
	text "我只是不小心"
	line "大意而已啦！"
	done

PicnickerTanyaSeenText:
	text "喔，要對戰嗎？"
	line "雖然有點可怕，"
	cont "但好吧！"
	done

PicnickerTanyaBeatenText:
	text "喔，就這樣嗎？"
	done

PicnickerTanyaAfterBattleText:
	text "哇，你有這麼多"
	line "徽章啊！難怪"
	cont "我贏不了你！"
	done

BeautyJuliaSeenText:
	text "你剛才是在看花，"
	line "還是在看我呢？"
	done

BeautyJuliaBeatenText:
	text "真討厭！"
	done

BeautyJuliaAfterBattleText:
	text "要怎麼樣才能變得"
	line "像莉佳大人一樣"
	cont "端莊淑女呢？"
	done

TwinsJoAndZoe1SeenText:
	text "讓你見識莉佳教我們"
	line "的寶可夢招式吧！"
	done

TwinsJoAndZoe1BeatenText:
	text "啊…我們輸了…"
	done

TwinsJoAndZoe1AfterBattleText:
	text "莉佳大人會幫我們"
	line "報仇的！"
	done

TwinsJoAndZoe2SeenText:
	text "我們會保護好"
	line "莉佳大人的！"
	done

TwinsJoAndZoe2BeatenText:
	text "我們贏不了……"
	done

TwinsJoAndZoe2AfterBattleText:
	text "莉佳大人可是比我們"
	line "強非常多喔！"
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
