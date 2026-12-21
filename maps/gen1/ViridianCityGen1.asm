; Viridian City, Gen 1 layout (round 1).
; Scene scripts and callbacks: ViridianCity_MapScripts (maps/ViridianCity.asm).
	object_const_def
	const VIRIDIANCITYG1_YOUNGSTER1
	const VIRIDIANCITYG1_GAMBLER
	const VIRIDIANCITYG1_YOUNGSTER2
	const VIRIDIANCITYG1_GIRL
	const VIRIDIANCITYG1_OLD_MAN_SLEEPY
	const VIRIDIANCITYG1_FISHER
	const VIRIDIANCITYG1_OLD_MAN
	const VIRIDIANCITYG1_PIKACHU

ViridianCityG1OldManBlocksScript:
	checkevent EVENT_DELIVERED_OAKS_PARCEL
	iftrue .Open
	opentext
	writetext ViridianCityG1PrivatePropertyText
	waitbutton
	closetext
	applymovement PLAYER, ViridianCityBlockedStepDownMovement
	end
.Open:
	setscene SCENE_VIRIDIANCITY_NOOP
	end

ViridianCityG1GymDoorScript:
	readvar VAR_BADGES
	ifgreater 6, .Open
	opentext
	writetext ViridianCityG1GymLockedText
	waitbutton
	closetext
	applymovement PLAYER, ViridianCityBlockedStepDownMovement
.Open:
	end

ViridianCityG1Youngster1Script:
	jumptextfaceplayer ViridianCityG1Youngster1Text

ViridianCityG1GamblerScript:
	faceplayer
	opentext
	readvar VAR_BADGES
	ifgreater 6, .Returned
	writetext ViridianCityG1GymClosedText
	waitbutton
	closetext
	end
.Returned:
	writetext ViridianCityG1LeaderReturnedText
	waitbutton
	closetext
	end

ViridianCityG1Youngster2Script:
	faceplayer
	opentext
	writetext ViridianCityG1CaterpillarQuestionText
	yesorno
	iffalse .No
	writetext ViridianCityG1CaterpillarAnswerText
	waitbutton
	closetext
	end
.No:
	writetext ViridianCityG1OkThenText
	waitbutton
	closetext
	end

ViridianCityG1GirlScript:
	faceplayer
	opentext
	checkevent EVENT_DELIVERED_OAKS_PARCEL
	iftrue .Forest
	writetext ViridianCityG1GirlCoffeeText
	waitbutton
	closetext
	end
.Forest:
	writetext ViridianCityG1GirlForestText
	waitbutton
	closetext
	end

ViridianCityG1OldManSleepyScript:
	jumptextfaceplayer ViridianCityG1PrivatePropertyText

ViridianCityG1OldManScript:
	jumptextfaceplayer ViridianCityG1HadMyCoffeeText

ViridianCityG1TrainerTips1:
	jumptext ViridianCityG1TrainerTips1Text

ViridianCityG1TrainerTips2:
	jumptext ViridianCityG1TrainerTips2Text

ViridianCityG1Youngster1Text:
	text "Those # BALLs"
	line "at your waist!"
	para "You have #MON!"
	para "It's great that"
	line "you can carry and"
	cont "use #MON"
	cont "anytime, anywhere!"
	done

ViridianCityG1GymClosedText:
	text "This #MON GYM"
	line "is always closed."
	para "I wonder who the"
	line "LEADER is?"
	done

ViridianCityG1LeaderReturnedText:
	text "VIRIDIAN GYM's"
	line "LEADER returned!"
	done

ViridianCityG1CaterpillarQuestionText:
	text "You want to know"
	line "about the 2 kinds"
	cont "of caterpillar"
	cont "#MON?"
	done

ViridianCityG1OkThenText:
	text "Oh, OK then!"
	done

