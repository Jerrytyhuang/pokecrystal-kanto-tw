	object_const_def
	const HALLOFFAME_LANCE

HallOfFame_MapScripts:
	def_scene_scripts
	scene_script HallOfFameEnterScene, SCENE_HALLOFFAME_ENTER
	scene_script HallOfFameNoopScene,  SCENE_HALLOFFAME_NOOP

	def_callbacks

HallOfFameEnterScene:
	sdefer HallOfFameEnterScript
	end

HallOfFameNoopScene:
	end

HallOfFameEnterScript:
	follow HALLOFFAME_LANCE, PLAYER
	applymovement HALLOFFAME_LANCE, HallOfFame_WalkUpWithLance
	stopfollow
	turnobject PLAYER, RIGHT
	opentext
	writetext HallOfFame_LanceText
	waitbutton
	closetext
	turnobject HALLOFFAME_LANCE, UP
	applymovement PLAYER, HallOfFame_SlowlyApproachMachine
	setscene SCENE_HALLOFFAME_NOOP
	pause 15
	setval HEALMACHINE_HALL_OF_FAME
	special HealMachineAnim
	setevent EVENT_BEAT_ELITE_FOUR
	; Kanto TW: Kanto turns into the GSC layout (round 3) only now, after the Johto Champion
	loadmem wKantoEra, KANTO_ERA_GSC
	setevent EVENT_TELEPORT_GUY
	setevent EVENT_RIVAL_SPROUT_TOWER
	clearevent EVENT_RED_IN_MT_SILVER
	setevent EVENT_OLIVINE_PORT_SPRITES_BEFORE_HALL_OF_FAME
	clearevent EVENT_OLIVINE_PORT_SPRITES_AFTER_HALL_OF_FAME
	setmapscene SPROUT_TOWER_3F, SCENE_SPROUTTOWER3F_NOOP
	special HealParty
	checkevent EVENT_GOT_SS_TICKET_FROM_ELM
	iftrue .SkipPhoneCall
	specialphonecall SPECIALCALL_SSTICKET
.SkipPhoneCall:
	halloffame
	end

HallOfFame_WalkUpWithLance:
	step UP
	step UP
	step UP
	step UP
	step UP
	step UP
	step UP
	step UP
	step RIGHT
	turn_head LEFT
	step_end

HallOfFame_SlowlyApproachMachine:
	slow_step UP
	step_end

HallOfFame_LanceText:
	text "ワタル「<……>"
	line "このへやに入るのも"
	cont "ひさしぶりだな"

	para "<KOKO_WA>"
	line "りーグチャンピオン"
	cont "のえいこうをたた"
	cont "えるため激しいた"
	cont "高いをかちぬいた"
	cont "<POKEMON>たちを"
	cont "えいえんに記録する"
	cont "場所なんだ！"

	para "今ここに<POKEMON>へ"
	line "のやさしさと"
	cont "しんらい"

	para "自分への強さと"
	line "きびしさ"

	para "大事なものを"
	line "持<KOUGEKI>新しい"
	cont "りーグチャンピオン"
	cont "がうまれた！"

	para "さあ<PLAY_G>！"
	line "きみときみの"
	cont "パートナーを記録し"
	cont "よう！"

	para "すぐれたチャンピオ"
	line "ンの"
	cont "しかくを持つ新しい"
	cont "新チャンピオンだ！"

	para "<PLAY_G>、きみと"
	line "仲間たちをでんどう"
	cont "いり"
	cont "として記録しよう！"
	done

HallOfFame_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 13, LANCES_ROOM, 3
	warp_event  5, 13, LANCES_ROOM, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event  4, 12, SPRITE_LANCE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, -1
