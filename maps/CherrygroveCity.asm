	object_const_def
	const CHERRYGROVECITY_GRAMPS
	const CHERRYGROVECITY_RIVAL
	const CHERRYGROVECITY_TEACHER
	const CHERRYGROVECITY_YOUNGSTER
	const CHERRYGROVECITY_FISHER
	const CHERRYGROVECITY_ETHAN

CherrygroveCity_MapScripts:
	def_scene_scripts
	scene_script CherrygroveCityNoop1Scene, SCENE_CHERRYGROVECITY_NOOP
	scene_script CherrygroveCityNoop2Scene, SCENE_CHERRYGROVECITY_MEET_RIVAL

	def_callbacks
	callback MAPCALLBACK_NEWMAP, CherrygroveCityFlypointCallback

CherrygroveCityNoop1Scene:
	end

CherrygroveCityNoop2Scene:
	end

CherrygroveCityFlypointCallback:
	setflag ENGINE_FLYPOINT_CHERRYGROVE
	endcallback

CherrygroveCityGuideGent:
	faceplayer
	opentext
	writetext GuideGentIntroText
	yesorno
	iffalse .No
	sjump .Yes
.Yes:
	writetext GuideGentTourText1
	waitbutton
	closetext
	playmusic MUSIC_SHOW_ME_AROUND
	follow CHERRYGROVECITY_GRAMPS, PLAYER
	applymovement CHERRYGROVECITY_GRAMPS, GuideGentMovement1
	opentext
	writetext GuideGentPokecenterText
	waitbutton
	closetext
	applymovement CHERRYGROVECITY_GRAMPS, GuideGentMovement2
	turnobject PLAYER, UP
	opentext
	writetext GuideGentMartText
	waitbutton
	closetext
	applymovement CHERRYGROVECITY_GRAMPS, GuideGentMovement3
	turnobject PLAYER, UP
	opentext
	writetext GuideGentRoute30Text
	waitbutton
	closetext
	applymovement CHERRYGROVECITY_GRAMPS, GuideGentMovement4
	turnobject PLAYER, LEFT
	opentext
	writetext GuideGentSeaText
	waitbutton
	closetext
	applymovement CHERRYGROVECITY_GRAMPS, GuideGentMovement5
	turnobject PLAYER, UP
	pause 60
	turnobject CHERRYGROVECITY_GRAMPS, LEFT
	turnobject PLAYER, RIGHT
	opentext
	writetext GuideGentGiftText
	promptbutton
	getstring STRING_BUFFER_4, .mapcardname
	scall .JumpstdReceiveItem
	setflag ENGINE_MAP_CARD
	writetext GotMapCardText
	promptbutton
	writetext GuideGentPokegearText
	waitbutton
	closetext
	stopfollow
	special RestartMapMusic
	turnobject PLAYER, UP
	applymovement CHERRYGROVECITY_GRAMPS, GuideGentMovement6
	playsound SFX_ENTER_DOOR
	disappear CHERRYGROVECITY_GRAMPS
	clearevent EVENT_GUIDE_GENT_VISIBLE_IN_CHERRYGROVE
	waitsfx
	end

.JumpstdReceiveItem:
	jumpstd ReceiveItemScript
	end

.mapcardname
	db "マップカード@"

.No:
	writetext GuideGentNoText
	waitbutton
	closetext
	end

CherrygroveRivalSceneSouth:
	moveobject CHERRYGROVECITY_RIVAL, 39, 7
	moveobject CHERRYGROVECITY_ETHAN, 38, 8
	sjump CherrygroveRivalSceneCommon

CherrygroveRivalSceneNorth:
	moveobject CHERRYGROVECITY_ETHAN, 38, 7
CherrygroveRivalSceneCommon:
	turnobject PLAYER, RIGHT
	showemote EMOTE_SHOCK, PLAYER, 15
	special FadeOutMusic
	pause 15
	appear CHERRYGROVECITY_RIVAL
	applymovement CHERRYGROVECITY_RIVAL, CherrygroveCity_RivalWalksToYou
	turnobject PLAYER, RIGHT
	playmusic MUSIC_RIVAL_ENCOUNTER
	opentext
	writetext CherrygroveRivalText_Seen
	waitbutton
	closetext
	checkevent EVENT_GOT_TOTODILE_FROM_ELM
	iftrue .Totodile
	checkevent EVENT_GOT_CHIKORITA_FROM_ELM
	iftrue .Chikorita
	winlosstext RivalCherrygroveWinText, RivalCherrygroveLossText
	setlasttalked CHERRYGROVECITY_RIVAL
	loadtrainer RIVAL1, RIVAL1_1_CHIKORITA
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .AfterVictorious

