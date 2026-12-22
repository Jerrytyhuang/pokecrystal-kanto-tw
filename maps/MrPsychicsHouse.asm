	object_const_def
	const MRPSYCHICSHOUSE_FISHING_GURU

MrPsychicsHouse_MapScripts:
	def_scene_scripts

	def_callbacks

MrPsychic:
	faceplayer
	opentext
	checkevent EVENT_GOT_TM29_PSYCHIC
	iftrue .AlreadyGotItem
	checkevent EVENT_KANTO_ERA_GSC_BIT
	iftrue .gsc1
	writetext MrPsychicYellowText1 ; round 1-2 (Yellow)
	sjump .gave_text
.gsc1
	writetext MrPsychicText1
.gave_text
	promptbutton
	verbosegiveitem TM_PSYCHIC_M
	iffalse .Done
	setevent EVENT_GOT_TM29_PSYCHIC
.AlreadyGotItem:
	checkevent EVENT_KANTO_ERA_GSC_BIT
	iftrue .gsc2
	writetext MrPsychicYellowText2
	sjump .text2_done
.gsc2
	writetext MrPsychicText2
.text2_done
	waitbutton
.Done:
	closetext
	end

MrPsychicsHouseBookshelf:
	jumpstd DifficultBookshelfScript

MrPsychicText1:
	text "<……><……><……>"

	para "<……><……><……>"

	para "<……><……><……>"

	para "<……><……>わか<KOUGEKI>！"

	para "これがほしいのか！"
	done

MrPsychicYellowText1:
	text "<……>まて！なんも"
	line "ゆうな！"

	para "きみがほしいのは"
	line "これだろう！"
	done

MrPsychicYellowText2:
	text "わざマシン29は"
	line "サイコキネシス！"

	para "相手のとくしゅ"
	line "能力をさげることも"
	cont "ある。"
	done

MrPsychicText2:
	text "<……>わか<TM>るな？"
	line "わざマシン29は"
	cont "サイコキネシス"

	para "<……>うまくいけば"
	line "相手のとくしゅ"
	cont "能力をさげられるか"
	cont "もしれない！"
	done

MrPsychicsHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, SAFFRON_CITY, 5
	warp_event  3,  7, SAFFRON_CITY, 5

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_READ, MrPsychicsHouseBookshelf
	bg_event  1,  1, BGEVENT_READ, MrPsychicsHouseBookshelf

	def_object_events
	object_event  5,  3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, MrPsychic, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
