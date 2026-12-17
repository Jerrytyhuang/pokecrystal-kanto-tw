	object_const_def
	const PEWTERGYM_BROCK
	const PEWTERGYM_YOUNGSTER
	const PEWTERGYM_GYM_GUIDE

PewterGym_MapScripts:
	def_scene_scripts

	def_callbacks

PewterGymBrockScript:
	faceplayer
	opentext
	checkflag ENGINE_BOULDERBADGE
	iftrue .FightDone
	writetext BrockIntroText
	waitbutton
	closetext
	winlosstext BrockWinLossText, 0
	loadtrainer BROCK, BROCK1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_BROCK
	setevent EVENT_BEAT_CAMPER_JERRY
	opentext
	writetext ReceivedBoulderBadgeText
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_BOULDERBADGE
	writetext BrockBoulderBadgeText
	waitbutton
	closetext
	end

.FightDone:
	writetext BrockFightDoneText
	waitbutton
	closetext
	end

TrainerCamperJerry:
	trainer CAMPER, JERRY, EVENT_BEAT_CAMPER_JERRY, CamperJerrySeenText, CamperJerryBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CamperJerryAfterBattleText
	waitbutton
	closetext
	end

PewterGymGuideScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_BROCK
	iftrue .PewterGymGuideWinScript
	writetext PewterGymGuideText
	waitbutton
	closetext
	end

.PewterGymGuideWinScript:
	writetext PewterGymGuideWinText
	waitbutton
	closetext
	end

PewterGymStatue:
	checkflag ENGINE_BOULDERBADGE
	iftrue .Beaten
	jumpstd GymStatue1Script
.Beaten:
	gettrainername STRING_BUFFER_4, BROCK, BROCK1
	jumpstd GymStatue2Script

BrockIntroText:
	text "小剛：喔，很少有"
	line "從城都來的"
	cont "挑戰者呢。"

	para "我是深灰道館館主"
	line "小剛。"

	para "我是岩石屬性"
	line "寶可夢的專家。"

	para "我的寶可夢防禦"
	line "非常堅固，"

	para "想對牠們造成傷害"
	line "可沒那麼容易！"

	para "放馬過來吧！"
	done

BrockWinLossText:
	text "小剛：你的寶可夢"
	line "竟然突破了我如"
	cont "岩石般的防禦……"

	para "你比我想像中"
	line "還要強呢……"

	para "來，收下這個"
	line "徽章吧。"
	done

ReceivedBoulderBadgeText:
	text "<PLAYER>獲得了"
	line "灰色徽章！"
	done

BrockBoulderBadgeText:
	text "小剛：<PLAY_G>，"
	line "謝謝你。"

	para "雖然有點不甘心，"
	line "但跟你對戰很開心。"

	para "那個灰色徽章會讓"
	line "你的寶可夢變得"
	cont "更加強大喔。"
	done

BrockFightDoneText:
	text "小剛：世界真大，"
	line "還有很多像你一樣"
	cont "強大的訓練家呢。"

	para "你等著瞧吧！"
	line "我也會變得"
	cont "更加強大的！"
	done

CamperJerrySeenText:
	text "這個道館的訓練家"
	line "都使用岩石屬性"
	cont "寶可夢。"

	para "岩石屬性的防禦"
	line "非常高。"

	para "戰鬥可能會打得很"
	line "持久，你準備好"
	cont "了嗎？"
	done

CamperJerryBeatenText:
	text "我一定要贏下"
	line "這些對戰……"
	done

CamperJerryAfterBattleText:
	text "喂！城都來的"
	line "訓練家！"

	para "小剛非常強喔。"
	line "你要是不認真對待，"
	cont "會被他好好教訓的！"
	done

PewterGymGuideText:
	text "呦！未來的冠軍！"
	line "你的表現真棒！"

	para "你正在挑戰關都的"
	line "道館館主嗎？"

	para "他們跟城都的館主"
	line "一樣，都很強大"
	cont "又敬業喔。"
	done

PewterGymGuideWinText:
	text "呦！未來的冠軍！"
	line "這個道館完全"
	cont "難不倒你呢。"

	para "你掌控全場的樣子"
	line "真是令人佩服，"
	cont "我說真的！"
	done

PewterGym_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 13, PEWTER_CITY, 2
	warp_event  5, 13, PEWTER_CITY, 2

	def_coord_events

	def_bg_events
	bg_event  2, 11, BGEVENT_READ, PewterGymStatue
	bg_event  7, 11, BGEVENT_READ, PewterGymStatue

	def_object_events
	object_event  5,  1, SPRITE_BROCK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, PewterGymBrockScript, -1
	object_event  2,  5, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 3, TrainerCamperJerry, -1
	object_event  6, 11, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 1, PewterGymGuideScript, -1
