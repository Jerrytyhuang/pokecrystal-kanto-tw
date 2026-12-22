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
	text "おお <PLAY_G>！"
	line "ついに ここまで 来たか！"

	para "カントーと ジョウトを"
	line "乗りこえた きみに"
	cont "わしの 本気を 見せよう。"

	para "昔 ポケモンチャンピオン"
	line "と呼ばれた オーキド"
	cont "ユキナリが 相手じゃ！"
	done

OakSummitWinLossText:
	text "おお<……> 見事じゃ！"
	line "きみと ポケモンのきずな"
	cont "確かに 見届けたぞ！"
	done

OakSummitGiveTicketText:
	text "見事じゃ <PLAY_G>！"
	line "その 実力を たたえて"
	cont "これを きみに 授けよう。"

	para "はるか 南に ある"
	line "ホウエン地方へ わたる"
	cont "船の チケットじゃ！"
	done

OakSummitLeavesText:
	text "ありがとう <PLAY_G>。"
	line "わしも 胸が熱いぞ。"

	para "これからも ポケモンと"
	line "すばらしい 旅を続けよ！"
	done

SilverCaveRoom3_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  9, 33, SILVER_CAVE_ROOM_2, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  9, 10, SPRITE_OAK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, OakSummitBoss, EVENT_RED_IN_MT_SILVER
