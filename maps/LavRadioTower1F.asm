	object_const_def
	const LAVRADIOTOWER1F_RECEPTIONIST
	const LAVRADIOTOWER1F_OFFICER
	const LAVRADIOTOWER1F_SUPER_NERD1
	const LAVRADIOTOWER1F_GENTLEMAN
	const LAVRADIOTOWER1F_SUPER_NERD2

LavRadioTower1F_MapScripts:
	def_scene_scripts

	def_callbacks

LavRadioTower1FReceptionistScript:
	jumptextfaceplayer LavRadioTower1FReceptionistText

LavRadioTower1FOfficerScript:
	jumptextfaceplayer LavRadioTower1FOfficerText

LavRadioTower1FSuperNerd1Script:
	jumptextfaceplayer LavRadioTower1FSuperNerd1Text

LavRadioTower1FGentlemanScript:
	faceplayer
	opentext
	checkflag ENGINE_EXPN_CARD
	iftrue .GotExpnCard
	checkevent EVENT_RETURNED_MACHINE_PART
	iftrue .ReturnedMachinePart
	writetext LavRadioTower1FGentlemanText
	waitbutton
	closetext
	end

.ReturnedMachinePart:
	writetext LavRadioTower1FGentlemanText_ReturnedMachinePart
	promptbutton
	getstring STRING_BUFFER_4, .expncardname
	scall .receiveitem
	setflag ENGINE_EXPN_CARD
.GotExpnCard:
	writetext LavRadioTower1FGentlemanText_GotExpnCard
	waitbutton
	closetext
	end

.receiveitem:
	jumpstd ReceiveItemScript
	end

.expncardname
	db "擴充卡@"

LavRadioTower1FSuperNerd2Script:
	faceplayer
	opentext
	checkflag ENGINE_EXPN_CARD
	iftrue .GotExpnCard
	writetext LavRadioTower1FSuperNerd2Text
	waitbutton
	closetext
	end

.GotExpnCard:
	writetext LavRadioTower1FSuperNerd2Text_GotExpnCard
	waitbutton
	closetext
	end

LavRadioTower1FDirectory:
	jumptext LavRadioTower1FDirectoryText

LavRadioTower1FPokeFluteSign:
	jumptext LavRadioTower1FPokeFluteSignText

LavRadioTower1FReferenceLibrary: ; unreferenced
	jumptext LavRadioTower1FReferenceLibraryText

LavRadioTower1FReceptionistText:
	text "歡迎光臨！"
	line "請自由參觀這一層。"
	done

LavRadioTower1FOfficerText:
	text "抱歉，目前只開放"
	line "參觀一樓。"

	para "自從城都的電台"
	line "被壞蛋佔領後，"
	cont "我們加強了警備。"
	done

LavRadioTower1FSuperNerd1Text:
	text "這裡有很多人"
	line "正在努力工作。"

	para "一定都在為製作好"
	line "節目而打拚吧。"
	done

LavRadioTower1FGentlemanText:
	text "喔不，這下糟了！"

	para "發電廠停擺後，"
	line "我們就無法廣播了。"

	para "要是不能廣播，我的"
	line "心血就全都白費了！"
	done

LavRadioTower1FGentlemanText_ReturnedMachinePart:
	text "啊！你就是解決"
	line "發電廠問題的"
	cont "<PLAY_G>吧！"

	para "多虧了你，我保住了"
	line "工作！真是大恩人！"

	para "請收下這個"
	line "當作謝禮。"
	done

LavRadioTower1FGentlemanText_GotExpnCard:
	text "有了它，就能收聽"
	line "關都的廣播節目了。"

	para "嘎哈哈哈哈！"
	done

LavRadioTower1FSuperNerd2Text:
	text "嗨！我是超級"
	line "音樂總監！"

	para "咦？你的寶可裝置"
	line "聽不到我的節目？"

	para "拿到擴充卡後就能"
	line "收聽囉！"
	done

LavRadioTower1FSuperNerd2Text_GotExpnCard:
	text "嗨！我是超級"
	line "音樂總監！"

	para "空中播放的美妙旋律"
	line "都是我負責的！"

	para "快打開收音機"
	line "享受音樂吧！"
	done

LavRadioTower1FDirectoryText:
	text "１樓：櫃台"
	line "２樓：營業部"

	para "３樓：總務部"
	line "４樓：製作部"

	para "５樓：局長室"
	done

LavRadioTower1FPokeFluteSignText:
	text "２０頻道：寶可夢"
	line "之笛的溫柔樂聲"

	para "讓寶可夢精神百倍！"
	done

LavRadioTower1FReferenceLibraryText:
	text "哇！整架子的寶可夢"
	line "ＣＤ和錄影帶。"

	para "這裡應該是"
	line "資料室吧。"
	done

LavRadioTower1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, LAVENDER_TOWN, 7
	warp_event  3,  7, LAVENDER_TOWN, 7

	def_coord_events

	def_bg_events
	bg_event 11,  0, BGEVENT_READ, LavRadioTower1FDirectory
	bg_event  5,  0, BGEVENT_READ, LavRadioTower1FPokeFluteSign

	def_object_events
	object_event  6,  6, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, LavRadioTower1FReceptionistScript, -1
	object_event 15,  1, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, LavRadioTower1FOfficerScript, -1
	object_event  1,  3, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, LavRadioTower1FSuperNerd1Script, -1
	object_event  9,  1, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, LavRadioTower1FGentlemanScript, -1
	object_event 14,  6, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, LavRadioTower1FSuperNerd2Script, -1
