	object_const_def
	const CELADONMANSIONROOFHOUSE_PHARMACIST

CeladonMansionRoofHouse_MapScripts:
	def_scene_scripts

	def_callbacks

CeladonMansionRoofHousePharmacistScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_TM03_CURSE
	iftrue .GotCurse
	writetext CeladonMansionRoofHousePharmacistIntroText
	promptbutton
	checktime NITE
	iftrue .Night
	writetext CeladonMansionRoofHousePharmacistNotNightText
	waitbutton
	closetext
	end

.Night:
	writetext CeladonMansionRoofHousePharmacistStoryText
	promptbutton
	verbosegiveitem TM_CURSE
	iffalse .NoRoom
	setevent EVENT_GOT_TM03_CURSE
.GotCurse:
	writetext CeladonMansionRoofHousePharmacistCurseText
	waitbutton
.NoRoom:
	closetext
	end

CeladonMansionRoofHousePharmacistIntroText:
	text "讓我來講個"
	line "恐怖的故事吧……"
	done

CeladonMansionRoofHousePharmacistNotNightText:
	text "不過，外面還"
	line "這麼亮的話，"
	cont "講起來也不夠嚇人。"

	para "太陽下山之後"
	line "再來吧，好嗎？"
	done

CeladonMansionRoofHousePharmacistStoryText:
	text "從前從前，"
	line "有個小男孩"

	para "收到了一台"
	line "全新的腳踏車……"

	para "他迫不及待地"
	line "馬上騎出門試車……"

	para "結果騎得太開心，"
	line "連太陽下山了"
	cont "都沒發現……"

	para "在伸手不見五指的"
	line "夜裡騎回家時，"
	cont "車子突然變慢了！"

	para "踏板變得"
	line "好重好重！"

	para "當他停下腳時，"
	line "腳踏車竟然開始"
	cont "往後滑動！"

	para "簡直就像腳踏車"
	line "被下了詛咒，"
	cont "想把他拖進深淵！"

	para "……"

	para "……"

	para "呀啊啊啊啊！"

	para "原來小男孩正在"
	line "單車道上往山坡"
	cont "上面騎啦！"

	para "……"
	line "咚咚、咚咚！"

	para "謝謝你耐心聽完，"
	line "這個招式學習器"
	cont "０３就送給你吧！"
	done

CeladonMansionRoofHousePharmacistCurseText:
	text "招式學習器０３"
	line "是詛咒。"

	para "那是個會慢慢"
	line "削減對手ＨＰ的"
	cont "恐怖招式喔。"
	done

CeladonMansionRoofHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, CELADON_MANSION_ROOF, 3
	warp_event  3,  7, CELADON_MANSION_ROOF, 3

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  2, SPRITE_PHARMACIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 2, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, CeladonMansionRoofHousePharmacistScript, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
