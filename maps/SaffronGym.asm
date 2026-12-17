	object_const_def
	const SAFFRONGYM_SABRINA
	const SAFFRONGYM_GRANNY1
	const SAFFRONGYM_YOUNGSTER1
	const SAFFRONGYM_GRANNY2
	const SAFFRONGYM_YOUNGSTER2
	const SAFFRONGYM_GYM_GUIDE

SaffronGym_MapScripts:
	def_scene_scripts

	def_callbacks

SaffronGymSabrinaScript:
	faceplayer
	opentext
	checkflag ENGINE_MARSHBADGE
	iftrue .FightDone
	writetext SabrinaIntroText
	waitbutton
	closetext
	winlosstext SabrinaWinLossText, 0
	loadtrainer SABRINA, SABRINA1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_SABRINA
	setevent EVENT_BEAT_MEDIUM_REBECCA
	setevent EVENT_BEAT_MEDIUM_DORIS
	setevent EVENT_BEAT_PSYCHIC_FRANKLIN
	setevent EVENT_BEAT_PSYCHIC_JARED
	opentext
	writetext ReceivedMarshBadgeText
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_MARSHBADGE
	writetext SabrinaMarshBadgeText
	waitbutton
	closetext
	end

.FightDone:
	writetext SabrinaFightDoneText
	waitbutton
	closetext
	end

TrainerMediumRebecca:
	trainer MEDIUM, REBECCA, EVENT_BEAT_MEDIUM_REBECCA, MediumRebeccaSeenText, MediumRebeccaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext MediumRebeccaAfterBattleText
	waitbutton
	closetext
	end

TrainerPsychicFranklin:
	trainer PSYCHIC_T, FRANKLIN, EVENT_BEAT_PSYCHIC_FRANKLIN, PsychicFranklinSeenText, PsychicFranklinBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PsychicFranklinAfterBattleText
	waitbutton
	closetext
	end

TrainerMediumDoris:
	trainer MEDIUM, DORIS, EVENT_BEAT_MEDIUM_DORIS, MediumDorisSeenText, MediumDorisBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext MediumDorisAfterBattleText
	waitbutton
	closetext
	end

TrainerPsychicJared:
	trainer PSYCHIC_T, JARED, EVENT_BEAT_PSYCHIC_JARED, PsychicJaredSeenText, PsychicJaredBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PsychicJaredAfterBattleText
	waitbutton
	closetext
	end

SaffronGymGuideScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_SABRINA
	iftrue .SaffronGymGuideWinScript
	writetext SaffronGymGuideText
	waitbutton
	closetext
	end

.SaffronGymGuideWinScript:
	writetext SaffronGymGuideWinText
	waitbutton
	closetext
	end

SaffronGymStatue:
	checkflag ENGINE_MARSHBADGE
	iftrue .Beaten
	jumpstd GymStatue1Script
.Beaten:
	gettrainername STRING_BUFFER_4, SABRINA, SABRINA1
	jumpstd GymStatue2Script

SabrinaIntroText:
	text "娜姿：我知道你"
	line "會來……"

	para "三年前我就預見到"
	line "你的到來了。"

	para "你是為了我的"
	line "徽章而來的吧。"

	para "我雖然不喜歡對戰，"
	line "但身為道館館主，"

	para "有義務把徽章交給"
	line "證明實力的挑戰者。"

	para "既然你希望如此，"
	line "就讓你見識我的"
	cont "超能力吧！"
	done

SabrinaWinLossText:
	text "娜姿：你的力量…"

	para "遠遠超過我的"
	line "預見……"

	para "也許未來並不是"
	line "能完全預測的吧…"

	para "好吧，你贏了。"
	line "這是黃金徽章。"
	done

ReceivedMarshBadgeText:
	text "<PLAYER>獲得了"
	line "黃金徽章！"
	done

SabrinaMarshBadgeText:
	text "娜姿：黃金徽章"
	line "會引出你潛在的"
	cont "力量……"

	para "雖然我沒能準確"
	line "預測你的實力，"
	cont "但有一點我確定："

	para "你一定會成為受人"
	line "敬愛的冠軍！"
	done

SabrinaFightDoneText:
	text "娜姿：你對寶可夢"
	line "的愛，超越了我的"
	cont "超能力……"

	para "我想，愛的力量"
	line "也是一種超能力吧…"
	done

MediumRebeccaSeenText:
	text "所有被你擊敗的人"
	line "的力量，都匯聚到"
	cont "我身上了！"
	done

