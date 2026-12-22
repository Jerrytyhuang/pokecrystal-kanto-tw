	object_const_def
	const ROUTE19_SWIMMER_GIRL
	const ROUTE19_SWIMMER_GUY1
	const ROUTE19_SWIMMER_GUY2
	const ROUTE19_SWIMMER_GUY3
	const ROUTE19_FISHER1
	const ROUTE19_FISHER2

Route19_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, Route19ClearRocksCallback

Route19ClearRocksCallback:
	checkevent EVENT_CINNABAR_ROCKS_CLEARED
	iftrue .Done
	changeblock  6,  6, $7a ; rock
	changeblock  8,  6, $7a ; rock
	changeblock 10,  6, $7a ; rock
	changeblock 12,  8, $7a ; rock
	changeblock  4,  8, $7a ; rock
	changeblock 10, 10, $7a ; rock
.Done:
	endcallback

TrainerSwimmerfDawn:
	trainer SWIMMERF, DAWN, EVENT_BEAT_SWIMMERF_DAWN, SwimmerfDawnSeenText, SwimmerfDawnBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmerfDawnAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmermHarold:
	trainer SWIMMERM, HAROLD, EVENT_BEAT_SWIMMERM_HAROLD, SwimmermHaroldSeenText, SwimmermHaroldBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmermHaroldAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmermJerome:
	trainer SWIMMERM, JEROME, EVENT_BEAT_SWIMMERM_JEROME, SwimmermJeromeSeenText, SwimmermJeromeBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmermJeromeAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmermTucker:
	trainer SWIMMERM, TUCKER, EVENT_BEAT_SWIMMERM_TUCKER, SwimmermTuckerSeenText, SwimmermTuckerBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmermTuckerAfterBattleText
	waitbutton
	closetext
	end

Route19Fisher1Script:
	faceplayer
	opentext
	checkevent EVENT_CINNABAR_ROCKS_CLEARED
	iftrue .RocksCleared
	writetext Route19Fisher1Text
	waitbutton
	closetext
	end

.RocksCleared:
	writetext Route19Fisher1Text_RocksCleared
	waitbutton
	closetext
	end

Route19Fisher2Script:
	faceplayer
	opentext
	checkevent EVENT_CINNABAR_ROCKS_CLEARED
	iftrue .RocksCleared
	writetext Route19Fisher2Text
	waitbutton
	closetext
	end

.RocksCleared:
	writetext Route19Fisher2Text_RocksCleared
	waitbutton
	closetext
	end

Route19Sign:
	jumptext Route19SignText

CarefulSwimmingSign:
	jumptext CarefulSwimmingSignText

SwimmermHaroldSeenText:
	text "くらくな<TM>から"
	line "うみでおよいだこと"
	cont "ある？"
	done

SwimmermHaroldBeatenText:
	text "ざっぷーんっ！"
	done

SwimmermHaroldAfterBattleText:
	text "夜になると海がまっ"
	line "くろですいこまれそ"
	cont "うなきぶんになるよ"
	done

SwimmermTuckerSeenText:
	text "ぜえぜえ<……>"
	line "セキチクシティま"
	cont "で<……>ぜえぜえ<……>"
	cont "もうすこし<……>"
	done

SwimmermTuckerBeatenText:
	text "おおぼれるー！"
	done

SwimmermTuckerAfterBattleText:
	text "かのじょにセキチク"
	line "までおよごう<TM>"
	cont "い<KOUGEKI>んだよ<……>"
	cont "ぜえぜえ<……>"
	done

SwimmerfDawnSeenText:
	text "私だらしのないひと"
	line "キライよ！"
	done

SwimmerfDawnBeatenText:
	text "およぎならかてるの"
	line "に<……>"
	done

SwimmerfDawnAfterBattleText:
	text "セキチクと"
	line "ふたごじまのおう"
	cont "ふくぐらいで<……>"
	cont "がんばりなさいよ！"
	cont "おとこでしょ！"

	para "ま<KOUGEKI>く、"
	line "かれ氏<TM>"
	cont "情けないわね！"
	done

SwimmermJeromeSeenText:
	text "およぎ<……>？とくい"
	line "じゃないよあさせで"
	cont "みずあびしてるんだ"
	done

SwimmermJeromeBeatenText:
	text "かてると思<KOUGEKI>の"
	line "に<……>！"
	done

SwimmermJeromeAfterBattleText:
	text "およぎがにがてで"
	line "もうみはだいすきな"
	cont "のさ！"
	done

Route19Fisher1Text:
	text "<KOKO_WA>こうじちゅ"
	line "うですすめないよ"
	cont "グレンタウンに"
	cont "はマサラタウンの"
	cont "ほうからまわりみち"
	cont "してくれ"

	para "グレン島へはマサラ"
	line "から南下して。"
	done

Route19Fisher1Text_RocksCleared:
	text "あせをいっぱいかい"
	line "たからひとおよぎで"
	cont "もするか！"
	done

Route19Fisher2Text:
	text "このいわをどかすの"
	line "にどれくらいかかる"
	cont "かなぁ<……>"
	done

Route19Fisher2Text_RocksCleared:
	text "やっとこうじが"
	line "終わ<KOUGEKI>よ！"
	done

Route19SignText:
	text "<KOKO_WA>19"
	line "ばんすいどう"
	cont "セキチクシティ<……>"
	cont "ふたごじま"

	para "セキチクーふたごじ"
	line "ま"
	done

CarefulSwimmingSignText:
	text "泳いでふたご"
	line "じまへいく人は"
	cont "十分注意してくだ"
	cont "さい！"

	para "<……>セキチクけいさ"
	line "つより"
	done

Route19_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  7,  3, ROUTE_19_FUCHSIA_GATE, 3

	def_coord_events

	def_bg_events
	bg_event 11, 13, BGEVENT_READ, Route19Sign
	bg_event 11,  1, BGEVENT_READ, CarefulSwimmingSign

	def_object_events
	object_event  9, 23, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 0, TrainerSwimmerfDawn, -1
	object_event 13, 28, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerSwimmermHarold, -1
	object_event 11, 17, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerSwimmermJerome, -1
	object_event  8, 23, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 0, TrainerSwimmermTucker, -1
	object_event  9,  5, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 1, Route19Fisher1Script, -1
	object_event 11,  5, SPRITE_FISHER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 1, Route19Fisher2Script, -1