ViridianCityG1CaterpillarAnswerText:
	text "CATERPIE has no"
	line "poison, but WEEDLE"
	cont "does."
	para "Watch out for its"
	line "POISON STING!"
	done

ViridianCityG1GirlCoffeeText:
	text "Oh Grandpa! Don't"
	line "be so mean!"
	para "He hasn't had his"
	line "coffee yet."
	done

ViridianCityG1GirlForestText:
	text "When I go shop in"
	line "PEWTER CITY,"
	para "I have to take the"
	line "winding trail in"
	cont "VIRIDIAN FOREST."
	done

ViridianCityG1PrivatePropertyText:
	text "You can't go"
	line "through here!"
	para "This is private"
	line "property!"
	done

ViridianCityG1HadMyCoffeeText:
	text "Ahh, I've had my"
	line "coffee now and I"
	cont "feel great!"
	para "Sure, you can go"
	line "through! Sorry I"
	cont "was rude!"
	para "I see you're using"
	line "a #DEX. Catch"
	cont "lots of #MON to"
	cont "fill it up!"
	done

ViridianCityG1GymLockedText:
	text "The GYM's doors"
	line "are locked..."
	done

ViridianCityG1TrainerTips1Text:
	text "TRAINER TIPS"
	para "Catch #MON and"
	line "expand your"
	cont "collection!"
	para "The more you have,"
	line "the easier it is"
	cont "to fight!"
	done

ViridianCityG1TrainerTips2Text:
	text "TRAINER TIPS"
	para "The battle moves"
	line "of #MON are"
	cont "limited by their"
	cont "PP."
	para "To replenish PP,"
	line "rest your #MON"
	cont "at a #MON"
	cont "CENTER!"
	done

ViridianCityGen1_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	; indices 1-5 match the vanilla interiors' return warps
	warp_event 32,  7, VIRIDIAN_GYM, 1
	warp_event 21,  9, VIRIDIAN_NICKNAME_SPEECH_HOUSE, 1
	warp_event 21, 15, VIRIDIAN_SCHOOL_HOUSE, 1
	warp_event 29, 19, VIRIDIAN_MART, 2
	warp_event 23, 25, VIRIDIAN_POKECENTER_1F, 1

	def_coord_events
	coord_event 19,  9, SCENE_VIRIDIANCITY_NORTH_BLOCKED, ViridianCityG1OldManBlocksScript
	coord_event 32,  8, SCENE_VIRIDIANCITY_NORTH_BLOCKED, ViridianCityG1GymDoorScript
	coord_event 32,  8, SCENE_VIRIDIANCITY_NOOP, ViridianCityG1GymDoorScript

	def_bg_events
	bg_event 17, 17, BGEVENT_READ, ViridianCitySign
	bg_event 19,  1, BGEVENT_READ, ViridianCityG1TrainerTips1
	bg_event 21, 29, BGEVENT_READ, ViridianCityG1TrainerTips2
	bg_event 30, 19, BGEVENT_READ, ViridianCityMartSign
	bg_event 24, 25, BGEVENT_READ, ViridianCityPokecenterSign
	bg_event 27,  7, BGEVENT_READ, ViridianGymSign

	def_object_events
	object_event 13, 20, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WANDER, 2, 2, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, ViridianCityG1Youngster1Script, -1
	object_event 30,  8, SPRITE_GRAMPS, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ViridianCityG1GamblerScript, -1
	object_event 30, 25, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WANDER, 2, 2, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianCityG1Youngster2Script, -1
	object_event 17,  9, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ViridianCityG1GirlScript, -1
	object_event 18,  9, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, ViridianCityG1OldManSleepyScript, EVENT_DELIVERED_OAKS_PARCEL
	object_event  6, 23, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ViridianCityDreamEaterFisher, -1
	object_event 17,  5, SPRITE_GRAMPS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, ViridianCityG1OldManScript, EVENT_HIDE_VIRIDIAN_OLD_MAN_AWAKE
	object_event 23, 26, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
