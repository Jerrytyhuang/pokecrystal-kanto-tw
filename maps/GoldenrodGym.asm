	object_const_def
	const GOLDENRODGYM_WHITNEY
	const GOLDENRODGYM_LASS1
	const GOLDENRODGYM_LASS2
	const GOLDENRODGYM_BEAUTY1
	const GOLDENRODGYM_BEAUTY2
	const GOLDENRODGYM_GYM_GUIDE

GoldenrodGym_MapScripts:
	def_scene_scripts
	scene_script GoldenrodGymNoop1Scene, SCENE_GOLDENRODGYM_NOOP
	scene_script GoldenrodGymNoop2Scene, SCENE_GOLDENRODGYM_WHITNEY_STOPS_CRYING

	def_callbacks

GoldenrodGymNoop1Scene:
	end

GoldenrodGymNoop2Scene:
	end

GoldenrodGymWhitneyScript:
	faceplayer
	checkevent EVENT_BEAT_WHITNEY
	iftrue .FightDone
	opentext
	writetext WhitneyBeforeText
	waitbutton
	closetext
	winlosstext WhitneyShouldntBeSoSeriousText, 0
	loadtrainer WHITNEY, WHITNEY1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_WHITNEY
	setevent EVENT_MADE_WHITNEY_CRY
	setscene SCENE_GOLDENRODGYM_WHITNEY_STOPS_CRYING
	setevent EVENT_BEAT_BEAUTY_VICTORIA
	setevent EVENT_BEAT_BEAUTY_SAMANTHA
	setevent EVENT_BEAT_LASS_CARRIE
	setevent EVENT_BEAT_LASS_BRIDGET
.FightDone:
	opentext
	checkevent EVENT_MADE_WHITNEY_CRY
	iffalse .StoppedCrying
	writetext WhitneyYouMeanieText
	waitbutton
	closetext
	end

.StoppedCrying:
	checkevent EVENT_GOT_TM45_ATTRACT
	iftrue .GotAttract
	checkflag ENGINE_PLAINBADGE
	iftrue .GotPlainBadge
	writetext WhitneyWhatDoYouWantText
	promptbutton
	waitsfx
	writetext PlayerReceivedPlainBadgeText
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_PLAINBADGE
	readvar VAR_BADGES
	scall GoldenrodGymActivateRockets
.GotPlainBadge:
	writetext WhitneyPlainBadgeText
	promptbutton
	verbosegiveitem TM_ATTRACT
	iffalse .NoRoomForAttract
	setevent EVENT_GOT_TM45_ATTRACT
	writetext WhitneyAttractText
	waitbutton
	closetext
	end

.GotAttract:
	writetext WhitneyGoodCryText
	waitbutton
.NoRoomForAttract:
	closetext
	end

GoldenrodGymActivateRockets:
	ifequal 7, .RadioTowerRockets
	ifequal 6, .GoldenrodRockets
	end

.GoldenrodRockets:
	jumpstd GoldenrodRocketsScript

.RadioTowerRockets:
	jumpstd RadioTowerRocketsScript

TrainerLassCarrie:
	trainer LASS, CARRIE, EVENT_BEAT_LASS_CARRIE, LassCarrieSeenText, LassCarrieBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext LassCarrieAfterBattleText
	waitbutton
	closetext
	end

WhitneyCriesScript:
	showemote EMOTE_SHOCK, GOLDENRODGYM_LASS2, 15
	applymovement GOLDENRODGYM_LASS2, BridgetWalksUpMovement
	turnobject PLAYER, DOWN
	opentext
	writetext BridgetWhitneyCriesText
	waitbutton
	closetext
	applymovement GOLDENRODGYM_LASS2, BridgetWalksAwayMovement
	setscene SCENE_GOLDENRODGYM_NOOP
	clearevent EVENT_MADE_WHITNEY_CRY
	end

TrainerLassBridget:
	trainer LASS, BRIDGET, EVENT_BEAT_LASS_BRIDGET, LassBridgetSeenText, LassBridgetBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext LassBridgetAfterBattleText
	waitbutton
	closetext
	end

TrainerBeautyVictoria:
	trainer BEAUTY, VICTORIA, EVENT_BEAT_BEAUTY_VICTORIA, BeautyVictoriaSeenText, BeautyVictoriaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BeautyVictoriaAfterBattleText
	waitbutton
	closetext
	end

TrainerBeautySamantha:
	trainer BEAUTY, SAMANTHA, EVENT_BEAT_BEAUTY_SAMANTHA, BeautySamanthaSeenText, BeautySamanthaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BeautySamanthaAfterBattleText
	waitbutton
	closetext
	end

GoldenrodGymGuideScript:
	faceplayer
	checkevent EVENT_BEAT_WHITNEY
	iftrue .GoldenrodGymGuideWinScript
	opentext
	writetext GoldenrodGymGuideText
	waitbutton
	closetext
	end

.GoldenrodGymGuideWinScript:
	opentext
	writetext GoldenrodGymGuideWinText
	waitbutton
	closetext
	end

GoldenrodGymStatue:
	checkflag ENGINE_PLAINBADGE
	iftrue .Beaten
	jumpstd GymStatue1Script
.Beaten:
	gettrainername STRING_BUFFER_4, WHITNEY, WHITNEY1
	jumpstd GymStatue2Script

