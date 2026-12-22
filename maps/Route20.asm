	object_const_def
	const ROUTE20_SWIMMER_GIRL1
	const ROUTE20_SWIMMER_GIRL2
	const ROUTE20_SWIMMER_GUY

Route20_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, Route20ClearRocksCallback

Route20ClearRocksCallback:
	setevent EVENT_CINNABAR_ROCKS_CLEARED
	endcallback

TrainerSwimmerfNicole:
	trainer SWIMMERF, NICOLE, EVENT_BEAT_SWIMMERF_NICOLE, SwimmerfNicoleSeenText, SwimmerfNicoleBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmerfNicoleAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmerfLori:
	trainer SWIMMERF, LORI, EVENT_BEAT_SWIMMERF_LORI, SwimmerfLoriSeenText, SwimmerfLoriBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmerfLoriAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmermCameron:
	trainer SWIMMERM, CAMERON, EVENT_BEAT_SWIMMERM_CAMERON, SwimmermCameronSeenText, SwimmermCameronBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmermCameronAfterBattleText
	waitbutton
	closetext
	end

CinnabarGymSign:
	jumptext CinnabarGymSignText

SwimmerfNicoleSeenText:
	text "水の中に入るとか"
	line "らだがかるくな<KOUGEKI>"
	cont "きがするわ"
	done

SwimmerfNicoleBeatenText:
	text "いやーん！"
	done

SwimmerfNicoleAfterBattleText:
	text "すいえいはぜん"
	line "しんをつかうから"
	cont "と<TM>もけんこうに"
	cont "いいのよ！"

	para "体にとてもいいわ。"
	done

SwimmerfLoriSeenText:
	text "すごいバッジの"
	line "かずね！勝負し"
	cont "ましょう！"

	para "ひと勝負しましょ！"
	done

SwimmerfLoriBeatenText:
	text "やだー！"
	done

SwimmerfLoriAfterBattleText:
	text "水で使うひでんわざ"
	line "はなみのりだけじゃ"
	cont "ないのよね"
	done

SwimmermCameronSeenText:
	text "このままジョウト"
	line "まで泳ぐことは"
	cont "ムりだろうなあ"
	done

SwimmermCameronBeatenText:
	text "うひーっ！"
	done

SwimmermCameronAfterBattleText:
	text "海のほかにもいけや"
	line "かわ<TM>あちこちに"
	cont "あるよなあ<……>"
	done

CinnabarGymSignText:
	text "<……>はりがみが"
	line "は<TM>ある！"

	para "グレンタウンの"
	line "ジムはここ！"
	cont "ジムりーダーカツラ"
	done

Route20_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 38,  7, SEAFOAM_GYM, 1

	def_coord_events

	def_bg_events
	bg_event 37, 11, BGEVENT_READ, CinnabarGymSign

	def_object_events
	object_event 52,  8, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 3, TrainerSwimmerfNicole, -1
	object_event 45, 13, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 3, TrainerSwimmerfLori, -1
	object_event 12, 13, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerSwimmermCameron, -1
