	object_const_def
	const SILVERCAVEROOM3_OAK

SilverCaveRoom3_MapScripts:
	def_scene_scripts

	def_callbacks

OakSummitBoss:
	special FadeOutMusic
	faceplayer
	opentext
	writetext OakSummitSeenText
	waitbutton
	closetext
	winlosstext OakSummitWinLossText, OakSummitWinLossText
	loadtrainer POKEMON_PROF, OAK1
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	special FadeOutMusic
	opentext
	checkevent EVENT_GOT_HOENN_TICKET_FROM_OAK
	iftrue .AfterTicket
	writetext OakSummitGiveTicketText
	promptbutton
	verbosegiveitem HOENN_TICKET
	setevent EVENT_GOT_HOENN_TICKET_FROM_OAK
.AfterTicket:
	writetext OakSummitLeavesText
	waitbutton
	closetext
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	disappear SILVERCAVEROOM3_OAK
	pause 15
	special FadeInFromBlack
	pause 30
	special HealParty
	reanchormap
	credits
	end

OakSummitSeenText:
	text "哦，<PLAY_G>！"
	line "你終於來到這裡了！"

	para "跨越關都與城都的你，"
	line "就讓老夫展現"
	cont "真正的實力吧。"

	para "過去曾被稱為寶可夢冠軍，"
	line "大木雪成，就是你"
	cont "最後的對手！"
	done

OakSummitWinLossText:
	text "哦<……>真是太精彩了！"
	line "老夫確實見證了"
	cont "你與寶可夢的羈絆！"
	done

OakSummitGiveTicketText:
	text "太出色了，<PLAY_G>！"
	line "為了讚揚你的實力，"
	cont "這個就贈送給你吧。"

	para "這是前往遙遠南方的"
	line "豐緣地區所用的船票！"
	done

OakSummitLeavesText:
	text "謝謝你，<PLAY_G>！"
	line "老夫也感到熱血沸騰呢。"

	para "今後也要和寶可夢們"
	line "繼續展開精彩的冒險！"
	done

SilverCaveRoom3_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  9, 33, SILVER_CAVE_ROOM_2, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  9, 10, SPRITE_OAK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, OakSummitBoss, EVENT_RED_IN_MT_SILVER
