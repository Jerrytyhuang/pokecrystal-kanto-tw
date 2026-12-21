	object_const_def
	const CHARCOALKILN_BLACK_BELT
	const CHARCOALKILN_YOUNGSTER
	const CHARCOALKILN_MOLTRES

CharcoalKiln_MapScripts:
	def_scene_scripts

	def_callbacks

CharcoalKilnBoss:
	faceplayer
	opentext
	checkevent EVENT_GOT_HM01_CUT
	iftrue .GotCut
	checkevent EVENT_CLEARED_SLOWPOKE_WELL
	iftrue .SavedSlowpoke
	writetext CharcoalKilnBossText1
	waitbutton
	closetext
	end

.SavedSlowpoke:
	writetext CharcoalKilnBossText2
	waitbutton
	closetext
	end

.GotCut:
	writetext CharcoalKilnBossText3
	waitbutton
	closetext
	end

CharcoalKilnApprentice:
	faceplayer
	opentext
	checkevent EVENT_GOT_CHARCOAL_IN_CHARCOAL_KILN
	iftrue .YoureTheCoolest
	checkevent EVENT_GOT_HM01_CUT
	iftrue .Thanks
	writetext CharcoalKilnApprenticeText1
	waitbutton
	closetext
	end

.Thanks:
	writetext CharcoalKilnApprenticeText2
	promptbutton
	verbosegiveitem CHARCOAL
	iffalse .Done
	setevent EVENT_GOT_CHARCOAL_IN_CHARCOAL_KILN
	closetext
	end

.YoureTheCoolest:
	writetext CharcoalKilnApprenticeText3
	waitbutton
.Done:
	closetext
	end

CharcoalKilnFarfetchd:
	faceplayer
	opentext
	writetext FarfetchdText
	cry FARFETCH_D
	waitbutton
	closetext
	end

CharcoalKilnBookshelf:
	jumpstd MagazineBookshelfScript

CharcoalKilnRadio:
	jumpstd Radio2Script

CharcoalKilnBossText1:
	text "まちの ヤドンが"
	line "みんな いなくなっ"
	cont "た。"
	para "もりの かみさまが"
	line "おこって"
	cont "いるのかも"
	cont "しれない なあ…"
	para "悪い よかんだ。"
	line "いえの なかに"
	cont "いたほうが"
	cont "いいぞ。"
	done

CharcoalKilnBossText2:
	text "ヤドンがもどってき"
	line "た…"
	para "でも でしが まだ"
	line "ウバメのもり から"
	cont "かえって"
	cont "こないんだ。"
	para "あの なまけものめ"
	line "どこへ いったんだ"
	cont "？"
	done

CharcoalKilnBossText3:
	text "ロケットだんをおい"
	line "はら"
	cont "った うえに、"
	cont "一人で"
	cont "ウバメのもり へ？"
	para "ど今日が あるな！"
	line "きにいった ぞ。"
	cont "わしらと"
	cont "いっしょに"
	cont "しゅぎょう"
	cont "するか。"
	done

CharcoalKilnApprenticeText1:
	text "ヤドンは どこへ"
	line "いった んだろう？"
	para "どこかで 遊んで"
	line "いるの かな？"
	done

CharcoalKilnApprenticeText2:
	text "すまない、"
	line "おれいを"
	cont "わすれてた。"
	para "わしのやいたもくた"
	line "ん。"
	para "ほのおポケモンに"
	line "もたせると"
	cont "よろこぶ ぞ。"
	done

CharcoalKilnApprenticeText3:
	text "ヤドンが もどり、"
	line "カモネギも"
	cont "みつかった な。"
	para "きみは すごいよ！"
	done

FarfetchdText:
	text "カモネギ「ガーッ！"
	done

CharcoalKiln_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, AZALEA_TOWN, 2
	warp_event  3,  7, AZALEA_TOWN, 2

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_READ, CharcoalKilnBookshelf
	bg_event  1,  1, BGEVENT_READ, CharcoalKilnBookshelf
	bg_event  7,  1, BGEVENT_READ, CharcoalKilnRadio

	def_object_events
	object_event  2,  3, SPRITE_BLACK_BELT, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CharcoalKilnBoss, EVENT_CHARCOAL_KILN_BOSS
	object_event  5,  3, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CharcoalKilnApprentice, EVENT_CHARCOAL_KILN_APPRENTICE
	object_event  5,  6, SPRITE_MOLTRES, SPRITEMOVEDATA_POKEMON, 2, 2, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, CharcoalKilnFarfetchd, EVENT_CHARCOAL_KILN_FARFETCH_D
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
