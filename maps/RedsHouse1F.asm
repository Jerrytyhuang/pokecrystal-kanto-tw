	object_const_def
	const REDSHOUSE1F_REDS_MOM
	const REDSHOUSE1F_PIKACHU

RedsHouse1F_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, RedsHouse1FFollowPikachuCallback

RedsHouse1FFollowPikachuCallback:
	special InitFollowerPikachu
	endcallback

RedsMom:
	faceplayer
	opentext
	checkevent EVENT_GOT_STARTER_PIKACHU
	iftrue .GotMon
	writetext RedsMomBeforeText
	waitbutton
	closetext
	end
.GotMon:
	writetext RedsMomAfterText
	waitbutton
	closetext
	end

RedsHouse1FTV:
	jumptext RedsHouse1FTVText

RedsHouse1FBookshelf:
	jumpstd PictureBookshelfScript

RedsMomBeforeText:
	text "ママ：そうそう。"
	line "テレビでもい<TM>"
	cont "たけど"
	para "男の子はいつか"
	line "たびにでるのよ。"

	para "となりのオーキド"
	line "博士が探していた"
	cont "わよ。"
	done

RedsMomAfterText:
	text "ママ：<PLAYER>が"
	line "んばるのよ。"

	para "ピカチュウも"
	line "元気いっぱいね！"
	done

RedsHouse1FTVText:
	text "ジョウトではみたこ"
	line "とないばんぐみをほ"
	cont "うそうしてる<……>！"

	para "出かける方が先ね！"
	done

RedsHouse1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, PALLET_TOWN, 1
	warp_event  3,  7, PALLET_TOWN, 1
	warp_event  7,  0, REDS_HOUSE_2F, 1

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_READ, RedsHouse1FBookshelf
	bg_event  1,  1, BGEVENT_READ, RedsHouse1FBookshelf
	bg_event  2,  1, BGEVENT_READ, RedsHouse1FTV

	def_object_events
	object_event  5,  3, SPRITE_REDS_MOM, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, RedsMom, -1
	object_event  3,  6, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
