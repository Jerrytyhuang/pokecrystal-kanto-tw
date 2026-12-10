	object_const_def
	const MRPOKEMONSHOUSE_GENTLEMAN
	const MRPOKEMONSHOUSE_OAK

MrPokemonsHouse_MapScripts:
	def_scene_scripts
	scene_script MrPokemonsHouseMeetMrPokemonScene, SCENE_MRPOKEMONSHOUSE_MEET_MR_POKEMON
	scene_script MrPokemonsHouseNoopScene,          SCENE_MRPOKEMONSHOUSE_NOOP

	def_callbacks

MrPokemonsHouseMeetMrPokemonScene:
	sdefer MrPokemonsHouseMrPokemonEventScript
	end

MrPokemonsHouseNoopScene:
	end

MrPokemonsHouseMrPokemonEventScript:
	showemote EMOTE_SHOCK, MRPOKEMONSHOUSE_GENTLEMAN, 15
	turnobject MRPOKEMONSHOUSE_GENTLEMAN, DOWN
	opentext
	writetext MrPokemonIntroText1
	waitbutton
	closetext
	applymovement PLAYER, MrPokemonsHouse_PlayerWalksToMrPokemon
	opentext
	writetext MrPokemonIntroText2
	promptbutton
	waitsfx
	giveitem MYSTERY_EGG
	writetext MrPokemonsHouse_GotEggText
	playsound SFX_KEY_ITEM
	waitsfx
	itemnotify
	setevent EVENT_GOT_MYSTERY_EGG_FROM_MR_POKEMON
	blackoutmod CHERRYGROVE_CITY
	writetext MrPokemonIntroText3
	promptbutton
	turnobject MRPOKEMONSHOUSE_GENTLEMAN, RIGHT
	writetext MrPokemonIntroText4
	promptbutton
	turnobject MRPOKEMONSHOUSE_GENTLEMAN, DOWN
	turnobject MRPOKEMONSHOUSE_OAK, LEFT
	writetext MrPokemonIntroText5
	waitbutton
	closetext
	sjump MrPokemonsHouse_OakScript

MrPokemonsHouse_MrPokemonScript:
	faceplayer
	opentext
	checkitem RED_SCALE
	iftrue .RedScale
	checkevent EVENT_GAVE_MYSTERY_EGG_TO_ELM
	iftrue .AlwaysNewDiscoveries
	writetext MrPokemonText_ImDependingOnYou
	waitbutton
	closetext
	end

.AlwaysNewDiscoveries:
	writetext MrPokemonText_AlwaysNewDiscoveries
	waitbutton
	closetext
	end

.RedScale:
	writetext MrPokemonText_GimmeTheScale
	yesorno
	iffalse .refused
	verbosegiveitem EXP_SHARE
	iffalse .full
	takeitem RED_SCALE
	sjump .AlwaysNewDiscoveries

.refused
	writetext MrPokemonText_Disappointed
	waitbutton
.full
	closetext
	end

MrPokemonsHouse_OakScript:
	playmusic MUSIC_PROF_OAK
	applymovement MRPOKEMONSHOUSE_OAK, MrPokemonsHouse_OakWalksToPlayer
	turnobject PLAYER, RIGHT
	opentext
	writetext MrPokemonsHouse_OakText1
	promptbutton
	waitsfx
	writetext MrPokemonsHouse_GetDexText
	playsound SFX_ITEM
	waitsfx
	setflag ENGINE_POKEDEX
	writetext MrPokemonsHouse_OakText2
	waitbutton
	closetext
	turnobject PLAYER, DOWN
	applymovement MRPOKEMONSHOUSE_OAK, MrPokemonsHouse_OakExits
	playsound SFX_EXIT_BUILDING
	disappear MRPOKEMONSHOUSE_OAK
	waitsfx
	special RestartMapMusic
	pause 15
	turnobject PLAYER, UP
	opentext
	writetext MrPokemonsHouse_MrPokemonHealText
	waitbutton
	closetext
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	playmusic MUSIC_HEAL
	special StubbedTrainerRankings_Healings
	special HealParty
	pause 60
	special FadeInFromBlack
	special RestartMapMusic
	opentext
	writetext MrPokemonText_ImDependingOnYou
	waitbutton
	closetext
	setevent EVENT_RIVAL_NEW_BARK_TOWN
	setevent EVENT_PLAYERS_HOUSE_1F_NEIGHBOR
	clearevent EVENT_PLAYERS_NEIGHBORS_HOUSE_NEIGHBOR
	setscene SCENE_MRPOKEMONSHOUSE_NOOP
	setmapscene CHERRYGROVE_CITY, SCENE_CHERRYGROVECITY_MEET_RIVAL
	setmapscene ELMS_LAB, SCENE_ELMSLAB_MEET_OFFICER
	specialphonecall SPECIALCALL_ROBBED
	clearevent EVENT_COP_IN_ELMS_LAB
	checkevent EVENT_GOT_TOTODILE_FROM_ELM
	iftrue .RivalTakesChikorita
	checkevent EVENT_GOT_CHIKORITA_FROM_ELM
	iftrue .RivalTakesCyndaquil
	setevent EVENT_TOTODILE_POKEBALL_IN_ELMS_LAB
	end

.RivalTakesChikorita:
	setevent EVENT_CHIKORITA_POKEBALL_IN_ELMS_LAB
	end

.RivalTakesCyndaquil:
	setevent EVENT_CYNDAQUIL_POKEBALL_IN_ELMS_LAB
	end

