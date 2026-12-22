	object_const_def
	const VIRIDIANMART_CLERK
	const VIRIDIANMART_LASS
	const VIRIDIANMART_COOLTRAINER_M
	const VIRIDIANMART_PIKACHU

ViridianMart_MapScripts:
	def_scene_scripts
	scene_script ViridianMartParcelScene, SCENE_VIRIDIANMART_PARCEL
	scene_script ViridianMartNoopScene, SCENE_VIRIDIANMART_NOOP

	def_callbacks
	callback MAPCALLBACK_OBJECTS, ViridianMartFollowPikachuCallback

ViridianMartParcelScene:
	sdefer ViridianMartGetParcelScript
	end

ViridianMartNoopScene:
	end

ViridianMartFollowPikachuCallback:
	special InitFollowerPikachu
	endcallback

ViridianMartGetParcelScript:
	checkevent EVENT_DELIVERED_OAKS_PARCEL
	iftrue .Skip
	checkevent EVENT_GOT_OAKS_PARCEL
	iftrue .Skip
	applymovement PLAYER, ViridianMartPlayerWalksToClerkMovement
	turnobject VIRIDIANMART_CLERK, RIGHT
	turnobject PLAYER, LEFT
	opentext
	writetext ViridianMartClerkHeyText
	waitbutton
	writetext ViridianMartParcelQuestText
	waitbutton
	verbosegiveitem OAKS_PARCEL
	setevent EVENT_GOT_OAKS_PARCEL
	writetext ViridianMartClerkPleaseDeliverText
	waitbutton
	closetext
.Skip:
	setscene SCENE_VIRIDIANMART_NOOP
	end

ViridianMartClerkScript:
	opentext
	checkevent EVENT_DELIVERED_OAKS_PARCEL
	iffalse .Busy
	pokemart MARTTYPE_STANDARD, MART_VIRIDIAN
	closetext
	end
.Busy:
	checkevent EVENT_GOT_OAKS_PARCEL
	iftrue .Remind
	writetext ViridianMartClerkHeyText
	waitbutton
	closetext
	end
.Remind:
	writetext ViridianMartClerkPleaseDeliverText
	waitbutton
	closetext
	end

ViridianMartLassScript:
	jumptextfaceplayer ViridianMartLassText

ViridianMartCooltrainerMScript:
	jumptextfaceplayer ViridianMartCooltrainerMText

ViridianMartPlayerWalksToClerkMovement:
	step UP
	step UP
	step UP
	step UP
	step_end

ViridianMartClerkHeyText:
	text "てんいん「おい！"
	line "きみマサラタウンか"
	cont "らかい？"
	done

ViridianMartParcelQuestText:
	text "オーキド博士か"
	line "らおとどけものの"
	cont "ちゅうもん"

	para "とどけてくれない"
	line "か？たのむよ！"
	done

ViridianMartClerkPleaseDeliverText:
	text "これをオーキド"
	line "博士に私てくれよ！"
	done

ViridianMartLassText:
	text "この町のジム"
	line "りーダーすごく"
	cont "クールでかっこいい"
	cont "のよ！"
	done

ViridianMartCooltrainerMText:
	text "グレンタウンには"
	line "い<KOUGEKI>？"

	para "ここからずっと南の"
	line "しまがグレンなん"
	cont "だよ！"
	done

ViridianMart_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, VIRIDIAN_CITY, 4
	warp_event  3,  7, VIRIDIAN_CITY, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event  1,  3, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianMartClerkScript, -1
	object_event  7,  2, SPRITE_LASS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 2, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianMartLassScript, -1
	object_event  1,  6, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianMartCooltrainerMScript, -1
	object_event  4,  7, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
