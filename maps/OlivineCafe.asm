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
	text "ハッ！おまえのポケ"
	line "モン"
	cont "ちょっとひょろいな"
	cont "！"

	para "それじゃあおおきな"
	line "いわ"
	cont "はおせないぞ。"

	para "ほれ、これを使って"
	line "かいりきをおぼえさ"
	cont "せろ"
	done

OlivineCafeStrengthSailorText_GotStrength:
	text "うみのうえでは"
	line "たよれるのは自分の"
	cont "体だけだ！"

	para "じまんはこの"
	line "きたえたきんにくだ"
	cont "ぜ！"
	done

OlivineCafeFishingGuruText:
	text "ここのメニューは"
	line "たくましいふなのり"
	cont "の"
	cont "ボリュームりょうり"
	cont "だ！"
	done

OlivineCafeSailorText:
	text "このまちにもどると"
	line "かならずアサギカフ"
	cont "ェに"
	cont "たちよるんだ。"

	para "ここのりょうりをく"
	line "うと"
	cont "力がわいて"
	cont "とまらないぜ！"
	done

OlivineCafeAlreadyHaveHMText:
	text "もうもっているのか"
	line "？"
	cont "じゃあべつのやつに"
	cont "。"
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
