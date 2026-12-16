	object_const_def
	const AZALEATOWN_AZALEA_ROCKET1
	const AZALEATOWN_GRAMPS
	const AZALEATOWN_TEACHER
	const AZALEATOWN_YOUNGSTER
	const AZALEATOWN_SLOWPOKE1
	const AZALEATOWN_SLOWPOKE2
	const AZALEATOWN_SLOWPOKE3
	const AZALEATOWN_SLOWPOKE4
	const AZALEATOWN_FRUIT_TREE
	const AZALEATOWN_RIVAL
	const AZALEATOWN_AZALEA_ROCKET3
	const AZALEATOWN_KURT_OUTSIDE
	const AZALEATOWN_ETHAN

AzaleaTown_MapScripts:
	def_scene_scripts
	scene_script AzaleaTownNoop1Scene, SCENE_AZALEATOWN_NOOP
	scene_script AzaleaTownNoop2Scene, SCENE_AZALEATOWN_RIVAL_BATTLE
	scene_script AzaleaTownNoop3Scene, SCENE_AZALEATOWN_KURT_RETURNS_GS_BALL

	def_callbacks
	callback MAPCALLBACK_NEWMAP, AzaleaTownFlypointCallback

AzaleaTownNoop1Scene:
	end

AzaleaTownNoop2Scene:
	end

AzaleaTownNoop3Scene:
	end

AzaleaTownFlypointCallback:
	setflag ENGINE_FLYPOINT_AZALEA
	endcallback

AzaleaTownRivalBattleScene1:
	moveobject AZALEATOWN_RIVAL, 11, 11
	moveobject AZALEATOWN_ETHAN, 10, 10
	turnobject PLAYER, RIGHT
	showemote EMOTE_SHOCK, PLAYER, 15
	special FadeOutMusic
	pause 15
	appear AZALEATOWN_RIVAL
	applymovement AZALEATOWN_RIVAL, AzaleaTownRivalBattleApproachMovement1
	turnobject PLAYER, DOWN
	sjump AzaleaTownRivalBattleScript

AzaleaTownRivalBattleScene2:
	moveobject AZALEATOWN_ETHAN, 10, 11
	turnobject PLAYER, RIGHT
	showemote EMOTE_SHOCK, PLAYER, 15
	special FadeOutMusic
	pause 15
	appear AZALEATOWN_RIVAL
	applymovement AZALEATOWN_RIVAL, AzaleaTownRivalBattleApproachMovement2
	turnobject PLAYER, UP
AzaleaTownRivalBattleScript:
	playmusic MUSIC_RIVAL_ENCOUNTER
	opentext
	writetext AzaleaTownRivalBeforeText
	waitbutton
	closetext
	setevent EVENT_RIVAL_AZALEA_TOWN
	checkevent EVENT_GOT_TOTODILE_FROM_ELM
	iftrue .Totodile
	checkevent EVENT_GOT_CHIKORITA_FROM_ELM
	iftrue .Chikorita
	winlosstext AzaleaTownRivalWinText, AzaleaTownRivalLossText
	setlasttalked AZALEATOWN_RIVAL
	loadtrainer RIVAL1, RIVAL1_2_CHIKORITA
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .AfterBattle

.Totodile:
	winlosstext AzaleaTownRivalWinText, AzaleaTownRivalLossText
	setlasttalked AZALEATOWN_RIVAL
	loadtrainer RIVAL1, RIVAL1_2_CYNDAQUIL
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .AfterBattle

.Chikorita:
	winlosstext AzaleaTownRivalWinText, AzaleaTownRivalLossText
	setlasttalked AZALEATOWN_RIVAL
	loadtrainer RIVAL1, RIVAL1_2_TOTODILE
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .AfterBattle

.AfterBattle:
	playmusic MUSIC_RIVAL_AFTER
	opentext
	writetext AzaleaTownRivalAfterText
	waitbutton
	closetext
	turnobject PLAYER, LEFT
	applymovement AZALEATOWN_RIVAL, AzaleaTownRivalBattleExitMovement
	playsound SFX_EXIT_BUILDING
	disappear AZALEATOWN_RIVAL
	waitsfx
	; Ethan (響) immediate follow-up battle (no heal between)
	turnobject PLAYER, RIGHT
	appear AZALEATOWN_ETHAN
	applymovement AZALEATOWN_ETHAN, AzaleaTownEthanApproachMovement
	playmusic MUSIC_RIVAL_ENCOUNTER
	opentext
	writetext AzaleaTownEthanBeforeText
	waitbutton
	closetext
	checkevent EVENT_GOT_TOTODILE_FROM_ELM
	iftrue .EthanTotodile
	checkevent EVENT_GOT_CHIKORITA_FROM_ELM
	iftrue .EthanChikorita
	winlosstext AzaleaTownEthanWinText, AzaleaTownEthanLossText
	setlasttalked AZALEATOWN_ETHAN
	loadtrainer CAL, ETHAN_2_TOTODILE
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .EthanAfter

