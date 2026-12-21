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
	iftrue .RivalTakesCyndaquil
	checkevent EVENT_GOT_CHIKORITA_FROM_ELM
	iftrue .RivalTakesTotodile
	setevent EVENT_CHIKORITA_POKEBALL_IN_ELMS_LAB
	end

.RivalTakesCyndaquil:
	setevent EVENT_CYNDAQUIL_POKEBALL_IN_ELMS_LAB
	end

.RivalTakesTotodile:
	setevent EVENT_TOTODILE_POKEBALL_IN_ELMS_LAB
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
	text "やあやあ！"
	line "きみがきっと"
	cont "<PLAY_G>だね。"
	para "ウツギ博士から"
	line "きいているよ。"
	done

MrPokemonIntroText2:
	text "これがウツギ博士に"
	line "しらべてほしい"
	cont "ものなんだ。"
	done

MrPokemonsHouse_GotEggText:
	text "<PLAYER>は"
	line "タマゴをもらった！"
	done

MrPokemonIntroText3:
	text "そだてやをしている"
	line "しりあいのふうふが"
	cont "いるんだよ。"
	para "そのタマゴは"
	line "そのふうふにもらっ"
	cont "た。"
	para "きになってね、"
	line "ウツギ博士に"
	cont "手紙をかいたのさ。"
	para "ポケモンの進化なら"
	line "ウツギ博士が"
	cont "一番くわしいからね"
	done

MrPokemonIntroText4:
	text "あのオーキド博士も"
	line "そうみとめて"
	cont "いるんだよ。"
	done

MrPokemonIntroText5:
	text "わたしのよそうが"
	line "あたっていれば"
	cont "ウツギ博士なら"
	cont "きっとわかるはずさ"
	cont "。"
	done

MrPokemonsHouse_MrPokemonHealText:
	text "ウツギ博士のところ"
	line "へ"
	cont "もどるのかい？"
	para "ポケモンをすこし"
	line "やすませていってね"
	cont "。"
	done

MrPokemonText_ImDependingOnYou:
	text "たのんだよ！"
	done

MrPokemonText_AlwaysNewDiscoveries:
	text "じんせいはすばらし"
	line "い！"
	cont "毎日が発見だ！"
	done

MrPokemonsHouse_OakText1:
	text "オーキド:ほう！"
	line "<PLAY_G>！"
	cont "ジョウトにきたのか"
	cont "！"
	para "ふるくからの友達の"
	line "ポケモンじいさんに"
	para "あいにきてな。"
	line "ウツギのおつかいと"
	cont "きいてまっていたよ"
	cont "。"
	para "おっ！これはなんだ"
	line "？"
	cont "めずらしいポケモン"
	cont "だ！"
	para "みせておくれ……"
	para "ふむ、なるほど！"
	para "ウツギがきみに"
	line "ポケモンをたくした"
	cont "わけがわかったぞ。"
	para "わしら研究しゃに"
	line "とってポケモンは"
	cont "友達だからな。"
	para "きみならあいじょう"
	line "を"
	cont "もって育てて"
	cont "くれるとみたんだろ"
	cont "う。"
	para "……そうだ！"
	para "<PLAY_G>、"
	line "ずかんをすこし"
	cont "かしてくれないか。"
	para "さいしんのかたちに"
	line "して"
	cont "ジョウトのポケモン"
	cont "も"
	cont "記録できるように"
	cont "してやろう。"
	para "これでジョウトで"
	line "見つけたりつかまえ"
	cont "た"
	cont "ポケモンがじどうで"
	cont "記録されるぞ！"
	done

MrPokemonsHouse_GetDexText:
	text "<PLAYER>のずかんが"
	line "バージョンアップし"
	cont "た！"
	done

MrPokemonsHouse_OakText2:
	text "たくさんのポケモン"
	line "に"
	cont "あってずかんを"
	cont "完成させてくれ！"
	para "おっと、ながいした"
	line "な。"
	para "これからコガネで"
	line "ラジオのしゅうろく"
	cont "が"
	cont "あるんだった。"
	para "<PLAY_G>、"
	line "たのんだよ！"
	done

MrPokemonText_GimmeTheScale:
	text "おっ？そのウロコは"
	line "！"
	cont "それはなんだい？"
	cont "あかいギャラドス？"
	para "めずらしい！"
	line "ほ、ほしいなあ……"
	para "<PLAY_G>、"
	line "わたしと効果ん"
	cont "してくれないかい？"
	para "オーキド博士に"
	line "もらったがくしゅう"
	cont "そうちと効果んだ。"
	done

MrPokemonText_Disappointed:
	text "ざんねんだ。"
	line "とってもめずらしい"
	cont "ものなんだけどね。"
	done

MrPokemonsHouse_ForeignMagazinesText:
	text "がいこくのざっしが"
	para "ぎっしり。"
	line "タイトルも"
	cont "よめないや……"
	done

MrPokemonsHouse_BrokenComputerText:
	text "おおきなパソコンだ"
	line "。"
	cont "ん……こわれている"
	cont "。"
	done

MrPokemonsHouse_StrangeCoinsText:
	text "不思議なコインだら"
	line "け！"
	para "がいこくのものかも"
	line "しれない……"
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
