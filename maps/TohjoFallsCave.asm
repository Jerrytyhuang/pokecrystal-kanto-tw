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
	text "I never expected"
	line "anyone to find"
	cont "this hidden cave."
	para "...Do you hear it?"
	line "That radio call."
	para "TEAM ROCKET may be"
	line "gone, but my power"
	cont "remains."
	para "Will you face"
	line "GIOVANNI again?"
	done

TohjoFallsCaveGiovanniAcceptText:
	text "Very well!"
	line "Show me your power!"
	done

TohjoFallsCaveGiovanniWinText:
	text "...Magnificent!"
	line "Worthy of reaching"
	cont "this place."
	done

TohjoFallsCaveGiovanniAfterText:
	text "As long as this"
	line "radio keeps calling,"
	para "I will wait here"
	line "for your challenge."
	done

TohjoFallsCaveGiovanniDeclineText:
	text "Come back when"
	line "you are ready."
	done

TohjoFallsCaveRadioText:
	text "Bzzzt... Bzzzt..."
	line "TEAM ROCKET RADIO."
	para "BOSS GIOVANNI..."
	line "Please return..."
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
