	object_const_def
	const OAKSLAB_OAK
	const OAKSLAB_SCIENTIST1
	const OAKSLAB_SCIENTIST2
	const OAKSLAB_SCIENTIST3
	const OAKSLAB_RIVAL
	const OAKSLAB_PIKACHU

OaksLab_MapScripts:
	def_scene_scripts
	scene_script OaksLabNoopScene, SCENE_OAKSLAB_NOOP
	scene_script OaksLabIntroScene, SCENE_OAKSLAB_INTRO
	scene_script OaksLabRivalBattleSceneScript, SCENE_OAKSLAB_RIVAL_BATTLE

	def_callbacks
	callback MAPCALLBACK_OBJECTS, OaksLabFollowPikachuCallback

OaksLabNoopScene:
; Kanto TW round 2: after the Kanto Hall of Fame, Oak calls the player over and gives HM07
	checkevent EVENT_KANTO_HALL_OF_FAME_G1
	iffalse .done
	checkevent EVENT_GOT_HM07_FROM_OAK_TW
	iftrue .done
	sdefer OaksLabWaterfallSceneScript
.done
	end

OaksLabWaterfallSceneScript:
	turnobject OAKSLAB_OAK, DOWN
	showemote EMOTE_SHOCK, OAKSLAB_OAK, 15
	opentext
	writetext OaksLabOakCallsPlayerText
	waitbutton
	closetext
	applymovement PLAYER, OaksLabPlayerWalksToOakMovement
	turnobject PLAYER, UP
OaksLabOakWaterfallScript:
	opentext
	writetext OaksLabOakChampionText
	promptbutton
	verbosegiveitem HM_WATERFALL
	setevent EVENT_GOT_HM07_FROM_OAK_TW
	setevent EVENT_GOT_HM07_WATERFALL ; the Ice Path ball is not needed any more
	writetext OaksLabOakWaterfallText
	waitbutton
	closetext
	end

OaksLabIntroScene:
	sdefer OaksLabTryIntroScript
	end

OaksLabRivalBattleSceneScript:
	end

OaksLabFollowPikachuCallback:
	special InitFollowerPikachu
	endcallback

OaksLabTryIntroScript:
	checkevent EVENT_GOT_STARTER_PIKACHU
	iftrue .Skip
	sjump OaksLabIntroScript
.Skip:
	setscene SCENE_OAKSLAB_NOOP
	end

; Yellow order: Oak hands over Pikachu at his table at the back of the lab,
; the rival demands his own Pokemon (Eevee), and he challenges you at the
; door when you try to leave.  Oak stands at (4, 2); the player walks up
; the aisle to (4, 3) so that Oak is right in front of him.
OaksLabIntroScript:
	applymovement PLAYER, OaksLabPlayerWalksToOakMovement
	turnobject PLAYER, UP
	turnobject OAKSLAB_OAK, DOWN
	opentext
	writetext OaksLabOakThisIsTheOneText
	waitbutton
	closetext
	clearevent EVENT_HIDE_FOLLOWER_PIKACHU
	moveobject OAKSLAB_PIKACHU, 5, 3
	appear OAKSLAB_PIKACHU
	cry PIKACHU
	turnobject OAKSLAB_OAK, DOWN
	turnobject PLAYER, UP
	opentext
	writetext OaksLabOakTakePikachuText
	promptbutton
	; Keep the text window open (as in pret ElmsLab) so the nickname
	; prompt uses the text font, not the overworld sign font.
	givepoke PIKACHU, 5
	closetext
	setevent EVENT_GOT_STARTER_PIKACHU
	special InitFollowerPikachu
	turnobject PLAYER, UP
	opentext
	writetext OaksLabOakAfterGiveText
	waitbutton
	closetext
	; the rival walks over from the table and stands below the player
	applymovement OAKSLAB_RIVAL, OaksLabRivalWalksToPlayerMovement
	turnobject OAKSLAB_RIVAL, UP
	turnobject PLAYER, DOWN
	opentext
	writetext OaksLabRivalWantsOneText
	waitbutton
	closetext
	turnobject PLAYER, UP
	opentext
	writetext OaksLabOakWhoIsHeText
	promptbutton
	checkevent EVENT_NAMED_RIVAL_KANTO
	iftrue .Named
	special NameRival
	setevent EVENT_NAMED_RIVAL_KANTO
.Named:
	writetext OaksLabOakRivalNamedText
	waitbutton
	closetext
	turnobject PLAYER, DOWN
	opentext
	writetext OaksLabRivalTakesEeveeText
	waitbutton
	closetext
	applymovement OAKSLAB_RIVAL, OaksLabRivalReturnsToTableMovement
	turnobject OAKSLAB_RIVAL, UP
	turnobject PLAYER, UP
	opentext
	writetext OaksLabOakGoToViridianText
	waitbutton
	closetext
	setscene SCENE_OAKSLAB_RIVAL_BATTLE
	end

