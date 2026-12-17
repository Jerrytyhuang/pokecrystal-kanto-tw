	object_const_def
	const TOHJOFALLSCAVE_GIOVANNI
	const TOHJOFALLSCAVE_RADIO

TohjoFallsCave_MapScripts:
	def_scene_scripts

	def_callbacks

TohjoFallsCaveGiovanniScript:
	faceplayer
	opentext
	writetext TohjoFallsCaveGiovanniIntroText
	yesorno
	iffalse .Decline
	writetext TohjoFallsCaveGiovanniAcceptText
	waitbutton
	closetext
	winlosstext TohjoFallsCaveGiovanniWinText, 0
	setlasttalked TOHJOFALLSCAVE_GIOVANNI
	loadtrainer BLUE, GIOVANNI_GYM_G1
	startbattle
	reloadmapafterbattle
	opentext
	writetext TohjoFallsCaveGiovanniAfterText
	waitbutton
	closetext
	end

.Decline:
	writetext TohjoFallsCaveGiovanniDeclineText
	waitbutton
	closetext
	end

TohjoFallsCaveRadioScript:
	opentext
	playsound SFX_GLASS_TING
	writetext TohjoFallsCaveRadioText
	waitsfx
	waitbutton
	closetext
	end

TohjoFallsCaveGiovanniIntroText:
	text "沒想到會有人找到"
	line "瀑布上方的小洞。"

	para "……聽到了嗎？"
	line "收音機裡的呼喚。"

	para "火箭隊雖已解散，"
	line "但我的力量仍在。"

	para "要再次接受"
	line "坂木的挑戰嗎？"
	done

TohjoFallsCaveGiovanniAcceptText:
	text "很好！"
	line "讓我見識你的實力！"
	done

TohjoFallsCaveGiovanniWinText:
	text "……真是精彩！"
	line "不愧是能來到這的"
	cont "訓練家。"
	done

TohjoFallsCaveGiovanniAfterText:
	text "只要這台收音機"
	line "還在響著，"

	para "我就會留在這裡，"
	line "隨時等著你挑戰。"
	done

TohjoFallsCaveGiovanniDeclineText:
	text "準備好了，"
	line "就再來找我吧。"
	done

TohjoFallsCaveRadioText:
	text "滋滋……滋滋……"
	line "這裡是火箭隊廣播"

	para "坂木老大……"
	line "請快回來……"
	done

TohjoFallsCave_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  5,  9, TOHJO_FALLS, 3

	def_coord_events

	def_bg_events

	def_object_events
	object_event  4,  3, SPRITE_GIOVANNI_G1, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TohjoFallsCaveGiovanniScript, -1
	object_event  5,  3, SPRITE_POKEDEX, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, TohjoFallsCaveRadioScript, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
