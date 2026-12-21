; Viridian Forest, Gen 1 layout (era-invariant).
	object_const_def
	const VIRIDIANFOREST_YOUNGSTER1
	const VIRIDIANFOREST_BUG_CATCHER1
	const VIRIDIANFOREST_BUG_CATCHER2
	const VIRIDIANFOREST_BUG_CATCHER3
	const VIRIDIANFOREST_LASS
	const VIRIDIANFOREST_BUG_CATCHER4
	const VIRIDIANFOREST_POKE_BALL1
	const VIRIDIANFOREST_POKE_BALL2
	const VIRIDIANFOREST_POKE_BALL3
	const VIRIDIANFOREST_YOUNGSTER2
	const VIRIDIANFOREST_PIKACHU

ViridianForest_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, ViridianForestPikachuCallback

ViridianForestPikachuCallback:
	special InitFollowerPikachu
	endcallback

TrainerBugCatcherVF1:
	trainer BUG_CATCHER, BUG_CATCHER_VF1, EVENT_BEAT_VF_BUG_CATCHER_1, VFBugCatcher1SeenText, VFBugCatcher1BeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer VFBugCatcher1AfterText

TrainerBugCatcherVF2:
	trainer BUG_CATCHER, BUG_CATCHER_VF2, EVENT_BEAT_VF_BUG_CATCHER_2, VFBugCatcher2SeenText, VFBugCatcher2BeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer VFBugCatcher2AfterText

TrainerBugCatcherVF3:
	trainer BUG_CATCHER, BUG_CATCHER_VF3, EVENT_BEAT_VF_BUG_CATCHER_3, VFBugCatcher3SeenText, VFBugCatcher3BeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer VFBugCatcher3AfterText

TrainerLassVF:
	trainer LASS, LASS_VF, EVENT_BEAT_VF_LASS, VFLassSeenText, VFLassBeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer VFLassAfterText

TrainerBugCatcherVF4:
	trainer BUG_CATCHER, BUG_CATCHER_VF4, EVENT_BEAT_VF_BUG_CATCHER_4, VFBugCatcher4SeenText, VFBugCatcher4BeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer VFBugCatcher4AfterText

ViridianForestYoungster1Script:
	jumptextfaceplayer VFYoungster1Text

ViridianForestYoungster2Script:
	jumptextfaceplayer VFYoungster2Text

ViridianForestPotion1:
	itemball POTION

ViridianForestPotion2:
	itemball POTION

ViridianForestPokeBall:
	itemball POKE_BALL

ViridianForestTrainerTips1:
	jumptext VFTrainerTips1Text

ViridianForestAntidoteSign:
	jumptext VFAntidoteSignText

ViridianForestTrainerTips2:
	jumptext VFTrainerTips2Text

ViridianForestTrainerTips3:
	jumptext VFTrainerTips3Text

ViridianForestTrainerTips4:
	jumptext VFTrainerTips4Text

ViridianForestLeavingSign:
	jumptext VFLeavingSignText

VFYoungster1Text:
	text "I came here with"
	line "some friends!"
	para "They're out for"
	line "#MON fights!"
	done

VFBugCatcher1SeenText:
	text "Hey! You have"
	line "#MON! Come on!"
	cont "Let's battle 'em!"
	done

VFBugCatcher1BeatenText:
	text "No! CATERPIE can't"
	line "cut it!"
	done

VFBugCatcher1AfterText:
	text "Ssh! You'll scare"
	line "the bugs away!"
	done

VFBugCatcher2SeenText:
	text "Yo! You can't jam"
	line "out if you're a"
	cont "#MON trainer!"
	done

VFBugCatcher2BeatenText:
	text "Huh? I ran out of"
	line "#MON!"
	done

VFBugCatcher2AfterText:
	text "Darn! I'm going to"
	line "catch some"
	cont "stronger ones!"
	done

VFBugCatcher3SeenText:
	text "Hey, wait up!"
	line "What's the hurry?"
	done

VFBugCatcher3BeatenText:
	text "I give! You're"
	line "good at this!"
	done

