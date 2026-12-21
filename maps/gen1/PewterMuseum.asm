; Pewter Museum of Science 1F/2F (Gen 1 layout, round 1).
; OLD AMBER is an event-flag key item (EVENT_GOT_OLD_AMBER_G1), revived in Cinnabar Lab.
	object_const_def
	const PEWTERMUSEUM1F_SCIENTIST1
	const PEWTERMUSEUM1F_GENTLEMAN
	const PEWTERMUSEUM1F_SCIENTIST2
	const PEWTERMUSEUM1F_SCIENTIST3

PewterMuseum1F_MapScripts:
	def_scene_scripts

	def_callbacks

PewterMuseum1FTicketScript:
	checkevent EVENT_PEWTER_MUSEUM_PAID
	iftrue .Done
	turnobject PEWTERMUSEUM1F_SCIENTIST1, LEFT
	opentext
	writetext PewterMuseum1FTicketText
	yesorno
	iffalse .Refused
	checkmoney YOUR_MONEY, 50
	ifequal HAVE_LESS, .NoMoney
	takemoney YOUR_MONEY, 50
	playsound SFX_TRANSACTION
	setevent EVENT_PEWTER_MUSEUM_PAID
	writetext PewterMuseum1FThankYouText
	waitbutton
	closetext
.Done:
	end
.NoMoney:
	writetext PewterMuseum1FNoMoneyText
	waitbutton
.Refused:
	writetext PewterMuseum1FComeAgainText
	waitbutton
	closetext
	applymovement PLAYER, PewterMuseum1FStepDownMovement
	end

PewterMuseum1FStepDownMovement:
	step DOWN
	step_end

PewterMuseum1FScientist1Script:
	faceplayer
	opentext
	checkevent EVENT_PEWTER_MUSEUM_PAID
	iftrue .Paid
	writetext PewterMuseum1FBackWayText
	waitbutton
	closetext
	end
.Paid:
	writetext PewterMuseum1FTakeYourTimeText
	waitbutton
	closetext
	end

PewterMuseum1FGentlemanScript:
	jumptextfaceplayer PewterMuseum1FGentlemanText

PewterMuseum1FScientist2Script:
	faceplayer
	opentext
	checkevent EVENT_GOT_OLD_AMBER_G1
	iftrue .GotAmber
	writetext PewterMuseum1FAmberScientistText
	promptbutton
	setevent EVENT_GOT_OLD_AMBER_G1
	writetext PewterMuseum1FGotOldAmberText
	playsound SFX_KEY_ITEM
	waitsfx
	waitbutton
	closetext
	end
.GotAmber:
	writetext PewterMuseum1FAmberScientistAfterText
	waitbutton
	closetext
	end

PewterMuseum1FScientist3Script:
	jumptextfaceplayer PewterMuseum1FScientist3Text

PewterMuseum1FFossil1:
	jumptext PewterMuseum1FFossil1Text

PewterMuseum1FFossil2:
	jumptext PewterMuseum1FFossil2Text

PewterMuseum1FAmber:
	checkevent EVENT_GOT_OLD_AMBER_G1
	iftrue .Taken
	jumptext PewterMuseum1FAmberText
.Taken:
	jumptext PewterMuseum1FAmberTakenText

PewterMuseum1FTicketText:
	text "It's ¥50 for a"
	line "child's ticket."
	para "Would you like to"
	line "come in?"
	done

PewterMuseum1FThankYouText:
	text "Right, ¥50!"
	line "Thank you!"
	done

PewterMuseum1FNoMoneyText:
	text "You don't have"
	line "enough money."
	done

PewterMuseum1FComeAgainText:
	text "Come again!"
	done

PewterMuseum1FBackWayText:
	text "You can't sneak"
	line "in the back way!"
	para "Oh, whatever!"
	line "Do you know what"
	cont "AMBER is?"
	para "AMBER is fossil-"
	line "ized tree sap."
	para "There is a LAB"
	line "somewhere trying"
	cont "to resurrect"
	cont "ancient #MON"
	cont "from AMBER."
	done

PewterMuseum1FTakeYourTimeText:
	text "Take plenty of"
	line "time to look!"
	done

PewterMuseum1FGentlemanText:
	text "That is one"
	line "magnificent"
	cont "fossil!"
	done

PewterMuseum1FAmberScientistText:
	text "Ssh! I think that"
	line "this chunk of"
	cont "AMBER contains"
	cont "#MON DNA!"
	para "But my colleagues"
	line "just ignore me..."
	para "So I have a favor"
	line "to ask! Take this!"
	para "Get it examined"
	line "at a #MON LAB!"
	done

PewterMuseum1FGotOldAmberText:
	text "<PLAYER> received"
	line "OLD AMBER!"
	done

