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
	text "ポケモンをつれて"
	line "どこへいくの？"
	para "ポケモンリーグ？"
	para "きみのポケモンは"
	line "きみをしんじて"
	cont "かてるかな？"
	para "みせてごらん……"
	done

SandstormHouseWomanLoyalText:
	text "おお！"
	line "ポケモンがきみを"
	cont "しんらいしてるね。"
	para "いいトレーナーに"
	line "あえてうれしいよ。"
	para "ほれ、これをやろう"
	line "。"
	cont "きをつけていくんだ"
	cont "よ。"
	done

SandstormHouseSandstormDescription:
	text "わざマシン37は"
	line "すなあらしだ。"
	para "りょうほうにダメー"
	line "ジを"
	cont "あたえるわざさ。"
	para "上級者むけだ。"
	para "ためして見るがいい"
	line "。"
	cont "がんばってね！"
	done

SandstormHouseWomanDisloyalText:
	text "もっとしんらい"
	line "してくれないと"
	cont "このさき"
	cont "たいへんだよ。"
	para "しんらいこそ"
	line "ポケモンとトレーナ"
	cont "ーの"
	cont "きずなだからね。"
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
