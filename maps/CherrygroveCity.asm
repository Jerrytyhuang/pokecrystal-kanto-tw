	object_const_def
	const CHERRYGROVECITY_GRAMPS
	const CHERRYGROVECITY_RIVAL
	const CHERRYGROVECITY_TEACHER
	const CHERRYGROVECITY_YOUNGSTER
	const CHERRYGROVECITY_FISHER
	const CHERRYGROVECITY_ETHAN

CherrygroveCity_MapScripts:
	def_scene_scripts
	scene_script CherrygroveCityNoop1Scene, SCENE_CHERRYGROVECITY_NOOP
	scene_script CherrygroveCityNoop2Scene, SCENE_CHERRYGROVECITY_MEET_RIVAL

	def_callbacks
	callback MAPCALLBACK_NEWMAP, CherrygroveCityFlypointCallback

CherrygroveCityNoop1Scene:
	end

CherrygroveCityNoop2Scene:
	end

CherrygroveCityFlypointCallback:
	setflag ENGINE_FLYPOINT_CHERRYGROVE
	endcallback

CherrygroveCityGuideGent:
	faceplayer
	opentext
	writetext GuideGentIntroText
	yesorno
	iffalse .No
	sjump .Yes
.Yes:
	writetext GuideGentTourText1
	waitbutton
	closetext
	playmusic MUSIC_SHOW_ME_AROUND
	follow CHERRYGROVECITY_GRAMPS, PLAYER
	applymovement CHERRYGROVECITY_GRAMPS, GuideGentMovement1
	opentext
	writetext GuideGentPokecenterText
	waitbutton
	closetext
	applymovement CHERRYGROVECITY_GRAMPS, GuideGentMovement2
	turnobject PLAYER, UP
	opentext
	writetext GuideGentMartText
	waitbutton
	closetext
	applymovement CHERRYGROVECITY_GRAMPS, GuideGentMovement3
	turnobject PLAYER, UP
	opentext
	writetext GuideGentRoute30Text
	waitbutton
	closetext
	applymovement CHERRYGROVECITY_GRAMPS, GuideGentMovement4
	turnobject PLAYER, LEFT
	opentext
	writetext GuideGentSeaText
	waitbutton
	closetext
	applymovement CHERRYGROVECITY_GRAMPS, GuideGentMovement5
	turnobject PLAYER, UP
	pause 60
	turnobject CHERRYGROVECITY_GRAMPS, LEFT
	turnobject PLAYER, RIGHT
	opentext
	writetext GuideGentGiftText
	promptbutton
	getstring STRING_BUFFER_4, .mapcardname
	scall .JumpstdReceiveItem
	setflag ENGINE_MAP_CARD
	writetext GotMapCardText
	promptbutton
	writetext GuideGentPokegearText
	waitbutton
	closetext
	stopfollow
	special RestartMapMusic
	turnobject PLAYER, UP
	applymovement CHERRYGROVECITY_GRAMPS, GuideGentMovement6
	playsound SFX_ENTER_DOOR
	disappear CHERRYGROVECITY_GRAMPS
	clearevent EVENT_GUIDE_GENT_VISIBLE_IN_CHERRYGROVE
	waitsfx
	end

.JumpstdReceiveItem:
	jumpstd ReceiveItemScript
	end

.mapcardname
	db "地圖卡@"

.No:
	writetext GuideGentNoText
	waitbutton
	closetext
	end

CherrygroveRivalSceneSouth:
	moveobject CHERRYGROVECITY_RIVAL, 39, 7
	moveobject CHERRYGROVECITY_ETHAN, 38, 8
	sjump CherrygroveRivalSceneCommon

CherrygroveRivalSceneNorth:
	moveobject CHERRYGROVECITY_ETHAN, 38, 7
CherrygroveRivalSceneCommon:
	turnobject PLAYER, RIGHT
	showemote EMOTE_SHOCK, PLAYER, 15
	special FadeOutMusic
	pause 15
	appear CHERRYGROVECITY_RIVAL
	applymovement CHERRYGROVECITY_RIVAL, CherrygroveCity_RivalWalksToYou
	turnobject PLAYER, RIGHT
	playmusic MUSIC_RIVAL_ENCOUNTER
	opentext
	writetext CherrygroveRivalText_Seen
	waitbutton
	closetext
	checkevent EVENT_GOT_TOTODILE_FROM_ELM
	iftrue .Totodile
	checkevent EVENT_GOT_CHIKORITA_FROM_ELM
	iftrue .Chikorita
	winlosstext RivalCherrygroveWinText, RivalCherrygroveLossText
	setlasttalked CHERRYGROVECITY_RIVAL
	loadtrainer RIVAL1, RIVAL1_1_CHIKORITA
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .AfterVictorious

