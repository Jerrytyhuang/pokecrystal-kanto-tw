	object_const_def
	const OAKSLAB_OAK
	const OAKSLAB_SCIENTIST1
	const OAKSLAB_SCIENTIST2
	const OAKSLAB_SCIENTIST3
	const OAKSLAB_RIVAL
	const OAKSLAB_PIKACHU

OaksLab_MapScripts:
	def_scene_scripts
	scene_script OaksLabNoopScene, SCENE_OAKSLAB_NOOP
	scene_script OaksLabIntroScene, SCENE_OAKSLAB_INTRO
	scene_script OaksLabRivalBattleSceneScript, SCENE_OAKSLAB_RIVAL_BATTLE

	def_callbacks
	callback MAPCALLBACK_OBJECTS, OaksLabFollowPikachuCallback

OaksLabNoopScene:
; Kanto TW round 2: after the Kanto Hall of Fame, Oak calls the player over and gives HM07
	checkevent EVENT_KANTO_HALL_OF_FAME_G1
	iffalse .done
	checkevent EVENT_GOT_HM07_FROM_OAK_TW
	iftrue .done
	sdefer OaksLabWaterfallSceneScript
.done
	end

OaksLabWaterfallSceneScript:
	turnobject OAKSLAB_OAK, DOWN
	showemote EMOTE_SHOCK, OAKSLAB_OAK, 15
	opentext
	writetext OaksLabOakCallsPlayerText
	waitbutton
	closetext
	applymovement PLAYER, OaksLabPlayerWalksToOakMovement
	turnobject PLAYER, UP
OaksLabOakWaterfallScript:
	opentext
	writetext OaksLabOakChampionText
	promptbutton
	verbosegiveitem HM_WATERFALL
	setevent EVENT_GOT_HM07_FROM_OAK_TW
	setevent EVENT_GOT_HM07_WATERFALL ; the Ice Path ball is not needed any more
	writetext OaksLabOakWaterfallText
	waitbutton
	closetext
	end

OaksLabIntroScene:
	sdefer OaksLabTryIntroScript
	end

OaksLabRivalBattleSceneScript:
	end

OaksLabFollowPikachuCallback:
	special InitFollowerPikachu
	endcallback

OaksLabTryIntroScript:
	checkevent EVENT_GOT_STARTER_PIKACHU
	iftrue .Skip
	sjump OaksLabIntroScript
.Skip:
	setscene SCENE_OAKSLAB_NOOP
	end

; Yellow order: Oak hands over Pikachu at his table at the back of the lab,
; the rival demands his own Pokemon (Eevee), and he challenges you at the
; door when you try to leave.  Oak stands at (4, 2); the player walks up
; the aisle to (4, 3) so that Oak is right in front of him.
OaksLabIntroScript:
	applymovement PLAYER, OaksLabPlayerWalksToOakMovement
	turnobject PLAYER, UP
	turnobject OAKSLAB_OAK, DOWN
	opentext
	writetext OaksLabOakThisIsTheOneText
	waitbutton
	closetext
	clearevent EVENT_HIDE_FOLLOWER_PIKACHU
	moveobject OAKSLAB_PIKACHU, 5, 3
	appear OAKSLAB_PIKACHU
	cry PIKACHU
	turnobject OAKSLAB_OAK, DOWN
	turnobject PLAYER, UP
	opentext
	writetext OaksLabOakTakePikachuText
	promptbutton
	; Keep the text window open (as in pret ElmsLab) so the nickname
	; prompt uses the text font, not the overworld sign font.
	givepoke PIKACHU, 5
	closetext
	setevent EVENT_GOT_STARTER_PIKACHU
	special InitFollowerPikachu
	turnobject PLAYER, UP
	opentext
	writetext OaksLabOakAfterGiveText
	waitbutton
	closetext
	; the rival walks over from the table and stands below the player
	applymovement OAKSLAB_RIVAL, OaksLabRivalWalksToPlayerMovement
	turnobject OAKSLAB_RIVAL, UP
	turnobject PLAYER, DOWN
	opentext
	writetext OaksLabRivalWantsOneText
	waitbutton
	closetext
	turnobject PLAYER, UP
	opentext
	writetext OaksLabOakWhoIsHeText
	promptbutton
	checkevent EVENT_NAMED_RIVAL_KANTO
	iftrue .Named
	special NameRival
	setevent EVENT_NAMED_RIVAL_KANTO
.Named:
	writetext OaksLabOakRivalNamedText
	waitbutton
	closetext
	turnobject PLAYER, DOWN
	opentext
	writetext OaksLabRivalTakesEeveeText
	waitbutton
	closetext
	applymovement OAKSLAB_RIVAL, OaksLabRivalReturnsToTableMovement
	turnobject OAKSLAB_RIVAL, UP
	turnobject PLAYER, UP
	opentext
	writetext OaksLabOakGoToViridianText
	waitbutton
	closetext
	setscene SCENE_OAKSLAB_RIVAL_BATTLE
	end

