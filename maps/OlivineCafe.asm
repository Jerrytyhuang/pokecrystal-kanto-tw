	object_const_def
	const OLIVINECAFE_SAILOR1
	const OLIVINECAFE_FISHING_GURU
	const OLIVINECAFE_SAILOR2

OlivineCafe_MapScripts:
	def_scene_scripts

	def_callbacks

OlivineCafeStrengthSailorScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_HM04_STRENGTH
	iftrue .GotStrength
	checkitem HM_STRENGTH
	iftrue .AlreadyHaveStrengthHM
	writetext OlivineCafeStrengthSailorText
	promptbutton
	verbosegiveitem HM_STRENGTH
	setevent EVENT_GOT_HM04_STRENGTH
	sjump .GotStrength
.AlreadyHaveStrengthHM:
	writetext OlivineCafeAlreadyHaveHMText
	setevent EVENT_GOT_HM04_STRENGTH
	waitbutton
	closetext
	end
.GotStrength:
	writetext OlivineCafeStrengthSailorText_GotStrength
	waitbutton
	closetext
	end

OlivineCafeFishingGuruScript:
	jumptextfaceplayer OlivineCafeFishingGuruText

OlivineCafeSailorScript:
	jumptextfaceplayer OlivineCafeSailorText

OlivineCafeStrengthSailorText:
	text "哈！你的寶可夢"
	line "看起來很單薄嘛！"

	para "這樣可沒力氣"
	line "推開大岩石喔。"

	para "來，拿去教牠們"
	line "學會怪力吧！"
	done

OlivineCafeStrengthSailorText_GotStrength:
	text "在大海上，唯一"
	line "能依靠的只有"
	cont "自己的身體！"

	para "我最自豪的就是"
	line "這身精壯的肌肉啦！"
	done

OlivineCafeFishingGuruText:
	text "淺蔥咖啡廳的菜單"
	line "全都是為壯碩水手"
	cont "準備的豐盛料理！"
	done

OlivineCafeSailorText:
	text "每次回到這座城鎮"
	line "我一定會來"
	cont "淺蔥咖啡廳。"

	para "這裡的料理吃了就"
	line "充滿力氣，讓人"
	cont "停不下來啊！"
	done

OlivineCafeAlreadyHaveHMText:
	text "啊，你已經有啦？"
	line "那我就給有緣人啦。"
	done

OlivineCafe_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, OLIVINE_CITY, 7
	warp_event  3,  7, OLIVINE_CITY, 7

	def_coord_events

	def_bg_events

	def_object_events
	object_event  4,  3, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, OlivineCafeStrengthSailorScript, -1
	object_event  7,  3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, OlivineCafeFishingGuruScript, -1
	object_event  6,  6, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, OlivineCafeSailorScript, -1
