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
	text "やあやあきみが"
	line "<PLAY_G>だね"
	para "ウツギ博士かられん"
	line "らくがあ<TM>ま<TM>"
	cont "たんだ"
	done

MrPokemonIntroText2:
	text "これがウツギ博士に"
	line "しらべてもらいたい"
	cont "ものだよ！"
	done

MrPokemonsHouse_GotEggText:
	text "<PLAYER>は"
	line "<POKEMON>じいさんか"
	cont "ら不思議なタマゴを"
	cont "あずか<KOUGEKI>！"
	done

MrPokemonIntroText3:
	text "<POKEMON>をあず"
	line "か<TM>育ててるふ"
	cont "うふがいるんだがの"
	cont "そこでもら<KOUGEKI>もの"
	cont "なんだよ"
	para "もしかしたら<……>と"
	line "思<TM>ウツギ博士に"
	cont "メールおく<KOUGEKI>んだ"
	para "<POKEMON>進化の"
	line "研究ならウツギ"
	cont "博士が一番！"
	para "<POKEMON>の進化なら"
	line "ウツギ博士が"
	cont "一番くわしいからね"
	done

MrPokemonIntroText4:
	text "なにせこのオーキド"
	line "博士もみとめるほど"
	cont "だからのう"
	done

MrPokemonIntroText5:
	text "わしのそうぞうが"
	line "あた<TM>るか<……>"
	cont "ウツギ博士ならわか"
	cont "るハズだ！"
	done

MrPokemonsHouse_MrPokemonHealText:
	text "ウツギ博士のと"
	line "ころにもどるつも"
	cont "りなんだろう？"
	para "すこし<POKEMON>を"
	line "やすませるがよか"
	cont "ろう！"
	done

MrPokemonText_ImDependingOnYou:
	text "それじゃよろしくた"
	line "のむよ！"
	done

MrPokemonText_AlwaysNewDiscoveries:
	text "よのなかは面白いの"
	line "う！いろんな発見が"
	cont "あるからの！"
	done

MrPokemonsHouse_OakText1:
	text "オーキド「ほっ"
	line "ほ！キミが"
	cont "<PLAY_G>か！"
	para "わしは"
	line "オーキド<POKEMON>"
	cont "研究かじゃよ！"
	para "古い友達の<POKEMON>"
	line "じいさんをたずねて"
	cont "みたらウツギくんの"
	cont "ところからおつか"
	cont "いがくるときいて"
	cont "ま<TM>たんじゃよ！"
	para "ほほうっ！めず"
	line "らしい<POKEMON>を"
	cont "持<TM>るな！"
	para "それに<……><……>"
	para "ふむなるほど！"
	para "ウツギくんが"
	line "<POKEMON>をあげて"
	cont "キミにおつかいを"
	cont "たのんだ理由なっと"
	cont "くしたよ！"
	para "わしやウツギくんの"
	line "ような研究者に"
	cont "と<TM><POKEMON>は"
	cont "だいじな友達じゃか"
	cont "らな！"
	para "キミならば"
	line "<POKEMON>を大事に"
	cont "育ててくれそうだと"
	cont "いうことじゃ"
	para "<……>そうじゃ！"
	para "キミをみこんでわし"
	line "からもひとつおねが"
	cont "いしようかの！"
	para "じつはな<……>"
	para "ほれ！この<POKEMON>"
	line "ずかんじゃ！"
	done

MrPokemonsHouse_GetDexText:
	text "<PLAYER>は"
	line "オーキド博士から"
	cont "<POKEMON>ずかんをも"
	cont "ら<KOUGEKI>！"
	done

MrPokemonsHouse_OakText2:
	text "たくさんの<POKEMON>"
	line "とであいこのずか"
	cont "んをかんぺきに"
	cont "してほしいのじゃ！"
	para "おっと！長いを"
	line "下ようじゃ！"
	para "これから"
	line "コガネシティへ"
	cont "い<TM>いつもの"
	cont "ラジオばんぐみの"
	cont "しゅうろくをせねば"
	cont "ならんのだ！"
	para "それじゃ"
	line "<PLAY_G>！よろし"
	cont "くたのんだぞ！"
	done

MrPokemonText_GimmeTheScale:
	text "ん？そのウロコは？"
	line "なぬ！あかい"
	cont "ギャラドス！？"
	para "そっそれはめずら"
	line "しい！ほほしいの"
	cont "う<……>"
	para "<PLAY_G>わしが"
	line "オーキド博士からも"
	cont "ら<KOUGEKI>このがくしゅ"
	cont "うそうちと交換して"
	cont "くれんかね？"
	para "オーキド博士に"
	line "もら<KOUGEKI>がくしゅう"
	cont "そうちと交換だ。"
	done

MrPokemonText_Disappointed:
	text "そうかそりゃ残念だ"
	line "かなりめずらしい"
	cont "モノなんだが<……>"
	done

MrPokemonsHouse_ForeignMagazinesText:
	text "世界じゅうのざっし"
	line "がいっぱいならんで"
	cont "いる！"
	para "<……><……>タイトルが"
	line "よめない<……>"
	done

MrPokemonsHouse_BrokenComputerText:
	text "大きな"
	line "コンピュータ！<……>"
	cont "こわれてるみたい"
	done

MrPokemonsHouse_StrangeCoinsText:
	text "みたことのない"
	line "コインがいっぱ"
	cont "いちらば<TM>る！"
	cont "どこかのくにのおか"
	cont "ねかな？"
	para "がいこくのものかも"
	line "しれない<……>"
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
