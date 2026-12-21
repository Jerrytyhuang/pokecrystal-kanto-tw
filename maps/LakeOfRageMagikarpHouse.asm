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
	text "いかりのみずうみはあばれた"
	line "ギャラドスがつくった"
	cont "クレーターだったんだ"

	para "そこにあまみずがたまり"
	line "このみずうみになったという"
	cont "はなしだよ。"

	para "おじいさんのさらに"
	line "おじいさんから"
	cont "つたわっているはなしさ。"

	para "むかしはげんきなコイキング"
	line "がよくつれたのに"
	cont "なあ……"

	para "いまどうなってるのか"
	line "さっぱりわからないよ"
	done

MagikarpLengthRaterText_MenInBlack:
	text "くろいふくのれんちゅうが"
	line "きてからみずうみのようすが"
	cont "おかしいんだ。"
	done

MagikarpLengthRaterText_WorldsLargestMagikarp:
	text "いかりのみずうみがやっと"
	line "しずかになったよ。"

	para "コイキングたちも"
	line "もどってきたしね。"

	para "せかいいちのコイキングを"
	line "みるゆめがかなうかも"
	cont "しれないな！"

	para "つりざおをもってる？"
	line "ぜひてつたってくれよ。"
	done

MagikarpLengthRaterText_YouHaveAMagikarp:
	text "おっ コイキングを"
	line "もってるね！"
	cont "はからせてくれよ。"
	done

MagikarpLengthRaterText_Memento:
	text "うわっ！すごい"
	line "コイキングだ！"

	para "まいったよ！"

	para "きねんにこれを"
	line "あげよう！"
	done

MagikarpLengthRaterText_Bonus:
	text "きろくがなんよりたいせつさ。"

	para "これはおまけの"
	line "ごほうびだよ！"
	done

MagikarpLengthRaterText_TooShort:
	text "うわっ！すごい"
	line "コイキングだ！"

	para "……といいたいところ"
	line "だが もっとおおきい"
	cont "のをみたことがあるよ"
	done

MagikarpLengthRaterText_NotMagikarp:
	text "なんだ？そいつは"
	line "コイキングじゃないぞ"
	done

MagikarpLengthRaterText_Refused:
	text "そうか……まだ"
	line "みせられるサイズは"
	cont "つれてないんだね。"
	done

LakeOfRageMagikarpHouseUnusedRecordText:
	text "げんざいのきろく"

	para "@"
	text_ram wStringBuffer4
	text "つった"
	line "@"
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
