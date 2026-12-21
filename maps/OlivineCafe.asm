	object_const_def
	const OLIVINECAFE_SAILOR1
	const OLIVINECAFE_FISHING_GURU
	const OLIVINECAFE_SAILOR2

OlivineCafe_MapScripts:
	def_scene_scripts

	def_callbacks

OlivineCafeStrengthSailorScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_HM04_STRENGTH
	iftrue .GotStrength
	checkitem HM_STRENGTH
	iftrue .AlreadyHaveStrengthHM
	writetext OlivineCafeStrengthSailorText
	promptbutton
	verbosegiveitem HM_STRENGTH
	setevent EVENT_GOT_HM04_STRENGTH
	sjump .GotStrength
.AlreadyHaveStrengthHM:
	writetext OlivineCafeAlreadyHaveHMText
	setevent EVENT_GOT_HM04_STRENGTH
	waitbutton
	closetext
	end
.GotStrength:
	writetext OlivineCafeStrengthSailorText_GotStrength
	waitbutton
	closetext
	end

OlivineCafeFishingGuruScript:
	jumptextfaceplayer OlivineCafeFishingGuruText

OlivineCafeSailorScript:
	jumptextfaceplayer OlivineCafeSailorText

OlivineCafeStrengthSailorText:
	text "なんだあ？ ずいぶんと"
	line "ひよわそうな ポケモンだな"

	para "そんなんじゃあ"
	line "おおきな いわも おせないだろう"

	para "こいつを つかって"
	line "かいりきの わざを おしえてやれ！"
	done

OlivineCafeStrengthSailorText_GotStrength:
	text "うみの うえで たよれるのは"
	line "おのれの にくたい のみ！"
	cont "ちからづよさが じまん なんだ！"
	done

OlivineCafeFishingGuruText:
	text "この アサギしょくどうには"
	line "ちから じまんの うみのおとこが"
	cont "まんぞくする メニューが いっぱい！"
	done

OlivineCafeSailorText:
	text "このまちに くると かならず"
	line "この アサギしょくどうに くるんだ"

	para "ここの メシは どれを くっても"
	line "ちからが つくんだから やめられん！"
	done

OlivineCafeAlreadyHaveHMText:
	text "もうもっているのか？"
	line "じゃあべつのやつに。"
	done

OlivineCafe_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, OLIVINE_CITY, 7
	warp_event  3,  7, OLIVINE_CITY, 7

	def_coord_events

	def_bg_events

	def_object_events
	object_event  4,  3, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, OlivineCafeStrengthSailorScript, -1
	object_event  7,  3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, OlivineCafeFishingGuruScript, -1
	object_event  6,  6, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, OlivineCafeSailorScript, -1