; Leaving the lab: the rival runs in from the door and battles you.
OaksLabRivalBattleWest:
	disappear OAKSLAB_RIVAL
	moveobject OAKSLAB_RIVAL, 4, 11
	sjump OaksLabRivalBattleScript

OaksLabRivalBattleEast:
	disappear OAKSLAB_RIVAL
	moveobject OAKSLAB_RIVAL, 5, 11
OaksLabRivalBattleScript:
	turnobject PLAYER, DOWN
	appear OAKSLAB_RIVAL
	playsound SFX_ENTER_DOOR
	waitsfx
	turnobject OAKSLAB_RIVAL, UP
	turnobject PLAYER, DOWN
	special FadeOutMusic
	playmusic MUSIC_RIVAL_ENCOUNTER
	opentext
	writetext OaksLabRivalChallengeText
	waitbutton
	closetext
	winlosstext OaksLabRivalWinText, OaksLabRivalLossText
	setlasttalked OAKSLAB_RIVAL
	loadtrainer RIVAL1, RIVAL1_EEVEE
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	startbattle
	dontrestartmapmusic
	reloadmap
	iftrue .Won
	playmusic MUSIC_RIVAL_AFTER
	opentext
	writetext OaksLabRivalAfterLossText
	sjump .Finish
.Won:
	setevent EVENT_RIVAL_LAB_WON_G1 ; Yellow wRivalStarter: Flareon/Jolteon instead of Vaporeon
	playmusic MUSIC_RIVAL_AFTER
	opentext
	writetext OaksLabRivalAfterWinText
.Finish:
	waitbutton
	closetext
	turnobject OAKSLAB_RIVAL, UP
	playsound SFX_EXIT_BUILDING
	disappear OAKSLAB_RIVAL
	special HealParty
	setscene SCENE_OAKSLAB_NOOP
	playmapmusic
	end

Oak:
	faceplayer
	checkevent EVENT_KANTO_HALL_OF_FAME_G1
	iffalse .NotChampion
	checkevent EVENT_GOT_HM07_FROM_OAK_TW
	iffalse OaksLabOakWaterfallScript
	opentext
	writetext OaksLabOakGoToJohtoText
	promptbutton
	sjump .Dex
.NotChampion:
	opentext
	checkevent EVENT_DELIVERED_OAKS_PARCEL
	iftrue .AfterParcel
	checkevent EVENT_GOT_OAKS_PARCEL
	iftrue .HasParcel
	checkevent EVENT_GOT_STARTER_PIKACHU
	iftrue .AfterStarter
	writetext OaksLabOakBeforeStarterText
	waitbutton
	closetext
	end

.AfterStarter:
	writetext OaksLabOakGoToViridianText
	waitbutton
	closetext
	end

.HasParcel:
	writetext OaksLabDeliverParcelText1
	playsound SFX_ITEM
	waitsfx
	takeitem OAKS_PARCEL
	setevent EVENT_DELIVERED_OAKS_PARCEL
	clearevent EVENT_HIDE_VIRIDIAN_OLD_MAN_AWAKE
	setmapscene VIRIDIAN_CITY, SCENE_VIRIDIANCITY_NOOP
	writetext OaksLabDeliverParcelText2
	waitbutton
	writetext OaksLabGivePokedexText
	waitbutton
	closetext
	setflag ENGINE_POKEDEX
	loadmem wLastDexMode, DEXMODE_OLD ; Kanto: national (old) order
	setevent EVENT_GOT_POKEDEX_KANTO
	opentext
	writetext OaksLabGotPokedexText
	playsound SFX_ITEM
	waitsfx
	waitbutton
	writetext OaksLabGiveBallsText
	waitbutton
	verbosegiveitem POKE_BALL, 5
	writetext OaksLabAfterBallsText
	waitbutton
	closetext
	clearevent EVENT_HIDE_OAKS_ASSISTANTS
	end

.AfterParcel:
	checkevent EVENT_GOT_POKEDEX_KANTO
	iftrue .Dex
	writetext OaksLabGivePokedexText
	waitbutton
	closetext
	end

.Dex:
	writetext OaksLabOakCheckDexText
	yesorno
	iffalse .DeclinedDex
	special ProfOaksPCBoot
	closetext
	end
.DeclinedDex:
	writetext OaksLabOakAfterDexText
	waitbutton
	closetext
	end

OaksAssistant1Script:
	jumptextfaceplayer OaksAssistant1Text

OaksAssistant2Script:
	jumptextfaceplayer OaksAssistant2Text

