	object_const_def
	const POKEMONFANCLUB_CHAIRMAN
	const POKEMONFANCLUB_RECEPTIONIST
	const POKEMONFANCLUB_CLEFAIRY_GUY
	const POKEMONFANCLUB_TEACHER
	const POKEMONFANCLUB_FAIRY
	const POKEMONFANCLUB_ODDISH

PokemonFanClub_MapScripts:
	def_scene_scripts

	def_callbacks

PokemonFanClubChairmanScript:
	faceplayer
	opentext
	checkevent EVENT_LISTENED_TO_FAN_CLUB_PRESIDENT
	iftrue .HeardSpeech
	checkevent EVENT_LISTENED_TO_FAN_CLUB_PRESIDENT_BUT_BAG_WAS_FULL
	iftrue .HeardSpeechButBagFull
	writetext PokemonFanClubChairmanDidYouVisitToHearAboutMyMonText
	yesorno
	iffalse .NotListening
	writetext PokemonFanClubChairmanRapidashText
	promptbutton
.HeardSpeechButBagFull:
	writetext PokemonFanClubChairmanIWantYouToHaveThisText
	promptbutton
	verbosegiveitem RARE_CANDY
	iffalse .BagFull
	setevent EVENT_LISTENED_TO_FAN_CLUB_PRESIDENT
	writetext PokemonFanClubChairmanItsARareCandyText
	waitbutton
	closetext
	end

.HeardSpeech:
	writetext PokemonFanClubChairmanMoreTalesToTellText
	waitbutton
	closetext
	end

.NotListening:
	writetext PokemonFanClubChairmanHowDisappointingText
	waitbutton
.BagFull:
	closetext
	end

PokemonFanClubReceptionistScript:
	jumptextfaceplayer PokemonFanClubReceptionistText

PokemonFanClubClefairyGuyScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_LOST_ITEM_FROM_FAN_CLUB
	iftrue .GotLostItem
	checkevent EVENT_RETURNED_MACHINE_PART
	iftrue .FoundClefairyDoll
	writetext PokemonFanClubClefairyGuyClefairyIsSoAdorableText
	waitbutton
	closetext
	end

.FoundClefairyDoll:
	writetext PokemonFanClubClefairyGuyMakingDoWithADollIFoundText
	checkevent EVENT_MET_COPYCAT_FOUND_OUT_ABOUT_LOST_ITEM
	iftrue .MetCopycat
	waitbutton
	closetext
	end

.MetCopycat:
	promptbutton
	writetext PokemonFanClubClefairyGuyTakeThisDollBackToGirlText
	promptbutton
	waitsfx
	giveitem LOST_ITEM
	iffalse .NoRoom
	disappear POKEMONFANCLUB_FAIRY
	writetext PokemonFanClubPlayerReceivedDollText
	playsound SFX_KEY_ITEM
	waitsfx
	itemnotify
	setevent EVENT_GOT_LOST_ITEM_FROM_FAN_CLUB
	closetext
	end

.GotLostItem:
	writetext PokemonFanClubClefairyGuyGoingToGetARealClefairyText
	waitbutton
	closetext
	end

.NoRoom:
	writetext PokemonFanClubClefairyGuyPackIsJammedFullText
	waitbutton
	closetext
	end

PokemonFanClubTeacherScript:
	jumptextfaceplayer PokemonFanClubTeacherText

PokemonFanClubClefairyDollScript:
	jumptext PokemonFanClubClefairyDollText

PokemonFanClubBayleefScript:
	opentext
	writetext PokemonFanClubBayleefText
	cry BAYLEEF
	waitbutton
	closetext
	end

PokemonFanClubListenSign:
	jumptext PokemonFanClubListenSignText

PokemonFanClubBraggingSign:
	jumptext PokemonFanClubBraggingSignText

PokemonFanClubChairmanDidYouVisitToHearAboutMyMonText:
	text "我是寶可夢俱樂部"
	line "的會長！"

	para "我培育過超過"
	line "150 #MON."

	para "我對寶可夢可是"
	line "非常講究的！"
	cont "#MON."

	para "你是專程來聽我"
	line "聊聊寶可夢的嗎？"
	cont "#MON?"
	done

