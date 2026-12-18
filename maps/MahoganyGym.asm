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
	text "寶可夢和我們一樣"
	line "在人生中會經歷"
	cont "許多事情。"

	para "我這一生也見識過"
	line "承受過不少苦難。"

	para "身為你的前輩，"
	line "就讓我來告訴你"
	cont "那是什麼意思。"

	para "從你還沒出生前，"
	line "我就一直與寶可夢"
	cont "為伴了。"

	para "我可不會輕易認輸"

	para "我，嚴冬的柳伯，"
	line "就要展現我的力量"
	done

PryceText_Impressed:
	text "啊，你的實力真是"
	line "令我佩服。"

	para "憑著你堅強的意志"
	line "我相信你一定能"

	para "克服人生的所有"
	line "障礙。"

	para "你配得上這枚徽章"
	done

Text_ReceivedGlacierBadge:
	text "<PLAYER>獲得了"
	line "冰凍徽章。"
	done

PryceText_GlacierBadgeSpeech:
	text "這枚徽章能提升"
	line "寶可夢的特攻與"
	cont "特防。"

	para "同時也能讓寶可夢"
	line "使用潮旋橫渡激流"

	para "還有這個…這是我"
	line "送你的禮物！"
	done

PryceText_IcyWindSpeech:
	text "這招式學習器是"
	line "冰凍之風。"

	para "它能造成傷害並"
	line "降低對手的速度。"

	para "這正是展現寒冬"
	line "嚴酷的招式。"
	done

PryceText_CherishYourPokemon:
	text "當冰雪融化時，"
	line "春天就會到來。"

	para "你和寶可夢今後"
	line "還有很長的歲月要"
	cont "一起度過。"

	para "好好珍惜你們相處"
	line "的時光吧！"
	done

BoarderRonaldSeenText:
	text "我要把你的寶可夢"
	line "凍住，讓你什麼都"
	cont "做不了！"
	done

BoarderRonaldBeatenText:
	text "可惡，什麼都做"
	line "不到…"
	done

BoarderRonaldAfterBattleText:
	text "我想應該有寶可夢"
	line "在冰凍狀態下也能"
	cont "使用的招式吧。"
	done

BoarderBradSeenText:
	text "這間道館的地板"
	line "很滑喔。"

	para "很有趣對吧？"

	para "不過我們可不是"
	line "在這裡玩遊戲的！"
	done

BoarderBradBeatenText:
	text "看出我們有多認真"
	line "了吧？"
	done

BoarderBradAfterBattleText:
	text "這間道館真棒。"
	line "我超喜歡和寶可夢"
	cont "一起滑雪！"
	done

BoarderDouglasSeenText:
	text "我知道柳伯的秘密"
	done

BoarderDouglasBeatenText:
	text "好吧，我就告訴你"
	line "柳伯的秘密。"
	done

BoarderDouglasAfterBattleText:
	text "柳伯強大的秘密…"

	para "他每天都會在瀑布"
	line "下靜坐，鍛鍊自己"
	cont "的身心。"
	done

SkierRoxanneSeenText:
	text "要見我們的館主"
	line "柳伯，滑冰前得先"
	cont "動動腦才行。"
	done

SkierRoxanneBeatenText:
	text "論滑雪我是不會"
	line "輸給你的！"
	done

SkierRoxanneAfterBattleText:
	text "如果滑得不夠精準"
	line "在這間道館是走不"
	cont "遠的。"
	done

SkierClarissaSeenText:
	text "看我的平行轉彎！"
	done

SkierClarissaBeatenText:
	text "不要啊！害我摔了"
	line "個大跤！"
	done

SkierClarissaAfterBattleText:
	text "我真不該吹噓自己"
	line "的滑雪技術…"
	done

MahoganyGymGuideText:
	text "柳伯是訓練寶可夢"
	line "約五十年的老將。"

	para "聽說他非常擅長"
	line "用冰屬性招式把"
	cont "對手凍僵。"

	para "這表示你應該用"
	line "熾熱的鬥志融化他"
	done

MahoganyGymGuideWinText:
	text "柳伯確實厲害，"
	line "但你更了不起！"

	para "真是場跨越世代的"
	line "熱血對決！"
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
