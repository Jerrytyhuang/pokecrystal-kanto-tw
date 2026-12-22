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
	line "ついに ここまで きたか！"

	para "カントーと ジョウトの"
	line "すべてを のりこえた きみに"
	cont "わしの ほんきを みせよう。"

	para "むかし ポケモンチャンピオンと"
	line "よばれた オーキド ユキナリが"
	cont "さいごの あいてじゃ！"
	done

OakSummitWinLossText:
	text "おお<……> みごとじゃ！"
	line "きみと ポケモンの きずな"
	cont "たしかに みとどけたぞ！"
	done

OakSummitGiveTicketText:
	text "みごとじゃ <PLAY_G>！"
	line "その じつりょくを たたえて"
	cont "これを きみに さずけよう。"

	para "はるか みなみに ある"
	line "ホウエンちほうへ わたる"
	cont "ふねの チケットじゃ！"
	done

OakSummitLeavesText:
	text "ありがとう <PLAY_G>。"
	line "わしも むねが あつくなったぞ。"

	para "これからも ポケモンたちと"
	line "すばらしい たびを つづけなさい！"
	done

SilverCaveRoom3_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  9, 33, SILVER_CAVE_ROOM_2, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  9, 10, SPRITE_OAK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, OakSummitBoss, EVENT_RED_IN_MT_SILVER