PewterMuseum1FAmberScientistAfterText:
	text "Ssh! Get the OLD"
	line "AMBER checked!"
	done

PewterMuseum1FScientist3Text:
	text "We are proud of 2"
	line "fossils of very"
	cont "rare, prehistoric"
	cont "#MON!"
	done

PewterMuseum1FFossil1Text:
	text "AERODACTYL Fossil"
	para "An ancient"
	line "#MON."
	done

PewterMuseum1FFossil2Text:
	text "KABUTOPS Fossil"
	para "An ancient"
	line "#MON."
	done

PewterMuseum1FAmberText:
	text "The AMBER is"
	line "clear and gold!"
	done

PewterMuseum1FAmberTakenText:
	text "The OLD AMBER is"
	line "already taken."
	done

PewterMuseum1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 10,  7, PEWTER_CITY, 6
	warp_event 11,  7, PEWTER_CITY, 6
	warp_event 16,  7, PEWTER_CITY, 7
	warp_event 17,  7, PEWTER_CITY, 7
	warp_event  7,  7, PEWTER_MUSEUM_2F, 1

	def_coord_events
	coord_event  9,  4, -1, PewterMuseum1FTicketScript
	coord_event 10,  4, -1, PewterMuseum1FTicketScript

	def_bg_events
	bg_event  2,  3, BGEVENT_READ, PewterMuseum1FFossil1
	bg_event  2,  6, BGEVENT_READ, PewterMuseum1FFossil2
	bg_event 16,  2, BGEVENT_READ, PewterMuseum1FAmber

	def_object_events
	object_event 12,  4, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, PewterMuseum1FScientist1Script, -1
	object_event  1,  4, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, PewterMuseum1FGentlemanScript, -1
	object_event 15,  2, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, PewterMuseum1FScientist2Script, -1
	object_event 17,  4, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, PewterMuseum1FScientist3Script, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU

	object_const_def
	const PEWTERMUSEUM2F_YOUNGSTER
	const PEWTERMUSEUM2F_GRAMPS
	const PEWTERMUSEUM2F_SCIENTIST
	const PEWTERMUSEUM2F_TEACHER
	const PEWTERMUSEUM2F_POKEFAN_M

PewterMuseum2F_MapScripts:
	def_scene_scripts

	def_callbacks

PewterMuseum2FYoungsterScript:
	jumptextfaceplayer PewterMuseum2FYoungsterText

PewterMuseum2FGrampsScript:
	jumptextfaceplayer PewterMuseum2FGrampsText

PewterMuseum2FScientistScript:
	jumptextfaceplayer PewterMuseum2FScientistText

PewterMuseum2FTeacherScript:
	jumptextfaceplayer PewterMuseum2FTeacherText

PewterMuseum2FPokefanMScript:
	jumptextfaceplayer PewterMuseum2FPokefanMText

PewterMuseum2FShuttleSign:
	jumptext PewterMuseum2FShuttleText

PewterMuseum2FMoonStoneSign:
	jumptext PewterMuseum2FMoonStoneText

PewterMuseum2FYoungsterText:
	text "MOON STONE?"
	para "What's so special"
	line "about it?"
	done

PewterMuseum2FGrampsText:
	text "The day humans"
	line "first landed on"
	cont "the moon,"
	para "I bought a color"
	line "TV to watch it!"
	done

PewterMuseum2FScientistText:
	text "We have a space"
	line "exhibit now."
	done

PewterMuseum2FTeacherText:
	text "I want a PIKACHU!"
	line "It's so cute!"
	para "I asked my Daddy"
	line "to catch me one!"
	done

PewterMuseum2FPokefanMText:
	text "Yeah, a PIKACHU"
	line "soon, I promise!"
	done

PewterMuseum2FShuttleText:
	text "SPACE SHUTTLE"
	done

PewterMuseum2FMoonStoneText:
	text "Meteorite that"
	line "fell on MT.MOON."
	para "(MOON STONE?)"
	done

PewterMuseum2F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  7,  7, PEWTER_MUSEUM_1F, 5

	def_coord_events

	def_bg_events
	bg_event 11,  2, BGEVENT_READ, PewterMuseum2FShuttleSign
	bg_event  2,  5, BGEVENT_READ, PewterMuseum2FMoonStoneSign

	def_object_events
	object_event  1,  7, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, PewterMuseum2FYoungsterScript, -1
	object_event  0,  5, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, PewterMuseum2FGrampsScript, -1
	object_event  7,  5, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, PewterMuseum2FScientistScript, -1
	object_event 11,  5, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, PewterMuseum2FTeacherScript, -1
	object_event 12,  5, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, PewterMuseum2FPokefanMScript, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
