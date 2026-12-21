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
	text "でもそとがあかるい"
	line "と"
	cont "あんまりこわくない"
	cont "な。"
	cont "日がしずんだあとに"

	para "またきてくれよな！"
	line "昔昔、"
	done

CeladonMansionRoofHousePharmacistStoryText:
	text "ある男の子が"
	line "新しい自転車を"

	para "もらったんだ……"
	line "男の子はおおよろこ"
	cont "びで"

	para "すぐにそとへ"
	line "のりだした……"

	para "む中でこいでいるう"
	line "ち"
	cont "日がしずんだことに"
	cont "も"
	cont "きづかなかった……"

	para "まっくらなよるみち"
	line "を"
	cont "かえっていると"
	cont "きゅうにおもくなっ"
	cont "た！"

	para "ペダルがすごく"
	line "おもくてこげない！"

	para "足を止めたとたん、"
	line "自転車がうしろに"
	cont "さがりはじめた！"

	para "まるで自転車に"
	line "のろいがかかって"
	cont "ひきずりこまれそう"
	cont "！"

	para "……"

	para "……"

	para "ぎゃああああっ！"

	para "実はサイクリング道"
	line "のさかみちをのぼっ"
	cont "て"
	cont "いただけだったんだ"
	cont "！"

	para "……"
	line "ドンドコ、"
	cont "ドンドコ！"

	para "聞いてくれて感謝！"
	line "お礼にわざマシン03"
	cont "あげよう！"
	done

CeladonMansionRoofHousePharmacistCurseText:
	text "わざマシン03は"
	line "「のろい」だ。"

	para "相手の体力を少しず"
	line "つ"
	cont "けずっていく"
	cont "おそろしいわざだぞ"
	cont "。"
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