PokemonFanClubChairmanRapidashText:
	text "太好了！聽好囉！"

	para "我最喜歡的烈焰馬"
	line "又可愛又聰明……"
	cont "簡直帥到不行！"

	para "睡覺時抱著牠又暖"
	line "又舒服……噢，真是"
	cont "太完美了！"

	para "哎呀！看這時間，"
	line "耽誤你太久了！"
	done

PokemonFanClubChairmanIWantYouToHaveThisText:
	text "謝謝你聽我說完，"
	line "這個送給你吧！"
	done

PokemonFanClubChairmanItsARareCandyText:
	text "這是能讓寶可夢"
	line "變強的神奇糖果。"

	para "我比較喜歡靠對戰"
	line "培育，就送給你吧。"
	done

PokemonFanClubChairmanMoreTalesToTellText:
	text "你好，<PLAY_G>！"

	para "你又來聽我說"
	line "寶可夢的故事嗎？"

	para "不是？喔……我還有"
	line "很多故事能說呢……"
	done

PokemonFanClubChairmanHowDisappointingText:
	text "真令人失望……"

	para "想聽的話再來找我。"
	done

PokemonFanClubReceptionistText:
	text "會長一聊到寶可夢"
	line "就停不下來呢……"
	done

PokemonFanClubClefairyGuyClefairyIsSoAdorableText:
	text "我最喜歡皮皮使用"
	line "揮指時搖動手指的"
	cont "樣子，超可愛！"
	done

PokemonFanClubClefairyGuyMakingDoWithADollIFoundText:
	text "我很喜歡皮皮，卻"
	line "一直抓不到，只好"
	cont "先抱著撿到的玩偶。"
	done

PokemonFanClubClefairyGuyTakeThisDollBackToGirlText:
	text "喔，原來弄丟玩偶"
	line "的女孩很傷心啊……"

	para "好吧，能請你把這"
	line "隻玩偶還給她嗎？"

	para "總有一天我會自己"
	line "交到真正的皮皮"
	cont "朋友，別擔心！"
	done

PokemonFanClubPlayerReceivedDollText:
	text "<PLAYER>收下了"
	line "皮皮玩偶。"
	done

PokemonFanClubClefairyGuyGoingToGetARealClefairyText:
	text "等著瞧，我一定會"
	line "交到真正的皮皮！"
	done

PokemonFanClubClefairyGuyPackIsJammedFullText:
	text "你的背包滿了喔。"
	done

PokemonFanClubTeacherText:
	text "快看我可愛的"
	line "月桂葉！"

	para "頭上的葉子好可愛！"
	done

PokemonFanClubClefairyDollText:
	text "是皮皮耶！……咦？"

	para "喔對，是皮皮玩偶。"
	done

PokemonFanClubBayleefText:
	text "月桂葉：哩哩夫！"
	done

PokemonFanClubListenSignText:
	text "大家要禮貌地傾聽"
	line "其他訓練家說話喔。"
	done

PokemonFanClubBraggingSignText:
	text "如果有人炫耀，"
	line "就炫耀回去吧！"
	done

PokemonFanClub_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, VERMILION_CITY, 3
	warp_event  3,  7, VERMILION_CITY, 3

	def_coord_events

	def_bg_events
	bg_event  7,  0, BGEVENT_READ, PokemonFanClubListenSign
	bg_event  9,  0, BGEVENT_READ, PokemonFanClubBraggingSign

	def_object_events
	object_event  3,  1, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PokemonFanClubChairmanScript, -1
	object_event  4,  1, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, PokemonFanClubReceptionistScript, -1
	object_event  2,  3, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PokemonFanClubClefairyGuyScript, -1
	object_event  7,  2, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PokemonFanClubTeacherScript, -1
	object_event  2,  4, SPRITE_FAIRY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PokemonFanClubClefairyDollScript, EVENT_VERMILION_FAN_CLUB_DOLL
	object_event  7,  3, SPRITE_ODDISH, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, PokemonFanClubBayleefScript, -1
