	object_const_def
	const CELADONCAFE_SUPER_NERD
	const CELADONCAFE_FISHER1
	const CELADONCAFE_FISHER2
	const CELADONCAFE_FISHER3
	const CELADONCAFE_TEACHER

CeladonCafe_MapScripts:
	def_scene_scripts

	def_callbacks

CeladonCafeChef:
	faceplayer
	opentext
	writetext ChefText_Eatathon
	waitbutton
	closetext
	end

CeladonCafeFisher1:
	opentext
	writetext Fisher1Text_Snarfle
	waitbutton
	closetext
	faceplayer
	opentext
	writetext Fisher1Text_Concentration
	waitbutton
	closetext
	turnobject CELADONCAFE_FISHER1, LEFT
	end

CeladonCafeFisher2:
	opentext
	writetext Fisher2Text_GulpChew
	waitbutton
	closetext
	faceplayer
	opentext
	writetext Fisher2Text_Quantity
	waitbutton
	closetext
	turnobject CELADONCAFE_FISHER2, RIGHT
	end

CeladonCafeFisher3:
	opentext
	writetext Fisher3Text_MunchMunch
	waitbutton
	closetext
	faceplayer
	opentext
	writetext Fisher3Text_GoldenrodIsBest
	waitbutton
	closetext
	turnobject CELADONCAFE_FISHER3, RIGHT
	end

CeladonCafeTeacher:
	checkitem COIN_CASE
	iftrue .HasCoinCase
	opentext
	writetext TeacherText_CrunchCrunch
	waitbutton
	closetext
	faceplayer
	opentext
	writetext TeacherText_NoCoinCase
	waitbutton
	closetext
	turnobject CELADONCAFE_TEACHER, LEFT
	end

.HasCoinCase:
	opentext
	writetext TeacherText_KeepEating
	waitbutton
	closetext
	turnobject CELADONCAFE_TEACHER, RIGHT
	opentext
	writetext TeacherText_MoreChef
	waitbutton
	closetext
	turnobject CELADONCAFE_TEACHER, LEFT
	end

EatathonContestPoster:
	jumptext EatathonContestPosterText

CeladonCafeTrashcan:
	checkevent EVENT_FOUND_LEFTOVERS_IN_CELADON_CAFE
	iftrue .TrashEmpty
	giveitem LEFTOVERS
	iffalse .PackFull
	opentext
	getitemname STRING_BUFFER_3, LEFTOVERS
	writetext FoundLeftoversText
	playsound SFX_ITEM
	waitsfx
	itemnotify
	closetext
	setevent EVENT_FOUND_LEFTOVERS_IN_CELADON_CAFE
	end

.PackFull:
	opentext
	getitemname STRING_BUFFER_3, LEFTOVERS
	writetext FoundLeftoversText
	promptbutton
	writetext NoRoomForLeftoversText
	waitbutton
	closetext
	end

.TrashEmpty:
	jumpstd TrashCanScript

ChefText_Eatathon:
	text "らっしゃい！"

	para "おおぐいコンテスト"
	line "のさいちゅうなん"
	cont "だ！悪いね！"

	para "すみませんが"
	line "ちゅうもんは "
	cont "うけつけていません"
	done

Fisher1Text_Snarfle:
	text "もぐもぐ<……>！"
	done

Fisher1Text_Concentration:
	text "はなしかけないで"
	line "くれ！きがちっちゃ"
	cont "うよ！"

	para "しゅうちゅうが"
	line "きれる だろ！"
	done

Fisher2Text_GulpChew:
	text "むしゃむしゃ<……>！"
	done

Fisher2Text_Quantity:
	text "ゴハンはあじよりも"
	line "りょう！まんぷくに"
	cont "なればまんぞく！"

	para "まんぷくが 一番！"
	done

Fisher3Text_MunchMunch:
	text "がつがつ<……>！"
	done

Fisher3Text_GoldenrodIsBest:
	text "ここもおいしいけ"
	line "どやっぱたべものは"
	cont "コガネが一番だな！"
	done

TeacherText_CrunchCrunch:
	text "ばりばり<……>！"
	done

TeacherText_NoCoinCase:
	text "このおみせに"
	line "コインケースをく"
	cont "れる人はいないわよ"
	cont "ジョウトで探して"
	cont "見てよ"

	para "ジョウトを 探して"
	line "見るんだ な。"
	done

TeacherText_KeepEating:
	text "ばりばり<……>！"

	para "まだまだたべられ"
	line "るわ！"
	done

TeacherText_MoreChef:
	text "おかわり！"
	line "マスター！"
	done

EatathonContestPosterText:
	text "おおぐい"
	line "コンテスト！時間む"
	cont "せいげん！終わりの"
	cont "ないバトル！"
	cont "1ばんのひとはタダ"
	cont "になります！"

	para "終わりのないたたか"
	line "い！一番 たべた"
	cont "人はぜんぶ ただ！"
	done

FoundLeftoversText:
	text "<PLAYER>は@"
	text_ram wStringBuffer3
	text "を見つけた！"
	done

NoRoomForLeftoversText:
	text "しかし<PLAYER>は"
	line "これ以上道具をも"
	cont "てない！"
	done

CeladonCafe_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  6,  7, CELADON_CITY, 9
	warp_event  7,  7, CELADON_CITY, 9

	def_coord_events

	def_bg_events
	bg_event  5,  0, BGEVENT_READ, EatathonContestPoster
	bg_event  7,  1, BGEVENT_READ, CeladonCafeTrashcan

	def_object_events
	object_event  9,  3, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, CeladonCafeChef, -1
	object_event  4,  6, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CeladonCafeFisher1, -1
	object_event  1,  7, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, CeladonCafeFisher2, -1
	object_event  1,  2, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CeladonCafeFisher3, -1
	object_event  4,  3, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CeladonCafeTeacher, -1