; Leaving the lab: the rival runs in from the door and battles you.
OaksLabRivalBattleWest:
	disappear OAKSLAB_RIVAL
	moveobject OAKSLAB_RIVAL, 4, 11
	sjump OaksLabRivalBattleScript

OaksLabRivalBattleEast:
	disappear OAKSLAB_RIVAL
	moveobject OAKSLAB_RIVAL, 5, 11
OaksLabRivalBattleScript:
	turnobject PLAYER, DOWN
	appear OAKSLAB_RIVAL
	playsound SFX_ENTER_DOOR
	waitsfx
	turnobject OAKSLAB_RIVAL, UP
	turnobject PLAYER, DOWN
	special FadeOutMusic
	playmusic MUSIC_RIVAL_ENCOUNTER
	opentext
	writetext OaksLabRivalChallengeText
	waitbutton
	closetext
	winlosstext OaksLabRivalWinText, OaksLabRivalLossText
	setlasttalked OAKSLAB_RIVAL
	loadtrainer RIVAL1, RIVAL1_EEVEE
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	startbattle
	dontrestartmapmusic
	reloadmap
	iftrue .Won
	playmusic MUSIC_RIVAL_AFTER
	opentext
	writetext OaksLabRivalAfterLossText
	sjump .Finish
.Won:
	setevent EVENT_RIVAL_LAB_WON_G1 ; Yellow wRivalStarter: Flareon/Jolteon instead of Vaporeon
	playmusic MUSIC_RIVAL_AFTER
	opentext
	writetext OaksLabRivalAfterWinText
.Finish:
	waitbutton
	closetext
	turnobject OAKSLAB_RIVAL, UP
	playsound SFX_EXIT_BUILDING
	disappear OAKSLAB_RIVAL
	special HealParty
	setscene SCENE_OAKSLAB_NOOP
	playmapmusic
	end

Oak:
	faceplayer
	checkevent EVENT_KANTO_HALL_OF_FAME_G1
	iffalse .NotChampion
	checkevent EVENT_GOT_HM07_FROM_OAK_TW
	iffalse OaksLabOakWaterfallScript
	opentext
	writetext OaksLabOakGoToJohtoText
	promptbutton
	sjump .Dex
.NotChampion:
	opentext
	checkevent EVENT_DELIVERED_OAKS_PARCEL
	iftrue .AfterParcel
	checkevent EVENT_GOT_OAKS_PARCEL
	iftrue .HasParcel
	checkevent EVENT_GOT_STARTER_PIKACHU
	iftrue .AfterStarter
	writetext OaksLabOakBeforeStarterText
	waitbutton
	closetext
	end

.AfterStarter:
	writetext OaksLabOakGoToViridianText
	waitbutton
	closetext
	end

.HasParcel:
	writetext OaksLabDeliverParcelText1
	playsound SFX_ITEM
	waitsfx
	takeitem OAKS_PARCEL
	setevent EVENT_DELIVERED_OAKS_PARCEL
	clearevent EVENT_HIDE_VIRIDIAN_OLD_MAN_AWAKE
	setmapscene VIRIDIAN_CITY, SCENE_VIRIDIANCITY_NOOP
	writetext OaksLabDeliverParcelText2
	waitbutton
	writetext OaksLabGivePokedexText
	waitbutton
	closetext
	setflag ENGINE_POKEDEX
	loadmem wLastDexMode, DEXMODE_OLD ; Kanto: national (old) order
	setevent EVENT_GOT_POKEDEX_KANTO
	opentext
	writetext OaksLabGotPokedexText
	playsound SFX_ITEM
	waitsfx
	waitbutton
	writetext OaksLabGiveBallsText
	waitbutton
	verbosegiveitem POKE_BALL, 5
	writetext OaksLabAfterBallsText
	waitbutton
	closetext
	clearevent EVENT_HIDE_OAKS_ASSISTANTS
	end

.AfterParcel:
	checkevent EVENT_GOT_POKEDEX_KANTO
	iftrue .Dex
	writetext OaksLabGivePokedexText
	waitbutton
	closetext
	end

.Dex:
	writetext OaksLabOakCheckDexText
	yesorno
	iffalse .DeclinedDex
	special ProfOaksPCBoot
	closetext
	end
.DeclinedDex:
	writetext OaksLabOakAfterDexText
	waitbutton
	closetext
	end

OaksAssistant1Script:
	jumptextfaceplayer OaksAssistant1Text

OaksAssistant2Script:
	jumptextfaceplayer OaksAssistant2Text

OaksAssistant3Script:
	jumptextfaceplayer OaksAssistant3Text

OaksLabRivalScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_STARTER_PIKACHU
	iftrue .After
	writetext OaksLabRivalWaitingText
	waitbutton
	closetext
	end
