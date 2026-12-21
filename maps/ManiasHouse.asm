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
	text "こ、こわかったよ！"

	para "きみくらいのねんれ"
	line "いで"
	cont "目つきの悪いちょう"
	cont "はつの"
	cont "男がおしいったんだ"
	cont "。"

	para "こわくて大事な"
	line "ポケモンをわたした"
	cont "よ！"

	para "もう1ひき残ってる"
	line "けど"
	cont "また来られたら"
	cont "どうしよう？"

	para "きみ、強そうだから"
	line "この子を預かって"
	cont "くれないかい？"
	done

ManiaText_TakeCareOfShuckle:
	text "ああ、ありがとう！"

	para "大事にしてあげてね"
	line "！"
	done

ManiaText_GotShuckle:
	text "<PLAYER>は"
	line "ポケモンを預かった"
	cont "。"
	done

ManiaText_PartyFull:
	text "手持ちのポケモンが"
	line "いっぱいみたいだ。"
	done

ManiaText_IfHeComesBack:
	text "ああ…また来たら"
	line "どうすればいいんだ"
	cont "？"
	done

ManiaText_CanIHaveMyMonBack:
	text "やあ！ぼくの"
	line "ポケモンは元気かい"
	cont "？"

	para "もう安全そうだし"
	line "返してくれるかい？"
	done

ManiaText_ThankYou:
	text "ありがとう！"
	done

ManiaText_ShuckleNotThere:
	text "あれ？ぼくのポケモ"
	line "ン"
	cont "持ってないみたいだ"
	cont "。"
	done

ManiaText_ShuckleLikesYou:
	text "すっかりきみに"
	line "なついてるみたいだ"
	cont "ね。"

	para "よし、この子は"
	line "きみにあげるよ。"

	para "でも絶対に"
	line "大切にしてあげてね"
	cont "！"
	done

ManiaText_SameAsBeingRobbed:
	text "だめだよ、そんな…"
	line "うばわれたのと"
	cont "同じじゃないか。"
	done

ManiaText_HappinessSpeech:
	text "優しい飼い主と"
	line "いっしょならポケモ"
	cont "ンも"
	cont "幸せなんだよ。"
	done

ManiaText_ShuckleIsYourLastMon:
	text "ぼくが返してもらう"
	line "と"
	cont "きみは何で戦うんだ"
	cont "い？"
	cont "困るだろう？"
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