VFBugCatcher3AfterText:
	text "Sometimes, you can"
	line "find stuff on the"
	cont "ground!"
	para "I'm looking for"
	line "the stuff I"
	cont "dropped!"
	done

VFLassSeenText:
	text "Hi, do you have a"
	line "PIKACHU?"
	done

VFLassBeatenText:
	text "Oh no,"
	line "really?"
	done

VFLassAfterText:
	text "I looked forever,"
	line "but I never found"
	cont "a PIKACHU here!"
	done

VFBugCatcher4SeenText:
	text "I'm gonna be the"
	line "best. You just"
	cont "can't beat me!"
	done

VFBugCatcher4BeatenText:
	text "After all I did..."
	done

VFBugCatcher4AfterText:
	text "A METAPOD is cool"
	line "because its attack"
	cont "is its defense!"
	done

VFYoungster2Text:
	text "I ran out of #"
	line "BALLs to catch"
	cont "#MON with!"
	para "You should carry"
	line "extras!"
	done

VFTrainerTips1Text:
	text "TRAINER TIPS"
	para "If you want to"
	line "avoid battles,"
	cont "stay away from"
	cont "grassy areas!"
	done

VFAntidoteSignText:
	text "For poison, use"
	line "ANTIDOTE!"
	para "Get it at #MON"
	line "MARTs!"
	done

VFTrainerTips2Text:
	text "TRAINER TIPS"
	para "Contact PROF.OAK"
	line "via PC to get your"
	cont "#DEX evaluated!"
	done

VFTrainerTips3Text:
	text "TRAINER TIPS"
	para "No stealing of"
	line "#MON from other"
	cont "trainers!"
	para "Catch only wild"
	line "#MON!"
	done

VFTrainerTips4Text:
	text "TRAINER TIPS"
	para "Weaken #MON"
	line "before attempting"
	cont "capture!"
	para "When healthy, they"
	line "may escape!"
	done

VFLeavingSignText:
	text "LEAVING"
	line "VIRIDIAN FOREST"
	para "PEWTER CITY AHEAD"
	done

ViridianForest_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  1,  0, VIRIDIAN_FOREST_NORTH_GATE, 3
	warp_event  2,  0, VIRIDIAN_FOREST_NORTH_GATE, 4
	warp_event 15, 47, VIRIDIAN_FOREST_SOUTH_GATE, 1
	warp_event 16, 47, VIRIDIAN_FOREST_SOUTH_GATE, 2
	warp_event 17, 47, VIRIDIAN_FOREST_SOUTH_GATE, 2
	warp_event 18, 47, VIRIDIAN_FOREST_SOUTH_GATE, 2

	def_coord_events

	def_bg_events
	bg_event 24, 40, BGEVENT_READ, ViridianForestTrainerTips1
	bg_event 16, 32, BGEVENT_READ, ViridianForestAntidoteSign
	bg_event 26, 17, BGEVENT_READ, ViridianForestTrainerTips2
	bg_event  4, 24, BGEVENT_READ, ViridianForestTrainerTips3
	bg_event 18, 45, BGEVENT_READ, ViridianForestTrainerTips4
	bg_event  2,  1, BGEVENT_READ, ViridianForestLeavingSign

	def_object_events
	object_event 16, 43, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, ViridianForestYoungster1Script, -1
	object_event 30, 33, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 4, TrainerBugCatcherVF1, -1
	object_event 30, 19, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 4, TrainerBugCatcherVF2, -1
	object_event  2, 18, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 1, TrainerBugCatcherVF3, -1
	object_event  2, 41, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 0, TrainerLassVF, -1
	object_event 13, 17, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 4, TrainerBugCatcherVF4, -1
	object_event 25, 11, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, ViridianForestPotion1, EVENT_VF_POTION_1
	object_event 12, 29, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, ViridianForestPotion2, EVENT_VF_POTION_2
	object_event  1, 31, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, ViridianForestPokeBall, EVENT_VF_POKE_BALL
	object_event 27, 40, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, ViridianForestYoungster2Script, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