.After:
	writetext OaksLabRivalAfterText
	waitbutton
	closetext
	end

OaksLabBookshelf:
	jumpstd DifficultBookshelfScript

OaksLabPoster1:
	jumptext OaksLabPoster1Text

OaksLabPoster2:
	jumptext OaksLabPoster2Text

OaksLabTrashcan:
	jumptext OaksLabTrashcanText

OaksLabPC:
	jumptext OaksLabPCText

OaksLabPlayerWalksToOakMovement:
	rept 8
	step UP
	endr
	step_end

OaksLabRivalWalksToPlayerMovement:
	step LEFT
	step LEFT
	step_end

OaksLabRivalReturnsToTableMovement:
	step RIGHT
	step RIGHT
	step_end

OaksLabOakThisIsTheOneText:
	text "OAK: Here,"
	line "<PLAYER>."
	para "This is the"
	line "PIKACHU I caught."
	done

OaksLabOakTakePikachuText:
	text "OAK: Go ahead,"
	line "it's yours!"
	done

OaksLabOakAfterGiveText:
	text "OAK: If a wild"
	line "#MON appears,"
	para "your #MON can"
	line "fight against it!"
	para "Afterward, go on"
	line "to the next town."
	done

OaksLabRivalWantsOneText:
	text "???: Gramps!"
	line "I'm fed up with"
	cont "waiting!"
	para "I want a #MON,"
	line "too!"
	done

OaksLabOakWhoIsHeText:
	text "OAK: Oh, this is"
	line "my grandson."
	para "...Erm, what was"
	line "his name again?"
	done

OaksLabOakRivalNamedText:
	text "OAK: That's right!"
	line "It's <RIVAL>!"
	para "Here, <RIVAL>,"
	line "you can have this"
	cont "EEVEE."
	done

OaksLabRivalTakesEeveeText:
	text "<RIVAL>: Alright!"
	line "I'll take EEVEE!"

	para "<PLAYER>,"
	line "Out of my way!"
	done

OaksLabRivalChallengeText:
	text "<RIVAL>: Wait,"
	line "<PLAYER>!"

	para "Let's check out"
	line "our #MON! Come"
	cont "on, I'll take you!"
	done

OaksLabRivalWinText:
	text "WHAT? Unbelievable!"
	line "My EEVEE lost?"
	done

OaksLabRivalLossText:
	text "Yeah! Am I great"
	line "or what?"
	done

OaksLabRivalAfterWinText:
	text "<RIVAL>: Okay!"
	line "I'll make my"
	cont "#MON fight to"
	cont "toughen it up!"
	para "<PLAYER>! Gramps!"
	line "Smell ya later!"
	done

OaksLabRivalAfterLossText:
	text "<RIVAL>: See? My"
	line "#MON is tougher!"
	para "I'll make it fight"
	line "to toughen it up!"
	para "<PLAYER>! Gramps!"
	line "Smell ya later!"
	done

OaksLabOakGoToViridianText:
	text "OAK: Head north to"
	line "VIRIDIAN CITY."
	done

OaksLabOakBeforeStarterText:
	text "OAK: Tall grass is"
	line "dangerous."
	para "I'll talk to you"
	line "in a moment."
	done

OaksLabDeliverParcelText1:
	text "OAK: Oh,"
	line "<PLAYER>!"

	para "How is my old"
	line "#MON? It seems"
	cont "to like you a lot."
	para "You must be gifted"
	line "as a #MON"
	cont "trainer!"
	para "What? You have"
	line "something for me?"
	para "<PLAYER> delivered"
	line "OAK'S PARCEL!"
	done

OaksLabDeliverParcelText2:
	text "Ah! This is the"
	line "custom # BALL"
	cont "I ordered!"
	para "Thanks, <PLAYER>!"
	done

OaksLabGivePokedexText:
	text "I have a request"
	line "of you."
	para "This is a #DEX!"
	line "It automatically"
	cont "records data on"
	cont "#MON you've"
	cont "seen or caught!"
	para "Please complete"
	line "this #DEX!"
	done

OaksLabGotPokedexText:
	text "<PLAYER> received"
	line "the #DEX!"
	done

OaksLabGiveBallsText:
	text "OAK: Here are some"
	line "# BALLS too."
	para "Throw them at wild"
	line "#MON to catch"
	cont "them!"
	done

OaksLabAfterBallsText:
	text "OAK: Go forth,"
	line "<PLAYER>!"

	para "A great #MON"
	line "adventure awaits!"
	done

OaksLabOakCallsPlayerText:
	text "OAK: Oh,"
	line "<PLAYER>!"
	cont "right on time!"
	done

