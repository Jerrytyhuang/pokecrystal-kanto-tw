	object_const_def
	const BURNEDTOWER1F_ROCK
	const BURNEDTOWER1F_EUSINE
	const BURNEDTOWER1F_RIVAL
	const BURNEDTOWER1F_MORTY
	const BURNEDTOWER1F_POKE_BALL
	const BURNEDTOWER1F_ETHAN

BurnedTower1F_MapScripts:
	def_scene_scripts
	scene_script BurnedTower1FMeetEusineScene, SCENE_BURNEDTOWER1F_MEET_EUSINE
	scene_script BurnedTower1FNoop1Scene,      SCENE_BURNEDTOWER1F_RIVAL_BATTLE
	scene_script BurnedTower1FNoop2Scene,      SCENE_BURNEDTOWER1F_NOOP

	def_callbacks
	callback MAPCALLBACK_TILES, BurnedTower1FHoleAndLadderCallback

BurnedTower1FMeetEusineScene:
	sdefer BurnedTower1FMeetEusineScript
	end

BurnedTower1FNoop1Scene:
	end

BurnedTower1FNoop2Scene:
	end

BurnedTower1FHoleAndLadderCallback:
	checkevent EVENT_HOLE_IN_BURNED_TOWER
	iftrue .KeepHoleOpen
	changeblock 10, 8, $32 ; floor
.KeepHoleOpen:
	checkevent EVENT_RELEASED_THE_BEASTS
	iftrue .HideBasement
	changeblock 6, 14, $09 ; ladder
.HideBasement:
	endcallback

BurnedTower1FMeetEusineScript:
	turnobject BURNEDTOWER1F_EUSINE, DOWN
	showemote EMOTE_SHOCK, BURNEDTOWER1F_EUSINE, 15
	applymovement BURNEDTOWER1F_EUSINE, BurnedTower1FEusineMovement
	opentext
	writetext BurnedTower1FEusineIntroText
	waitbutton
	closetext
	moveobject BURNEDTOWER1F_EUSINE, 9, 14
	setscene SCENE_BURNEDTOWER1F_RIVAL_BATTLE
	end

BurnedTowerRivalBattleScript:
	showemote EMOTE_SHOCK, BURNEDTOWER1F_RIVAL, 15
	special FadeOutMusic
	pause 15
	turnobject BURNEDTOWER1F_RIVAL, RIGHT
	pause 15
	applymovement PLAYER, BurnedTowerMovement_PlayerWalksToRival
	applymovement BURNEDTOWER1F_RIVAL, BurnedTowerMovement_RivalWalksToPlayer
	playmusic MUSIC_RIVAL_ENCOUNTER
	opentext
	writetext BurnedTowerRival_BeforeText
	waitbutton
	closetext
	checkevent EVENT_GOT_TOTODILE_FROM_ELM
	iftrue .totodile
	checkevent EVENT_GOT_CHIKORITA_FROM_ELM
	iftrue .chikorita
	winlosstext BurnedTowerRival_WinText, BurnedTowerRival_LossText
	setlasttalked BURNEDTOWER1F_RIVAL
	loadtrainer RIVAL1, RIVAL1_3_CHIKORITA
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .returnfrombattle

.totodile
	winlosstext BurnedTowerRival_WinText, BurnedTowerRival_LossText
	setlasttalked BURNEDTOWER1F_RIVAL
	loadtrainer RIVAL1, RIVAL1_3_CYNDAQUIL
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .returnfrombattle

.chikorita
	winlosstext BurnedTowerRival_WinText, BurnedTowerRival_LossText
	setlasttalked BURNEDTOWER1F_RIVAL
	loadtrainer RIVAL1, RIVAL1_3_TOTODILE
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .returnfrombattle

.returnfrombattle
	playmusic MUSIC_RIVAL_AFTER
	opentext
	writetext BurnedTowerRival_AfterText1
	waitbutton
	closetext
	applymovement BURNEDTOWER1F_RIVAL, BurnedTowerMovement_RivalStepsAside
	applymovement BURNEDTOWER1F_ETHAN, BurnedTowerMovement_EthanStepsUp
	playmusic MUSIC_RIVAL_ENCOUNTER
	opentext
	writetext BurnedTowerEthan_BeforeText
	waitbutton
	closetext
	checkevent EVENT_GOT_TOTODILE_FROM_ELM
	iftrue .EthanTotodile
	checkevent EVENT_GOT_CHIKORITA_FROM_ELM
	iftrue .EthanChikorita
	winlosstext BurnedTowerEthan_WinText, BurnedTowerEthan_LossText
	setlasttalked BURNEDTOWER1F_ETHAN
	loadtrainer CAL, ETHAN_3_TOTODILE
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .EthanAfter

