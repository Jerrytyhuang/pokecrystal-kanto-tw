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
	text "憤怒之湖其實是"
	line "大鬧的暴鯉龍"
	cont "砸出來的巨坑。"

	para "後來巨坑積滿了"
	line "雨水，就變成了"
	cont "這座湖泊。"

	para "這是我爺爺的"
	line "曾曾祖父傳下來的"
	cont "故事喔。"

	para "以前在這裡還能"
	line "釣到活蹦亂跳的"
	cont "鯉魚王，可是……"

	para "真搞不懂現在"
	line "發生了什麼事。"
	done

MagikarpLengthRaterText_MenInBlack:
	text "自從那些穿黑衣的"
	line "傢伙來到這裡後，"
	cont "湖就不太對勁了。"
	done

MagikarpLengthRaterText_WorldsLargestMagikarp:
	text "憤怒之湖終於"
	line "恢復平靜了。"

	para "鯉魚王們也都"
	line "回來了呢。"

	para "看來我親眼見識"
	line "世界最大鯉魚王的"
	cont "夢想有望實現了！"

	para "你有釣竿嗎？"
	line "有的話請幫幫我吧。"
	done

MagikarpLengthRaterText_YouHaveAMagikarp:
	text "啊，你有帶鯉魚王！"
	line "快讓我量量看"
	cont "這傢伙有多大吧。"
	done

MagikarpLengthRaterText_Memento:
	text "哇！這隻鯉魚王"
	line "真是太驚人了！"

	para "我甘拜下風！"

	para "這個就送給你"
	line "當作紀念吧！"
	done

MagikarpLengthRaterText_Bonus:
	text "紀錄才是最重要的。"

	para "那個就當作是"
	line "額外的獎賞吧！"
	done

MagikarpLengthRaterText_TooShort:
	text "哇！這隻鯉魚王"
	line "真是太驚人了！"

	para "……我本來想這麼說"
	line "的，但我以前看過"
	cont "更大隻的呢。"
	done

MagikarpLengthRaterText_NotMagikarp:
	text "什麼？那根本不是"
	line "鯉魚王啊！"
	done

MagikarpLengthRaterText_Refused:
	text "喔……還沒釣到"
	line "值得拿給我看的嗎？"
	cont "那就等下次吧。"
	done

LakeOfRageMagikarpHouseUnusedRecordText:
	text "目前紀錄"

	para "@"
	text_ram wStringBuffer4
	text "釣到的"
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
