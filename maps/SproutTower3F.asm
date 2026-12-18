	object_const_def
	const SPROUTTOWER3F_SAGE1
	const SPROUTTOWER3F_SAGE2
	const SPROUTTOWER3F_SAGE3
	const SPROUTTOWER3F_SAGE4
	const SPROUTTOWER3F_POKE_BALL1
	const SPROUTTOWER3F_POKE_BALL2
	const SPROUTTOWER3F_RIVAL

SproutTower3F_MapScripts:
	def_scene_scripts
	scene_script SproutTower3FNoop1Scene, SCENE_SPROUTTOWER3F_RIVAL_ENCOUNTER
	scene_script SproutTower3FNoop2Scene, SCENE_SPROUTTOWER3F_NOOP

	def_callbacks

SproutTower3FNoop1Scene:
	end

SproutTower3FNoop2Scene:
	end

SproutTower3FRivalScene:
	turnobject PLAYER, UP
	showemote EMOTE_SHOCK, PLAYER, 15
	special FadeOutMusic
	playsound SFX_TACKLE
	playsound SFX_ELEVATOR
	earthquake 79
	pause 15
	playsound SFX_TACKLE
	playsound SFX_ELEVATOR
	earthquake 79
	applymovement PLAYER, SproutTower3FPlayerApproachesRivalMovement
	applymovement SPROUTTOWER3F_RIVAL, SproutTower3FRivalApproachesElderMovement
	opentext
	writetext SproutTowerElderLecturesRivalText
	waitbutton
	closetext
	showemote EMOTE_SHOCK, SPROUTTOWER3F_RIVAL, 15
	turnobject SPROUTTOWER3F_RIVAL, DOWN
	pause 15
	applymovement SPROUTTOWER3F_RIVAL, SproutTower3FRivalLeavesElderMovement
	playmusic MUSIC_RIVAL_ENCOUNTER
	opentext
	writetext SproutTowerRivalOnlyCareAboutStrongText
	waitbutton
	closetext
	turnobject SPROUTTOWER3F_RIVAL, UP
	opentext
	writetext SproutTowerRivalUsedEscapeRopeText
	pause 15
	closetext
	playsound SFX_WARP_TO
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	disappear SPROUTTOWER3F_RIVAL
	waitsfx
	special FadeInFromBlack
	setscene SCENE_SPROUTTOWER3F_NOOP
	special RestartMapMusic
	end

SageLiScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_HM05_FLASH
	iftrue .GotFlash
	writetext SageLiSeenText
	waitbutton
	closetext
	winlosstext SageLiBeatenText, 0
	loadtrainer SAGE, LI
	startbattle
	reloadmapafterbattle
	opentext
	checkitem HM_FLASH
	iftrue .AlreadyHaveFlashHM
	writetext SageLiTakeThisFlashText
	promptbutton
	verbosegiveitem HM_FLASH
	setevent EVENT_GOT_HM05_FLASH
	setevent EVENT_BEAT_SAGE_LI
	writetext SageLiFlashExplanationText
	waitbutton
	closetext
	end

.AlreadyHaveFlashHM:
	writetext SproutTowerAlreadyHaveHMText
	setevent EVENT_GOT_HM05_FLASH
	setevent EVENT_BEAT_SAGE_LI
	waitbutton
	closetext
	end

.GotFlash:
	writetext SageLiAfterBattleText
	waitbutton
	closetext
	end

TrainerSageJin:
	trainer SAGE, JIN, EVENT_BEAT_SAGE_JIN, SageJinSeenText, SageJinBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SageJinAfterBattleText
	waitbutton
	closetext
	end

TrainerSageTroy:
	trainer SAGE, TROY, EVENT_BEAT_SAGE_TROY, SageTroySeenText, SageTroyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SageTroyAfterBattleText
	waitbutton
	closetext
	end

TrainerSageNeal:
	trainer SAGE, NEAL, EVENT_BEAT_SAGE_NEAL, SageNealSeenText, SageNealBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SageNealAfterBattleText
	waitbutton
	closetext
	end

SproutTower3FPainting:
	jumptext SproutTower3FPaintingText

SproutTower3FStatue:
	jumptext SproutTower3FStatueText

SproutTower3FPotion:
	itemball POTION

SproutTower3FEscapeRope:
	itemball ESCAPE_ROPE

SproutTower3FPlayerApproachesRivalMovement:
	step UP
	step UP
	step UP
	step UP
	step_end

SproutTower3FRivalApproachesElderMovement:
	step UP
	step_end

SproutTower3FRivalLeavesElderMovement:
	step RIGHT
	step DOWN
	step_end

