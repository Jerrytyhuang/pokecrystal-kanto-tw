; Pewter Gym, Gen 1 layout and Brock (round 1).  Scripts: PewterGym_MapScripts.
; Rematch: after the first win (and the TM), talking to Brock offers a
; rematch whose party is picked by badge count (BROCK_REMATCH1..8, generated
; by tools-tw/gen_rematch.py).  Rematches pay prize money only.
	object_const_def
	const PEWTERGYMG1_BROCK
	const PEWTERGYMG1_CAMPER
	const PEWTERGYMG1_GYM_GUIDE

PewterGymG1BrockScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_BROCK_GEN1
	iftrue .Beaten
	writetext PewterGymG1BrockIntroText
	waitbutton
	closetext
	winlosstext PewterGymG1BrockWinText, 0
	loadtrainer BROCK, BROCK_GEN1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_BROCK_GEN1
	setevent EVENT_BEAT_PEWTER_GYM_JR_TRAINER
	opentext
	writetext PewterGymG1ReceivedBadgeText
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_BOULDERBADGE
	setevent EVENT_GYM_LEADER_JUST_BEATEN_G1
	writetext PewterGymG1BadgeInfoText
	waitbutton
	sjump .GiveTM

.Beaten:
	checkevent EVENT_GOT_TM34_PEWTER
	iffalse .GiveTM
	checkevent EVENT_GYM_LEADER_JUST_BEATEN_G1 ; rematch only on a later visit
	iftrue .NoRematch
	writetext PewterGymG1RematchAskText
	yesorno
	iffalse .NoRematch
	writetext PewterGymG1RematchAcceptText
	waitbutton
	closetext
	winlosstext PewterGymG1RematchWinText, 0
	readvar VAR_BADGES
	ifgreater 7, .Tier8
	ifequal 7, .Tier7
	ifequal 6, .Tier6
	ifequal 5, .Tier5
	ifequal 4, .Tier4
	ifequal 3, .Tier3
	ifequal 2, .Tier2
	loadtrainer BROCK, BROCK_REMATCH1
	sjump .Fight
.Tier2:
	loadtrainer BROCK, BROCK_REMATCH2
	sjump .Fight
.Tier3:
	loadtrainer BROCK, BROCK_REMATCH3
	sjump .Fight
.Tier4:
	loadtrainer BROCK, BROCK_REMATCH4
	sjump .Fight
.Tier5:
	loadtrainer BROCK, BROCK_REMATCH5
	sjump .Fight
.Tier6:
	loadtrainer BROCK, BROCK_REMATCH6
	sjump .Fight
.Tier7:
	loadtrainer BROCK, BROCK_REMATCH7
	sjump .Fight
.Tier8:
	loadtrainer BROCK, BROCK_REMATCH8
.Fight:
	startbattle
	reloadmapafterbattle
	opentext
	writetext PewterGymG1RematchAfterText
	waitbutton
	closetext
	end

.NoRematch:
	writetext PewterGymG1BrockAdviceText
	waitbutton
	closetext
	end

.GiveTM:
	writetext PewterGymG1TakeThisText
	promptbutton
	verbosegiveitem TM_SWAGGER
	iffalse .NoRoom
	setevent EVENT_GOT_TM34_PEWTER
	writetext PewterGymG1TMExplanationText
	waitbutton
	closetext
	end
.NoRoom:
	writetext PewterGymG1NoRoomText
	waitbutton
	closetext
	end

TrainerCamperPewterGym:
	trainer CAMPER, CAMPER_PEWTER_GYM, EVENT_BEAT_PEWTER_GYM_JR_TRAINER, PewterGymG1CamperSeenText, PewterGymG1CamperBeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer PewterGymG1CamperAfterText

PewterGymG1GuideScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_BROCK_GEN1
	iftrue .Won
	writetext PewterGymG1GuideText
	waitbutton
	closetext
	end
