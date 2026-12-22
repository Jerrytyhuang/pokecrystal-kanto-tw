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
	text "おお<PLAY_G>！"
	line "ついにここまで"
	cont "きたか！"

	para "カントーとジョウト"
	line "のすべてをのりこ"
	cont "えたきみにわしの"
	cont "ほんきをみせよう。"

	para "昔<POKEMON>チャ"
	line "ンピオンとよばれた"
	cont "オーキドユキナリが"
	cont "最後の相手じゃ！"
	done

OakSummitWinLossText:
	text "おお<……>"
	line "みごとじゃ！"
	cont "きみと<POKEMON>の"
	cont "きずなたしかにみと"
	cont "どけたぞ！"
	done

OakSummitGiveTicketText:
	text "みごとじゃ"
	line "<PLAY_G>！"
	cont "その実力をたた"
	cont "えてこれをきみに"
	cont "さずけよう。"

	para "はるか南にある"
	line "ホウエンちほうへ"
	cont "わたるふねの"
	cont "チケットじゃ！"
	done

OakSummitLeavesText:
	text "ありがとう"
	line "<PLAY_G>。"
	cont "わしもむねがあつく"
	cont "な<KOUGEKI>ぞ。"

	para "これからも<POKEMON>"
	line "たちと素晴らしいた"
	cont "びをつづけなさい！"
	done

SilverCaveRoom3_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  9, 33, SILVER_CAVE_ROOM_2, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  9, 10, SPRITE_OAK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, OakSummitBoss, EVENT_RED_IN_MT_SILVER
