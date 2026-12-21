	object_const_def
	const AZALEATOWN_AZALEA_ROCKET1
	const AZALEATOWN_GRAMPS
	const AZALEATOWN_TEACHER
	const AZALEATOWN_YOUNGSTER
	const AZALEATOWN_SLOWPOKE1
	const AZALEATOWN_SLOWPOKE2
	const AZALEATOWN_SLOWPOKE3
	const AZALEATOWN_SLOWPOKE4
	const AZALEATOWN_FRUIT_TREE
	const AZALEATOWN_RIVAL
	const AZALEATOWN_AZALEA_ROCKET3
	const AZALEATOWN_KURT_OUTSIDE
	const AZALEATOWN_ETHAN

AzaleaTown_MapScripts:
	def_scene_scripts
	scene_script AzaleaTownNoop1Scene, SCENE_AZALEATOWN_NOOP
	scene_script AzaleaTownNoop2Scene, SCENE_AZALEATOWN_RIVAL_BATTLE
	scene_script AzaleaTownNoop3Scene, SCENE_AZALEATOWN_KURT_RETURNS_GS_BALL

	def_callbacks
	callback MAPCALLBACK_NEWMAP, AzaleaTownFlypointCallback

AzaleaTownNoop1Scene:
	end

AzaleaTownNoop2Scene:
	end

AzaleaTownNoop3Scene:
	end

AzaleaTownFlypointCallback:
	setflag ENGINE_FLYPOINT_AZALEA
	endcallback

AzaleaTownRivalBattleScene1:
	moveobject AZALEATOWN_RIVAL, 11, 11
	moveobject AZALEATOWN_ETHAN, 10, 10
	turnobject PLAYER, RIGHT
	showemote EMOTE_SHOCK, PLAYER, 15
	special FadeOutMusic
	pause 15
	appear AZALEATOWN_RIVAL
	applymovement AZALEATOWN_RIVAL, AzaleaTownRivalBattleApproachMovement1
	turnobject PLAYER, DOWN
	sjump AzaleaTownRivalBattleScript

AzaleaTownRivalBattleScene2:
	moveobject AZALEATOWN_ETHAN, 10, 11
	turnobject PLAYER, RIGHT
	showemote EMOTE_SHOCK, PLAYER, 15
	special FadeOutMusic
	pause 15
	appear AZALEATOWN_RIVAL
	applymovement AZALEATOWN_RIVAL, AzaleaTownRivalBattleApproachMovement2
	turnobject PLAYER, UP
AzaleaTownRivalBattleScript:
	playmusic MUSIC_RIVAL_ENCOUNTER
	opentext
	writetext AzaleaTownRivalBeforeText
	waitbutton
	closetext
	setevent EVENT_RIVAL_AZALEA_TOWN
	checkevent EVENT_GOT_TOTODILE_FROM_ELM
	iftrue .Totodile
	checkevent EVENT_GOT_CHIKORITA_FROM_ELM
	iftrue .Chikorita
	winlosstext AzaleaTownRivalWinText, AzaleaTownRivalLossText
	setlasttalked AZALEATOWN_RIVAL
	loadtrainer RIVAL1, RIVAL1_2_CHIKORITA
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .AfterBattle

.Totodile:
	winlosstext AzaleaTownRivalWinText, AzaleaTownRivalLossText
	setlasttalked AZALEATOWN_RIVAL
	loadtrainer RIVAL1, RIVAL1_2_CYNDAQUIL
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .AfterBattle

.Chikorita:
	winlosstext AzaleaTownRivalWinText, AzaleaTownRivalLossText
	setlasttalked AZALEATOWN_RIVAL
	loadtrainer RIVAL1, RIVAL1_2_TOTODILE
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .AfterBattle

.AfterBattle:
	playmusic MUSIC_RIVAL_AFTER
	opentext
	writetext AzaleaTownRivalAfterText
	waitbutton
	closetext
	turnobject PLAYER, LEFT
	applymovement AZALEATOWN_RIVAL, AzaleaTownRivalBattleExitMovement
	playsound SFX_EXIT_BUILDING
	disappear AZALEATOWN_RIVAL
	waitsfx
	; Ethan (響) immediate follow-up battle (no heal between)
	turnobject PLAYER, RIGHT
	appear AZALEATOWN_ETHAN
	applymovement AZALEATOWN_ETHAN, AzaleaTownEthanApproachMovement
	playmusic MUSIC_RIVAL_ENCOUNTER
	opentext
	writetext AzaleaTownEthanBeforeText
	waitbutton
	closetext
	checkevent EVENT_GOT_TOTODILE_FROM_ELM
	iftrue .EthanTotodile
	checkevent EVENT_GOT_CHIKORITA_FROM_ELM
	iftrue .EthanChikorita
	winlosstext AzaleaTownEthanWinText, AzaleaTownEthanLossText
	setlasttalked AZALEATOWN_ETHAN
	loadtrainer CAL, ETHAN_2_TOTODILE
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .EthanAfter

