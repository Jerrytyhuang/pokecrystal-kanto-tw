	object_const_def
	const ROUTE4_YOUNGSTER
	const ROUTE4_LASS1
	const ROUTE4_LASS2
	const ROUTE4_POKE_BALL

Route4_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerBirdKeeperHank:
	trainer BIRD_KEEPER, HANK, EVENT_BEAT_BIRD_KEEPER_HANK, BirdKeeperHankSeenText, BirdKeeperHankBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BirdKeeperHankAfterBattleText
	waitbutton
	closetext
	end

TrainerPicnickerHope:
	trainer PICNICKER, HOPE, EVENT_BEAT_PICNICKER_HOPE, PicnickerHopeSeenText, PicnickerHopeBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PicnickerHopeAfterBattleText
	waitbutton
	closetext
	end

TrainerPicnickerSharon:
	trainer PICNICKER, SHARON, EVENT_BEAT_PICNICKER_SHARON, PicnickerSharonSeenText, PicnickerSharonBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PicnickerSharonAfterBattleText
	waitbutton
	closetext
	end

MtMoonSquareSign:
	jumptext MtMoonSquareSignText

Route4HPUp:
	itemball HP_UP

Route4HiddenUltraBall:
	hiddenitem ULTRA_BALL, EVENT_ROUTE_4_HIDDEN_ULTRA_BALL

BirdKeeperHankSeenText:
	text "今<POKEMON>育てて"
	line "るんだ勝負の相手を"
	cont "してくれよ！"
	done

BirdKeeperHankBeatenText:
	text "あれまけ"
	line "ちゃ<KOUGEKI>か…"
	done

BirdKeeperHankAfterBattleText:
	text "育てたい<POKEMON>が"
	line "いるときは最初にだ"
	cont "してすぐひっこめる"

	para "これがコツだね"

	para "それがコツだぞ。"
	done

PicnickerHopeSeenText:
	text "なんとなくかてそう"
	line "なかんじ！あたしと"
	cont "対戦しましょ！"

	para "あたるかどうか"
	line "みててね！"
	done

PicnickerHopeBeatenText:
	text "強いわやっぱ<……>！"
	done

PicnickerHopeAfterBattleText:
	text "おつきみやまに"
	line "ピッピがすがたを"
	cont "見せる<TM>きいた"
	cont "けどどこにいるのか"
	cont "しら？"

	para "でもい<KOUGEKI>いどこに"
	line "いるのかな？"
	done

PicnickerSharonSeenText:
	text "あのう<……>私<……>"
	done

PicnickerSharonBeatenText:
	text "<……><……><……>"
	done

PicnickerSharonAfterBattleText:
	text "<……><……><……>"
	done

MtMoonSquareSignText:
	text "おつきみやまひ"
	line "ろば<……>階段をの"
	cont "ぼ<TM>すぐ！"

	para "かいだんをのぼ<KOUGEKI>"
	line "さきにある。"
	done

Route4_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  5, MOUNT_MOON, 2

	def_coord_events

	def_bg_events
	bg_event  3,  7, BGEVENT_READ, MtMoonSquareSign
	bg_event 10,  3, BGEVENT_ITEM, Route4HiddenUltraBall

	def_object_events
	object_event 17,  9, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerBirdKeeperHank, -1
	object_event  9,  8, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 4, TrainerPicnickerHope, -1
	object_event 21,  6, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 4, TrainerPicnickerSharon, -1
	object_event 26,  3, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Route4HPUp, EVENT_ROUTE_4_HP_UP
