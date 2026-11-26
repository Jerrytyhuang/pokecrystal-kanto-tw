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

	def_callbacks
	callback MAPCALLBACK_OBJECTS, OaksLabFollowPikachuCallback

OaksLabNoopScene:
	end

OaksLabIntroScene:
	sdefer OaksLabTryIntroScript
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

OaksLabIntroScript:
	applymovement PLAYER, OaksLabPlayerStepsInMovement
	turnobject OAKSLAB_OAK, DOWN
	appear OAKSLAB_RIVAL
	opentext
	writetext OaksLabOakThisIsTheOneText
	waitbutton
	closetext
	clearevent EVENT_HIDE_FOLLOWER_PIKACHU
	moveobject OAKSLAB_PIKACHU, 5, 3
	appear OAKSLAB_PIKACHU
	cry PIKACHU
	opentext
	writetext OaksLabOakTakePikachuText
	promptbutton
	; Keep the text window open (as in pret ElmsLab) so the nickname
	; prompt uses the text font, not the overworld sign font.
	givepoke PIKACHU, 5
	closetext
	setevent EVENT_GOT_STARTER_PIKACHU
	special InitFollowerPikachu
	opentext
	writetext OaksLabOakAfterGiveText
	waitbutton
	closetext
	turnobject OAKSLAB_RIVAL, UP
	opentext
	writetext OaksLabRivalTakeEeveeText
	promptbutton
	checkevent EVENT_NAMED_RIVAL_KANTO
	iftrue .Named
	special NameRival
	setevent EVENT_NAMED_RIVAL_KANTO
.Named:
	writetext OaksLabOakRivalNamedText
	waitbutton
	writetext OaksLabOakGoToViridianText
	waitbutton
	closetext
	setscene SCENE_OAKSLAB_NOOP
	end

Oak:
	faceplayer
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

OaksLabPlayerStepsInMovement:
	step UP
	step UP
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

OaksLabRivalTakeEeveeText:
	text "？？？：哼！"
	line "我也要拿更好的"
	cont "寶可夢！"

	para "大木：這是我的"
	line "孫子。他叫什麼"
	cont "名字來著？"
	done

OaksLabOakRivalNamedText:
	text "大木：對了，"
	line "是<RIVAL>！"

	para "這隻伊布就交給"
	line "你了，<RIVAL>。"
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
	object_event  6,  4, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, OaksLabRivalScript, -1
	object_event  5,  3, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_HIDE_FOLLOWER_PIKACHU