.EthanTotodile:
	winlosstext AzaleaTownEthanWinText, AzaleaTownEthanLossText
	setlasttalked AZALEATOWN_ETHAN
	loadtrainer CAL, ETHAN_2_CHIKORITA
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .EthanAfter

.EthanChikorita:
	winlosstext AzaleaTownEthanWinText, AzaleaTownEthanLossText
	setlasttalked AZALEATOWN_ETHAN
	loadtrainer CAL, ETHAN_2_CYNDAQUIL
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
.EthanAfter:
	playmusic MUSIC_RIVAL_AFTER
	opentext
	writetext AzaleaTownEthanAfterText
	waitbutton
	closetext
	applymovement AZALEATOWN_ETHAN, AzaleaTownEthanExitMovement
	disappear AZALEATOWN_ETHAN
	setscene SCENE_AZALEATOWN_NOOP
	playmapmusic
	end

AzaleaTownRocket1Script:
	jumptextfaceplayer AzaleaTownRocket1Text

AzaleaTownRocket2Script:
	jumptextfaceplayer AzaleaTownRocket2Text

AzaleaTownGrampsScript:
	faceplayer
	opentext
	checkevent EVENT_CLEARED_SLOWPOKE_WELL
	iftrue .ClearedWell
	writetext AzaleaTownGrampsTextBefore
	waitbutton
	closetext
	end

.ClearedWell:
	writetext AzaleaTownGrampsTextAfter
	waitbutton
	closetext
	end

AzaleaTownTeacherScript:
	jumptextfaceplayer AzaleaTownTeacherText

AzaleaTownYoungsterScript:
	jumptextfaceplayer AzaleaTownYoungsterText

AzaleaTownSlowpokeScript:
	opentext
	writetext AzaleaTownSlowpokeText1
	pause 60
	writetext AzaleaTownSlowpokeText2
	cry SLOWPOKE
	waitbutton
	closetext
	end

UnusedWoosterScript: ; unreferenced
	faceplayer
	opentext
	writetext WoosterText
	cry QUAGSIRE
	waitbutton
	closetext
	end

AzaleaTownCelebiScene:
	applymovement PLAYER, AzaleaTownPlayerLeavesKurtsHouseMovement
	opentext
	writetext AzaleaTownKurtText1
	promptbutton
	turnobject AZALEATOWN_KURT_OUTSIDE, RIGHT
	writetext AzaleaTownKurtText2
	promptbutton
	writetext AzaleaTownKurtText3
	waitbutton
	verbosegiveitem GS_BALL
	turnobject AZALEATOWN_KURT_OUTSIDE, LEFT
	setflag ENGINE_FOREST_IS_RESTLESS
	clearevent EVENT_ILEX_FOREST_LASS
	setevent EVENT_ROUTE_34_ILEX_FOREST_GATE_LASS
	setscene SCENE_AZALEATOWN_NOOP
	closetext
	end

AzaleaTownKurtScript:
	faceplayer
	opentext
	writetext AzaleaTownKurtText3
	waitbutton
	turnobject AZALEATOWN_KURT_OUTSIDE, LEFT
	closetext
	end

AzaleaTownSign:
	jumptext AzaleaTownSignText

KurtsHouseSign:
	jumptext KurtsHouseSignText

AzaleaGymSign:
	jumptext AzaleaGymSignText

SlowpokeWellSign:
	jumptext SlowpokeWellSignText

CharcoalKilnSign:
	jumptext CharcoalKilnSignText

AzaleaTownIlextForestSign:
	jumptext AzaleaTownIlexForestSignText

AzaleaTownPokecenterSign:
	jumpstd PokecenterSignScript

AzaleaTownMartSign:
	jumpstd MartSignScript

WhiteApricornTree:
	fruittree FRUITTREE_AZALEA_TOWN

AzaleaTownHiddenFullHeal:
	hiddenitem FULL_HEAL, EVENT_AZALEA_TOWN_HIDDEN_FULL_HEAL

AzaleaTownRivalBattleApproachMovement1:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	turn_head UP
	step_end

AzaleaTownRivalBattleApproachMovement2:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	turn_head DOWN
	step_end

AzaleaTownRivalBattleExitMovement:
	step LEFT
	step LEFT
	step LEFT
	step_end

AzaleaTownEthanApproachMovement:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step_end

