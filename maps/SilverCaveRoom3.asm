	object_const_def
	const SILVERCAVEROOM3_OAK

SilverCaveRoom3_MapScripts:
	def_scene_scripts

	def_callbacks

OakSummitBoss:
	special FadeOutMusic
	faceplayer
	opentext
	writetext OakSummitSeenText
	waitbutton
	closetext
	winlosstext OakSummitWinLossText, OakSummitWinLossText
	loadtrainer POKEMON_PROF, OAK1
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	special FadeOutMusic
	opentext
	checkevent EVENT_GOT_HOENN_TICKET_FROM_OAK
	iftrue .AfterTicket
	writetext OakSummitGiveTicketText
	promptbutton
	verbosegiveitem HOENN_TICKET
	setevent EVENT_GOT_HOENN_TICKET_FROM_OAK
.AfterTicket:
	writetext OakSummitLeavesText
	waitbutton
	closetext
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	disappear SILVERCAVEROOM3_OAK
	pause 15
	special FadeInFromBlack
	pause 30
	special HealParty
	reanchormap
	credits
	end

OakSummitSeenText:
	text "Oh, <PLAY_G>!"
	line "You've finally"
	cont "made it here!"

	para "You've conquered"
	line "both KANTO and"
	cont "JOHTO. Now let me"
	cont "show you my best!"

	para "I, YUKINARI OAK,"
	line "once known as the"
	cont "#MON CHAMPION,"
	cont "will face you!"
	done

OakSummitWinLossText:
	text "Oh... Splendid!"
	line "I have truly seen"
	cont "your true bond!"
	done

OakSummitGiveTicketText:
	text "Well done,"
	line "<PLAY_G>!"

	para "In honor of your"
	line "strength, I give"
	cont "you this gift."

	para "It's a ticket for"
	line "a ship bound for"
	cont "the HOENN region!"
	done

OakSummitLeavesText:
	text "Thank you,"
	line "<PLAY_G>."
	cont "That fired me up!"

	para "Keep traveling"
	line "with your #MON"
	cont "and aim higher!"
	done

SilverCaveRoom3_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  9, 33, SILVER_CAVE_ROOM_2, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  9, 10, SPRITE_OAK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, OakSummitBoss, EVENT_RED_IN_MT_SILVER
