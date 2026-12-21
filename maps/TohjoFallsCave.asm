	object_const_def
	const TOHJOFALLSCAVE_GIOVANNI
	const TOHJOFALLSCAVE_RADIO

TohjoFallsCave_MapScripts:
	def_scene_scripts

	def_callbacks

TohjoFallsCaveGiovanniScript:
	faceplayer
	opentext
	writetext TohjoFallsCaveGiovanniIntroText
	yesorno
	iffalse .Decline
	writetext TohjoFallsCaveGiovanniAcceptText
	waitbutton
	closetext
	winlosstext TohjoFallsCaveGiovanniWinText, 0
	setlasttalked TOHJOFALLSCAVE_GIOVANNI
	loadtrainer BLUE, GIOVANNI_GYM_G1
	startbattle
	reloadmapafterbattle
	opentext
	writetext TohjoFallsCaveGiovanniAfterText
	waitbutton
	closetext
	end

.Decline:
	writetext TohjoFallsCaveGiovanniDeclineText
	waitbutton
	closetext
	end

TohjoFallsCaveRadioScript:
	opentext
	playsound SFX_GLASS_TING
	writetext TohjoFallsCaveRadioText
	waitsfx
	waitbutton
	closetext
	end

TohjoFallsCaveGiovanniIntroText:
	text "たきのうえのほらあなを"
	line "みつけるとはな。"

	para "……きこえるか？"
	line "ラジオからのよびかけが"

	para "ロケットだんはきえても"
	line "オレのちからはそのまま"

	para "もういちどサカキに"
	line "いどむかくごはあるか？"
	done

TohjoFallsCaveGiovanniAcceptText:
	text "いいだろう！"
	line "じつりょくをみせろ！"
	done

TohjoFallsCaveGiovanniWinText:
	text "……みごとだ！"
	line "ここまでたどりついた"
	cont "ここまでのうでまえだな。"
	done

TohjoFallsCaveGiovanniAfterText:
	text "このラジオがなりつづけ"
	line "ているかぎり "

	para "オレはここでいつでも"
	line "おまえをまちつづける。"
	done

TohjoFallsCaveGiovanniDeclineText:
	text "じゅんびができたら"
	line "またやってこい。"
	done

TohjoFallsCaveRadioText:
	text "ザザッ……ザザッ……"
	line "ロケットだんほうそうだ"

	para "サカキさま……"
	line "どうかおかえりください"
	done

TohjoFallsCave_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  5,  9, TOHJO_FALLS, 3

	def_coord_events

	def_bg_events

	def_object_events
	object_event  4,  3, SPRITE_GIOVANNI_G1, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TohjoFallsCaveGiovanniScript, -1
	object_event  5,  3, SPRITE_POKEDEX, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, TohjoFallsCaveRadioScript, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