OaksLabOakChampionText:
	text "OAK: <PLAYER>,"
	line "congrats on the"
	cont "HALL OF FAME!"
	para "You and PIKACHU"
	line "are amazing!"
	para "My student ELM"
	line "researches in NEW"
	cont "BARK TOWN, JOHTO."
	para "Many #MON live"
	line "there that aren't"
	cont "in KANTO!"
	para "Go explore JOHTO!"
	line "Take this gift!"
	done

OaksLabOakWaterfallText:
	text "That's WATERFALL."
	line "It climbs falls."
	para "Head south from"
	line "ROUTE 22's LEAGUE"
	cont "RECEPTION GATE,"
	para "pass TOHJO FALLS,"
	line "and you'll reach"
	cont "NEW BARK TOWN!"
	para "I'll let PROF.ELM"
	line "know you're coming!"
	done

OaksLabOakGoToJohtoText:
	text "OAK: Go south from"
	line "ROUTE 22 GATE to"
	cont "reach JOHTO!"
	para "PROF.ELM is waiting"
	line "in NEW BARK TOWN!"
	done

OaksLabOakCheckDexText:
	text "OAK: By the way,"
	line "how is your #DEX"
	cont "coming along?"
	para "Let me take a look!"
	done

OaksLabOakAfterDexText:
	text "OAK: If a wild"
	line "#MON appears,"
	para "your #MON can"
	line "fight it!"
	para "I'm counting on"
	line "you for the #DEX."
	done

OaksLabRivalWaitingText:
	text "<RIVAL>: Yo,"
	line "<PLAYER>!"
	para "Gramps isn't around!"
	done

OaksLabRivalAfterText:
	text "<RIVAL>:"
	line "My #MON looks"
	cont "a lot stronger!"
	done

OaksAssistant1Text:
	text "The PROF's #MON"
	line "TALK radio program"

	para "isn't aired here"
	line "in KANTO."

	para "It's a shame--I'd"
	line "like to hear it."
	done

OaksAssistant2Text:
	text "Thanks to your"
	line "work on the #-"
	cont "DEX, the PROF's"

	para "research is coming"
	line "along great."
	done

OaksAssistant3Text:
	text "Don't tell anyone,"
	line "but PROF.OAK'S"

	para "#MON TALK isn't"
	line "a live broadcast."
	done

OaksLabPoster1Text:
	text "Press START to"
	line "open the MENU."
	done

OaksLabPoster2Text:
	text "The SAVE option is"
	line "on the MENU."

	para "Use it in a timely"
	line "manner."
	done

OaksLabTrashcanText:
	text "There's nothing in"
	line "here…"
	done

OaksLabPCText:
	text "There's an e-mail"
	line "message on the PC."

	para "…"

	para "PROF.OAK, how is"
	line "your research"
	cont "coming along?"

	para "I'm still plugging"
	line "away."

	para "I heard rumors"
	line "that <PLAY_G> is"

	para "getting quite a"
	line "reputation."

	para "I'm delighted to"
	line "hear that."

	para "ELM in NEW BARK"
	line "TOWN 8-)"
	done

OaksLab_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 11, PALLET_TOWN, 3
	warp_event  5, 11, PALLET_TOWN, 3

	def_coord_events
	coord_event  4, 10, SCENE_OAKSLAB_RIVAL_BATTLE, OaksLabRivalBattleWest
	coord_event  5, 10, SCENE_OAKSLAB_RIVAL_BATTLE, OaksLabRivalBattleEast

	def_bg_events
	bg_event  6,  1, BGEVENT_READ, OaksLabBookshelf
	bg_event  7,  1, BGEVENT_READ, OaksLabBookshelf
	bg_event  8,  1, BGEVENT_READ, OaksLabBookshelf
	bg_event  9,  1, BGEVENT_READ, OaksLabBookshelf
	bg_event  0,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  1,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  2,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  3,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  6,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  7,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  8,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  9,  7, BGEVENT_READ, OaksLabBookshelf
	bg_event  4,  0, BGEVENT_READ, OaksLabPoster1
	bg_event  5,  0, BGEVENT_READ, OaksLabPoster2
	bg_event  9,  3, BGEVENT_READ, OaksLabTrashcan
	bg_event  0,  1, BGEVENT_READ, OaksLabPC

	def_object_events
	object_event  4,  2, SPRITE_OAK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Oak, -1
	object_event  1,  8, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, OaksAssistant1Script, EVENT_HIDE_OAKS_ASSISTANTS
	object_event  8,  9, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, OaksAssistant2Script, EVENT_HIDE_OAKS_ASSISTANTS
	object_event  1,  4, SPRITE_SCIENTIST, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, OaksAssistant3Script, EVENT_HIDE_OAKS_ASSISTANTS
	object_event  6,  4, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, OaksLabRivalScript, EVENT_HIDE_OAKS_LAB_RIVAL
	object_event  5,  3, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