.Totodile:
	winlosstext RivalCherrygroveWinText, RivalCherrygroveLossText
	setlasttalked CHERRYGROVECITY_RIVAL
	loadtrainer RIVAL1, RIVAL1_1_CYNDAQUIL
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .AfterVictorious

.Chikorita:
	winlosstext RivalCherrygroveWinText, RivalCherrygroveLossText
	setlasttalked CHERRYGROVECITY_RIVAL
	loadtrainer RIVAL1, RIVAL1_1_TOTODILE
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
.AfterVictorious:
	playmusic MUSIC_RIVAL_AFTER
	opentext
	writetext CherrygroveRivalText_YouWon
	waitbutton
	closetext
.FinishRival:
	playsound SFX_TACKLE
	applymovement PLAYER, CherrygroveCity_RivalPushesYouOutOfTheWay
	turnobject PLAYER, LEFT
	applymovement CHERRYGROVECITY_RIVAL, CherrygroveCity_RivalExitsStageLeft
	disappear CHERRYGROVECITY_RIVAL
	; Ethan (響) immediate follow-up battle (no heal between)
	turnobject PLAYER, RIGHT
	appear CHERRYGROVECITY_ETHAN
	applymovement CHERRYGROVECITY_ETHAN, CherrygroveCity_EthanWalksToYou
	playmusic MUSIC_RIVAL_ENCOUNTER
	opentext
	writetext CherrygroveEthanBeforeText
	waitbutton
	closetext
	checkevent EVENT_GOT_TOTODILE_FROM_ELM
	iftrue .EthanTotodile
	checkevent EVENT_GOT_CHIKORITA_FROM_ELM
	iftrue .EthanChikorita
	winlosstext CherrygroveEthanWinText, CherrygroveEthanLossText
	setlasttalked CHERRYGROVECITY_ETHAN
	loadtrainer CAL, ETHAN_1_TOTODILE
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .EthanWon

.EthanTotodile:
	winlosstext CherrygroveEthanWinText, CherrygroveEthanLossText
	setlasttalked CHERRYGROVECITY_ETHAN
	loadtrainer CAL, ETHAN_1_CHIKORITA
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .EthanWon

.EthanChikorita:
	winlosstext CherrygroveEthanWinText, CherrygroveEthanLossText
	setlasttalked CHERRYGROVECITY_ETHAN
	loadtrainer CAL, ETHAN_1_CYNDAQUIL
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
.EthanWon:
	playmusic MUSIC_RIVAL_AFTER
	opentext
	writetext CherrygroveEthanAfterWinText
	waitbutton
	closetext
	applymovement CHERRYGROVECITY_ETHAN, CherrygroveCity_EthanExits
	disappear CHERRYGROVECITY_ETHAN
	setscene SCENE_CHERRYGROVECITY_NOOP
	playmapmusic
	end

CherrygroveTeacherScript:
	faceplayer
	opentext
	checkflag ENGINE_MAP_CARD
	iftrue .HaveMapCard
	writetext CherrygroveTeacherText_NoMapCard
	waitbutton
	closetext
	end

.HaveMapCard:
	writetext CherrygroveTeacherText_HaveMapCard
	waitbutton
	closetext
	end

CherrygroveYoungsterScript:
	faceplayer
	opentext
	checkflag ENGINE_POKEDEX
	iftrue .HavePokedex
	writetext CherrygroveYoungsterText_NoPokedex
	waitbutton
	closetext
	end

.HavePokedex:
	writetext CherrygroveYoungsterText_HavePokedex
	waitbutton
	closetext
	end

MysticWaterGuy:
	faceplayer
	opentext
	checkevent EVENT_GOT_MYSTIC_WATER_IN_CHERRYGROVE
	iftrue .After
	writetext MysticWaterGuyTextBefore
	promptbutton
	verbosegiveitem MYSTIC_WATER
	iffalse .Exit
	setevent EVENT_GOT_MYSTIC_WATER_IN_CHERRYGROVE
