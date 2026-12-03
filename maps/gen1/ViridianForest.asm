; Viridian Forest, Gen 1 layout (era-invariant).
	object_const_def
	const VIRIDIANFOREST_YOUNGSTER1
	const VIRIDIANFOREST_BUG_CATCHER1
	const VIRIDIANFOREST_BUG_CATCHER2
	const VIRIDIANFOREST_BUG_CATCHER3
	const VIRIDIANFOREST_LASS
	const VIRIDIANFOREST_BUG_CATCHER4
	const VIRIDIANFOREST_POKE_BALL1
	const VIRIDIANFOREST_POKE_BALL2
	const VIRIDIANFOREST_POKE_BALL3
	const VIRIDIANFOREST_YOUNGSTER2
	const VIRIDIANFOREST_PIKACHU

ViridianForest_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, ViridianForestPikachuCallback

ViridianForestPikachuCallback:
	special InitFollowerPikachu
	endcallback

TrainerBugCatcherVF1:
	trainer BUG_CATCHER, BUG_CATCHER_VF1, EVENT_BEAT_VF_BUG_CATCHER_1, VFBugCatcher1SeenText, VFBugCatcher1BeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer VFBugCatcher1AfterText

TrainerBugCatcherVF2:
	trainer BUG_CATCHER, BUG_CATCHER_VF2, EVENT_BEAT_VF_BUG_CATCHER_2, VFBugCatcher2SeenText, VFBugCatcher2BeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer VFBugCatcher2AfterText

TrainerBugCatcherVF3:
	trainer BUG_CATCHER, BUG_CATCHER_VF3, EVENT_BEAT_VF_BUG_CATCHER_3, VFBugCatcher3SeenText, VFBugCatcher3BeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer VFBugCatcher3AfterText

TrainerLassVF:
	trainer LASS, LASS_VF, EVENT_BEAT_VF_LASS, VFLassSeenText, VFLassBeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer VFLassAfterText

TrainerBugCatcherVF4:
	trainer BUG_CATCHER, BUG_CATCHER_VF4, EVENT_BEAT_VF_BUG_CATCHER_4, VFBugCatcher4SeenText, VFBugCatcher4BeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer VFBugCatcher4AfterText

ViridianForestYoungster1Script:
	jumptextfaceplayer VFYoungster1Text

ViridianForestYoungster2Script:
	jumptextfaceplayer VFYoungster2Text

ViridianForestPotion1:
	itemball POTION

ViridianForestPotion2:
	itemball POTION

ViridianForestPokeBall:
	itemball POKE_BALL

ViridianForestTrainerTips1:
	jumptext VFTrainerTips1Text

ViridianForestAntidoteSign:
	jumptext VFAntidoteSignText

ViridianForestTrainerTips2:
	jumptext VFTrainerTips2Text

ViridianForestTrainerTips3:
	jumptext VFTrainerTips3Text

ViridianForestTrainerTips4:
	jumptext VFTrainerTips4Text

ViridianForestLeavingSign:
	jumptext VFLeavingSignText

VFYoungster1Text:
	text "我跟朋友們"
	line "一起來的！"
	para "他們都在這裡"
	line "進行寶可夢對戰！"
	done

VFBugCatcher1SeenText:
	text "嘿！你有寶可夢！"
	line "來吧！"
	cont "我們來對戰！"
	done

VFBugCatcher1BeatenText:
	text "不會吧！"
	line "綠毛蟲不行啦！"
	done

VFBugCatcher1AfterText:
	text "噓！你會把"
	line "蟲子嚇跑啦！"
	done

VFBugCatcher2SeenText:
	text "喲！當寶可夢"
	line "訓練家可不能"
	cont "偷懶喔！"
	done

VFBugCatcher2BeatenText:
	text "咦？我的寶可夢"
	line "都倒下了！"
	done

VFBugCatcher2AfterText:
	text "可惡！我要去捉"
	line "更強的寶可夢！"
	done

VFBugCatcher3SeenText:
	text "嘿，等一下！"
	line "你在急什麼？"
	done

