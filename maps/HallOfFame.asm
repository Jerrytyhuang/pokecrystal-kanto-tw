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
	text "ワタル「ここへくる"
	line "のは"
	cont "ひさしぶりだな。"
	cont "そうここは。"

	para "歴代チャンピオンを"
	line "えいえんにのこし続"
	cont "ける"
	cont "場所だ。"

	para "そのゆうかんなポケ"
	line "モンも"
	cont "いっしょに記録され"
	cont "る"
	cont "のだ。"

	para "今日、ここに"
	line "新しいチャンピオン"
	cont "が"
	cont "たんじょうした……"

	para "すべてのポケモンに"
	line "あいじょうとしんら"
	cont "いを"
	cont "いだくトレーナー。"

	para "どりょくとけついで"
	line "しょうりをつかみと"
	cont "った"
	cont "トレーナー。"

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