.After:
	writetext MysticWaterGuyTextAfter
	waitbutton
.Exit:
	closetext
	end

CherrygroveCitySign:
	jumptext CherrygroveCitySignText

GuideGentsHouseSign:
	jumptext GuideGentsHouseSignText

CherrygroveCityPokecenterSign:
	jumpstd PokecenterSignScript

CherrygroveCityMartSign:
	jumpstd MartSignScript

GuideGentMovement1:
	step LEFT
	step LEFT
	step UP
	step LEFT
	turn_head UP
	step_end

GuideGentMovement2:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	turn_head UP
	step_end

GuideGentMovement3:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	turn_head UP
	step_end

GuideGentMovement4:
	step LEFT
	step LEFT
	step LEFT
	step DOWN
	step LEFT
	step LEFT
	step LEFT
	step DOWN
	turn_head LEFT
	step_end

GuideGentMovement5:
	step DOWN
	step DOWN
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step DOWN
	step DOWN
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	turn_head UP
	step_end

GuideGentMovement6:
	step UP
	step UP
	step_end

CherrygroveCity_RivalWalksToYou:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step_end

CherrygroveCity_RivalPushesYouOutOfTheWay:
	big_step DOWN
	turn_head UP
	step_end

CherrygroveCity_UnusedMovementData: ; unreferenced
	step LEFT
	turn_head DOWN
	step_end

CherrygroveCity_RivalExitsStageLeft:
	big_step LEFT
	big_step LEFT
	big_step LEFT
	big_step LEFT
	big_step UP
	big_step UP
	big_step LEFT
	big_step LEFT
	step_end

CherrygroveCity_EthanWalksToYou:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step_end

CherrygroveCity_EthanExits:
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step_end

GuideGentIntroText:
	text "你是新來的"
	line "訓練家吧？"
	cont "我一看就知道！"
	para "沒關係！"
	line "每個人都有"
	cont "新手的時候！"
	para "如果你願意，"
	line "我可以教你"
	cont "一些事情。"
	done

GuideGentTourText1:
	text "好，那就"
	line "跟我來吧！"
	done

GuideGentPokecenterText:
	text "這是寶可夢中心。"
	line "能立刻治好"
	cont "你的寶可夢。"
	para "你會經常"
	line "用到這裡，"
	cont "最好先了解一下。"
	done

GuideGentMartText:
	text "這是"
	line "寶可夢友好商店。"
	para "這裡有賣捕捉"
	line "野生寶可夢用的"
	cont "精靈球和其他"
	cont "有用的道具。"
	done

GuideGentRoute30Text:
	text "從這邊出去"
	line "就是30號道路。"
	para "訓練家們會在那裡"
	line "用自豪的寶可夢"
	cont "對戰。"
	done

GuideGentSeaText:
	text "如你所見，"
	line "這裡是大海。"
	para "有些寶可夢"
	line "只能在水裡找到。"
	done

GuideGentGiftText:
	text "這裡……"
	para "是我的家！"
	line "謝謝你陪我。"
	para "送你一個小禮物吧。"
	done

GotMapCardText:
	text "<PLAYER>的寶可夢"
	line "裝置現在有"
	cont "地圖了！"
	done

GuideGentPokegearText:
	text "寶可夢裝置"
	line "加上越多卡片"
	cont "就越好用。"
	para "祝你旅途順利！"
	done

GuideGentNoText:
	text "喔……"
	line "這可是我的興趣……"
	para "好吧，想來的話"
	line "隨時來找我。"
	done

CherrygroveRivalText_Seen:
	text "<……> <……> <……>"
	para "你在研究所"
	line "拿到寶可夢了吧。"
	para "真浪費。"
	line "給你這種弱者。"
	para "<……> <……> <……>"
	para "聽不懂我在說什麼嗎"
	line "？"
	para "哼，我也有"
	line "很強的寶可夢。"
	para "就讓你見識一下！"
	done

RivalCherrygroveWinText:
	text "哼。"
	line "贏了很開心嗎？"
	done

CherrygroveRivalText_YouLost:
	text "<……> <……> <……>"
	para "我的名字是？？？。"
	para "我要成為世界上"
	line "最強的寶可夢"
	cont "訓練家。"
	done

