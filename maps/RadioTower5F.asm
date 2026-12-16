	object_const_def
	const RADIOTOWER5F_DIRECTOR
	const RADIOTOWER5F_ROCKET
	const RADIOTOWER5F_ROCKET_GIRL
	const RADIOTOWER5F_ROCKER
	const RADIOTOWER5F_POKE_BALL

RadioTower5F_MapScripts:
	def_scene_scripts
	scene_script RadioTower5FNoop1Scene, SCENE_RADIOTOWER5F_FAKE_DIRECTOR
	scene_script RadioTower5FNoop2Scene, SCENE_RADIOTOWER5F_ROCKET_BOSS
	scene_script RadioTower5FNoop3Scene, SCENE_RADIOTOWER5F_NOOP

	def_callbacks

RadioTower5FNoop1Scene:
	end

RadioTower5FNoop2Scene:
	end

RadioTower5FNoop3Scene:
	end

FakeDirectorScript:
	turnobject RADIOTOWER5F_DIRECTOR, UP
	showemote EMOTE_SHOCK, RADIOTOWER5F_DIRECTOR, 15
	opentext
	writetext FakeDirectorTextBefore1
	waitbutton
	closetext
	applymovement RADIOTOWER5F_DIRECTOR, FakeDirectorMovement
	playmusic MUSIC_ROCKET_ENCOUNTER
	opentext
	writetext FakeDirectorTextBefore2
	waitbutton
	closetext
	winlosstext FakeDirectorWinText, 0
	setlasttalked RADIOTOWER5F_DIRECTOR
	loadtrainer EXECUTIVEM, EXECUTIVEM_3
	startbattle
	reloadmapafterbattle
	opentext
	writetext FakeDirectorTextAfter
	promptbutton
	verbosegiveitem BASEMENT_KEY
	closetext
	setscene SCENE_RADIOTOWER5F_ROCKET_BOSS
	setevent EVENT_BEAT_ROCKET_EXECUTIVEM_3
	end

Director:
	faceplayer
	opentext
	checkevent EVENT_CLEARED_RADIO_TOWER
	iftrue .TrueDirector
	writetext FakeDirectorTextAfter
	waitbutton
	closetext
	end

.TrueDirector:
	writetext RadioTower5FDirectorText
	waitbutton
	closetext
	end

TrainerExecutivef1:
	trainer EXECUTIVEF, EXECUTIVEF_1, EVENT_BEAT_ROCKET_EXECUTIVEF_1, Executivef1SeenText, Executivef1BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext Executivef1AfterBattleText
	waitbutton
	closetext
	end

RadioTower5FRocketBossScript:
	applymovement PLAYER, RadioTower5FPlayerTwoStepsLeftMovement
	playmusic MUSIC_ROCKET_ENCOUNTER
	turnobject RADIOTOWER5F_ROCKET, RIGHT
	opentext
	writetext RadioTower5FRocketBossBeforeText
	waitbutton
	closetext
	winlosstext RadioTower5FRocketBossWinText, 0
	setlasttalked RADIOTOWER5F_ROCKET
	loadtrainer EXECUTIVEM, EXECUTIVEM_1
	startbattle
	reloadmapafterbattle
	opentext
	writetext RadioTower5FRocketBossAfterText
	waitbutton
	closetext
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	disappear RADIOTOWER5F_ROCKET
	disappear RADIOTOWER5F_ROCKET_GIRL
	pause 15
	special FadeInFromBlack
	setevent EVENT_BEAT_ROCKET_EXECUTIVEM_1
	setevent EVENT_CLEARED_RADIO_TOWER
	clearflag ENGINE_ROCKETS_IN_RADIO_TOWER
	setevent EVENT_GOLDENROD_CITY_ROCKET_SCOUT
	setevent EVENT_GOLDENROD_CITY_ROCKET_TAKEOVER
	setevent EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	clearevent EVENT_MAHOGANY_MART_OWNERS
	clearflag ENGINE_ROCKETS_IN_MAHOGANY
	clearevent EVENT_GOLDENROD_CITY_CIVILIANS
	clearevent EVENT_RADIO_TOWER_CIVILIANS_AFTER
	setevent EVENT_BLACKTHORN_CITY_SUPER_NERD_BLOCKS_GYM
	clearevent EVENT_BLACKTHORN_CITY_SUPER_NERD_DOES_NOT_BLOCK_GYM
	special PlayMapMusic
	disappear RADIOTOWER5F_DIRECTOR
	moveobject RADIOTOWER5F_DIRECTOR, 12, 0
	appear RADIOTOWER5F_DIRECTOR
	applymovement RADIOTOWER5F_DIRECTOR, RadioTower5FDirectorWalksIn
	turnobject PLAYER, RIGHT
	opentext
	writetext RadioTower5FDirectorThankYouText
	promptbutton
	verbosegiveitem CLEAR_BELL
	writetext RadioTower5FDirectorDescribeClearBellText
	waitbutton
	closetext
	setscene SCENE_RADIOTOWER5F_NOOP
	setmapscene ECRUTEAK_TIN_TOWER_ENTRANCE, SCENE_ECRUTEAKTINTOWERENTRANCE_SAGE_BLOCKS
	setevent EVENT_GOT_CLEAR_BELL
	setevent EVENT_TEAM_ROCKET_DISBANDED
	sjump .UselessJump

