	object_const_def
	const AZALEAGYM_BUGSY
	const AZALEAGYM_BUG_CATCHER1
	const AZALEAGYM_BUG_CATCHER2
	const AZALEAGYM_BUG_CATCHER3
	const AZALEAGYM_TWIN1
	const AZALEAGYM_TWIN2
	const AZALEAGYM_GYM_GUIDE

AzaleaGym_MapScripts:
	def_scene_scripts

	def_callbacks

AzaleaGymBugsyScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_BUGSY
	iftrue .FightDone
	writetext BugsyText_INeverLose
	waitbutton
	closetext
	winlosstext BugsyText_ResearchIncomplete, 0
	loadtrainer BUGSY, BUGSY1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_BUGSY
	opentext
	writetext Text_ReceivedHiveBadge
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_HIVEBADGE
	readvar VAR_BADGES
	scall AzaleaGymActivateRockets
.FightDone:
	checkevent EVENT_GOT_TM49_FURY_CUTTER
	iftrue .GotFuryCutter
	setevent EVENT_BEAT_TWINS_AMY_AND_MAY
	setevent EVENT_BEAT_BUG_CATCHER_BENNY
	setevent EVENT_BEAT_BUG_CATCHER_AL
	setevent EVENT_BEAT_BUG_CATCHER_JOSH
	writetext BugsyText_HiveBadgeSpeech
	promptbutton
	verbosegiveitem TM_FURY_CUTTER
	iffalse .NoRoomForFuryCutter
	setevent EVENT_GOT_TM49_FURY_CUTTER
	writetext BugsyText_FuryCutterSpeech
	waitbutton
	closetext
	end

.GotFuryCutter:
	writetext BugsyText_BugMonsAreDeep
	waitbutton
.NoRoomForFuryCutter:
	closetext
	end

AzaleaGymActivateRockets:
	ifequal 7, .RadioTowerRockets
	ifequal 6, .GoldenrodRockets
	end

.GoldenrodRockets:
	jumpstd GoldenrodRocketsScript

.RadioTowerRockets:
	jumpstd RadioTowerRocketsScript

TrainerTwinsAmyandmay1:
	trainer TWINS, AMYANDMAY1, EVENT_BEAT_TWINS_AMY_AND_MAY, TwinsAmyandmay1SeenText, TwinsAmyandmay1BeatenText, 0, .AfterScript

.AfterScript:
	endifjustbattled
	opentext
	writetext TwinsAmyandmay1AfterBattleText
	waitbutton
	closetext
	end

TrainerTwinsAmyandmay2:
	trainer TWINS, AMYANDMAY2, EVENT_BEAT_TWINS_AMY_AND_MAY, TwinsAmyandmay2SeenText, TwinsAmyandmay2BeatenText, 0, .AfterScript

.AfterScript:
	endifjustbattled
	opentext
	writetext TwinsAmyandmay2AfterBattleText
	waitbutton
	closetext
	end

TrainerBugCatcherBenny:
	trainer BUG_CATCHER, BUG_CATCHER_BENNY, EVENT_BEAT_BUG_CATCHER_BENNY, BugCatcherBennySeenText, BugCatcherBennyBeatenText, 0, .AfterScript

.AfterScript:
	endifjustbattled
	opentext
	writetext BugCatcherBennyAfterBattleText
	waitbutton
	closetext
	end

TrainerBugCatcherAl:
	trainer BUG_CATCHER, AL, EVENT_BEAT_BUG_CATCHER_AL, BugCatcherAlSeenText, BugCatcherAlBeatenText, 0, .AfterScript

.AfterScript:
	endifjustbattled
	opentext
	writetext BugCatcherAlAfterBattleText
	waitbutton
	closetext
	end

TrainerBugCatcherJosh:
	trainer BUG_CATCHER, JOSH, EVENT_BEAT_BUG_CATCHER_JOSH, BugCatcherJoshSeenText, BugCatcherJoshBeatenText, 0, .AfterScript

.AfterScript:
	endifjustbattled
	opentext
	writetext BugCatcherJoshAfterBattleText
	waitbutton
	closetext
	end

AzaleaGymGuideScript:
	faceplayer
	checkevent EVENT_BEAT_BUGSY
	iftrue .AzaleaGymGuideWinScript
	opentext
	writetext AzaleaGymGuideText
	waitbutton
	closetext
	end

.AzaleaGymGuideWinScript:
	opentext
	writetext AzaleaGymGuideWinText
	waitbutton
	closetext
	end

AzaleaGymStatue:
	checkflag ENGINE_HIVEBADGE
	iftrue .Beaten
	jumpstd GymStatue1Script
.Beaten:
	gettrainername STRING_BUFFER_4, BUGSY, BUGSY1
	jumpstd GymStatue2Script

BugsyText_INeverLose:
	text "我是阿筆！"
	line "說到蟲寶可夢，"
	cont "我是不會輸的。"
	para "我的研究會讓我"
	line "成為蟲寶可夢的"
	cont "權威！"
	para "讓我展示一下"
	line "我研究的成果吧。"
	done