MrPokemonsHouse_ForeignMagazines:
	jumptext MrPokemonsHouse_ForeignMagazinesText

MrPokemonsHouse_BrokenComputer:
	jumptext MrPokemonsHouse_BrokenComputerText

MrPokemonsHouse_StrangeCoins:
	jumptext MrPokemonsHouse_StrangeCoinsText

MrPokemonsHouse_PlayerWalksToMrPokemon:
	step RIGHT
	step UP
	step_end

MrPokemonsHouse_OakWalksToPlayer:
	step DOWN
	step LEFT
	step LEFT
	step_end

MrPokemonsHouse_OakExits:
	step DOWN
	step LEFT
	turn_head DOWN
	step_sleep 2
	step_end

MrPokemonIntroText1:
	text "你好你好！"
	line "你一定就是"
	cont "<PLAY_G>吧。"
	para "空木博士說過"
	line "你會來。"
	done

MrPokemonIntroText2:
	text "這就是我想請"
	line "空木博士調查的"
	cont "東西。"
	done

MrPokemonsHouse_GotEggText:
	text "<PLAYER>得到了"
	line "神秘蛋。"
	done

MrPokemonIntroText3:
	text "我認識一對經營"
	line "寶可夢培育屋的"
	cont "夫婦。"
	para "那顆蛋"
	line "是他們給我的。"
	para "我很好奇，"
	line "就寫信給了"
	cont "空木博士。"
	para "說到寶可夢的進化，"
	line "空木博士可是"
	cont "權威呢。"
	done

MrPokemonIntroText4:
	text "就連這位"
	line "大木博士"
	cont "也認同這一點。"
	done

MrPokemonIntroText5:
	text "如果我的推測"
	line "沒錯的話，"
	cont "空木博士一定"
	cont "會知道的。"
	done

MrPokemonsHouse_MrPokemonHealText:
	text "你要回空木博士"
	line "那裡嗎？"
	para "來，讓你的寶可夢"
	line "休息一下吧。"
	done

MrPokemonText_ImDependingOnYou:
	text "就拜託你了！"
	done

MrPokemonText_AlwaysNewDiscoveries:
	text "人生真是美好！"
	line "總是有新的發現！"
	done

MrPokemonsHouse_OakText1:
	text "大木：哦！"
	line "<PLAY_G>！"
	cont "你已經到城都了啊！"
	para "我來拜訪老朋友"
	line "寶可夢爺爺，"
	para "聽說你在幫空木"
	line "博士跑腿，"
	cont "就在這裡等你。"
	para "喔！這是什麼？"
	line "稀有的寶可夢！"
	para "讓我看看……"
	para "嗯，原來如此！"
	para "我明白空木博士"
	line "為什麼要交給你"
	cont "寶可夢去跑腿了。"
	para "對空木博士和我"
	line "這樣的研究者來說，"
	cont "寶可夢是朋友。"
	para "他看出你一定會"
	line "用愛心照顧"
	cont "寶可夢。"
	para "……對了！"
	para "<PLAY_G>，"
	line "把你的圖鑑"
	cont "借我一下。"
	para "我幫你換成"
	line "最新的版本，"
	cont "加入城都寶可夢的"
	cont "資料。"
	para "這樣它就能"
	line "自動記錄你在城都"
	cont "看到或捕捉到的"
	cont "寶可夢了！"
	done

MrPokemonsHouse_GetDexText:
	text "<PLAYER>的寶可夢"
	line "圖鑑升級了！"
	done

MrPokemonsHouse_OakText2:
	text "去見識各種"
	line "寶可夢，"
	cont "完成那本圖鑑吧！"
	para "不過我待太久了。"
	para "我得去滿金市"
	line "上我固定的"
	cont "廣播節目。"
	para "<PLAY_G>，"
	line "就拜託你了！"
	done

MrPokemonText_GimmeTheScale:
	text "嗯？那片鱗片！"
	line "那是什麼？"
	cont "紅色的暴鯉龍？"
	para "真稀有！"
	line "我、我想要……"
	para "<PLAY_G>，"
	line "你願意跟我"
	cont "交換嗎？"
	para "我可以用大木博士"
	line "給我的學習裝置"
	cont "跟你換。"
	done

MrPokemonText_Disappointed:
	text "真可惜。"
	line "那可是非常"
	cont "稀有的東西。"
	done

MrPokemonsHouse_ForeignMagazinesText:
	text "塞滿了外國雜誌。"
	para "連標題都"
	line "看不懂……"
	done

MrPokemonsHouse_BrokenComputerText:
	text "一台很大的電腦。"
	line "嗯……壞掉了。"
	done

MrPokemonsHouse_StrangeCoinsText:
	text "一大堆奇怪的硬幣！"
	para "說不定是"
	line "外國的……"
	done

MrPokemonsHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, ROUTE_30, 2
	warp_event  3,  7, ROUTE_30, 2

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_READ, MrPokemonsHouse_ForeignMagazines
	bg_event  1,  1, BGEVENT_READ, MrPokemonsHouse_ForeignMagazines
	bg_event  6,  1, BGEVENT_READ, MrPokemonsHouse_BrokenComputer
	bg_event  7,  1, BGEVENT_READ, MrPokemonsHouse_BrokenComputer
	bg_event  6,  4, BGEVENT_READ, MrPokemonsHouse_StrangeCoins

	def_object_events
	object_event  3,  5, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MrPokemonsHouse_MrPokemonScript, -1
	object_event  6,  5, SPRITE_OAK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_MR_POKEMONS_HOUSE_OAK
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