.EthanTotodile:
	winlosstext AzaleaTownEthanWinText, AzaleaTownEthanLossText
	setlasttalked AZALEATOWN_ETHAN
	loadtrainer CAL, ETHAN_2_CHIKORITA
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .EthanAfter

.EthanChikorita:
	winlosstext AzaleaTownEthanWinText, AzaleaTownEthanLossText
	setlasttalked AZALEATOWN_ETHAN
	loadtrainer CAL, ETHAN_2_CYNDAQUIL
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
.EthanAfter:
	playmusic MUSIC_RIVAL_AFTER
	opentext
	writetext AzaleaTownEthanAfterText
	waitbutton
	closetext
	applymovement AZALEATOWN_ETHAN, AzaleaTownEthanExitMovement
	disappear AZALEATOWN_ETHAN
	setscene SCENE_AZALEATOWN_NOOP
	playmapmusic
	end

AzaleaTownRocket1Script:
	jumptextfaceplayer AzaleaTownRocket1Text

AzaleaTownRocket2Script:
	jumptextfaceplayer AzaleaTownRocket2Text

AzaleaTownGrampsScript:
	faceplayer
	opentext
	checkevent EVENT_CLEARED_SLOWPOKE_WELL
	iftrue .ClearedWell
	writetext AzaleaTownGrampsTextBefore
	waitbutton
	closetext
	end

.ClearedWell:
	writetext AzaleaTownGrampsTextAfter
	waitbutton
	closetext
	end

AzaleaTownTeacherScript:
	jumptextfaceplayer AzaleaTownTeacherText

AzaleaTownYoungsterScript:
	jumptextfaceplayer AzaleaTownYoungsterText

AzaleaTownSlowpokeScript:
	opentext
	writetext AzaleaTownSlowpokeText1
	pause 60
	writetext AzaleaTownSlowpokeText2
	cry SLOWPOKE
	waitbutton
	closetext
	end

UnusedWoosterScript: ; unreferenced
	faceplayer
	opentext
	writetext WoosterText
	cry QUAGSIRE
	waitbutton
	closetext
	end

AzaleaTownCelebiScene:
	applymovement PLAYER, AzaleaTownPlayerLeavesKurtsHouseMovement
	opentext
	writetext AzaleaTownKurtText1
	promptbutton
	turnobject AZALEATOWN_KURT_OUTSIDE, RIGHT
	writetext AzaleaTownKurtText2
	promptbutton
	writetext AzaleaTownKurtText3
	waitbutton
	verbosegiveitem GS_BALL
	turnobject AZALEATOWN_KURT_OUTSIDE, LEFT
	setflag ENGINE_FOREST_IS_RESTLESS
	clearevent EVENT_ILEX_FOREST_LASS
	setevent EVENT_ROUTE_34_ILEX_FOREST_GATE_LASS
	setscene SCENE_AZALEATOWN_NOOP
	closetext
	end

AzaleaTownKurtScript:
	faceplayer
	opentext
	writetext AzaleaTownKurtText3
	waitbutton
	turnobject AZALEATOWN_KURT_OUTSIDE, LEFT
	closetext
	end

AzaleaTownSign:
	jumptext AzaleaTownSignText

KurtsHouseSign:
	jumptext KurtsHouseSignText

AzaleaGymSign:
	jumptext AzaleaGymSignText

SlowpokeWellSign:
	jumptext SlowpokeWellSignText

CharcoalKilnSign:
	jumptext CharcoalKilnSignText

AzaleaTownIlextForestSign:
	jumptext AzaleaTownIlexForestSignText

AzaleaTownPokecenterSign:
	jumpstd PokecenterSignScript

AzaleaTownMartSign:
	jumpstd MartSignScript

WhiteApricornTree:
	fruittree FRUITTREE_AZALEA_TOWN

AzaleaTownHiddenFullHeal:
	hiddenitem FULL_HEAL, EVENT_AZALEA_TOWN_HIDDEN_FULL_HEAL

AzaleaTownRivalBattleApproachMovement1:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	turn_head UP
	step_end

