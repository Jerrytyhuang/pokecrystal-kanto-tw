	object_const_def
	const MANIASHOUSE_ROCKER

ManiasHouse_MapScripts:
	def_scene_scripts

	def_callbacks

ManiaScript:
	faceplayer
	opentext
	checkevent EVENT_MANIA_TOOK_SHUCKIE_OR_LET_YOU_KEEP_HIM
	iftrue .default_postevent
	checkevent EVENT_GOT_SHUCKIE
	iftrue .alreadyhaveshuckie
	writetext ManiaText_AskLookAfterShuckle
	yesorno
	iffalse .refusetotakeshuckie
	special GiveShuckle
	iffalse .partyfull
	writetext ManiaText_TakeCareOfShuckle
	promptbutton
	waitsfx
	writetext ManiaText_GotShuckle
	playsound SFX_KEY_ITEM
	waitsfx
	closetext
	setevent EVENT_GOT_SHUCKIE
	end

.alreadyhaveshuckie
	checkflag ENGINE_GOT_SHUCKIE_TODAY
	iffalse .returnshuckie
	writetext ManiaText_TakeCareOfShuckle
	waitbutton
	closetext
	end

.partyfull
	writetext ManiaText_PartyFull
	waitbutton
	closetext
	end

.refusetotakeshuckie
	writetext ManiaText_IfHeComesBack
	waitbutton
	closetext
	end

.returnshuckie
	writetext ManiaText_CanIHaveMyMonBack
	yesorno
	iffalse .refused
	special ReturnShuckie
	ifequal SHUCKIE_WRONG_MON, .wrong
	ifequal SHUCKIE_REFUSED, .refused
	ifequal SHUCKIE_HAPPY, .superhappy
; BUG: Mania uses wrong dialogue for trying to return Shuckie with no other Pokémon (see docs/bugs_and_glitches.md)
	ifequal SHUCKIE_FAINTED, .default_postevent
	; SHUCKIE_RETURNED
	writetext ManiaText_ThankYou
	waitbutton
	closetext
	setevent EVENT_MANIA_TOOK_SHUCKIE_OR_LET_YOU_KEEP_HIM
	end

.wrong
	writetext ManiaText_ShuckleNotThere
	waitbutton
	closetext
	end

.superhappy
	writetext ManiaText_ShuckleLikesYou
	waitbutton
	closetext
	setevent EVENT_MANIA_TOOK_SHUCKIE_OR_LET_YOU_KEEP_HIM
	end

.refused
	writetext ManiaText_SameAsBeingRobbed
	waitbutton
	closetext
	end

.nothingleft ; unreferenced
	writetext ManiaText_ShuckleIsYourLastMon
	waitbutton
	closetext
	end

.default_postevent
	writetext ManiaText_HappinessSpeech
	waitbutton
	closetext
	end

ManiasHouseUnusedBookshelf: ; unreferenced
	jumpstd PictureBookshelfScript

ManiaText_AskLookAfterShuckle:
	text "な なんてことだ<……>"

	para "きみと おなじくらいの としごろで"
	line "めつきが するどくて"
	cont "かみのけ ながくて"
	cont "なんだか こわそうな しょうねんに"
	cont "だいじな ポケモンを とられたよ！"

	para "てもとに １ぴき のこっているけど"
	line "また おそわれたら どうしよう<……>"

	para "きみ つよそうだな"
	line "しばらく ポケモン あずかってよ！"
	done

ManiaText_TakeCareOfShuckle:
	text "じゃ じゃあ たのむ！"
	line "だいじに してやってくれよ"
	done

ManiaText_GotShuckle:
	text "<PLAYER>は マニアから"
	line "ポケモンを あずかった！"
	done

ManiaText_PartyFull:
	text "ポケモン いっぱいだよ"
	done

ManiaText_IfHeComesBack:
	text "そ そんなあ"
	line "また おそわれたら どうしよう"
	done

ManiaText_CanIHaveMyMonBack:
	text "ぼくの ポケモン げんき？"

	para "もう おそわれそうに ないし"
	line "ポケモン かえしてほしいんだ"
	done

ManiaText_ThankYou:
	text "ありがとう！"
	done

ManiaText_ShuckleNotThere:
	text "ぼくの ポケモン いないじゃん"
	done

ManiaText_ShuckleLikesYou:
	text "ぼくの ポケモン"
	line "きみに なついちゃってるな"

	para "わかった！ ポケモンは ゆずる！"
	line "そのかわり だいじに してくれよ"
	done

ManiaText_SameAsBeingRobbed:
	text "そ そんなあ"
	line "だったら おそわれたのと おなじだ"
	done

ManiaText_HappinessSpeech:
	text "ポケモンにとって しあわせ なのは"
	line "だいじに してくれる ひとと"
	cont "いっしょに いること じゃないかな"
	done

ManiaText_ShuckleIsYourLastMon:
	text "ぼくがかえしてもらうと"
	line "きみはなんでたたかうんだい？"
	cont "こまるだろう？"
	done

ManiasHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, CIANWOOD_CITY, 1
	warp_event  3,  7, CIANWOOD_CITY, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  4, SPRITE_ROCKER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ManiaScript, -1
