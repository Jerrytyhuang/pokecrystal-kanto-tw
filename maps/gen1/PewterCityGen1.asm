; Pewter City, Gen 1 layout (round 1).  Scripts: PewterCity_MapScripts.
	object_const_def
	const PEWTERCITYG1_COOLTRAINER_F
	const PEWTERCITYG1_COOLTRAINER_M
	const PEWTERCITYG1_SUPER_NERD1
	const PEWTERCITYG1_SUPER_NERD2
	const PEWTERCITYG1_YOUNGSTER

PewterCityG1EastGuardScript:
	checkflag ENGINE_BOULDERBADGE
	iftrue .Pass
	turnobject PEWTERCITYG1_YOUNGSTER, LEFT
	turnobject PLAYER, RIGHT
	opentext
	writetext PewterCityG1YoungsterFollowMeText
	waitbutton
	closetext
	applymovement PLAYER, PewterCityG1StepWestMovement
.Pass:
	end

PewterCityG1StepWestMovement:
	step LEFT
	step_end

PewterCityG1CooltrainerFScript:
	jumptextfaceplayer PewterCityG1CooltrainerFText

PewterCityG1CooltrainerMScript:
	jumptextfaceplayer PewterCityG1CooltrainerMText

PewterCityG1SuperNerd1Script:
	faceplayer
	opentext
	writetext PewterCityG1DidYouCheckMuseumText
	yesorno
	iffalse .No
	writetext PewterCityG1FossilsAmazingText
	waitbutton
	closetext
	end
.No:
	writetext PewterCityG1YouHaveToGoText
	waitbutton
	closetext
	end

PewterCityG1SuperNerd2Script:
	faceplayer
	opentext
	writetext PewterCityG1WhatAmIDoingText
	yesorno
	iffalse .No
	writetext PewterCityG1ThatsRightText
	waitbutton
	closetext
	end
.No:
	writetext PewterCityG1SprayingRepelText
	waitbutton
	closetext
	end

PewterCityG1YoungsterScript:
	faceplayer
	opentext
	checkflag ENGINE_BOULDERBADGE
	iftrue .Badge
	writetext PewterCityG1YoungsterFollowMeText
	waitbutton
	closetext
	end
.Badge:
	writetext PewterCityG1YoungsterTakeOnText
	waitbutton
	closetext
	end

PewterCityG1TrainerTips:
	jumptext PewterCityG1TrainerTipsText

PewterCityG1PoliceNotice:
	jumptext PewterCityG1PoliceNoticeText

PewterCityG1MuseumSign:
	jumptext PewterCityG1MuseumSignText

PewterCityG1GymSign:
	jumptext PewterCityG1GymSignText

PewterCityG1Sign:
	jumptext PewterCityG1SignText

PewterCityG1CooltrainerFText:
	text "It's rumored that"
	line "CLEFAIRYs came"
	cont "from the moon!"
	para "They appeared"
	line "after MOON STONE"
	cont "fell on MT.MOON."
	done

PewterCityG1CooltrainerMText:
	text "There aren't many"
	line "serious #MON"
	cont "trainers here!"
	para "They're all like"
	line "BUG CATCHERs,"
	para "but PEWTER GYM's"
	line "BROCK is totally"
	cont "into it!"
	done

PewterCityG1DidYouCheckMuseumText:
	text "Did you check out"
	line "the MUSEUM?"
	done

PewterCityG1FossilsAmazingText:
	text "Weren't those"
	line "fossils from MT."
	cont "MOON amazing?"
	done

PewterCityG1YouHaveToGoText:
	text "Really?"
	line "You absolutely"
	cont "have to go!"
	para "It's right here!"
	line "You have to pay"
	cont "to get in, but"
	cont "it's worth it!"
	done

PewterCityG1WhatAmIDoingText:
	text "Psssst!"
	line "Do you know what"
	cont "I'm doing?"
	done

PewterCityG1ThatsRightText:
	text "That's right!"
	line "It's hard work!"
	done

PewterCityG1SprayingRepelText:
	text "I'm spraying REPEL"
	line "to keep #MON"
	cont "out of my garden!"
	done

PewterCityG1YoungsterFollowMeText:
	text "You're a trainer,"
	line "right?"
	para "BROCK's looking"
	line "for challengers!"
	para "Go challenge him"
	line "at the GYM first!"
	done

PewterCityG1YoungsterTakeOnText:
	text "If you have the"
	line "right stuff, go"
	cont "take on the next"
	cont "GYM!"
	done

PewterCityG1TrainerTipsText:
	text "TRAINER TIPS"
	para "Any #MON that"
	line "takes part in"
	cont "battle, however"
	cont "short, earns EXP!"
	done

PewterCityG1PoliceNoticeText:
	text "NOTICE!"
	para "Thieves have been"
	line "stealing #MON"
	cont "fossils at MT."
	cont "MOON!"
	para "Please call"
	line "PEWTER POLICE"
	cont "with any info!"
	done

PewterCityG1MuseumSignText:
	text "PEWTER MUSEUM"
	line "OF SCIENCE"
	done

PewterCityG1GymSignText:
	text "PEWTER CITY"
	line "#MON GYM"
	cont "LEADER: BROCK"
	para "The Rock Solid"
	line "#MON Trainer!"
	done

PewterCityG1SignText:
	text "PEWTER CITY"
	line "A Stone Gray"
	cont "City"
	done

PewterCityGen1_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	; 1-5 match the vanilla interiors' return warps
	warp_event 29, 13, PEWTER_NIDORAN_SPEECH_HOUSE, 1
	warp_event 16, 17, PEWTER_GYM, 1
	warp_event 23, 17, PEWTER_MART, 2
	warp_event 13, 25, PEWTER_POKECENTER_1F, 1
	warp_event  7, 29, PEWTER_SNOOZE_SPEECH_HOUSE, 1
	warp_event 14,  7, PEWTER_MUSEUM_1F, 1
	warp_event 19,  5, PEWTER_MUSEUM_1F, 3

	def_coord_events
	coord_event 35, 17, -1, PewterCityG1EastGuardScript
	coord_event 36, 17, -1, PewterCityG1EastGuardScript
	coord_event 37, 18, -1, PewterCityG1EastGuardScript
	coord_event 37, 19, -1, PewterCityG1EastGuardScript

	def_bg_events
	bg_event 19, 29, BGEVENT_READ, PewterCityG1TrainerTips
	bg_event 33, 19, BGEVENT_READ, PewterCityG1PoliceNotice
	bg_event 24, 17, BGEVENT_READ, PewterCityMartSign
	bg_event 14, 25, BGEVENT_READ, PewterCityPokecenterSign
	bg_event 15,  9, BGEVENT_READ, PewterCityG1MuseumSign
	bg_event 11, 17, BGEVENT_READ, PewterCityG1GymSign
	bg_event 25, 23, BGEVENT_READ, PewterCityG1Sign

	def_object_events
	object_event  8, 15, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, PewterCityG1CooltrainerFScript, -1
	object_event 17, 25, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, PewterCityG1CooltrainerMScript, -1
	object_event 27, 17, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, PewterCityG1SuperNerd1Script, -1
	object_event 26, 25, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, PewterCityG1SuperNerd2Script, -1
	object_event 35, 16, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, PewterCityG1YoungsterScript, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
