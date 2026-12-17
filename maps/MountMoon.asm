	object_const_def
	const MOUNTMOON_RIVAL
	const MOUNTMOON_ETHAN

MountMoon_MapScripts:
	def_scene_scripts
	scene_script MountMoonRivalEncounterScene, SCENE_MOUNTMOON_RIVAL_BATTLE
	scene_script MountMoonNoopScene,           SCENE_MOUNTMOON_NOOP

	def_callbacks

MountMoonRivalEncounterScene:
	sdefer MountMoonRivalBattleScript
	end

MountMoonNoopScene:
	end

MountMoonRivalBattleScript:
	turnobject PLAYER, RIGHT
	showemote EMOTE_SHOCK, PLAYER, 15
	special FadeOutMusic
	pause 15
	applymovement MOUNTMOON_RIVAL, MountMoonRivalMovementBefore
	playmusic MUSIC_RIVAL_ENCOUNTER
	opentext
	writetext MountMoonRivalTextBefore
	waitbutton
	closetext
	checkevent EVENT_GOT_TOTODILE_FROM_ELM
	iftrue .Totodile
	checkevent EVENT_GOT_CHIKORITA_FROM_ELM
	iftrue .Chikorita
	winlosstext MountMoonRivalTextWin, MountMoonRivalTextLoss
	setlasttalked MOUNTMOON_RIVAL
	loadtrainer RIVAL2, RIVAL2_1_CHIKORITA
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .FinishBattle

.Totodile:
	winlosstext MountMoonRivalTextWin, MountMoonRivalTextLoss
	setlasttalked MOUNTMOON_RIVAL
	loadtrainer RIVAL2, RIVAL2_1_CYNDAQUIL
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .FinishBattle

.Chikorita:
	winlosstext MountMoonRivalTextWin, MountMoonRivalTextLoss
	setlasttalked MOUNTMOON_RIVAL
	loadtrainer RIVAL2, RIVAL2_1_TOTODILE
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .FinishBattle

.FinishBattle:
	playmusic MUSIC_RIVAL_AFTER
	opentext
	writetext MountMoonRivalTextAfter
	waitbutton
	closetext
	applymovement MOUNTMOON_RIVAL, MountMoonRivalMovementAfter
	disappear MOUNTMOON_RIVAL
	; Ethan (響) immediate follow-up battle (no heal between)
	applymovement MOUNTMOON_ETHAN, MountMoonEthanMovementBefore
	playmusic MUSIC_RIVAL_ENCOUNTER
	opentext
	writetext MountMoonEthanTextBefore
	waitbutton
	closetext
	checkevent EVENT_GOT_TOTODILE_FROM_ELM
	iftrue .EthanTotodile
	checkevent EVENT_GOT_CHIKORITA_FROM_ELM
	iftrue .EthanChikorita
	winlosstext MountMoonEthanTextWin, MountMoonEthanTextLoss
	setlasttalked MOUNTMOON_ETHAN
	loadtrainer CAL, ETHAN_6_TOTODILE
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .EthanFinish

.EthanTotodile:
	winlosstext MountMoonEthanTextWin, MountMoonEthanTextLoss
	setlasttalked MOUNTMOON_ETHAN
	loadtrainer CAL, ETHAN_6_CHIKORITA
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .EthanFinish

.EthanChikorita:
	winlosstext MountMoonEthanTextWin, MountMoonEthanTextLoss
	setlasttalked MOUNTMOON_ETHAN
	loadtrainer CAL, ETHAN_6_CYNDAQUIL
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
.EthanFinish:
	playmusic MUSIC_RIVAL_AFTER
	opentext
	writetext MountMoonEthanTextAfter
	waitbutton
	closetext
	applymovement MOUNTMOON_ETHAN, MountMoonRivalMovementAfter
	disappear MOUNTMOON_ETHAN
	setscene SCENE_MOUNTMOON_NOOP
	setevent EVENT_BEAT_RIVAL_IN_MT_MOON
	playmapmusic
	end

MountMoonRivalMovementBefore:
	step LEFT
	step LEFT
	step LEFT
	step_end

MountMoonEthanMovementBefore:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step_end

MountMoonRivalMovementAfter:
	step RIGHT
	step RIGHT
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step_end

MountMoonEthanTextBefore:
	text "響：<PLAYER>！"
	line "好久不見了！"
	para "既然來到月見山，"
	line "就讓我也用鍛鍊好的"
	cont "隊伍跟你再戰一場！"
	done

MountMoonEthanTextWin:
	text "響：呼……"
	line "果然還是差一點！"
	done

MountMoonEthanTextLoss:
	text "響：太好了！"
	line "我也成長不少吧！"
	done

MountMoonEthanTextAfter:
	text "響：跟夥伴一起"
	line "變強的感覺真好。"
	para "下次在石英高原"
	line "再一決勝負吧！"
	done

MountMoonRivalTextBefore:
	text "<……> <……> <……>"

	para "好久不見了，"
	line "<PLAYER>。"

	para "…輸給你之後，"
	line "我一直思考自己"
	cont "缺少了什麼…"

	para "現在我找到了答案。"
	line "讓你見識看看吧！"
	done

MountMoonRivalTextWin:
	text "<……> <……> <……>"

	para "我以為已經把寶可夢"
	line "培育到最好了…"

	para "…結果還是不夠…"
	done

MountMoonRivalTextAfter:
	text "<……> <……> <……>"

	para "…你贏得堂堂正正。"
	line "我認輸了。"

	para "但這還沒結束！"
	line "有這群夥伴支持我，"
	cont "我會變得更強。"

	para "總有一天，"
	line "我一定會贏過你！"
	done

MountMoonRivalTextLoss:
	text "<……> <……> <……>"

	para "我還清對你的債了。"

	para "我要和夥伴一起"
	line "打倒冠軍，成為"
	cont "世界最強的訓練家！"
	done

MountMoon_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  3,  3, ROUTE_3, 1
	warp_event 15, 15, ROUTE_4, 1
	warp_event 13,  3, MOUNT_MOON, 7
	warp_event 15, 11, MOUNT_MOON, 8
	warp_event 25,  5, MOUNT_MOON_SQUARE, 1
	warp_event 25, 15, MOUNT_MOON_SQUARE, 2
	warp_event 25,  3, MOUNT_MOON, 3
	warp_event 25, 13, MOUNT_MOON, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event  7,  3, SPRITE_RIVAL, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_MT_MOON_RIVAL
	object_event  8,  3, SPRITE_CHRIS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_MT_MOON_RIVAL