OaksAssistant3Script:
	jumptextfaceplayer OaksAssistant3Text

OaksLabRivalScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_STARTER_PIKACHU
	iftrue .After
	writetext OaksLabRivalWaitingText
	waitbutton
	closetext
	end
.After:
	writetext OaksLabRivalAfterText
	waitbutton
	closetext
	end

OaksLabBookshelf:
	jumpstd DifficultBookshelfScript

OaksLabPoster1:
	jumptext OaksLabPoster1Text

OaksLabPoster2:
	jumptext OaksLabPoster2Text

OaksLabTrashcan:
	jumptext OaksLabTrashcanText

OaksLabPC:
	jumptext OaksLabPCText

OaksLabPlayerWalksToOakMovement:
	rept 8
	step UP
	endr
	step_end

OaksLabRivalWalksToPlayerMovement:
	step LEFT
	step LEFT
	step_end

OaksLabRivalReturnsToTableMovement:
	step RIGHT
	step RIGHT
	step_end

OaksLabOakThisIsTheOneText:
	text "大木：來，"
	line "<PLAYER>。"
	para "這就是剛才那隻"
	line "皮卡丘。"
	done

OaksLabOakTakePikachuText:
	text "大木：去吧，"
	line "這是你的了！"
	done

OaksLabOakAfterGiveText:
	text "大木：如果野生"
	line "寶可夢出現，"
	para "你的寶可夢就能"
	line "戰鬥！"

	para "然後，再往下一個"
	line "城鎮前進吧。"
	done

OaksLabRivalWantsOneText:
	text "？？？：爺爺！"
	line "我等得不耐煩了！"

	para "我也要一隻"
	line "寶可夢！"
	done

OaksLabOakWhoIsHeText:
	text "大木：哎呀，這是"
	line "我的孫子。"

	para "他叫什麼名字"
	line "來著？"
	done

OaksLabOakRivalNamedText:
	text "大木：對了，"
	line "是<RIVAL>！"

	para "這隻伊布就交給"
	line "你了，<RIVAL>。"
	done

OaksLabRivalTakesEeveeText:
	text "<RIVAL>：好耶！"
	line "這隻伊布我收下了！"

	para "<PLAYER>，"
	line "別擋我的路！"
	done

OaksLabRivalChallengeText:
	text "<RIVAL>：等一下，"
	line "<PLAYER>！"

	para "我們來比比看"
	line "誰的寶可夢"
	cont "比較強吧！"
	done

OaksLabRivalWinText:
	text "什麼？！"
	line "我的伊布輸了？"
	done

OaksLabRivalLossText:
	text "哈哈！"
	line "我的伊布比較強！"
	done

OaksLabRivalAfterWinText:
	text "<RIVAL>：可惡！"

	para "我要讓我的寶可夢"
	line "多多戰鬥，"
	cont "變得更強！"

	para "<PLAYER>！爺爺！"
	line "再見啦！"
	done

OaksLabRivalAfterLossText:
	text "<RIVAL>：怎麼樣！"
	line "我的寶可夢"
	cont "比較強吧！"

	para "我要讓它多多戰鬥，"
	line "變得更強！"

	para "<PLAYER>！爺爺！"
	line "再見啦！"
	done

OaksLabOakGoToViridianText:
	text "大木：先到北邊的"
	line "常磐市去看看吧。"
	done

OaksLabOakBeforeStarterText:
	text "大木：外面的高草叢"
	line "很危險。"

	para "我等一下有話要"
	line "跟你說。"
	done

OaksLabDeliverParcelText1:
	text "大木：哦，"
	line "<PLAYER>！"

	para "我的老夥伴看起來"
	line "很喜歡你呢。"

	para "你很有成為寶可夢"
	line "訓練家的天分！"

	para "什麼？你有東西"
	line "要給我？"

	para "<PLAYER>把大木的"
	line "包裹交給了大木！"
	done

OaksLabDeliverParcelText2:
	text "啊！這就是我訂的"
	line "特製寶貝球！"
	para "謝謝你，<PLAYER>！"
	done

OaksLabGivePokedexText:
	text "對了，我有件事"
	line "想拜託你。"

	para "這是寶可夢圖鑑。"
	line "它會自動記錄你"
	para "見過和捉到的"
	line "寶可夢。"

	para "把這本未完成的"
	line "圖鑑完成，好嗎？"
	done

OaksLabGotPokedexText:
	text "<PLAYER>得到了"
	line "寶可夢圖鑑！"
	done

OaksLabGiveBallsText:
	text "大木：也給你一些"
	line "寶貝球吧。"

	para "遇到野生寶可夢時，"
	line "就可以捕捉了。"
	done