.UselessJump:
	applymovement RADIOTOWER5F_DIRECTOR, RadioTower5FDirectorWalksOut
	playsound SFX_EXIT_BUILDING
	disappear RADIOTOWER5F_DIRECTOR
	end

Ben:
	jumptextfaceplayer BenText

RadioTower5FUltraBall:
	itemball ULTRA_BALL

RadioTower5FDirectorsOfficeSign:
	jumptext RadioTower5FDirectorsOfficeSignText

RadioTower5FStudio1Sign:
	jumptext RadioTower5FStudio1SignText

RadioTower5FBookshelf:
	jumpstd MagazineBookshelfScript

FakeDirectorMovement:
	step LEFT
	step LEFT
	step LEFT
	step UP
	step UP
	step_end

RadioTower5FDirectorWalksIn:
	step DOWN
	step DOWN
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step DOWN
	step DOWN
	step DOWN
	step LEFT
	step_end

RadioTower5FDirectorWalksOut:
	step RIGHT
	step UP
	step UP
	step UP
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step UP
	step UP
	step_end

RadioTower5FPlayerTwoStepsLeftMovement:
	step LEFT
	step LEFT
	step_end

FakeDirectorTextBefore1:
	text "你、你！你是來救我"
	line "的嗎？"
	done

FakeDirectorTextBefore2:
	text "你是這麼以為的嗎？"
	para "錯了！我是冒牌貨！"
	para "我假扮成真正的局長"
	line "，就是為了準備佔領"
	cont "行動。"
	para "想知道我們把真正的"
	line "局長藏在哪裡嗎？"
	para "好啊，我可以告訴你"
	line "，只要你打贏我！"
	done

FakeDirectorWinText:
	text "好、好吧，我告訴你"
	line "他在哪裡。"
	done

FakeDirectorTextAfter:
	text "我們把真正的局長關"
	line "在地下倉庫裡了。"
	para "就在地下通道的最深"
	line "處。"
	para "不過我懷疑你到不到"
	line "得了那裡就是了。"
	done

Executivef1SeenText:
	text "還記得我在卡吉鎮基"
	line "地的樣子嗎？"
	para "那時候我輸了，但這"
	line "次絕對不會！"
	done

Executivef1BeatenText:
	text "怎麼會這樣！"
	para "我明明這麼拚命戰鬥"
	line "，還是輸了……"
	done

Executivef1AfterBattleText:
	text "你叫<PLAYER>對吧？"
	para "像你這種小鬼是不會"
	line "懂火箭隊的偉大之處"
	cont "的。"
	para "真是可惜，我還滿欣"
	line "賞你的實力的。"
	done