.EthanTotodile:
	winlosstext BurnedTowerEthan_WinText, BurnedTowerEthan_LossText
	setlasttalked BURNEDTOWER1F_ETHAN
	loadtrainer CAL, ETHAN_3_CHIKORITA
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .EthanAfter

.EthanChikorita:
	winlosstext BurnedTowerEthan_WinText, BurnedTowerEthan_LossText
	setlasttalked BURNEDTOWER1F_ETHAN
	loadtrainer CAL, ETHAN_3_CYNDAQUIL
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
.EthanAfter:
	playmusic MUSIC_RIVAL_AFTER
	opentext
	writetext BurnedTowerEthan_AfterText
	waitbutton
	closetext
	setscene SCENE_BURNEDTOWER1F_NOOP
	setevent EVENT_RIVAL_BURNED_TOWER
	special FadeOutMusic
	pause 15
	earthquake 50
	showemote EMOTE_SHOCK, PLAYER, 15
	playsound SFX_ENTER_DOOR
	waitsfx
	changeblock 10, 8, $25 ; hole
	refreshmap
	pause 15
	applymovement PLAYER, BurnedTower1FMovement_PlayerStartsToFall
	playsound SFX_KINESIS
	showemote EMOTE_SHOCK, BURNEDTOWER1F_RIVAL, 20
	opentext
	writetext BurnedTowerRival_AfterText2
	waitbutton
	closetext
	setevent EVENT_HOLE_IN_BURNED_TOWER
	pause 15
	warpcheck
	end

BurnedTower1FEusineScript:
	jumptextfaceplayer BurnedTower1FEusineText

BurnedTower1FMortyScript:
	jumptextfaceplayer BurnedTower1FMortyText

BurnedTower1FRock:
	jumpstd SmashRockScript

BurnedTower1FHiddenEther:
	hiddenitem ETHER, EVENT_BURNED_TOWER_1F_HIDDEN_ETHER

BurnedTower1FHiddenUltraBall:
	hiddenitem ULTRA_BALL, EVENT_BURNED_TOWER_1F_HIDDEN_ULTRA_BALL

BurnedTower1FHPUp:
	itemball HP_UP

BurnedTowerMovement_PlayerWalksToRival:
	step LEFT
	step_end

BurnedTowerMovement_RivalWalksToPlayer:
	step RIGHT
	step_end

BurnedTowerMovement_RivalStepsAside:
	step DOWN
	turn_head RIGHT
	step_end

BurnedTowerMovement_EthanStepsUp:
	step RIGHT
	step RIGHT
	step_end

BurnedTower1FMovement_PlayerStartsToFall:
	skyfall_top
	step_end

BurnedTower1FEusineMovement:
	step DOWN
	step LEFT
	step LEFT
	step LEFT
	step DOWN
	step_end

BurnedTowerRival_BeforeText:
	text "…………"

	para "……哼，原來是你。"

	para "我聽說這裡棲息著"
	line "傳說的寶可夢，"
	cont "才特地跑來找的。"

	para "結果什麼都沒有！"

	para "好不容易來到這種"
	line "破爛地方，"
	cont "竟然白跑一趟！"

	para "全都怪你！"
	done

BurnedTowerRival_WinText:
	text "……哼！"

	para "我最討厭跟弱者"
	line "對戰了。"

	para "一點挑戰性"
	line "也沒有。"
	done

BurnedTowerRival_AfterText1:
	text "……算了，無所謂。"

	para "反正就算遇上了，"
	line "你也不可能收服"
	cont "傳說的寶可夢。"
	done

BurnedTowerRival_LossText:
	text "……哼！"

	para "我最討厭跟弱者"
	line "對戰了。"

	para "根本浪費時間。"
	done

BurnedTowerRival_AfterText2:
	text "哼！"

	para "竟然掉進洞裡，"
	line "你還真是蠢啊！"

	para "活該！"
	done