AzaleaTownRivalBattleApproachMovement2:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	turn_head DOWN
	step_end

AzaleaTownRivalBattleExitMovement:
	step LEFT
	step LEFT
	step LEFT
	step_end

AzaleaTownEthanApproachMovement:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step_end

AzaleaTownEthanExitMovement:
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step_end

AzaleaTownPlayerLeavesKurtsHouseMovement:
	step LEFT
	step LEFT
	step UP
	turn_head LEFT
	step_end

AzaleaTownRivalBeforeText:
	text "……我問你。"
	para "火箭隊回來了，"
	line "是真的嗎？"
	para "什麼？你打敗了"
	line "他們？哈！"
	cont "少騙人了。"
	para "不是開玩笑？"
	line "那就讓我看看"
	cont "你有多少本事。"
	done

AzaleaTownRivalWinText:
	text "……哼！"
	line "沒用的寶可夢！"
	para "聽好了，你只是"
	line "因為我的寶可夢"
	cont "太弱才贏的。"
	done

AzaleaTownRivalAfterText:
	text "我討厭弱者。"
	para "寶可夢也好，"
	line "訓練家也好，"
	cont "不管是誰都一樣。"
	para "我要變強，"
	line "把弱者全部"
	cont "消滅掉。"
	para "火箭隊也一樣。"
	para "他們成群結隊時"
	line "就耀武揚威，"
	para "可是一落單，"
	line "就弱得要命。"
	para "我討厭他們全部。"
	para "你給我閃一邊去。"
	line "你這種弱者"
	cont "只會礙事。"
	done

AzaleaTownRivalLossText:
	text "……哼！"
	line "我就知道你在說謊。"
	done

AzaleaTownEthanBeforeText:
	text "響：<PLAYER>！"
	line "這下可別想只靠"
	cont "皮卡丘打贏了喔！"
	para "我在32號道路收服了"
	line "不怕電系的烏波，"
	cont "還孵化了博士的蛋！"
	para "趁你剛打完那傢伙，"
	line "接招吧！"
	done

AzaleaTownEthanWinText:
	text "響：可惡……"
	line "連烏波都擋不住嗎！"
	done

AzaleaTownEthanLossText:
	text "響：太棒了！"
	line "特訓真的有效！"
	done

AzaleaTownEthanAfterText:
	text "響：果然是冠軍，"
	line "沒那麼容易追上。"
	para "我會再跟夥伴們"
	line "好好鍛鍊的！"
	done

AzaleaTownRocket1Text:
	text "裡面很危險，"
	line "所以我在這裡站崗。"
	para "我是不是"
	line "很熱心助人啊？"
	done

AzaleaTownRocket2Text:
	text "你知道美味尾巴嗎？"
	line "聽說很好吃喔！"
	para "我告訴你這個，"
	line "你很高興吧？"
	done

AzaleaTownGrampsTextBefore:
	text "鎮上的呆呆獸"
	line "都不見了……"
	para "聽說牠們的尾巴"
	line "在某個地方"
	cont "被拿去賣了。"
	done

AzaleaTownGrampsTextAfter:
	text "呆呆獸回來了。"
	para "說不定牠們只是"
	line "跑去哪裡"
	cont "偷懶而已。"
	done

AzaleaTownTeacherText:
	text "你是來請鋼鐵"
	line "做球的嗎？"
	para "很多人都是"
	line "為了這個來的。"
	done

AzaleaTownYoungsterText:
	text "穿過檜皮鎮，"
	line "就是櫟樹林。"
	para "可是那些細細的"
	line "樹擋住了路，"
	cont "根本過不去。"
	para "燒炭大叔的"
	line "寶可夢會用居合斬"
	cont "把樹砍倒喔。"
	done

AzaleaTownSlowpokeText1:
	text "呆呆獸：……"
	para "<……> <……> <……>"
	done

AzaleaTownSlowpokeText2:
	text "<……> <……>呵欠？"
	done

WoosterText:
	text "烏波：咕喲……"
	done

AzaleaTownKurtText1:
	text "櫟樹林"
	line "騷動不安！"
	para "到底發生了"
	line "什麼事？"
	done

AzaleaTownKurtText2:
	text "<PLAYER>，"
	line "ＧＳ球還給你！"
	done

AzaleaTownKurtText3:
	text "你能去看看"
	line "櫟樹林為什麼"
	cont "這麼不安嗎？"
	done