RadioTower5FRocketBossBeforeText:
	text "喔？你居然能一路闖"
	line "到這裡？"
	para "看來你真是個了不起"
	line "的訓練家。"
	para "我們打算佔領這座廣"
	line "播電台，向全國宣告"
	cont "我們的復活。"
	para "這麼一來，正在獨自"
	line "修行的坂木老大就會"
	cont "回來了。"
	para "我們要奪回昔日榮耀"
	line "。"
	para "絕不允許任何人妨礙"
	line "我們的計畫！"
	done

RadioTower5FRocketBossWinText:
	text "不……坂木老大，請原"
	line "諒我！"
	done

RadioTower5FRocketBossAfterText:
	text "怎麼會變成這樣……"
	para "我們的夢想化為泡影"
	line "了。"
	para "看來我還是難當大任"
	line "啊。"
	para "就像當初坂木老大做"
	line "的一樣，我今天就在"
	cont "這裡解散火箭隊。"
	para "永別了。"
	done

RadioTower5FDirectorThankYouText:
	text "局長：<PLAY_G>，謝"
	line "謝你！"
	para "你勇敢的行動拯救了"
	line "全國的寶可夢！"
	para "雖然不是什麼貴重的"
	line "東西，請收下這個吧"
	cont "。"
	done

RadioTower5FDirectorDescribeClearBellText:
	text "以前滿金市這裡也曾"
	line "經有一座塔。"
	para "不過因為老舊搖晃，"
	line "我們才拆掉改建成廣"
	cont "播塔。"
	para "施工的時候我們從地"
	line "底挖出了那個鈴鐺。"
	para "聽說過去滿金市裡住"
	line "著各式各樣的寶可夢"
	cont "。"
	para "說不定……"
	para "那個鈴鐺和圓朱市的"
	line "鈴鐺塔有什麼關聯……"
	para "啊！"
	para "說到這個……"
	para "我剛才偷聽到火箭隊"
	line "在竊竊私語。"
	para "看樣子鈴鐺塔那邊似"
	line "乎正在發生什麼事。"
	para "雖然我不清楚到底怎"
	line "麼了，但你可以去看"
	cont "看。"
	para "好了，我該回局長室"
	line "了。"
	done

RadioTower5FDirectorText:
	text "局長：你好，"
	line "<PLAY_G>！"
	para "你知道嗎，我非常喜"
	line "歡寶可夢。"
	para "我蓋這座廣播塔就是"
	line "想傳達我對寶可夢的"
	cont "愛。"
	para "如果大家都能喜歡我"
	line "們的節目就好了。"
	done

BenText:
	text "阿Ben：你有在聽我"
	line "們的音樂嗎？"
	done

RadioTower5FDirectorsOfficeSignText:
	text "5樓 局長室"
	done

RadioTower5FStudio1SignText:
	text "5樓 第1攝影棚"
	done

RadioTower5F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  0,  0, RADIO_TOWER_4F, 1
	warp_event 12,  0, RADIO_TOWER_4F, 3

	def_coord_events
	coord_event  0,  3, SCENE_RADIOTOWER5F_FAKE_DIRECTOR, FakeDirectorScript
	coord_event 16,  5, SCENE_RADIOTOWER5F_ROCKET_BOSS, RadioTower5FRocketBossScript

	def_bg_events
	bg_event  3,  0, BGEVENT_READ, RadioTower5FDirectorsOfficeSign
	bg_event 11,  0, BGEVENT_READ, RadioTower5FStudio1Sign
	bg_event 15,  0, BGEVENT_READ, RadioTower5FStudio1Sign
	bg_event 16,  1, BGEVENT_READ, RadioTower5FBookshelf
	bg_event 17,  1, BGEVENT_READ, RadioTower5FBookshelf

	def_object_events
	object_event  3,  6, SPRITE_GENTLEMAN, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Director, -1
	object_event 13,  5, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event 17,  2, SPRITE_ROCKET_GIRL, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerExecutivef1, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event 13,  5, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, Ben, EVENT_RADIO_TOWER_CIVILIANS_AFTER
	object_event  8,  5, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, RadioTower5FUltraBall, EVENT_RADIO_TOWER_5F_ULTRA_BALL
