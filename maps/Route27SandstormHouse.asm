	object_const_def
	const ROUTE27SANDSTORMHOUSE_GRANNY

Route27SandstormHouse_MapScripts:
	def_scene_scripts

	def_callbacks

SandstormHouseWoman:
	faceplayer
	opentext
	checkevent EVENT_GOT_TM37_SANDSTORM
	iftrue .AlreadyGotItem
	special GetFirstPokemonHappiness
	writetext SandstormHouseWomanText1
	promptbutton
	ifgreater 150 - 1, .Loyal
	sjump .Disloyal

.Loyal:
	writetext SandstormHouseWomanLoyalText
	promptbutton
	verbosegiveitem TM_SANDSTORM
	iffalse .Done
	setevent EVENT_GOT_TM37_SANDSTORM
.AlreadyGotItem:
	writetext SandstormHouseSandstormDescription
	waitbutton
.Done:
	closetext
	end

.Disloyal:
	writetext SandstormHouseWomanDisloyalText
	waitbutton
	closetext
	end

SandstormHouseBookshelf:
	jumpstd MagazineBookshelfScript

SandstormHouseWomanText1:
	text "ひょひょひょ"
	line "<POKEMON>つれてどこ"
	cont "いくんじゃ？"
	para "<POKEMON>りーグか"
	line "かちぬけるほど"
	cont "強いきずなを持<TM>"
	cont "おるのか？"
	para "どれどれおぬしの"
	line "<POKEMON><……>"
	para "みせてごらん<……>"
	done

SandstormHouseWomanLoyalText:
	text "おおけっこうな"
	line "ついとるのいい"
	cont "<TRAINER>みると"
	cont "うれしいの"
	para "これはせんべつ！"
	line "持<TM>いきなさいよ"
	para "ほれ、これをや"
	line "ろう。きをつけてい"
	cont "くんだよ。"
	done

SandstormHouseSandstormDescription:
	text "わざマシン37は"
	line "すなあらし！"
	para "使うとおたがい"
	line "ダメージをうける"
	cont "じょうきゅうしゃむ"
	cont "けのわざ"
	para "まっがんばりな"
	line "さいよ"
	para "ためして見るがい"
	line "い。がんば<TM>ね！"
	done

SandstormHouseWomanDisloyalText:
	text "もうちっとなつ"
	line "いてもらわんとか"
	cont "ちぬくのはきびしそ"
	cont "うじゃの"
	para "<TRAINER>と"
	line "<POKEMON>をつなぐの"
	cont "はしんらいじゃ"
	cont "からの"
	done

Route27SandstormHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, ROUTE_27, 1
	warp_event  3,  7, ROUTE_27, 1

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_READ, SandstormHouseBookshelf
	bg_event  1,  1, BGEVENT_READ, SandstormHouseBookshelf

	def_object_events
	object_event  2,  4, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SandstormHouseWoman, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
