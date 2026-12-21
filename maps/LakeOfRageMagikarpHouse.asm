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
	text "いかりの湖は暴れた"
	line "ギャラドスが作った"
	cont "クレーターだったん"
	cont "だ"

	para "そこに雨水がたまり"
	line "この湖になったとい"
	cont "う"
	cont "話だよ。"

	para "おじいさんのさらに"
	line "おじいさんから"
	cont "伝わっている話さ。"

	para "昔は元気なコイキン"
	line "グ"
	cont "がよくつれたのに"
	cont "なあ……"

	para "今どうなってるのか"
	line "さっぱり分からない"
	cont "よ"
	done

MagikarpLengthRaterText_MenInBlack:
	text "黒い服の連中が"
	line "来てから湖の様子が"
	cont "おかしいんだ。"
	done

MagikarpLengthRaterText_WorldsLargestMagikarp:
	text "いかりの湖がやっと"
	line "静かになったよ。"

	para "コイキングたちも"
	line "もどってきたしね。"

	para "世界一のコイキング"
	line "を"
	cont "見る夢がかなうかも"
	cont "しれないな！"

	para "つりざおを持ってる"
	line "？"
	cont "ぜひ手伝ってくれよ"
	cont "。"
	done

MagikarpLengthRaterText_YouHaveAMagikarp:
	text "おっ、コイキングを"
	line "持ってるね！"
	cont "測らせてくれよ。"
	done

MagikarpLengthRaterText_Memento:
	text "うわっ！すごい"
	line "コイキングだ！"

	para "まいったよ！"

	para "記念にこれを"
	line "あげよう！"
	done

MagikarpLengthRaterText_Bonus:
	text "記録が何より大切さ"
	line "。"

	para "これはおまけの"
	line "ごほうびだよ！"
	done

MagikarpLengthRaterText_TooShort:
	text "うわっ！すごい"
	line "コイキングだ！"

	para "……と言いたいとこ"
	line "ろ"
	cont "だが、もっと大きい"
	cont "のを見たことがある"
	cont "よ"
	done

MagikarpLengthRaterText_NotMagikarp:
	text "なんだ？そいつは"
	line "コイキングじゃない"
	cont "ぞ"
	done

MagikarpLengthRaterText_Refused:
	text "そうか……まだ"
	line "見せられるサイズは"
	cont "つれてないんだね。"
	done

LakeOfRageMagikarpHouseUnusedRecordText:
	text "現在の記録"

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