.Won:
	writetext PewterGymG1GuideWonText
	waitbutton
	closetext
	end

PewterGymG1BrockIntroText:
	text "I'm BROCK! I'm"
	line "PEWTER's GYM"
	cont "LEADER!"
	para "I believe in rock"
	line "hard defense and"
	cont "determination!"
	para "That's why my"
	line "#MON are all"
	cont "the rock-type!"
	para "Do you still want"
	line "to challenge me?"
	cont "Fine then! Show me"
	cont "your best!"
	done

PewterGymG1BrockWinText:
	text "I took you for"
	line "granted."
	done

PewterGymG1ReceivedBadgeText:
	text "As proof of your"
	line "victory, here's"
	cont "the BOULDERBADGE!"
	para "<PLAYER> received"
	line "the BOULDERBADGE!"
	done

PewterGymG1BadgeInfoText:
	text "That's an official"
	line "#MON LEAGUE"
	cont "BADGE!"
	para "Its bearer's"
	line "#MON become"
	cont "more powerful!"
	done

PewterGymG1TakeThisText:
	text "Wait! Take this"
	line "with you!"
	done

PewterGymG1TMExplanationText:
	text "A TM contains a"
	line "move that can be"
	cont "taught to #MON!"
	para "TM34 contains"
	line "SWAGGER!"
	para "It confuses the"
	line "foe, but it also"
	cont "raises their"
	cont "ATTACK!"
	done

PewterGymG1NoRoomText:
	text "You don't have"
	line "room for this!"
	done

PewterGymG1BrockAdviceText:
	text "There are all"
	line "kinds of trainers"
	cont "in the world!"
	para "Some raise #MON"
	line "for fights. Some"
	cont "see them as pets."
	para "I'm in training to"
	line "become a #MON"
	cont "breeder."
	para "If you take your"
	line "training"
	cont "seriously, visit"
	cont "the GYM in"
	cont "CERULEAN!"
	done

PewterGymG1RematchAskText:
	text "Oh, it's you!"
	para "My #MON have"
	line "gotten stronger"
	cont "too."
	para "Want to battle"
	line "again?"
	done

PewterGymG1RematchAcceptText:
	text "All right! I won't"
	line "lose this time!"
	done

PewterGymG1RematchWinText:
	text "You're still so"
	line "strong!"
	done

PewterGymG1RematchAfterText:
	text "Great battle! Come"
	line "back anytime!"
	done

PewterGymG1CamperSeenText:
	text "Stop right there,"
	line "kid!"
	para "You're still light"
	line "years from facing"
	cont "BROCK!"
	done

PewterGymG1CamperBeatenText:
	text "Darn!"
	para "Light years isn't"
	line "time! It measures"
	cont "distance!"
	done

PewterGymG1CamperAfterText:
	text "You're pretty hot,"
	line "but not as hot as"
	cont "BROCK!"
	done

PewterGymG1GuideText:
	text "Hiya! I can tell"
	line "you have what it"
	cont "takes to become a"
	cont "champ!"
	para "I'm no trainer,"
	line "but I can tell you"
	cont "how to win!"
	para "The 1st #MON"
	line "out in a match is"
	cont "at the top of the"
	cont "party!"
	para "By changing the"
	line "order of #MON,"
	cont "matches could be"
	cont "made easier!"
	para "Electric attacks"
	line "are harmless to"
	cont "BROCK's"
	cont "ground-type"
	cont "#MON."
	done

PewterGymG1GuideWonText:
	text "Just as I thought!"
	line "You're #MON"
	cont "champ material!"
	done

PewterGymGen1_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 13, PEWTER_CITY, 2
	warp_event  5, 13, PEWTER_CITY, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  4,  1, SPRITE_BROCK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, PewterGymG1BrockScript, -1
	object_event  3,  6, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 5, TrainerCamperPewterGym, -1
	object_event  7, 10, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, PewterGymG1GuideScript, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