.Totodile:
	winlosstext RivalCherrygroveWinText, RivalCherrygroveLossText
	setlasttalked CHERRYGROVECITY_RIVAL
	loadtrainer RIVAL1, RIVAL1_1_CYNDAQUIL
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .AfterVictorious

.Chikorita:
	winlosstext RivalCherrygroveWinText, RivalCherrygroveLossText
	setlasttalked CHERRYGROVECITY_RIVAL
	loadtrainer RIVAL1, RIVAL1_1_TOTODILE
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
.AfterVictorious:
	playmusic MUSIC_RIVAL_AFTER
	opentext
	writetext CherrygroveRivalText_YouWon
	waitbutton
	closetext
.FinishRival:
	playsound SFX_TACKLE
	applymovement PLAYER, CherrygroveCity_RivalPushesYouOutOfTheWay
	turnobject PLAYER, LEFT
	applymovement CHERRYGROVECITY_RIVAL, CherrygroveCity_RivalExitsStageLeft
	disappear CHERRYGROVECITY_RIVAL
	; Ethan (響) immediate follow-up battle (no heal between)
	turnobject PLAYER, RIGHT
	appear CHERRYGROVECITY_ETHAN
	applymovement CHERRYGROVECITY_ETHAN, CherrygroveCity_EthanWalksToYou
	playmusic MUSIC_RIVAL_ENCOUNTER
	opentext
	writetext CherrygroveEthanBeforeText
	waitbutton
	closetext
	checkevent EVENT_GOT_TOTODILE_FROM_ELM
	iftrue .EthanTotodile
	checkevent EVENT_GOT_CHIKORITA_FROM_ELM
	iftrue .EthanChikorita
	winlosstext CherrygroveEthanWinText, CherrygroveEthanLossText
	setlasttalked CHERRYGROVECITY_ETHAN
	loadtrainer CAL, ETHAN_1_TOTODILE
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .EthanWon

.EthanTotodile:
	winlosstext CherrygroveEthanWinText, CherrygroveEthanLossText
	setlasttalked CHERRYGROVECITY_ETHAN
	loadtrainer CAL, ETHAN_1_CHIKORITA
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .EthanWon

.EthanChikorita:
	winlosstext CherrygroveEthanWinText, CherrygroveEthanLossText
	setlasttalked CHERRYGROVECITY_ETHAN
	loadtrainer CAL, ETHAN_1_CYNDAQUIL
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
.EthanWon:
	playmusic MUSIC_RIVAL_AFTER
	opentext
	writetext CherrygroveEthanAfterWinText
	waitbutton
	closetext
	applymovement CHERRYGROVECITY_ETHAN, CherrygroveCity_EthanExits
	disappear CHERRYGROVECITY_ETHAN
	setscene SCENE_CHERRYGROVECITY_NOOP
	playmapmusic
	end

CherrygroveTeacherScript:
	faceplayer
	opentext
	checkflag ENGINE_MAP_CARD
	iftrue .HaveMapCard
	writetext CherrygroveTeacherText_NoMapCard
	waitbutton
	closetext
	end

.HaveMapCard:
	writetext CherrygroveTeacherText_HaveMapCard
	waitbutton
	closetext
	end

CherrygroveYoungsterScript:
	faceplayer
	opentext
	checkflag ENGINE_POKEDEX
	iftrue .HavePokedex
	writetext CherrygroveYoungsterText_NoPokedex
	waitbutton
	closetext
	end

.HavePokedex:
	writetext CherrygroveYoungsterText_HavePokedex
	waitbutton
	closetext
	end

MysticWaterGuy:
	faceplayer
	opentext
	checkevent EVENT_GOT_MYSTIC_WATER_IN_CHERRYGROVE
	iftrue .After
	writetext MysticWaterGuyTextBefore
	promptbutton
	verbosegiveitem MYSTIC_WATER
	iffalse .Exit
	setevent EVENT_GOT_MYSTIC_WATER_IN_CHERRYGROVE
.After:
	writetext MysticWaterGuyTextAfter
	waitbutton
.Exit:
	closetext
	end

CherrygroveCitySign:
	jumptext CherrygroveCitySignText

GuideGentsHouseSign:
	jumptext GuideGentsHouseSignText

CherrygroveCityPokecenterSign:
	jumpstd PokecenterSignScript

CherrygroveCityMartSign:
	jumpstd MartSignScript