BugsyText_ResearchIncomplete:
	text "哇，太厲害了！"
	line "你是寶可夢專家耶！"
	para "我的研究"
	line "還沒完成呢。"
	para "好吧，你贏了。"
	line "這個徽章給你。"
	done

Text_ReceivedHiveBadge:
	text "<PLAYER>得到了"
	line "昆蟲徽章。"
	done

BugsyText_HiveBadgeSpeech:
	text "你知道昆蟲徽章"
	line "有什麼用嗎？"
	para "有了它，等級30"
	line "以下的寶可夢，"
	para "就算是交換來的"
	line "也會聽你的話。"
	para "會居合斬的寶可夢"
	line "在戰鬥以外"
	cont "也能使用居合斬。"
	para "來，這個也"
	line "送給你。"
	done

BugsyText_FuryCutterSpeech:
	text "招式學習器49"
	line "是連斬。"
	para "只要沒落空，"
	line "威力每回合"
	cont "都會增強。"
	para "戰鬥打得越久，"
	line "它就越強。"
	para "很厲害吧？"
	line "這可是我發現的！"
	done

BugsyText_BugMonsAreDeep:
	text "蟲寶可夢很深奧，"
	line "還有很多謎團"
	cont "等著探索。"
	para "好好研究你"
	line "喜歡的寶可夢吧。"
	done

BugCatcherBennySeenText:
	text "蟲寶可夢很早"
	line "就會進化，"
	para "所以會變強得"
	line "特別快。"
	done

BugCatcherBennyBeatenText:
	text "光是進化"
	line "還不夠啊！"
	done

BugCatcherBennyAfterBattleText:
	text "寶可夢進化後"
	line "就會變強。"
	cont "真的喔！"
	done

BugCatcherAlSeenText:
	text "蟲寶可夢"
	line "又帥又強悍！"
	para "我證明給你看！"
	done

BugCatcherAlBeatenText:
	text "你證明了"
	line "你有多強……"
	done

BugCatcherAlAfterBattleText:
	text "蟲寶可夢那麼帥，"
	line "可是大部分女生"
	cont "都不喜歡。"
	para "我真不懂為什麼……"
	done

BugCatcherJoshSeenText:
	text "呆呆獸都是你"
	line "救的？哇，"
	cont "你真厲害！"
	para "不過我長大的"
	line "寶可夢也很強喔！"
	done

BugCatcherJoshBeatenText:
	text "嗚嗚嗚！"
	done

BugCatcherJoshAfterBattleText:
	text "看來我得教牠們"
	line "更好的招式……"
	done

TwinsAmyandmay1SeenText:
	text "小紅：嗨！你要"
	line "挑戰館主嗎？"
	cont "不行喔！"
	done

TwinsAmyandmay1BeatenText:
	text "小紅和小綠："
	line "哎呀，兩個都輸了！"
	done

TwinsAmyandmay1AfterBattleText:
	text "小紅：你真的"
	line "好強喔！"
	done

TwinsAmyandmay2SeenText:
	text "小綠：你想見館主？"
	line "要先過我們這關！"
	done

TwinsAmyandmay2BeatenText:
	text "小紅和小綠："
	line "哎呀，兩個都輸了！"
	done

TwinsAmyandmay2AfterBattleText:
	text "小綠：我們的"
	line "蟲寶可夢輸了！"
	cont "真可惜。"
	done

AzaleaGymGuideText:
	text "喲，挑戰者！"
	para "阿筆雖然年輕，"
	line "他對蟲寶可夢的"
	cont "知識可是真材實料。"
	para "沒有我的建議，"
	line "你會打得很辛苦。"
	para "我想想……"
	line "蟲寶可夢怕火。"
	para "飛行屬性的招式"
	line "效果也很好。"
	done

AzaleaGymGuideWinText:
	text "打得好！"
	line "真是一場年輕"
	cont "訓練家之間的"
	cont "精彩對決。"
	para "有你們這樣的人，"
	line "寶可夢的未來"
	cont "一片光明！"
	done

AzaleaGym_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 15, AZALEA_TOWN, 5
	warp_event  5, 15, AZALEA_TOWN, 5

	def_coord_events

	def_bg_events
	bg_event  3, 13, BGEVENT_READ, AzaleaGymStatue
	bg_event  6, 13, BGEVENT_READ, AzaleaGymStatue

	def_object_events
	object_event  5,  7, SPRITE_BUGSY, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, AzaleaGymBugsyScript, -1
	object_event  5,  3, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 2, TrainerBugCatcherBenny, -1
	object_event  8,  8, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 3, TrainerBugCatcherAl, -1
	object_event  0,  2, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 3, TrainerBugCatcherJosh, -1
	object_event  4, 10, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerTwinsAmyandmay1, -1
	object_event  5, 10, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerTwinsAmyandmay2, -1
	object_event  7, 13, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, AzaleaGymGuideScript, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
