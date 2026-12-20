	object_const_def
	const CIANWOODPOKECENTER1F_NURSE
	const CIANWOODPOKECENTER1F_LASS
	const CIANWOODPOKECENTER1F_GYM_GUIDE
	const CIANWOODPOKECENTER1F_SUPER_NERD

CianwoodPokecenter1F_MapScripts:
	def_scene_scripts

	def_callbacks

CianwoodPokecenter1FNurseScript:
	jumpstd PokecenterNurseScript

CianwoodPokecenter1FLassScript:
	jumptextfaceplayer CianwoodPokecenter1FLassText

CianwoodGymGuideScript:
	faceplayer
	checkevent EVENT_BEAT_CHUCK
	iftrue .CianwoodGymGuideWinScript
	opentext
	writetext CianwoodGymGuideText
	waitbutton
	closetext
	end

.CianwoodGymGuideWinScript:
	opentext
	writetext CianwoodGymGuideWinText
	waitbutton
	closetext
	end

CianwoodPokecenter1FSuperNerdScript:
	jumptextfaceplayer CianwoodPokecenter1FSuperNerdText

CianwoodPokecenter1FLassText:
	text "你見過那位"
	line "寶可夢迷了嗎？"

	para "他總是到處炫耀"
	line "自己稀有的寶可夢"
	cont "呢。"
	done

CianwoodGymGuideText:
	text "這裡的道館訓練家"
	line "全都是肌肉猛男。"

	para "我要是待在裡面，"
	line "說不定會被他們"
	cont "盯上呢。"

	para "給你一點建議："
	line "這裡的道館館主"
	cont "擅長格鬥屬性。"

	para "用超能力屬性去"
	line "擾亂他最有效了。"

	para "趁對方使出蠻力前"
	line "一口氣解決掉吧！"

	para "還有道館中央的"
	line "那些大岩石，"

	para "如果沒有按順序"
	line "推開，就無法走到"
	cont "館主面前。"

	para "要是卡住了，"
	line "就先出去重置吧。"
	done

CianwoodGymGuideWinText:
	text "<PLAYER>！你贏了！"
	line "看你的表情就知道"
	cont "了！"
	done

CianwoodPokecenter1FUnusedText1: ; unreferenced
	text "你會不會很想向"
	line "朋友炫耀自己的"
	cont "寶可夢呢？"

	para "我真想把培育好的"
	line "寶可夢拿給桔梗市"
	cont "的朋友看。"
	done

CianwoodPokecenter1FUnusedText2: ; unreferenced
	text "我一直在和桔梗市"
	line "的朋友連線對戰。"

	para "現在是5勝7敗，"
	line "我得加把勁才行！"
	done

CianwoodPokecenter1FSuperNerdText:
	text "我最喜歡炫耀自己"
	line "培育的寶可夢了！"
	cont "你也是吧？"

	para "我要多打幾場對戰"
	line "好好秀出我的"
	cont "寶可夢！"
	done

CianwoodPokecenter1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  3,  7, CIANWOOD_CITY, 3
	warp_event  4,  7, CIANWOOD_CITY, 3
	warp_event  0,  7, POKECENTER_2F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  1, SPRITE_NURSE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CianwoodPokecenter1FNurseScript, -1
	object_event  1,  5, SPRITE_LASS, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, CianwoodPokecenter1FLassScript, -1
	object_event  5,  3, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, CianwoodGymGuideScript, -1
	object_event  8,  6, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, CianwoodPokecenter1FSuperNerdScript, -1