BurnedTowerEthan_BeforeText:
	text "響：<PLAYER>！"
	line "我也跟著調查"
	cont "來到燒焦塔了。"
	para "既然都碰面了，"
	line "就緊接著讓我來"
	cont "試試你的實力吧！"
	done

BurnedTowerEthan_WinText:
	text "響：哇……"
	line "連進化後也贏不了！"
	done

BurnedTowerEthan_LossText:
	text "響：做到了！"
	line "我也變強了呢！"
	done

BurnedTowerEthan_AfterText:
	text "響：每次跟你對戰"
	line "都會覺得好熱血！"
	para "喂、等一下——"
	line "腳下是不是在晃？"
	done

BurnedTower1FEusineIntroText:
	text "米那君：我叫"
	line "米那君。"

	para "我正在追尋名為"
	line "水君的寶可夢。"

	para "請問你是……？"

	para "<PLAYER>嗎？"
	line "很高興認識你！"

	para "我聽說水君就在這"
	line "座燒焦塔裡，"
	cont "所以特地來找。"

	para "不過牠究竟躲在"
	line "哪裡呢？"
	done

BurnedTower1FEusineText:
	text "米那君：我聽說"
	line "水君就在這座"
	cont "燒焦塔裡。"

	para "不過牠究竟躲在"
	line "哪裡呢？"
	done

BurnedTower1FMortyText:
	text "松葉：身為緣朱"
	line "道館館主，必須"
	cont "研究傳說寶可夢"

	para "也就是水君、炎帝"
	line "與雷公的傳說。"

	para "正好米那君來了，"
	line "所以我決定跟他"
	cont "一起調查這座塔。"
	done

BurnedTower1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  9, 15, ECRUTEAK_CITY, 13
	warp_event 10, 15, ECRUTEAK_CITY, 13
	warp_event 10,  9, BURNED_TOWER_B1F, 1
	warp_event  5,  5, BURNED_TOWER_B1F, 1 ; inaccessible, left over from G/S
	warp_event  5,  6, BURNED_TOWER_B1F, 1 ; inaccessible, left over from G/S
	warp_event  4,  6, BURNED_TOWER_B1F, 1 ; inaccessible, left over from G/S
	warp_event 15,  4, BURNED_TOWER_B1F, 2 ; inaccessible, left over from G/S
	warp_event 15,  5, BURNED_TOWER_B1F, 2 ; inaccessible, left over from G/S
	warp_event 10,  7, BURNED_TOWER_B1F, 3 ; inaccessible, left over from G/S
	warp_event  5, 14, BURNED_TOWER_B1F, 4 ; inaccessible, left over from G/S
	warp_event  4, 14, BURNED_TOWER_B1F, 4 ; inaccessible, left over from G/S
	warp_event 14, 14, BURNED_TOWER_B1F, 5 ; inaccessible, left over from G/S
	warp_event 15, 14, BURNED_TOWER_B1F, 5 ; inaccessible, left over from G/S
	warp_event  7, 15, BURNED_TOWER_B1F, 6 ; inaccessible, left over from G/S

	def_coord_events
	coord_event 11,  9, SCENE_BURNEDTOWER1F_RIVAL_BATTLE, BurnedTowerRivalBattleScript

	def_bg_events
	bg_event  8,  7, BGEVENT_ITEM, BurnedTower1FHiddenEther
	bg_event 13, 11, BGEVENT_ITEM, BurnedTower1FHiddenUltraBall

	def_object_events
	object_event 15,  4, SPRITE_ROCK, SPRITEMOVEDATA_SMASHABLE_ROCK, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BurnedTower1FRock, -1
	object_event 12, 12, SPRITE_SUPER_NERD, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, BurnedTower1FEusineScript, EVENT_BURNED_TOWER_1F_EUSINE
	object_event  8,  9, SPRITE_RIVAL, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, ObjectEvent, EVENT_RIVAL_BURNED_TOWER
	object_event 14, 14, SPRITE_MORTY, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, BurnedTower1FMortyScript, EVENT_BURNED_TOWER_MORTY
	object_event 14,  2, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, BurnedTower1FHPUp, EVENT_BURNED_TOWER_1F_HP_UP
	object_event  7,  9, SPRITE_CHRIS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RIVAL_BURNED_TOWER
