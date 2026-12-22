	object_const_def
	const EARLSPOKEMONACADEMY_EARL
	const EARLSPOKEMONACADEMY_YOUNGSTER1
	const EARLSPOKEMONACADEMY_GAMEBOY_KID1
	const EARLSPOKEMONACADEMY_GAMEBOY_KID2
	const EARLSPOKEMONACADEMY_YOUNGSTER2
	const EARLSPOKEMONACADEMY_POKEDEX

EarlsPokemonAcademy_MapScripts:
	def_scene_scripts

	def_callbacks

AcademyEarl:
	applymovement EARLSPOKEMONACADEMY_EARL, AcademyEarlSpinMovement
	faceplayer
	opentext
	writetext AcademyEarlIntroText
	yesorno
	iffalse .Part1
	writetext AcademyEarlTeachHowToWinText
	yesorno
	iffalse .Done
.Part1:
	writetext AcademyEarlTeachMoreText
	yesorno
	iffalse .Done
	writetext AcademyEarlTeachHowToRaiseWellText
	waitbutton
	closetext
	end

.Done:
	writetext AcademyEarlNoMoreToTeachText
	waitbutton
	closetext
	end

EarlsPokemonAcademyYoungster1Script:
	jumptextfaceplayer EarlsPokemonAcademyYoungster1Text

EarlsPokemonAcademyGameboyKid1Script:
	faceplayer
	opentext
	writetext EarlsPokemonAcademyGameboyKid1Text
	waitbutton
	closetext
	turnobject EARLSPOKEMONACADEMY_GAMEBOY_KID1, DOWN
	end

EarlsPokemonAcademyGameboyKid2Script:
	faceplayer
	opentext
	writetext EarlsPokemonAcademyGameboyKid2Text
	waitbutton
	closetext
	turnobject EARLSPOKEMONACADEMY_GAMEBOY_KID2, DOWN
	end

EarlsPokemonAcademyYoungster2Script:
	jumptextfaceplayer EarlsPokemonAcademyYoungster2Text

AcademyBlackboard:
	opentext
	writetext AcademyBlackboardText
.Loop:
	loadmenu .BlackboardMenuHeader
	_2dmenu
	closewindow
	ifequal 1, .Poison
	ifequal 2, .Paralysis
	ifequal 3, .Sleep
	ifequal 4, .Burn
	ifequal 5, .Freeze
	closetext
	end

.Poison:
	writetext AcademyPoisonText
	waitbutton
	sjump .Loop

.Paralysis:
	writetext AcademyParalysisText
	waitbutton
	sjump .Loop

.Sleep:
	writetext AcademySleepText
	waitbutton
	sjump .Loop

.Burn:
	writetext AcademyBurnText
	waitbutton
	sjump .Loop

.Freeze:
	writetext AcademyFreezeText
	waitbutton
	sjump .Loop

.BlackboardMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 0, 11, 8
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR ; flags
	dn 3, 2 ; rows, columns
	db 5 ; spacing
	dba .Text
	dbw BANK(@), NULL

.Text:
	db "中毒@"
	db "麻痺@"
	db "睡眠@"
	db "灼傷@"
	db "冰凍@"
	db "離開@"

AcademyNotebook:
	opentext
	writetext AcademyNotebookText
	yesorno
	iffalse .Done
	writetext AcademyNotebookText1
	yesorno
	iffalse .Done
	writetext AcademyNotebookText2
	yesorno
	iffalse .Done
	writetext AcademyNotebookText3
	waitbutton
.Done:
	closetext
	end

AcademyStickerMachine: ; unreferenced
	jumptext AcademyStickerMachineText

AcademyBookshelf:
	jumpstd DifficultBookshelfScript

AcademyEarlSpinMovement:
	turn_head DOWN
	turn_head LEFT
	turn_head UP
	turn_head RIGHT
	turn_head DOWN
	turn_head LEFT
	turn_head UP
	turn_head RIGHT
	turn_head DOWN
	turn_head LEFT
	turn_head UP
	turn_head RIGHT
	turn_head DOWN
	step_end

AcademyEarlIntroText:
	text "初始，我就是！"
	para "寶可夢很棒，"
	line "是的！"
	para "讓你成為更好的"
	line "訓練家，教你"
	cont "我會！"
	para "想知道什麼你？"
	line "想成為贏家"
	cont "是你嗎？"
	done

AcademyEarlTeachHowToWinText:
	text "很好！"
	line "教你，我會！"
	para "對戰時，"
	line "名單最上面的"
	cont "寶可夢先出場！"
	para "改變名單順序，"
	line "對戰變輕鬆，"
	cont "也許！"
	para "還想聽我"
	line "說更多嗎你？"
	done

AcademyEarlTeachMoreText:
	text "那麼，想知道"
	line "怎麼好好培育"
	cont "寶可夢嗎？"
	done

AcademyEarlTeachHowToRaiseWellText:
	text "好！"
	line "教你，我會！"
	para "寶可夢只要"
	line "在對戰中出場，"
	cont "就算很短，"
	cont "也能得到經驗值。"
	para "名單最上面"
	line "放弱的寶可夢。"
	para "對戰中快換下！"
	para "這樣，弱的"
	line "寶可夢強"
	cont "就會變！"
	done