OaksLabAfterBallsText:
	text "大木：出發吧，"
	line "<PLAYER>！"

	para "這將是一場偉大的"
	line "寶可夢之旅！"
	done

OaksLabOakCallsPlayerText:
	text "大木：喔，"
	line "<PLAYER>！"
	cont "你來得正好！"
	done

OaksLabOakChampionText:
	text "大木：<PLAYER>，"
	line "恭喜你登上"
	cont "名人堂！"

	para "你和皮卡丘"
	line "真的很了不起！"

	para "我的學生"
	line "空木博士在城都的"
	cont "若葉鎮做研究。"

	para "城都有很多"
	line "關都沒有的"
	cont "寶可夢喔！"

	para "去城都看看吧！"
	line "這個送給你！"
	done

OaksLabOakWaterfallText:
	text "那是攀瀑。"
	line "可以爬上瀑布。"

	para "從22號道路的"
	line "寶可夢聯盟接待處"
	cont "往南走，"

	para "穿過都城瀑布，"
	line "就是城都的"
	cont "若葉鎮了！"

	para "我會先跟空木"
	line "說一聲的！"
	done

OaksLabOakGoToJohtoText:
	text "大木：從22號道路"
	line "的接待處往南走，"
	cont "就能到城都了！"

	para "空木博士在"
	line "若葉鎮等你喔！"
	done

OaksLabOakCheckDexText:
	text "大木：對了，"
	line "你的圖鑑進展"
	cont "怎麼樣了？"

	para "要讓我看看嗎？"
	done

OaksLabOakAfterDexText:
	text "大木：如果野生"
	line "寶可夢出現，"
	para "你的寶可夢就能"
	line "戰鬥！"

	para "圖鑑的事，就拜託"
	line "你了。"
	done

OaksLabRivalWaitingText:
	text "<RIVAL>：喂，"
	line "<PLAYER>！"
	para "爺爺還沒回來呢！"
	done

OaksLabRivalAfterText:
	text "<RIVAL>："
	line "我的寶可夢"
	cont "看起來更強！"
	done

OaksAssistant1Text:
	text "博士的廣播節目"
	line "在這裡收聽不到。"

	para "真可惜，我還想聽"
	line "呢。"
	done

OaksAssistant2Text:
	text "多虧你幫忙收集"
	line "圖鑑資料，"
	para "博士的研究"
	line "順利多了。"
	done

OaksAssistant3Text:
	text "別告訴別人，"
	line "大木博士的寶可夢"
	para "講座其實不是"
	line "現場播出的。"
	done

OaksLabPoster1Text:
	text "按下ＳＴＡＲＴ鍵"
	line "可以打開選單。"
	done

OaksLabPoster2Text:
	text "選單裡有「記錄」。"

	para "記得適時保存"
	line "進度。"
	done

OaksLabTrashcanText:
	text "裡面什麼都沒有……"
	done

OaksLabPCText:
	text "電腦上有一封"
	line "電子郵件。"

	para "……"

	para "大木博士，研究"
	line "還順利嗎？"

	para "我這邊也還在努力。"
	line "若英"
	done

OaksLab_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 11, PALLET_TOWN, 3
	warp_event  5, 11, PALLET_TOWN, 3

	def_coord_events
	coord_event  4, 10, SCENE_OAKSLAB_RIVAL_BATTLE, OaksLabRivalBattleWest
	coord_event  5, 10, SCENE_OAKSLAB_RIVAL_BATTLE, OaksLabRivalBattleEast

	def_bg_events
	bg_event  6,  1, BGEVENT_READ, OaksLabBookshelf
	bg_event  7,  1, BGEVENT_READ, OaksLabBookshelf
	bg_event  8,  1, BGEVENT_READ, OaksLabBookshelf
	bg_event  9,  1, BGEVENT_READ, OaksLabBookshelf
	bg_event  0,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  1,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  2,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  3,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  6,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  7,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  8,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  9,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  4,  0, BGEVENT_READ, OaksLabPoster1
	bg_event  5,  0, BGEVENT_READ, OaksLabPoster2
	bg_event  9,  3, BGEVENT_READ, OaksLabTrashcan
	bg_event  0,  1, BGEVENT_READ, OaksLabPC

	def_object_events
	object_event  4,  2, SPRITE_OAK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Oak, -1
	object_event  1,  8, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, OaksAssistant1Script, EVENT_HIDE_OAKS_ASSISTANTS
	object_event  8,  9, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, OaksAssistant2Script, EVENT_HIDE_OAKS_ASSISTANTS
	object_event  1,  4, SPRITE_SCIENTIST, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, OaksAssistant3Script, EVENT_HIDE_OAKS_ASSISTANTS
	object_event  6,  4, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, OaksLabRivalScript, EVENT_HIDE_OAKS_LAB_RIVAL
	object_event  5,  3, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