AzaleaTownEthanExitMovement:
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step_end

AzaleaTownPlayerLeavesKurtsHouseMovement:
	step LEFT
	step LEFT
	step UP
	turn_head LEFT
	step_end

AzaleaTownRivalBeforeText:
	text "……おまえに聞く。"
	para "ロケットだんが"
	line "ふっ勝つしたっての"
	cont "は"
	para "本当か？"
	line "なんだと？"
	cont "たおした？"
	cont "ハッ！ウソをつくな"
	cont "。"
	para "ほんきでいってるの"
	line "か？"
	cont "ならおまえの"
	cont "うでをみてやろう。"
	done

AzaleaTownRivalWinText:
	text "……フン！"
	line "やくたたずのポケモ"
	cont "ンめ"
	para "いいか、おまえは"
	line "おれのポケモンが"
	cont "よわかっただけだ。"
	done

AzaleaTownRivalAfterText:
	text "おれは弱いやつが"
	para "だいきらいだ。"
	line "ポケモンでも"
	cont "トレーナーでもな。"
	para "おれはつよくなって"
	line "弱いやつをぜんぶ"
	cont "けしさってやる。"
	para "ロケットだんもそう"
	line "だ。"
	para "むれているときは"
	line "えらそうにしている"
	cont "が"
	para "一人になったとたん"
	line "よわっちくなる。"
	para "どいつもこいつも"
	para "じゃまだ、どけ！"
	line "おまえみたいな"
	cont "弱いやつはじゃまだ"
	cont "。"
	done

AzaleaTownRivalLossText:
	text "……フン！"
	line "やっぱりウソか。"
	done

AzaleaTownEthanBeforeText:
	text "ヒビキ:<PLAYER>！"
	line "こんどはピカチュウ"
	cont "だけ"
	cont "じゃかたせないぞ！"
	para "32ばん道路で"
	line "電気がきかないウパ"
	cont "ー"
	cont "をつかまえたんだ！"
	para "たたかったばかりだ"
	line "が"
	cont "勝負だ！"
	done

AzaleaTownEthanWinText:
	text "ヒビキ:くそっ……"
	line "ウパーでもダメか！"
	done

AzaleaTownEthanLossText:
	text "ヒビキ:やったあ！"
	line "とっくんのせいかだ"
	cont "！"
	done

AzaleaTownEthanAfterText:
	text "ヒビキ:さすがだな"
	line "、"
	cont "チャンピオンには"
	para "まだかなわないや。"
	line "もっときたえてくる"
	cont "よ！"
	done

AzaleaTownRocket1Text:
	text "なかはあぶないから"
	line "みはってるんだ。"
	para "しんせつなやつ"
	line "だろう？"
	done

AzaleaTownRocket2Text:
	text "おいしいシッポって"
	line "しってるか？"
	cont "うまいぞ！"
	para "いいことを教えて"
	line "やっただろ？"
	done

AzaleaTownGrampsTextBefore:
	text "まちのヤドンたちが"
	line "いなくなったんだ…"
	cont "…"
	para "シッポがどこかで"
	line "うられているという"
	cont "うわさがあるんだ。"
	done

AzaleaTownGrampsTextAfter:
	text "ヤドンがもどってき"
	line "た。"
	para "どこかでさぼって"
	line "いただけなのかも"
	cont "しれないね。"
	done

AzaleaTownTeacherText:
	text "ガンテツにボールを"
	line "つくってもらいに"
	para "きたのかい？"
	line "そういう人がおおい"
	cont "よ"
	done

AzaleaTownYoungsterText:
	text "ヒワダをぬけると"
	line "ウバメのもりだ。"
	para "でもほそいきが"
	line "じゃましていて"
	cont "とおれないんだ。"
	para "すみやのおじさんの"
	line "ポケモンがいあいぎ"
	cont "りで"
	cont "きってくれるよ。"
	done

AzaleaTownSlowpokeText1:
	text "ヤドン:……"
	para "<……> <……> <……>"
	done

AzaleaTownSlowpokeText2:
	text "<……><……>あくび？"
	done

WoosterText:
	text "ウパー:グヨ……"
	done

AzaleaTownKurtText1:
	text "ウバメのもりが"
	line "さわがしいんだ！"
	para "いったいなにが"
	line "おこったんだろう？"
	done

AzaleaTownKurtText2:
	text "<PLAYER>、"
	line "ジーエスボールをか"
	cont "えすよ！"
	done

AzaleaTownKurtText3:
	text "ウバメのもりが"
	line "どうしてさわがしい"
	cont "のか"
	cont "みてきてくれないか"
	cont "？"
	done

