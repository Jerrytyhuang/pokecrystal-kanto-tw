	object_const_def
	const LAKEOFRAGEMAGIKARPHOUSE_FISHING_GURU

LakeOfRageMagikarpHouse_MapScripts:
	def_scene_scripts

	def_callbacks

MagikarpLengthRaterScript:
	faceplayer
	opentext
	checkevent EVENT_LAKE_OF_RAGE_ELIXIR_ON_STANDBY
	iftrue .GetReward
	checkevent EVENT_LAKE_OF_RAGE_ASKED_FOR_MAGIKARP
	iftrue .AskedForMagikarp
	checkevent EVENT_CLEARED_ROCKET_HIDEOUT
	iftrue .ClearedRocketHideout
	checkevent EVENT_LAKE_OF_RAGE_EXPLAINED_WEIRD_MAGIKARP
	iftrue .ExplainedHistory
	writetext MagikarpLengthRaterText_LakeOfRageHistory
	waitbutton
	closetext
	setevent EVENT_LAKE_OF_RAGE_EXPLAINED_WEIRD_MAGIKARP
	end

.ExplainedHistory:
	writetext MagikarpLengthRaterText_MenInBlack
	waitbutton
	closetext
	end

.ClearedRocketHideout:
	writetext MagikarpLengthRaterText_WorldsLargestMagikarp
	waitbutton
	closetext
	setevent EVENT_LAKE_OF_RAGE_ASKED_FOR_MAGIKARP
	end

.AskedForMagikarp:
	setval MAGIKARP
	special FindPartyMonThatSpecies
	iffalse .ClearedRocketHideout
	writetext MagikarpLengthRaterText_YouHaveAMagikarp
	waitbutton
	special CheckMagikarpLength
	ifequal MAGIKARPLENGTH_NOT_MAGIKARP, .NotMagikarp
	ifequal MAGIKARPLENGTH_REFUSED, .Refused
	ifequal MAGIKARPLENGTH_TOO_SHORT, .TooShort
	; MAGIKARPLENGTH_BEAT_RECORD
	sjump .GetReward

.GetReward:
	writetext MagikarpLengthRaterText_Memento
	promptbutton
	verbosegiveitem ELIXER
	iffalse .NoRoom
	writetext MagikarpLengthRaterText_Bonus
	waitbutton
	closetext
	clearevent EVENT_LAKE_OF_RAGE_ELIXIR_ON_STANDBY
	end

.NoRoom:
	closetext
	setevent EVENT_LAKE_OF_RAGE_ELIXIR_ON_STANDBY
	end

.TooShort:
	writetext MagikarpLengthRaterText_TooShort
	waitbutton
	closetext
	end

.NotMagikarp:
	writetext MagikarpLengthRaterText_NotMagikarp
	waitbutton
	closetext
	end

.Refused:
	writetext MagikarpLengthRaterText_Refused
	waitbutton
	closetext
	end

LakeOfRageMagikarpHouseUnusedRecordSign: ; unreferenced
	jumptext LakeOfRageMagikarpHouseUnusedRecordText

MagikarpHouseBookshelf:
	jumpstd DifficultBookshelfScript

MagikarpLengthRaterText_LakeOfRageHistory:
	text "いかりのみずうみは"
	line "あばれたギャラドス"
	cont "が作<KOUGEKI>クレーター"
	cont "だ<KOUGEKI>んだ"

	para "そこにあまみずが"
	line "たまりこのみずう"
	cont "みにな<KOUGEKI>というは"
	cont "なしだよ。"

	para "おじいさんの"
	line "さらにおじいさんか"
	cont "らつたわっ<WATASHI>は"
	cont "なしさ。"

	para "昔は元気な"
	line "コイキングがよくつ"
	cont "れたのになあ<……>"

	para "いまどうな<TM>るの"
	line "かさっぱりわか"
	cont "らないよ"
	done

MagikarpLengthRaterText_MenInBlack:
	text "くろいふくのれん"
	line "ちゅうがきてから"
	cont "みずうみのようすが"
	cont "おかしいんだ。"
	done

MagikarpLengthRaterText_WorldsLargestMagikarp:
	text "いかりのみずうみが"
	line "やっとしずかに"
	cont "な<KOUGEKI>よ。"

	para "コイキングたちもも"
	line "ど<TM>きたしね。"

	para "世界いちの"
	line "コイキングをみる"
	cont "ゆめがかなうかも"
	cont "しれないな！"

	para "つりざおを持<TM>"
	line "る？ぜひてつた<TM>"
	cont "くれよ。"
	done

MagikarpLengthRaterText_YouHaveAMagikarp:
	text "おっコイキングを"
	line "持<TM>るね！はか"
	cont "らせてくれよ。"
	done

MagikarpLengthRaterText_Memento:
	text "うわっ！すごい"
	line "コイキングだ！"

	para "まい<KOUGEKI>よ！"

	para "記念にこれをあげ"
	line "よう！"
	done

MagikarpLengthRaterText_Bonus:
	text "記録がなんより"
	line "大切さ。"

	para "これはおまけの"
	line "ごほうびだよ！"
	done

MagikarpLengthRaterText_TooShort:
	text "うわっ！すごい"
	line "コイキングだ！"

	para "<……>といいたいと"
	line "ころだがもっと"
	cont "大きいのをみたこと"
	cont "があるよ"
	done

MagikarpLengthRaterText_NotMagikarp:
	text "なんだ？そいつは"
	line "コイキングじゃ"
	cont "ないぞ"
	done

MagikarpLengthRaterText_Refused:
	text "そうか<……>まだみ"
	line "せられるサイズは"
	cont "つれてないんだね。"
	done

LakeOfRageMagikarpHouseUnusedRecordText:
	text "げんざいの記録"

	para "@"
	text_ram wStringBuffer4
	text "つ<KOUGEKI>@"
	text_ram wStringBuffer3
	text_end

LakeOfRageMagikarpHouseUnusedDummyText: ; unreferenced
	text_end

LakeOfRageMagikarpHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, LAKE_OF_RAGE, 2
	warp_event  3,  7, LAKE_OF_RAGE, 2

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_READ, MagikarpHouseBookshelf
	bg_event  1,  1, BGEVENT_READ, MagikarpHouseBookshelf

	def_object_events
	object_event  2,  3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MagikarpLengthRaterScript, -1
