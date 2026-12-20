	object_const_def
	const MANIASHOUSE_ROCKER

ManiasHouse_MapScripts:
	def_scene_scripts

	def_callbacks

ManiaScript:
	faceplayer
	opentext
	checkevent EVENT_MANIA_TOOK_SHUCKIE_OR_LET_YOU_KEEP_HIM
	iftrue .default_postevent
	checkevent EVENT_GOT_SHUCKIE
	iftrue .alreadyhaveshuckie
	writetext ManiaText_AskLookAfterShuckle
	yesorno
	iffalse .refusetotakeshuckie
	special GiveShuckle
	iffalse .partyfull
	writetext ManiaText_TakeCareOfShuckle
	promptbutton
	waitsfx
	writetext ManiaText_GotShuckle
	playsound SFX_KEY_ITEM
	waitsfx
	closetext
	setevent EVENT_GOT_SHUCKIE
	end

.alreadyhaveshuckie
	checkflag ENGINE_GOT_SHUCKIE_TODAY
	iffalse .returnshuckie
	writetext ManiaText_TakeCareOfShuckle
	waitbutton
	closetext
	end

.partyfull
	writetext ManiaText_PartyFull
	waitbutton
	closetext
	end

.refusetotakeshuckie
	writetext ManiaText_IfHeComesBack
	waitbutton
	closetext
	end

.returnshuckie
	writetext ManiaText_CanIHaveMyMonBack
	yesorno
	iffalse .refused
	special ReturnShuckie
	ifequal SHUCKIE_WRONG_MON, .wrong
	ifequal SHUCKIE_REFUSED, .refused
	ifequal SHUCKIE_HAPPY, .superhappy
; BUG: Mania uses wrong dialogue for trying to return Shuckie with no other Pokémon (see docs/bugs_and_glitches.md)
	ifequal SHUCKIE_FAINTED, .default_postevent
	; SHUCKIE_RETURNED
	writetext ManiaText_ThankYou
	waitbutton
	closetext
	setevent EVENT_MANIA_TOOK_SHUCKIE_OR_LET_YOU_KEEP_HIM
	end

.wrong
	writetext ManiaText_ShuckleNotThere
	waitbutton
	closetext
	end

.superhappy
	writetext ManiaText_ShuckleLikesYou
	waitbutton
	closetext
	setevent EVENT_MANIA_TOOK_SHUCKIE_OR_LET_YOU_KEEP_HIM
	end

.refused
	writetext ManiaText_SameAsBeingRobbed
	waitbutton
	closetext
	end

.nothingleft ; unreferenced
	writetext ManiaText_ShuckleIsYourLastMon
	waitbutton
	closetext
	end

.default_postevent
	writetext ManiaText_HappinessSpeech
	waitbutton
	closetext
	end

ManiasHouseUnusedBookshelf: ; unreferenced
	jumpstd PictureBookshelfScript

ManiaText_AskLookAfterShuckle:
	text "我、我嚇壞了！"

	para "剛剛有個跟你差不"
	line "多大、眼神很兇的"
	cont "長髮男生闖進來。"

	para "他嚇得我把珍愛的"
	line "寶可夢交給他了！"

	para "我身邊還剩一隻，"
	line "要是他又回來怎麼"
	cont "辦？"

	para "你看起來很強，"
	line "能幫我暫時照顧"
	cont "這隻寶可夢嗎？"
	done

ManiaText_TakeCareOfShuckle:
	text "喔，太感謝你了！"

	para "請你好好照顧牠喔！"
	done

ManiaText_GotShuckle:
	text "<PLAYER>收下了"
	line "一隻寶可夢。"
	done

ManiaText_PartyFull:
	text "你的同行寶可夢"
	line "已經滿了呢。"
	done

ManiaText_IfHeComesBack:
	text "糟了……要是他"
	line "又回來該怎麼辦？"
	done

ManiaText_CanIHaveMyMonBack:
	text "嗨！我的寶可夢"
	line "過得還好嗎？"

	para "現在應該安全了，"
	line "可以把牠還給我嗎？"
	done

ManiaText_ThankYou:
	text "謝謝你！"
	done

ManiaText_ShuckleNotThere:
	text "咦？你身上沒有帶"
	line "我的寶可夢耶。"
	done

ManiaText_ShuckleLikesYou:
	text "我的寶可夢已經"
	line "很喜歡你了呢。"

	para "好吧，這隻寶可夢"
	line "就送給你吧。"

	para "但要答應我，"
	line "一定要好好待牠喔！"
	done

ManiaText_SameAsBeingRobbed:
	text "不行、不行啦……"
	line "這樣跟被搶走"
	cont "有什麼兩樣啊。"
	done

ManiaText_HappinessSpeech:
	text "對寶可夢來說，"
	line "能跟溫柔的主人"
	cont "在一起就是幸福。"
	done

ManiaText_ShuckleIsYourLastMon:
	text "如果我把寶可夢"
	line "收回去，你要用"
	cont "什麼來對戰呢？"
	done

ManiasHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, CIANWOOD_CITY, 1
	warp_event  3,  7, CIANWOOD_CITY, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  4, SPRITE_ROCKER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ManiaScript, -1