AzaleaTownSignText:
	text "ヒワダタウン"
	para "人とポケモンが"
	line "しあわせに暮らす"
	cont "まち"
	done

KurtsHouseSignText:
	text "ガンテツのいえ"
	done

AzaleaGymSignText:
	text "ヒワダタウン"
	line "ポケモンジム"
	para "リーダー:ツクシ"
	para "歩くむしポケモン"
	line "だいひゃっか"
	done

SlowpokeWellSignText:
	text "ヤドンのいど"
	para "またのなをあまごい"
	line "いど"
	para "ヤドンがあくびをす"
	line "ると"
	cont "あめがふるという"
	cont "いいつたえがある。"
	para "記録では"
	line "400ねんまえに"
	cont "ヤドンのあくびで"
	cont "ひでりがおわった。"
	done

CharcoalKilnSignText:
	text "すみやきごや"
	done

AzaleaTownIlexForestSignText:
	text "ウバメのもり"
	para "ゲートからどうぞ。"
	done

AzaleaTown_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 15,  9, AZALEA_POKECENTER_1F, 1
	warp_event 21, 13, CHARCOAL_KILN, 1
	warp_event 21,  5, AZALEA_MART, 2
	warp_event  9,  5, KURTS_HOUSE, 1
	warp_event 10, 15, AZALEA_GYM, 1
	warp_event 31,  7, SLOWPOKE_WELL_B1F, 1
	warp_event  2, 10, ILEX_FOREST_AZALEA_GATE, 3
	warp_event  2, 11, ILEX_FOREST_AZALEA_GATE, 4

	def_coord_events
	coord_event  5, 10, SCENE_AZALEATOWN_RIVAL_BATTLE, AzaleaTownRivalBattleScene1
	coord_event  5, 11, SCENE_AZALEATOWN_RIVAL_BATTLE, AzaleaTownRivalBattleScene2
	coord_event  9,  6, SCENE_AZALEATOWN_KURT_RETURNS_GS_BALL, AzaleaTownCelebiScene

	def_bg_events
	bg_event 19,  9, BGEVENT_READ, AzaleaTownSign
	bg_event 10,  9, BGEVENT_READ, KurtsHouseSign
	bg_event 14, 15, BGEVENT_READ, AzaleaGymSign
	bg_event 29,  7, BGEVENT_READ, SlowpokeWellSign
	bg_event 19, 13, BGEVENT_READ, CharcoalKilnSign
	bg_event 16,  9, BGEVENT_READ, AzaleaTownPokecenterSign
	bg_event 22,  5, BGEVENT_READ, AzaleaTownMartSign
	bg_event  3,  9, BGEVENT_READ, AzaleaTownIlextForestSign
	bg_event 31,  6, BGEVENT_ITEM, AzaleaTownHiddenFullHeal

	def_object_events
	object_event 31,  9, SPRITE_AZALEA_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, AzaleaTownRocket1Script, EVENT_AZALEA_TOWN_SLOWPOKETAIL_ROCKET
	object_event 21,  9, SPRITE_GRAMPS, SPRITEMOVEDATA_WANDER, 1, 2, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, AzaleaTownGrampsScript, -1
	object_event 15, 13, SPRITE_TEACHER, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 2, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, AzaleaTownTeacherScript, -1
	object_event  7,  9, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, AzaleaTownYoungsterScript, -1
	object_event  8, 17, SPRITE_SLOWPOKE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, AzaleaTownSlowpokeScript, EVENT_AZALEA_TOWN_SLOWPOKES
	object_event 18,  9, SPRITE_SLOWPOKE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, AzaleaTownSlowpokeScript, EVENT_AZALEA_TOWN_SLOWPOKES
	object_event 29,  9, SPRITE_SLOWPOKE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, AzaleaTownSlowpokeScript, EVENT_AZALEA_TOWN_SLOWPOKES
	object_event 15, 15, SPRITE_SLOWPOKE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, AzaleaTownSlowpokeScript, EVENT_AZALEA_TOWN_SLOWPOKES
	object_event  8,  2, SPRITE_FRUIT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, WhiteApricornTree, -1
	object_event 11, 10, SPRITE_AZALEA_ROCKET, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RIVAL_AZALEA_TOWN
	object_event 10, 16, SPRITE_AZALEA_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, AzaleaTownRocket2Script, EVENT_SLOWPOKE_WELL_ROCKETS
	object_event  6,  5, SPRITE_KURT_OUTSIDE, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, AzaleaTownKurtScript, EVENT_AZALEA_TOWN_KURT
	object_event 10, 10, SPRITE_CHRIS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RIVAL_AZALEA_TOWN
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
