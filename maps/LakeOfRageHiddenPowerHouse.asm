	object_const_def
	const LAKEOFRAGEHIDDENPOWERHOUSE_FISHER

LakeOfRageHiddenPowerHouse_MapScripts:
	def_scene_scripts

	def_callbacks

HiddenPowerGuy:
	faceplayer
	opentext
	checkevent EVENT_GOT_TM10_HIDDEN_POWER
	iftrue .AlreadyGotItem
	writetext HiddenPowerGuyText1
	promptbutton
	verbosegiveitem TM_HIDDEN_POWER
	iffalse .Done
	setevent EVENT_GOT_TM10_HIDDEN_POWER
	writetext HiddenPowerGuyText2
	waitbutton
	closetext
	end
.AlreadyGotItem:
	writetext HiddenPowerGuyText3
	waitbutton
.Done:
	closetext
	end

HiddenPowerHouseBookshelf:
	jumpstd DifficultBookshelfScript

HiddenPowerGuyText1:
	text "…よく こんな"
	line "とおくまで"
	cont "きたな…"

	para "ここで めいそうし"
	line "あらたな 力が"
	cont "めざめた のじゃ。"

	para "きみの ポケモンに"
	line "も"
	cont "わけて やろう。"
	cont "うけとれ、"
	cont "わかものよ。"
	done

HiddenPowerGuyText2:
	text "みたか？ それが"
	line "めざめるパワー"
	cont "じゃ！"

	para "ポケモンの ひめた"
	line "力を ひきだして"
	cont "こうげき するぞ。"

	para "タイプや"
	line "いりょくは"
	cont "ポケモンごとに"
	cont "変わるのじゃ。"
	done

HiddenPowerGuyText3:
	text "めいそう"
	line "ちゅうじゃ…"
	done

LakeOfRageHiddenPowerHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, LAKE_OF_RAGE, 1
	warp_event  3,  7, LAKE_OF_RAGE, 1

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_READ, HiddenPowerHouseBookshelf
	bg_event  1,  1, BGEVENT_READ, HiddenPowerHouseBookshelf

	def_object_events
	object_event  2,  3, SPRITE_FISHER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, HiddenPowerGuy, -1