VFBugCatcher3BeatenText:
	text "我認輸！"
	line "你很厲害嘛！"
	done

VFBugCatcher3AfterText:
	text "有時候在地上"
	line "能找到道具喔！"
	para "我正在找我"
	line "掉的東西！"
	done

VFLassSeenText:
	text "嗨，你有"
	line "皮卡丘嗎？"
	done

VFLassBeatenText:
	text "不會吧，"
	line "真的有？"
	done

VFLassAfterText:
	text "我找了好久，"
	line "都沒在這裡"
	cont "找到皮卡丘！"
	done

VFBugCatcher4SeenText:
	text "我要成為最強的！"
	line "你絕對贏不了我！"
	done

VFBugCatcher4BeatenText:
	text "我那麼努力……"
	done

VFBugCatcher4AfterText:
	text "鐵甲蛹很酷，"
	line "因為牠的攻擊"
	cont "就是防禦！"
	done

VFYoungster2Text:
	text "我的寶貝球"
	line "用完了，捉不了"
	cont "寶可夢！"
	para "你最好多帶"
	line "幾顆喔！"
	done

VFTrainerTips1Text:
	text "訓練家小提示"
	para "不想對戰的話，"
	line "就別走進草叢！"
	done

VFAntidoteSignText:
	text "中毒時請用"
	line "解毒藥！"
	para "寶可夢商店"
	line "有販售！"
	done

VFTrainerTips2Text:
	text "訓練家小提示"
	para "用電腦聯絡"
	line "大木博士，"
	cont "就能請他評價"
	cont "你的圖鑑！"
	done

VFTrainerTips3Text:
	text "訓練家小提示"
	para "不可以搶別人的"
	line "寶可夢！"
	para "只能捉野生的"
	line "寶可夢！"
	done

VFTrainerTips4Text:
	text "訓練家小提示"
	para "捕捉前要先"
	line "削弱寶可夢！"
	para "牠還很有精神時"
	line "可能會逃走！"
	done

VFLeavingSignText:
	text "常磐森林出口"
	para "前方是尼比市"
	done

ViridianForest_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  1,  0, VIRIDIAN_FOREST_NORTH_GATE, 3
	warp_event  2,  0, VIRIDIAN_FOREST_NORTH_GATE, 4
	warp_event 15, 47, VIRIDIAN_FOREST_SOUTH_GATE, 1
	warp_event 16, 47, VIRIDIAN_FOREST_SOUTH_GATE, 2
	warp_event 17, 47, VIRIDIAN_FOREST_SOUTH_GATE, 2
	warp_event 18, 47, VIRIDIAN_FOREST_SOUTH_GATE, 2

	def_coord_events

	def_bg_events
	bg_event 24, 40, BGEVENT_READ, ViridianForestTrainerTips1
	bg_event 16, 32, BGEVENT_READ, ViridianForestAntidoteSign
	bg_event 26, 17, BGEVENT_READ, ViridianForestTrainerTips2
	bg_event  4, 24, BGEVENT_READ, ViridianForestTrainerTips3
	bg_event 18, 45, BGEVENT_READ, ViridianForestTrainerTips4
	bg_event  2,  1, BGEVENT_READ, ViridianForestLeavingSign

	def_object_events
	object_event 16, 43, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, ViridianForestYoungster1Script, -1
	object_event 30, 33, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 4, TrainerBugCatcherVF1, -1
	object_event 30, 19, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 4, TrainerBugCatcherVF2, -1
	object_event  2, 18, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 1, TrainerBugCatcherVF3, -1
	object_event  2, 41, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 0, TrainerLassVF, -1
	object_event 13, 17, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 4, TrainerBugCatcherVF4, -1
	object_event 25, 11, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, ViridianForestPotion1, EVENT_VF_POTION_1
	object_event 12, 29, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, ViridianForestPotion2, EVENT_VF_POTION_2
	object_event  1, 31, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, ViridianForestPokeBall, EVENT_VF_POKE_BALL
	object_event 27, 40, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, ViridianForestYoungster2Script, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
