	object_const_def
	const VIOLETGYM_FALKNER
	const VIOLETGYM_YOUNGSTER1
	const VIOLETGYM_YOUNGSTER2
	const VIOLETGYM_GYM_GUIDE

VioletGym_MapScripts:
	def_scene_scripts

	def_callbacks

VioletGymFalknerScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_FALKNER
	iftrue .FightDone
	writetext FalknerIntroText
	waitbutton
	closetext
	winlosstext FalknerWinLossText, 0
	loadtrainer FALKNER, FALKNER1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_FALKNER
	opentext
	writetext ReceivedZephyrBadgeText
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_ZEPHYRBADGE
	readvar VAR_BADGES
	scall VioletGymActivateRockets
.FightDone:
	checkevent EVENT_GOT_TM31_MUD_SLAP
	iftrue .SpeechAfterTM
	setevent EVENT_BEAT_BIRD_KEEPER_ROD
	setevent EVENT_BEAT_BIRD_KEEPER_ABE
	setmapscene ELMS_LAB, SCENE_ELMSLAB_NOOP
	specialphonecall SPECIALCALL_ASSISTANT
	writetext FalknerZephyrBadgeText
	promptbutton
	verbosegiveitem TM_MUD_SLAP
	iffalse .NoRoomForMudSlap
	setevent EVENT_GOT_TM31_MUD_SLAP
	writetext FalknerTMMudSlapText
	waitbutton
	closetext
	end

.SpeechAfterTM:
	writetext FalknerFightDoneText
	waitbutton
.NoRoomForMudSlap:
	closetext
	end

VioletGymActivateRockets:
	ifequal 7, .RadioTowerRockets
	ifequal 6, .GoldenrodRockets
	end

.GoldenrodRockets:
	jumpstd GoldenrodRocketsScript

.RadioTowerRockets:
	jumpstd RadioTowerRocketsScript

TrainerBirdKeeperRod:
	trainer BIRD_KEEPER, ROD, EVENT_BEAT_BIRD_KEEPER_ROD, BirdKeeperRodSeenText, BirdKeeperRodBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BirdKeeperRodAfterBattleText
	waitbutton
	closetext
	end

TrainerBirdKeeperAbe:
	trainer BIRD_KEEPER, ABE, EVENT_BEAT_BIRD_KEEPER_ABE, BirdKeeperAbeSeenText, BirdKeeperAbeBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BirdKeeperAbeAfterBattleText
	waitbutton
	closetext
	end

VioletGymGuideScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_FALKNER
	iftrue .VioletGymGuideWinScript
	writetext VioletGymGuideText
	waitbutton
	closetext
	end

.VioletGymGuideWinScript:
	writetext VioletGymGuideWinText
	waitbutton
	closetext
	end

VioletGymStatue:
	checkflag ENGINE_ZEPHYRBADGE
	iftrue .Beaten
	jumpstd GymStatue1Script
.Beaten:
	gettrainername STRING_BUFFER_4, FALKNER, FALKNER1
	jumpstd GymStatue2Script

FalknerIntroText:
	text "我是桔梗市寶可夢"
	line "道館的館主阿速！"
	para "有人說只要用電擊，"
	line "就能折斷飛行系"
	cont "寶可夢的翅膀……"
	para "我絕不容許有人"
	line "這樣侮辱鳥寶可夢！"
	para "我就讓你見識"
	line "威武的鳥寶可夢"
	cont "真正的力量！"
	done

FalknerWinLossText:
	text "……可惡！"
	line "父親珍愛的"
	cont "鳥寶可夢……"
	para "好吧，"
	line "收下這個。"
	para "這是寶可夢聯盟"
	line "正式認可的"
	cont "疾風徽章。"
	done

ReceivedZephyrBadgeText:
	text "<PLAYER>得到了"
	line "疾風徽章。"
	done

FalknerZephyrBadgeText:
	text "疾風徽章能提升"
	line "寶可夢的攻擊力。"
	para "還能讓寶可夢"
	line "隨時使用閃光，"
	cont "如果牠會的話。"
	para "來，這個也"
	line "收下吧。"
	done

FalknerTMMudSlapText:
	text "使用招式學習器，"
	line "寶可夢就能立刻"
	cont "學會新招式。"
	para "招式學習器只能"
	line "用一次，"
	cont "使用前要想清楚。"
	para "招式學習器31"
	line "是擲泥。"
	para "它在造成傷害的"
	line "同時，還能降低"
	cont "對手的命中率。"
	para "換句話說，"
	line "它攻守兼備。"
	done

FalknerFightDoneText:
	text "前方的城市和城鎮"
	line "還有寶可夢道館。"
	para "去那些道館"
	line "試試你的實力吧。"
	para "我也要更加努力"
	line "修行，成為最強的"
	cont "鳥使！"
	done

BirdKeeperRodSeenText:
	text "關鍵是毅力！"
	para "這裡的人日夜"
	line "修行，為的是成為"
	cont "鳥寶可夢高手。"
	para "來吧！"
	done

BirdKeeperRodBeatenText:
	text "嘎啊啊！"
	done

BirdKeeperRodAfterBattleText:
	text "阿速的實力"
	line "可是真的！"
	para "別因為贏了我"
	line "就得意忘形！"
	done

BirdKeeperAbeSeenText:
	text "讓我看看你"
	line "夠不夠格"
	cont "挑戰阿速！"
	done

BirdKeeperAbeBeatenText:
	text "怎麼可能！"
	done

BirdKeeperAbeAfterBattleText:
	text "竟然輸給"
	line "新手訓練家，"
	cont "真是太丟臉了……"
	done

VioletGymGuideText:
	text "嘿！我不是訓練家，"
	line "不過可以給你"
	cont "一些建議！"
	para "相信我！"
	line "只要相信，冠軍"
	cont "的夢想就會成真。"
	para "你相信嗎？"
	line "那就聽好了。"
	para "草屬性怕"
	line "飛行屬性。"
	cont "要記住這一點喔。"
	done

VioletGymGuideWinText:
	text "打得好！"
	line "繼續保持，"
	cont "你很快就會成為"
	cont "冠軍的！"
	done

VioletGym_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 15, VIOLET_CITY, 2
	warp_event  5, 15, VIOLET_CITY, 2

	def_coord_events

	def_bg_events
	bg_event  3, 13, BGEVENT_READ, VioletGymStatue
	bg_event  6, 13, BGEVENT_READ, VioletGymStatue

	def_object_events
	object_event  5,  1, SPRITE_FALKNER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, VioletGymFalknerScript, -1
	object_event  7,  6, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 2, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerBirdKeeperRod, -1
	object_event  2, 10, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 2, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerBirdKeeperAbe, -1
	object_event  7, 13, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, VioletGymGuideScript, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
