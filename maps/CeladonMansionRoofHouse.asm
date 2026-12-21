	object_const_def
	const CELADONMANSIONROOFHOUSE_PHARMACIST

CeladonMansionRoofHouse_MapScripts:
	def_scene_scripts

	def_callbacks

CeladonMansionRoofHousePharmacistScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_TM03_CURSE
	iftrue .GotCurse
	writetext CeladonMansionRoofHousePharmacistIntroText
	promptbutton
	checktime NITE
	iftrue .Night
	writetext CeladonMansionRoofHousePharmacistNotNightText
	waitbutton
	closetext
	end

.Night:
	writetext CeladonMansionRoofHousePharmacistStoryText
	promptbutton
	verbosegiveitem TM_CURSE
	iffalse .NoRoom
	setevent EVENT_GOT_TM03_CURSE
.GotCurse:
	writetext CeladonMansionRoofHousePharmacistCurseText
	waitbutton
.NoRoom:
	closetext
	end

CeladonMansionRoofHousePharmacistIntroText:
	text "こわいはなしを"
	line "してあげようか……"
	done

CeladonMansionRoofHousePharmacistNotNightText:
	text "でもそとがあかるいと"
	line "あんまりこわくないな。"
	cont "ひがしずんだあとに"

	para "またきてくれよな！"
	line "むかしむかし "
	done

CeladonMansionRoofHousePharmacistStoryText:
	text "あるおとこのこが"
	line "あたらしいじてんしゃを"

	para "もらったんだ……"
	line "おとこのこはおおよろこびで"

	para "すぐにそとへ"
	line "のりだした……"

	para "むなかでこいでいるうち"
	line "ひがしずんだことにも"
	cont "きづかなかった……"

	para "まっくらなよるみちを"
	line "かえっていると"
	cont "きゅうにおもくなった！"

	para "ペダルがすごく"
	line "おもくてこげない！"

	para "あしをとめたとたん "
	line "じてんしゃがうしろに"
	cont "さがりはじめた！"

	para "まるでじてんしゃに"
	line "のろいがかかって"
	cont "ひきずりこまれそう！"

	para "……"

	para "……"

	para "ぎゃああああっ！"

	para "じつはサイクリングどう"
	line "のさかみちをのぼって"
	cont "いただけだったんだ！"

	para "……"
	line "ドンドコ ドンドコ！"

	para "きいてくれてかんしゃ！"
	line "おれいにわざマシン03"
	cont "あげよう！"
	done

CeladonMansionRoofHousePharmacistCurseText:
	text "わざマシン03は"
	line "「のろい」だ。"

	para "あいてのたいりょくをすこしずつ"
	line "けずっていく"
	cont "おそろしいわざだぞ。"
	done

CeladonMansionRoofHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, CELADON_MANSION_ROOF, 3
	warp_event  3,  7, CELADON_MANSION_ROOF, 3

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  2, SPRITE_PHARMACIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 2, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, CeladonMansionRoofHousePharmacistScript, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