RivalCherrygroveLossText:
	text "哼。"
	line "真是浪費時間。"
	done

CherrygroveRivalText_YouWon:
	text "<……> <……> <……>"
	para "我的名字是？？？。"
	para "我要成為世界上"
	line "最強的寶可夢"
	cont "訓練家。"
	done

CherrygroveEthanBeforeText:
	text "響：<PLAYER>！"
	line "剛才那個人是誰啊？"
	para "不過既然你在這裡，"
	line "趁現在連我這關也"
	cont "一起接下吧！"
	done

CherrygroveEthanWinText:
	text "響：哇！連戰兩場"
	line "還這麼強……"
	done

CherrygroveEthanLossText:
	text "響：太好了！"
	line "這次我抓到節奏了！"
	done

CherrygroveEthanAfterWinText:
	text "響：不愧是冠軍！"
	line "連皮卡丘加上新夥伴"
	cont "都這麼難對付……"
	para "我也會繼續鍛鍊的，"
	line "下次再見面時，我"
	cont "一定會變得更強！"
	done

CherrygroveEthanAfterLossText:
	text "響：嘿嘿，雖然是"
	line "趁你剛打完那個人，"
	cont "但贏了就是贏了！"
	para "我們各自去變強，"
	line "下次再好好較量！"
	done

CherrygroveTeacherText_NoMapCard:
	text "你跟寶可夢中心"
	line "旁邊的老爺爺"
	cont "說過話了嗎？"
	para "他會把城都的地圖"
	line "裝進你的"
	cont "寶可夢裝置喔。"
	done

CherrygroveTeacherText_HaveMapCard:
	text "跟寶可夢在一起，"
	line "去哪裡都很開心。"
	done

CherrygroveYoungsterText_NoPokedex:
	text "寶可夢爺爺的家"
	line "還在更前面喔。"
	done

CherrygroveYoungsterText_HavePokedex:
	text "我跟路上的"
	line "訓練家對戰了。"
	para "我的寶可夢輸了，"
	line "被打得好慘！"
	para "得帶牠們去"
	line "寶可夢中心才行。"
	done

MysticWaterGuyTextBefore:
	text "我抓到的寶可夢"
	line "帶著一個道具。"
	para "我想那是"
	line "神秘水滴。"
	para "我用不到，"
	line "你要嗎？"
	done

MysticWaterGuyTextAfter:
	text "那我就繼續"
	line "釣魚囉。"
	done

CherrygroveCitySignText:
	text "吉花市"
	para "可愛芬芳的"
	line "花朵之城"
	done

GuideGentsHouseSignText:
	text "嚮導老爺爺的家"
	done

CherrygroveCity_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 23,  3, CHERRYGROVE_MART, 2
	warp_event 29,  3, CHERRYGROVE_POKECENTER_1F, 1
	warp_event 17,  7, CHERRYGROVE_GYM_SPEECH_HOUSE, 1
	warp_event 25,  9, GUIDE_GENTS_HOUSE, 1
	warp_event 31, 11, CHERRYGROVE_EVOLUTION_SPEECH_HOUSE, 1

	def_coord_events
	coord_event 33,  6, SCENE_CHERRYGROVECITY_MEET_RIVAL, CherrygroveRivalSceneNorth
	coord_event 33,  7, SCENE_CHERRYGROVECITY_MEET_RIVAL, CherrygroveRivalSceneSouth

	def_bg_events
	bg_event 30,  8, BGEVENT_READ, CherrygroveCitySign
	bg_event 23,  9, BGEVENT_READ, GuideGentsHouseSign
	bg_event 24,  3, BGEVENT_READ, CherrygroveCityMartSign
	bg_event 30,  3, BGEVENT_READ, CherrygroveCityPokecenterSign

	def_object_events
	object_event 32,  6, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CherrygroveCityGuideGent, EVENT_GUIDE_GENT_IN_HIS_HOUSE
	object_event 39,  6, SPRITE_RIVAL, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RIVAL_CHERRYGROVE_CITY
	object_event 27, 12, SPRITE_TEACHER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, CherrygroveTeacherScript, -1
	object_event 23,  7, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, CherrygroveYoungsterScript, -1
	object_event  7, 12, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, MysticWaterGuy, -1
	object_event 38,  8, SPRITE_CHRIS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RIVAL_CHERRYGROVE_CITY
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
