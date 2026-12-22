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
	text "私がと<TM>おきの"
	line "こわーいはなしを"
	cont "きかせよう<……>"
	done

CeladonMansionRoofHousePharmacistNotNightText:
	text "<……>おっと！"
	line "明るいときに話して"
	cont "もぜんぜんおも"
	cont "しろくないね！"

	para "太陽がしずんだらき"
	line "てよ！"
	done

CeladonMansionRoofHousePharmacistStoryText:
	text "ある男の子が"
	line "しんぴんの自転車を"
	cont "か<TM>もら<KOUGEKI><……>"

	para "男の子はうれしく"
	line "てさっそく自転車で"
	cont "あそびにい<KOUGEKI><……>"

	para "きがついたらひが"
	line "しずんでいたあた"
	cont "りはまっくらやみの"
	cont "なか<……>うれしく"
	cont "てきづかなか<KOUGEKI>の"
	cont "だ<……>"

	para "とつぜん自転車の"
	line "スピードががくんと"
	cont "おそくな<KOUGEKI>！"
	cont "ぺダルがおも"
	cont "くな<KOUGEKI>！こぐの"
	cont "をやめると自転車は"
	cont "ずるずると後ろへ"
	cont "さが<TM>いく！"

	para "のろいの自転車が"
	line "男の子をじごくへ"
	cont "つれていくかの"
	cont "ように<……>"

	para "<……><……><……>"

	para "<……><……><……>"

	para "ぎゃーーーーーっ！"
	line "！"

	para "そこはサイクり"
	line "ングロードのの"
	cont "ぼりざかだ<KOUGEKI>！"

	para "<……><……><……>"
	line "おあとがよろしいよ"
	cont "うで<……>"

	para "はなしを聞いてくれ"
	line "たきみにははいこれ"
	cont "わざマシン03！"

	para "実はサイクリング"
	line "道のさかみちを"
	cont "のぼ<TM>いただけ"
	cont "だ<KOUGEKI>んだ！"

	para "<……>"
	line "ドンドコ、"
	cont "ドンドコ！"

	para "聞いてくれて感謝！"
	line "お礼にわざマシン03"
	cont "あげよう！"
	done

CeladonMansionRoofHousePharmacistCurseText:
	text "わざマシン03はの"
	line "ろい！相手の体力を"
	cont "じわじわけず<TM>"
	cont "いくおそろしいわざ"
	cont "だよ！"

	para "相手の体力を少しず"
	line "つけず<TM>いくおそ"
	cont "ろしいわざだぞ。"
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