BridgetWalksUpMovement:
	step LEFT
	turn_head UP
	step_end

BridgetWalksAwayMovement:
	step RIGHT
	turn_head LEFT
	step_end

WhitneyBeforeText:
	text "嗨！我是小茜！"
	para "看大家都在玩寶可"
	line "夢，我也跟著迷上"
	cont "了！"
	para "寶可夢真的超可愛"
	line "的！"
	para "你要跟我對戰嗎？先"
	line "說好，我很強的喔！"
	done

WhitneyShouldntBeSoSeriousText:
	text "嗚……"
	para "……哇啊啊啊！你好過"
	line "分！"
	para "幹嘛那麼認真嘛！你"
	line "這個……小氣鬼！"
	done

WhitneyYouMeanieText:
	text "哇啊啊啊！"
	para "哇啊啊啊！"
	para "……吸鼻、嗚……你這個"
	line "壞蛋！"
	done

WhitneyWhatDoYouWantText:
	text "……吸鼻……"
	para "什麼？你想要什麼？"
	line "徽章嗎？"
	para "啊，對喔，我忘了。"
	line "標準徽章給你啦。"
	done

PlayerReceivedPlainBadgeText:
	text "<PLAYER>拿到了標準"
	line "徽章！"
	done

WhitneyPlainBadgeText:
	text "有了標準徽章，寶可"
	line "夢就能在對戰以外的"
	cont "地方使用怪力了。"
	para "而且寶可夢的速度也"
	line "會提升喔！"
	para "對了，這個也送給你"
	line "吧！"
	done

WhitneyAttractText:
	text "這是「迷人」！能把寶"
	line "可夢的魅力發揮到極"
	cont "致。"
	para "是不是超適合像我這"
	line "樣的美少女呢？"
	done

WhitneyGoodCryText:
	text "啊～痛快哭一場真舒"
	line "服！"
	para "記得再來找我玩喔！"
	line "掰掰！"
	done

LassCarrieSeenText:
	text "別被我家寶可夢可愛"
	line "的外表騙了，牠們可"
	cont "是很強的！"
	done

LassCarrieBeatenText:
	text "可惡……我還以為你很"
	line "弱……"
	done

LassCarrieAfterBattleText:
	text "我的寶可夢是不是也"
	line "覺得我很可愛呢？"
	done

LassBridgetSeenText:
	text "比起強大的寶可夢，"
	line "我更喜歡可愛的寶可"
	cont "夢！"
	para "不過我的寶可夢又可"
	line "愛又強喔！"
	done

LassBridgetBeatenText:
	text "啊，不要不要不要！"
	done

LassBridgetAfterBattleText:
	text "我一直想打贏小茜，"
	line "可是……好沮喪喔。"
	para "沒關係！輸了的話，"
	line "下次再更努力就好"
	cont "了！"
	done

BridgetWhitneyCriesText:
	text "糟糕，你把小茜弄哭"
	line "了。"
	para "沒關係啦，她等一下"
	line "就會停了。她每次輸"
	cont "掉都會哭。"
	done

BeautyVictoriaSeenText:
	text "喔，你真是個可愛的"
	line "小訓練家！"
	para "我很喜歡你，但我可"
	line "不會手下留情喔！"
	done

BeautyVictoriaBeatenText:
	text "讓我看看……哎呀，已"
	line "經結束了嗎？"
	done

BeautyVictoriaAfterBattleText:
	text "哇，能打贏我表示你"
	line "真的很厲害！繼續加"
	cont "油喔！"
	done

BeautySamanthaSeenText:
	text "拿出你的真本事，不"
	line "然我就把你打趴！"
	done

BeautySamanthaBeatenText:
	text "不會吧！啊，喵喵，"
	line "對不起！"
	done

BeautySamanthaAfterBattleText:
	text "我為了應付各種屬"
	line "性，教了喵喵好多招"
	cont "式……"
	done

GoldenrodGymGuideText:
	text "喲！未來的冠軍！"
	para "這座道館都是使用一"
	line "般屬性寶可夢的訓練"
	cont "家。"
	para "我建議你派格鬥屬性"
	line "的寶可夢上場。"
	done

GoldenrodGymGuideWinText:
	text "你贏了嗎？太棒了！"
	line "我剛剛都在欣賞這裡"
	cont "的小姐們呢。"
	done

GoldenrodGym_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2, 17, GOLDENROD_CITY, 1
	warp_event  3, 17, GOLDENROD_CITY, 1

	def_coord_events
	coord_event  8,  5, SCENE_GOLDENRODGYM_WHITNEY_STOPS_CRYING, WhitneyCriesScript

	def_bg_events
	bg_event  1, 15, BGEVENT_READ, GoldenrodGymStatue
	bg_event  4, 15, BGEVENT_READ, GoldenrodGymStatue

	def_object_events
	object_event  8,  3, SPRITE_WHITNEY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, GoldenrodGymWhitneyScript, -1
	object_event  9, 13, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 4, TrainerLassCarrie, -1
	object_event  9,  6, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerLassBridget, -1
	object_event  0,  2, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerBeautyVictoria, -1
	object_event 19,  5, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerBeautySamantha, -1
	object_event  5, 15, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, GoldenrodGymGuideScript, -1
