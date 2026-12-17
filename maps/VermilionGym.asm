	object_const_def
	const VERMILIONGYM_SURGE
	const VERMILIONGYM_GENTLEMAN
	const VERMILIONGYM_ROCKER
	const VERMILIONGYM_SUPER_NERD
	const VERMILIONGYM_GYM_GUIDE

VermilionGym_MapScripts:
	def_scene_scripts

	def_callbacks

VermilionGymSurgeScript:
	faceplayer
	opentext
	checkflag ENGINE_THUNDERBADGE
	iftrue .FightDone
	writetext LtSurgeIntroText
	waitbutton
	closetext
	winlosstext LtSurgeWinLossText, 0
	loadtrainer LT_SURGE, LT_SURGE1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_LTSURGE
	setevent EVENT_BEAT_GENTLEMAN_GREGORY
	setevent EVENT_BEAT_GUITARIST_VINCENT
	setevent EVENT_BEAT_JUGGLER_HORTON
	opentext
	writetext ReceivedThunderBadgeText
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_THUNDERBADGE
	writetext LtSurgeThunderBadgeText
	waitbutton
	closetext
	end

.FightDone:
	writetext LtSurgeFightDoneText
	waitbutton
	closetext
	end

TrainerGentlemanGregory:
	trainer GENTLEMAN, GREGORY, EVENT_BEAT_GENTLEMAN_GREGORY, GentlemanGregorySeenText, GentlemanGregoryBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GentlemanGregoryAfterBattleText
	waitbutton
	closetext
	end

TrainerGuitaristVincent:
	trainer GUITARIST, VINCENT, EVENT_BEAT_GUITARIST_VINCENT, GuitaristVincentSeenText, GuitaristVincentBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GuitaristVincentAfterBattleText
	waitbutton
	closetext
	end

TrainerJugglerHorton:
	trainer JUGGLER, HORTON, EVENT_BEAT_JUGGLER_HORTON, JugglerHortonSeenText, JugglerHortonBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext JugglerHortonAfterBattleText
	waitbutton
	closetext
	end

VermilionGymGuideScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_LTSURGE
	iftrue .VermilionGymGuideWinScript
	writetext VermilionGymGuideText
	waitbutton
	closetext
	end

.VermilionGymGuideWinScript:
	writetext VermilionGymGuideWinText
	waitbutton
	closetext
	end

VermilionGymTrashCan:
	jumptext VermilionGymTrashCanText

VermilionGymStatue:
	checkflag ENGINE_THUNDERBADGE
	iftrue .Beaten
	jumpstd GymStatue1Script
.Beaten:
	gettrainername STRING_BUFFER_4, LT_SURGE, LT_SURGE1
	jumpstd GymStatue2Script

LtSurgeIntroText:
	text "馬志士：嘿！你這個"
	line "小傢伙！"

	para "我真佩服你，雖然"
	line "挑戰我不太聰明，"
	cont "但你很有膽量！"

	para "說到電屬性寶可夢，"
	line "我可是第一名！"

	para "我在戰場上從來"
	line "沒輸過！"

	para "我會像電擊敵人"
	line "一樣，好好電爆你！"
	done

LtSurgeWinLossText:
	text "馬志士：啊——！"
	line "你真強啊！"

	para "好吧，小鬼！"
	line "橘色徽章歸你了！"
	done

ReceivedThunderBadgeText:
	text "<PLAYER>獲得了"
	line "橘色徽章！"
	done

LtSurgeThunderBadgeText:
	text "馬志士：橘色徽章"
	line "能提升寶可夢的"
	cont "速度。"

	para "這就是你打敗我的"
	line "證明！給我自豪地"
	cont "戴著它吧，聽到沒？"
	done

LtSurgeFightDoneText:
	text "馬志士：嘿，小鬼！"
	line "還在繼續努力嗎？"

	para "我和我的寶可夢"
	line "也還在奮戰喔！"
	done

GentlemanGregorySeenText:
	text "你是來打倒"
	line "馬志士的嗎？"

	para "有我在，休想得逞！"
	done

GentlemanGregoryBeatenText:
	text "長官，抱歉我"
	line "讓您失望了！"
	done

GentlemanGregoryAfterBattleText:
	text "我還在軍中服役時，"
	line "馬志士救過我一命。"
	done

GuitaristVincentSeenText:
	text "馬志士肯定了我"
	line "使用電屬性寶可夢"
	cont "的潛力！"

	para "你以為你贏得了我"
	line "嗎？"
	done

GuitaristVincentBeatenText:
	text "喔喔，真是觸電般"
	line "的震撼！"
	done

GuitaristVincentAfterBattleText:
	text "要是道館的機關"
	line "還在運作，你早就"
	cont "變成烤焦吐司了…"
	done

JugglerHortonSeenText:
	text "我要打倒你！"
	line "準備被電飛吧！"
	done

JugglerHortonBeatenText:
	text "哇啊啊！"
	line "我輸慘了……"
	done

JugglerHortonAfterBattleText:
	text "打贏我可別鬆懈…"
	line "馬志士很強的。"
	done

VermilionGymGuideText:
	text "呦！未來的冠軍！"

	para "你這次運氣真好！"

	para "馬志士非常謹慎，"
	line "在道館裡設滿機關。"

	para "不過嘿嘿，現在"
	line "機關沒有啟動喔。"

	para "你可以直接去找"
	line "馬志士挑戰！"
	done

VermilionGymGuideWinText:
	text "呼！真是令人熱血"
	line "沸騰的對戰啊！"

	para "看得我都緊張了。"
	done

VermilionGymTrashCanText:
	text "沒有！裡面只有"
	line "垃圾而已。"
	done

VermilionGym_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 17, VERMILION_CITY, 7
	warp_event  5, 17, VERMILION_CITY, 7

	def_coord_events

	def_bg_events
	bg_event  1,  7, BGEVENT_READ, VermilionGymTrashCan
	bg_event  3,  7, BGEVENT_READ, VermilionGymTrashCan
	bg_event  5,  7, BGEVENT_READ, VermilionGymTrashCan
	bg_event  7,  7, BGEVENT_READ, VermilionGymTrashCan
	bg_event  9,  7, BGEVENT_READ, VermilionGymTrashCan
	bg_event  1,  9, BGEVENT_READ, VermilionGymTrashCan
	bg_event  3,  9, BGEVENT_READ, VermilionGymTrashCan
	bg_event  5,  9, BGEVENT_READ, VermilionGymTrashCan
	bg_event  7,  9, BGEVENT_READ, VermilionGymTrashCan
	bg_event  9,  9, BGEVENT_READ, VermilionGymTrashCan
	bg_event  1, 11, BGEVENT_READ, VermilionGymTrashCan
	bg_event  3, 11, BGEVENT_READ, VermilionGymTrashCan
	bg_event  5, 11, BGEVENT_READ, VermilionGymTrashCan
	bg_event  7, 11, BGEVENT_READ, VermilionGymTrashCan
	bg_event  9, 11, BGEVENT_READ, VermilionGymTrashCan
	bg_event  3, 15, BGEVENT_READ, VermilionGymStatue
	bg_event  6, 15, BGEVENT_READ, VermilionGymStatue

	def_object_events
	object_event  5,  2, SPRITE_SURGE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, VermilionGymSurgeScript, -1
	object_event  8,  8, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 4, TrainerGentlemanGregory, -1
	object_event  4,  7, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_DOWN, 3, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerGuitaristVincent, -1
	object_event  0, 10, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 4, TrainerJugglerHorton, -1
	object_event  7, 15, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 1, VermilionGymGuideScript, -1
