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
	text "やあやあ"
	line "きみが <PLAY_G> だね"

	para "ウツギはかせ から"
	line "れんらくが あって まってたんだ"
	done

MrPokemonIntroText2:
	text "これが ウツギはかせに"
	line "しらべて もらいたい もの だよ！"
	done

MrPokemonsHouse_GotEggText:
	text "<PLAYER>は ポケモンじいさん から"
	line "ふしぎなタマゴを あずかった！"
	done

MrPokemonIntroText3:
	text "ポケモンを あずかって そだててる"
	line "ふうふが いるんだがの"
	cont "そこで もらった もの なんだよ"

	para "もしかしたら<……> と おもって"
	line "ウツギはかせに メールおくったんだ"

	para "ポケモンしんかの けんきゅう なら"
	line "ウツギはかせが いちばん！"
	done

MrPokemonIntroText4:
	text "なにせ この オーキドはかせも"
	line "みとめる ほど だからのう"
	done

MrPokemonIntroText5:
	text "わしの そうぞうが あたってるか<……>"
	line "ウツギはかせ なら わかる ハズだ！"
	done

MrPokemonsHouse_MrPokemonHealText:
	text "ウツギはかせの ところに"
	line "もどる つもり なんだろう？"

	para "すこし ポケモンを"
	line "やすませるが よかろう！"
	done

MrPokemonText_ImDependingOnYou:
	text "それじゃ よろしく たのむよ！"
	done

MrPokemonText_AlwaysNewDiscoveries:
	text "よのなかは おもしろい のう！"
	line "いろんな はっけんが あるからの！"
	done

MrPokemonsHouse_OakText1:
	text "オーキド「ほっほ！"
	line "キミが <PLAY_G> か！"

	para "わしは オーキド"
	line "ポケモン けんきゅうか じゃよ！"

	para "ふるい ともだちの"
	line "ポケモンじいさんを たずねて みたら"
	cont "ウツギくんの ところ から"
	cont "おつかいが くると きいて"
	cont "まってたんじゃよ！"

	para "ほほうっ！"
	line "めずらしい ポケモンを もってるな！"

	para "それに<……> <……>"

	para "ふむ なるほど！"

	para "ウツギくんが ポケモンを あげて"
	line "キミに おつかいを たのんだ りゆう"
	cont "なっとく したよ！"

	para "わしや ウツギくんの ような"
	line "けんきゅうしゃに とって ポケモンは"
	cont "だいじな ともだち じゃからな！"

	para "キミならば ポケモンを だいじに"
	line "そだてて くれそうだと いうことじゃ"

	para "<……> そうじゃ！"

	para "キミを みこんで わしからも"
	line "ひとつ おねがい しようかの！"

	para "じつはな<……>"

	para "ほれ！"
	line "この ポケモンずかん じゃ！"

	para "みつけた ポケモンの データが"
	line "じどうてきに かきこまれて"
	cont "ぺージが ふえていく という"
	cont "ハイテクな ずかん なのじゃよ！"
	done

MrPokemonsHouse_GetDexText:
	text "<PLAYER>は オーキドはかせから"
	line "ポケモンずかんを もらった！"
	done

MrPokemonsHouse_OakText2:
	text "たくさんの ポケモンと であい"
	line "この ずかんを"
	cont "かんぺきに してほしいのじゃ！"

	para "おっと！"
	line "ながいを した ようじゃ！"

	para "これから コガネシティへ いって"
	line "いつもの ラジオばんぐみの"
	cont "しゅうろくを せねば ならんのだ！"

	para "それじゃ <PLAY_G>！"
	line "よろしく たのんだぞ！"
	done

MrPokemonText_GimmeTheScale:
	text "ん？ その ウロコは？"
	line "なぬ！ あかい ギャラドス！？"

	para "そっ それは めずらしい！"
	line "ほ ほしいのう<……>"

	para "<PLAY_G>"
	line "わしが オーキドはかせから もらった"
	cont "この がくしゅうそうちと"
	cont "こうかん してくれんかね？"
	done

MrPokemonText_Disappointed:
	text "そうか そりゃ ざんねんだ"
	line "かなり めずらしいモノ なんだが<……>"
	done

MrPokemonsHouse_ForeignMagazinesText:
	text "せかいじゅうの ざっしが"
	line "いっぱい ならんでいる！"

	para "<……> <……>"
	line "タイトルが よめない<……>"
	done

MrPokemonsHouse_BrokenComputerText:
	text "おおきな コンピュータ！"
	line "<……> こわれてる みたい"
	done

MrPokemonsHouse_StrangeCoinsText:
	text "みたことの ない コインが"
	line "いっぱい ちらばってる！"
	cont "どこかの くにの おかね かな？"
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