SproutTowerElderLecturesRivalText:
	text "長老：你身為"
	line "訓練家確實"
	cont "很有實力。"
	para "依照約定，"
	line "這個秘傳學習器"
	cont "給你。"
	para "不過我要說一句："
	line "你應該更善待"
	cont "你的寶可夢。"
	para "你的戰鬥方式"
	line "太過嚴苛了。"
	para "寶可夢不是"
	line "戰爭的工具……"
	done

SproutTowerRivalOnlyCareAboutStrongText:
	text "……"
	line "……哼！"
	para "自稱長老，"
	line "結果這麼弱。"
	para "這也難怪。"
	para "我才不會輸給那些"
	line "滿嘴要善待寶可夢"
	cont "的笨蛋。"
	para "我只在乎能贏的"
	line "強大寶可夢。"
	para "弱小的寶可夢"
	line "我才不管。"
	done

SproutTowerRivalUsedEscapeRopeText:
	text "阿銀使用了"
	line "離洞繩！"
	done

SageLiSeenText:
	text "你能來真是太好了！"
	para "喇叭芽之塔"
	line "是修行的地方。"
	para "人和寶可夢在這裡"
	line "考驗彼此的羈絆，"
	cont "一起創造"
	cont "光明的未來。"
	para "我是最後的考驗。"
	para "讓我看看你和"
	line "你的寶可夢之間"
	cont "的羈絆吧！"
	done

SageLiBeatenText:
	text "啊，太出色了！"
	done

SageLiTakeThisFlashText:
	text "你和你的寶可夢"
	line "應該能毫無問題地"
	cont "使用這個招式。"
	para "收下這個閃光的"
	line "秘傳學習器吧。"
	done

SageLiFlashExplanationText:
	text "閃光連最黑暗的"
	line "地方都能照亮。"
	para "不過要在對戰外"
	line "使用的話，"
	cont "需要桔梗市道館"
	cont "的徽章。"
	done

SageLiAfterBattleText:
	text "希望你在旅途中"
	line "不斷學習成長。"
	done

SageJinSeenText:
	text "我在寶可夢身上"
	line "修行以求開悟！"
	done

SageJinBeatenText:
	text "我的修行"
	line "還不夠……"
	done

SageJinAfterBattleText:
	text "寶可夢變強，"
	line "訓練家也會變強。"
	para "不，等等。"
	line "是訓練家變強，"
	cont "寶可夢也會變強。"
	done

SageTroySeenText:
	text "讓我看看你有多"
	line "信任你的寶可夢。"
	done

SageTroyBeatenText:
	text "沒錯，你的信任"
	line "是真的！"
	done

SageTroyAfterBattleText:
	text "長老就在"
	line "不遠處了。"
	done

SageNealSeenText:
	text "長老的秘傳學習器"
	line "連漆黑的黑暗"
	cont "都能照亮。"
	done

SageNealBeatenText:
	text "發亮的是"
	line "我的頭啊！"
	done

SageNealAfterBattleText:
	text "願光明照亮"
	line "你的旅途。"
	done

SproutTower3FPaintingText:
	text "一幅氣勢磅礡的"
	line "喇叭芽畫作。"
	done

SproutTower3FStatueText:
	text "寶可夢的雕像……"
	para "看起來非常莊嚴。"
	done

SproutTowerAlreadyHaveHMText:
	text "啊，你已經有啦？"
	line "那我就給有緣人啦。"
	done

SproutTower3F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 10, 14, SPROUT_TOWER_2F, 4

	def_coord_events
	coord_event 11,  9, SCENE_SPROUTTOWER3F_RIVAL_ENCOUNTER, SproutTower3FRivalScene

	def_bg_events
	bg_event  8,  1, BGEVENT_READ, SproutTower3FStatue
	bg_event 11,  1, BGEVENT_READ, SproutTower3FStatue
	bg_event  9,  0, BGEVENT_READ, SproutTower3FPainting
	bg_event 10,  0, BGEVENT_READ, SproutTower3FPainting
	bg_event  5, 15, BGEVENT_READ, SproutTower3FStatue
	bg_event 14, 15, BGEVENT_READ, SproutTower3FStatue

	def_object_events
	object_event  8, 13, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerSageJin, -1
	object_event  8,  8, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 2, TrainerSageTroy, -1
	object_event 10,  2, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, SageLiScript, -1
	object_event 11, 11, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerSageNeal, -1
	object_event  6, 14, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SproutTower3FPotion, EVENT_SPROUT_TOWER_3F_POTION
	object_event 14,  1, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SproutTower3FEscapeRope, EVENT_SPROUT_TOWER_3F_ESCAPE_ROPE
	object_event 10,  4, SPRITE_RIVAL, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RIVAL_SPROUT_TOWER
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
