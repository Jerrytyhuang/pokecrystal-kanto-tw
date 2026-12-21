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
	text "わたしが とっておきの"
	line "こわーい はなしを きかせよう<……>"
	done

CeladonMansionRoofHousePharmacistNotNightText:
	text "<……> おっと！"
	line "あかるいときに はなしても"
	cont "ぜんぜん おもしろく ないね！"

	para "たいようが しずんだら きてよ！"
	done

CeladonMansionRoofHousePharmacistStoryText:
	text "ある おとこのこが しんぴんの"
	line "じてんしゃを かってもらった<……>"

	para "おとこのこは うれしくて さっそく"
	line "じてんしゃで あそびにいった<……>"

	para "きがついたら ひが しずんでいた"
	line "あたりは まっくら やみのなか<……>"
	cont "うれしくて きづかなかったのだ<……>"

	para "とつぜん じてんしゃの スピードが"
	line "がくん と おそくなった！"
	cont "ぺダルが おもくなった！"
	cont "こぐのを やめると じてんしゃは"
	cont "ずるずると うしろへ さがっていく！"

	para "のろいの じてんしゃが おとこのこを"
	line "じごくへ つれていくかのように<……>"

	para "<……> <……> <……>"

	para "<……> <……> <……>"

	para "ぎゃーーーーーっ！！"

	para "そこは サイクりング ロードの"
	line "のぼりざか だった！"

	para "<……> <……> <……>"
	line "おあとが よろしい ようで<……>"

	para "はなしを きいてくれた きみには"
	line "はい これ わざマシン０３！"
	done

CeladonMansionRoofHousePharmacistCurseText:
	text "わざマシン０３は のろい！"
	line "あいての たいりょくを"
	cont "じわじわ けずっていく"
	cont "おそろしい わざ だよ！"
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