AcademyEarlNoMoreToTeachText:
	text "喔！聰明的學生"
	line "你是！"
	cont "沒有更多可以"
	cont "教了我！"
	para "對寶可夢好"
	line "你一定要！"
	done

EarlsPokemonAcademyYoungster1Text:
	text "我在抄老師"
	line "上課的筆記。"
	para "黑板上的東西"
	line "也得抄下來才行。"
	done

EarlsPokemonAcademyGameboyKid1Text:
	text "我把我最強的"
	line "寶可夢換給了"
	cont "旁邊的人。"
	done

EarlsPokemonAcademyGameboyKid2Text:
	text "咦？"
	line "我剛換到的寶可夢"
	cont "帶著東西！"
	done

EarlsPokemonAcademyYoungster2Text:
	text "攜帶樹果的寶可夢"
	line "會在對戰中"
	cont "自己回復。"
	para "寶可夢還能攜帶"
	line "很多其他道具……"
	para "做筆記"
	line "真的好辛苦……"
	done

AcademyBlackboardText:
	text "黑板上寫著"
	line "寶可夢在對戰中"
	cont "的狀態變化。"
	done

AcademyBlackboardText2: ; unreferenced
	text "要讀哪個主題？"
	done

AcademyPoisonText:
	text "中毒的話，"
	line "寶可夢會不斷"
	cont "減少ＨＰ。"
	para "中毒在對戰後"
	line "也不會消失，"
	cont "走路時也會"
	cont "減少ＨＰ。"
	para "要治療的話，"
	line "就用解毒藥。"
	done

AcademyParalysisText:
	text "麻痺會降低速度，"
	line "還可能無法行動。"
	para "對戰後也不會消失，"
	line "所以要用"
	cont "解麻藥。"
	done

AcademySleepText:
	text "睡著的話，"
	line "寶可夢就"
	cont "無法行動。"
	para "睡著的寶可夢"
	line "在對戰後"
	cont "也不會醒來。"
	para "用解眠藥"
	line "叫醒牠吧。"
	done

AcademyBurnText:
	text "灼傷會不斷"
	line "消耗ＨＰ。"
	para "還會降低攻擊力。"
	para "灼傷在對戰後"
	line "也不會消失。"
	para "治療要用"
	line "燒傷藥。"
	done

AcademyFreezeText:
	text "寶可夢被冰凍的話，"
	line "就什麼都做不了。"
	para "對戰後也會"
	line "一直冰凍著。"
	para "用解凍藥"
	line "幫牠解凍吧。"
	done

AcademyNotebookText:
	text "這是這個孩子"
	line "的筆記本……"
	para "用寶貝球"
	line "捕捉寶可夢。"
	para "隊伍裡最多"
	line "可以有六隻。"
	para "要繼續讀嗎？"
	done

AcademyNotebookText1:
	text "丟寶貝球之前，"
	line "先削弱目標。"
	para "中毒或灼傷的"
	line "寶可夢"
	cont "比較容易抓。"
	para "要繼續讀嗎？"
	done

AcademyNotebookText2:
	text "有些招式會讓"
	line "對手混亂。"
	para "混亂的寶可夢"
	line "可能會攻擊自己。"
	para "離開對戰後，"
	line "混亂就會解除。"
	para "要繼續讀嗎？"
	done

AcademyNotebookText3:
	text "捕捉寶可夢並用來"
	line "對戰的人，就是"
	cont "寶可夢訓練家。"
	para "訓練家應該去"
	line "寶可夢道館，"
	cont "打敗其他訓練家。"
	para "下一頁是……"
	line "空白的！"
	para "男孩：嘿嘿嘿……"
	para "我還沒寫"
	line "下去啦……"
	done

AcademyStickerMachineText:
	text "這台超級機器"
	line "能把資料"
	cont "印成貼紙！"
	done

EarlsPokemonAcademy_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  3, 15, VIOLET_CITY, 3
	warp_event  4, 15, VIOLET_CITY, 3

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_READ, AcademyBookshelf
	bg_event  1,  1, BGEVENT_READ, AcademyBookshelf
	bg_event  3,  0, BGEVENT_READ, AcademyBlackboard
	bg_event  4,  0, BGEVENT_READ, AcademyBlackboard

	def_object_events
	object_event  4,  2, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, AcademyEarl, EVENT_EARLS_ACADEMY_EARL
	object_event  2,  5, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, EarlsPokemonAcademyYoungster1Script, -1
	object_event  3, 11, SPRITE_GAMEBOY_KID, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, EarlsPokemonAcademyGameboyKid1Script, -1
	object_event  4, 11, SPRITE_GAMEBOY_KID, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, EarlsPokemonAcademyGameboyKid2Script, -1
	object_event  4,  7, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, EarlsPokemonAcademyYoungster2Script, -1
	object_event  2,  4, SPRITE_POKEDEX, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, AcademyNotebook, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