MediumRebeccaBeatenText:
	text "好強……"
	line "實在太強了……"
	done

MediumRebeccaAfterBattleText:
	text "你的力量來源"
	line "究竟是什麼？"
	done

PsychicFranklinSeenText:
	text "超能力就是"
	line "靈魂的力量。"
	done

PsychicFranklinBeatenText:
	text "你的靈魂力量"
	line "比我更強！"
	done

PsychicFranklinAfterBattleText:
	text "你不只強化了技巧，"
	line "連靈魂都變強了。"
	done

MediumDorisSeenText:
	text "呼呼呼呼……"
	line "我看得一清二楚。"

	para "我能看透你的靈魂！"
	done

MediumDorisBeatenText:
	text "雖然看透了你，"
	line "我還是輸了……"
	done

MediumDorisAfterBattleText:
	text "可惡！我忘了自己"
	line "早就預測會輸給你…"
	done

PsychicJaredSeenText:
	text "隔壁的格鬥道館"
	line "曾經是這座城市的"
	cont "道館喔。"
	done

PsychicJaredBeatenText:
	text "我完全不是對手…"
	done

PsychicJaredAfterBattleText:
	text "格鬥道館的館主"
	line "空手道大王，"

	para "當時直接被娜姿"
	line "給打敗了。"
	done

SaffronGymGuideText:
	text "呦！未來的冠軍！"

	para "像你這麼優秀的"
	line "訓練家，"

	para "應該不用我教你"
	line "怎麼對付超能力"
	cont "屬性寶可夢了吧？"

	para "我很期待你的表現！"
	line "祝你好運！"
	done

SaffronGymGuideWinText:
	text "又是一場精彩絕倫"
	line "的對戰啊！"
	done

SaffronGym_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  8, 17, SAFFRON_CITY, 2
	warp_event  9, 17, SAFFRON_CITY, 2
	warp_event 11, 15, SAFFRON_GYM, 18
	warp_event 19, 15, SAFFRON_GYM, 19
	warp_event 19, 11, SAFFRON_GYM, 20
	warp_event  1, 11, SAFFRON_GYM, 21
	warp_event  5,  3, SAFFRON_GYM, 22
	warp_event 11,  5, SAFFRON_GYM, 23
	warp_event  1, 15, SAFFRON_GYM, 24
	warp_event 19,  3, SAFFRON_GYM, 25
	warp_event 15, 17, SAFFRON_GYM, 26
	warp_event  5, 17, SAFFRON_GYM, 27
	warp_event  5,  9, SAFFRON_GYM, 28
	warp_event  9,  3, SAFFRON_GYM, 29
	warp_event 15,  9, SAFFRON_GYM, 30
	warp_event 15,  5, SAFFRON_GYM, 31
	warp_event  1,  5, SAFFRON_GYM, 32
	warp_event 19, 17, SAFFRON_GYM, 3
	warp_event 19,  9, SAFFRON_GYM, 4
	warp_event  1,  9, SAFFRON_GYM, 5
	warp_event  5,  5, SAFFRON_GYM, 6
	warp_event 11,  3, SAFFRON_GYM, 7
	warp_event  1, 17, SAFFRON_GYM, 8
	warp_event 19,  5, SAFFRON_GYM, 9
	warp_event 15, 15, SAFFRON_GYM, 10
	warp_event  5, 15, SAFFRON_GYM, 11
	warp_event  5, 11, SAFFRON_GYM, 12
	warp_event  9,  5, SAFFRON_GYM, 13
	warp_event 15, 11, SAFFRON_GYM, 14
	warp_event 15,  3, SAFFRON_GYM, 15
	warp_event  1,  3, SAFFRON_GYM, 16
	warp_event 11,  9, SAFFRON_GYM, 17

	def_coord_events

	def_bg_events
	bg_event  8, 15, BGEVENT_READ, SaffronGymStatue

	def_object_events
	object_event  9,  8, SPRITE_SABRINA, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, SaffronGymSabrinaScript, -1
	object_event 17, 16, SPRITE_GRANNY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 3, TrainerMediumRebecca, -1
	object_event  3, 16, SPRITE_YOUNGSTER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerPsychicFranklin, -1
	object_event  3,  4, SPRITE_GRANNY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 2, TrainerMediumDoris, -1
	object_event 17,  4, SPRITE_YOUNGSTER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 2, TrainerPsychicJared, -1
	object_event  9, 14, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, SaffronGymGuideScript, -1