GuideGentMovement1:
	step LEFT
	step LEFT
	step UP
	step LEFT
	turn_head UP
	step_end

GuideGentMovement2:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	turn_head UP
	step_end

GuideGentMovement3:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	turn_head UP
	step_end

GuideGentMovement4:
	step LEFT
	step LEFT
	step LEFT
	step DOWN
	step LEFT
	step LEFT
	step LEFT
	step DOWN
	turn_head LEFT
	step_end

GuideGentMovement5:
	step DOWN
	step DOWN
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step DOWN
	step DOWN
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	turn_head UP
	step_end

GuideGentMovement6:
	step UP
	step UP
	step_end

CherrygroveCity_RivalWalksToYou:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step_end

CherrygroveCity_RivalPushesYouOutOfTheWay:
	big_step DOWN
	turn_head UP
	step_end

CherrygroveCity_UnusedMovementData: ; unreferenced
	step LEFT
	turn_head DOWN
	step_end

CherrygroveCity_RivalExitsStageLeft:
	big_step LEFT
	big_step LEFT
	big_step LEFT
	big_step LEFT
	big_step UP
	big_step UP
	big_step LEFT
	big_step LEFT
	step_end

CherrygroveCity_EthanWalksToYou:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step_end

CherrygroveCity_EthanExits:
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step_end

GuideGentIntroText:
	text "きみ、しんじんの"
	line "トレーナー だな？"
	cont "みれば わかるぞ！"
	para "大事ょうぶ！"
	line "だれだって 最初は"
	cont "しんじん なのだ！"
	para "よかったら、"
	line "わしが いろいろ"
	cont "教えて やろう。"
	done

GuideGentTourText1:
	text "よし、それでは"
	line "ついて おいで！"
	done

GuideGentPokecenterText:
	text "ポケモンセンター"
	line "だ。"
	cont "すぐに ポケモンを"
	cont "なおして"
	cont "くれるぞ。"
	para "よく 使うから"
	line "おぼえて おくと"
	cont "べんり じゃ。"
	done

GuideGentMartText:
	text "ここは"
	line "フレンドリィショッ"
	cont "プ。"
	para "モンスターボールや"
	line "べんりな 道具を"
	cont "うって いる"
	cont "おみせ だよ。"
	done

GuideGentRoute30Text:
	text "この さきは"
	line "30ばん 道路だ。"
	para "トレーナーたちが"
	line "じまんの"
	cont "ポケモンで"
	cont "勝負 してくるぞ。"
	done

GuideGentSeaText:
	text "みれば わかるとお"
	line "り"
	cont "ここは うみだ。"
	para "みずの なかにしか"
	line "いないポケモンもい"
	cont "る。"
	done

GuideGentGiftText:
	text "ここが…"
	para "わしの いえだ！"
	line "つきあってありがと"
	cont "う。"
	para "おれいを"
	line "あげよう。"
	done

GotMapCardText:
	text "<PLAYER>の ポケギ"
	line "アに"
	cont "マップカードが"
	cont "はいった！"
	done

GuideGentPokegearText:
	text "ポケギアは"
	line "カードが"
	cont "ふえるほど"
	cont "べんりに なるぞ。"
	para "よい たびを！"
	done

GuideGentNoText:
	text "おお…"
	line "しゅみ なんだがな"
	cont "…"
	para "まあ きたくなった"
	line "ら"
	cont "いつでも"
	cont "きてくれ。"
	done

CherrygroveRivalText_Seen:
	text "<……> <……> <……>"
	para "研究所で"
	line "ポケモン"
	cont "もらったのか"
	para "もったいない。"
	line "おまえみたいな弱い"
	cont "や"
	para "<……> <……> <……>"
	para "わからん のか？"
	line "？"
	para "ふん、おれだって"
	line "強いポケモンもって"
	cont "る"
	para "みせて やるよ！"
	done

RivalCherrygroveWinText:
	text "ふん。"
	line "かって うれしいか"
	cont "？"
	done

CherrygroveRivalText_YouLost:
	text "<……> <……> <……>"
	para "おれのなは ？？？"
	line "。"
	para "世界で 一番"
	line "強い トレーナーに"
	cont "なって やる。"
	done

RivalCherrygroveLossText:
	text "ふん。"
	line "時間の むだだ。"
	done

CherrygroveRivalText_YouWon:
	text "<……> <……> <……>"
	para "おれのなは ？？？"
	line "。"
	para "世界で 一番"
	line "強い トレーナーに"
	cont "なって やる。"
	done