AzaleaTownSignText:
	text "檜皮鎮"
	para "人與寶可夢"
	line "幸福和諧共處的"
	cont "城鎮"
	done

KurtsHouseSignText:
	text "鋼鐵的家"
	done

AzaleaGymSignText:
	text "檜皮鎮"
	line "寶可夢道館"
	para "館主：阿筆"
	para "行走的"
	line "蟲寶可夢百科"
	done

SlowpokeWellSignText:
	text "呆呆獸之井"
	para "又名呼雨之井。"
	para "當地人相信"
	line "呆呆獸打呵欠"
	cont "就會下雨。"
	para "根據紀錄，"
	line "四百年前呆呆獸的"
	cont "一個呵欠，"
	cont "終結了一場旱災。"
	done

CharcoalKilnSignText:
	text "燒炭小屋"
	done

AzaleaTownIlexForestSignText:
	text "櫟樹林"
	para "請從關口進入。"
	done

AzaleaTown_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 15,  9, AZALEA_POKECENTER_1F, 1
	warp_event 21, 13, CHARCOAL_KILN, 1
	warp_event 21,  5, AZALEA_MART, 2
	warp_event  9,  5, KURTS_HOUSE, 1
	warp_event 10, 15, AZALEA_GYM, 1
	warp_event 31,  7, SLOWPOKE_WELL_B1F, 1
	warp_event  2, 10, ILEX_FOREST_AZALEA_GATE, 3
	warp_event  2, 11, ILEX_FOREST_AZALEA_GATE, 4

	def_coord_events
	coord_event  5, 10, SCENE_AZALEATOWN_RIVAL_BATTLE, AzaleaTownRivalBattleScene1
	coord_event  5, 11, SCENE_AZALEATOWN_RIVAL_BATTLE, AzaleaTownRivalBattleScene2
	coord_event  9,  6, SCENE_AZALEATOWN_KURT_RETURNS_GS_BALL, AzaleaTownCelebiScene

	def_bg_events
	bg_event 19,  9, BGEVENT_READ, AzaleaTownSign
	bg_event 10,  9, BGEVENT_READ, KurtsHouseSign
	bg_event 14, 15, BGEVENT_READ, AzaleaGymSign
	bg_event 29,  7, BGEVENT_READ, SlowpokeWellSign
	bg_event 19, 13, BGEVENT_READ, CharcoalKilnSign
	bg_event 16,  9, BGEVENT_READ, AzaleaTownPokecenterSign
	bg_event 22,  5, BGEVENT_READ, AzaleaTownMartSign
	bg_event  3,  9, BGEVENT_READ, AzaleaTownIlextForestSign
	bg_event 31,  6, BGEVENT_ITEM, AzaleaTownHiddenFullHeal

	def_object_events
	object_event 31,  9, SPRITE_AZALEA_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, AzaleaTownRocket1Script, EVENT_AZALEA_TOWN_SLOWPOKETAIL_ROCKET
	object_event 21,  9, SPRITE_GRAMPS, SPRITEMOVEDATA_WANDER, 1, 2, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, AzaleaTownGrampsScript, -1
	object_event 15, 13, SPRITE_TEACHER, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 2, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, AzaleaTownTeacherScript, -1
	object_event  7,  9, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, AzaleaTownYoungsterScript, -1
	object_event  8, 17, SPRITE_SLOWPOKE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, AzaleaTownSlowpokeScript, EVENT_AZALEA_TOWN_SLOWPOKES
	object_event 18,  9, SPRITE_SLOWPOKE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, AzaleaTownSlowpokeScript, EVENT_AZALEA_TOWN_SLOWPOKES
	object_event 29,  9, SPRITE_SLOWPOKE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, AzaleaTownSlowpokeScript, EVENT_AZALEA_TOWN_SLOWPOKES
	object_event 15, 15, SPRITE_SLOWPOKE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, AzaleaTownSlowpokeScript, EVENT_AZALEA_TOWN_SLOWPOKES
	object_event  8,  2, SPRITE_FRUIT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, WhiteApricornTree, -1
	object_event 11, 10, SPRITE_AZALEA_ROCKET, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RIVAL_AZALEA_TOWN
	object_event 10, 16, SPRITE_AZALEA_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, AzaleaTownRocket2Script, EVENT_SLOWPOKE_WELL_ROCKETS
	object_event  6,  5, SPRITE_KURT_OUTSIDE, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, AzaleaTownKurtScript, EVENT_AZALEA_TOWN_KURT
	object_event 10, 10, SPRITE_CHRIS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RIVAL_AZALEA_TOWN
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