CherrygroveEthanBeforeText:
	text "ヒビキ「<PLAYER>！"
	line "さっきの ひと"
	cont "だれ？"
	para "でも ここに"
	line "いるなら"
	cont "ついでに ぼくとも"
	cont "勝負 しようよ！"
	done

CherrygroveEthanWinText:
	text "ヒビキ「2れんせん"
	line "でも"
	cont "やっぱり"
	cont "強いなぁ…"
	done

CherrygroveEthanLossText:
	text "ヒビキ「やった！"
	line "リズムを"
	cont "つかんだよ！"
	done

CherrygroveEthanAfterWinText:
	text "ヒビキ「さすがだ！"
	line "ピカチュウも新しい"
	cont "仲間も てごわいな"
	cont "…"
	para "ぼくも きたえるか"
	line "ら"
	cont "つぎに あうときは"
	cont "もっと つよくなる"
	cont "よ！"
	done

CherrygroveEthanAfterLossText:
	text "ヒビキ「へへ、"
	line "さっきの"
	cont "あとで ずるいかも"
	cont "しれないけどかちは"
	cont "かち"
	para "おたがい"
	line "つよくなって"
	cont "また 勝負 しよう！"
	done

CherrygroveTeacherText_NoMapCard:
	text "ポケモンセンターの"
	line "となりの"
	cont "おじいさんに"
	cont "はなした かい？"
	para "ポケギアに"
	line "ジョウトの"
	cont "マップを いれて"
	cont "くれる よ。"
	done

CherrygroveTeacherText_HaveMapCard:
	text "ポケモンといっしょ"
	line "なら"
	cont "どこでも"
	cont "楽しいよ。"
	done

CherrygroveYoungsterText_NoPokedex:
	text "ポケモンじいさんの"
	line "いえ"
	cont "は もっと"
	cont "さきだよ。"
	done

CherrygroveYoungsterText_HavePokedex:
	text "みちの トレーナー"
	line "と"
	cont "勝負 したんだ。"
	para "ぼくの ポケモン"
	line "ボロボロに"
	cont "まけたよ！"
	para "ポケモンセンターへ"
	line "いかなきゃ なあ。"
	done

MysticWaterGuyTextBefore:
	text "つかまえた"
	line "ポケモンが"
	cont "道具をもってたんだ"
	cont "。"
	para "たしか"
	line "しんぴのしずく"
	cont "かな。"
	para "ぼくは つかわない"
	line "けど"
	cont "きみ いる？"
	done

MysticWaterGuyTextAfter:
	text "じゃ つりを"
	line "つづける よ。"
	done

CherrygroveCitySignText:
	text "ヨシノシティ"
	para "かわいく かおる"
	line "はなの まち"
	done

GuideGentsHouseSignText:
	text "案内じいさんのいえ"
	done

CherrygroveCity_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 23,  3, CHERRYGROVE_MART, 2
	warp_event 29,  3, CHERRYGROVE_POKECENTER_1F, 1
	warp_event 17,  7, CHERRYGROVE_GYM_SPEECH_HOUSE, 1
	warp_event 25,  9, GUIDE_GENTS_HOUSE, 1
	warp_event 31, 11, CHERRYGROVE_EVOLUTION_SPEECH_HOUSE, 1

	def_coord_events
	coord_event 33,  6, SCENE_CHERRYGROVECITY_MEET_RIVAL, CherrygroveRivalSceneNorth
	coord_event 33,  7, SCENE_CHERRYGROVECITY_MEET_RIVAL, CherrygroveRivalSceneSouth

	def_bg_events
	bg_event 30,  8, BGEVENT_READ, CherrygroveCitySign
	bg_event 23,  9, BGEVENT_READ, GuideGentsHouseSign
	bg_event 24,  3, BGEVENT_READ, CherrygroveCityMartSign
	bg_event 30,  3, BGEVENT_READ, CherrygroveCityPokecenterSign

	def_object_events
	object_event 32,  6, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CherrygroveCityGuideGent, EVENT_GUIDE_GENT_IN_HIS_HOUSE
	object_event 39,  6, SPRITE_RIVAL, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RIVAL_CHERRYGROVE_CITY
	object_event 27, 12, SPRITE_TEACHER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, CherrygroveTeacherScript, -1
	object_event 23,  7, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, CherrygroveYoungsterScript, -1
	object_event  7, 12, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, MysticWaterGuy, -1
	object_event 38,  8, SPRITE_CHRIS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RIVAL_CHERRYGROVE_CITY
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
