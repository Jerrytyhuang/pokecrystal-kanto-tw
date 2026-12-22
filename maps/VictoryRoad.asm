	object_const_def
	const VICTORYROAD_RIVAL
	const VICTORYROAD_POKE_BALL1
	const VICTORYROAD_POKE_BALL2
	const VICTORYROAD_POKE_BALL3
	const VICTORYROAD_POKE_BALL4
	const VICTORYROAD_POKE_BALL5
	const VICTORYROAD_ETHAN

VictoryRoad_MapScripts:
	def_scene_scripts
	scene_script VictoryRoadNoop1Scene, SCENE_VICTORYROAD_RIVAL_BATTLE
	scene_script VictoryRoadNoop2Scene, SCENE_VICTORYROAD_NOOP

	def_callbacks

VictoryRoadNoop1Scene:
	end

VictoryRoadNoop2Scene:
	end

VictoryRoadRivalLeft:
	moveobject VICTORYROAD_RIVAL, 18, 11
	turnobject PLAYER, DOWN
	showemote EMOTE_SHOCK, PLAYER, 15
	special FadeOutMusic
	pause 15
	appear VICTORYROAD_RIVAL
	applymovement VICTORYROAD_RIVAL, VictoryRoadRivalBattleApproachMovement1
	scall VictoryRoadRivalNext
	applymovement VICTORYROAD_RIVAL, VictoryRoadRivalBattleExitMovement1
	disappear VICTORYROAD_RIVAL
	; Ethan (響) immediate follow-up battle (no heal between)
	moveobject VICTORYROAD_ETHAN, 18, 11
	turnobject PLAYER, DOWN
	appear VICTORYROAD_ETHAN
	applymovement VICTORYROAD_ETHAN, VictoryRoadRivalBattleApproachMovement1
	scall VictoryRoadEthanNext
	applymovement VICTORYROAD_ETHAN, VictoryRoadRivalBattleExitMovement1
	disappear VICTORYROAD_ETHAN
	setscene SCENE_VICTORYROAD_NOOP
	playmapmusic
	end

VictoryRoadRivalRight:
	turnobject PLAYER, DOWN
	showemote EMOTE_SHOCK, PLAYER, 15
	special FadeOutMusic
	pause 15
	appear VICTORYROAD_RIVAL
	applymovement VICTORYROAD_RIVAL, VictoryRoadRivalBattleApproachMovement2
	scall VictoryRoadRivalNext
	applymovement VICTORYROAD_RIVAL, VictoryRoadRivalBattleExitMovement2
	disappear VICTORYROAD_RIVAL
	; Ethan (響) immediate follow-up battle (no heal between)
	turnobject PLAYER, DOWN
	appear VICTORYROAD_ETHAN
	applymovement VICTORYROAD_ETHAN, VictoryRoadRivalBattleApproachMovement2
	scall VictoryRoadEthanNext
	applymovement VICTORYROAD_ETHAN, VictoryRoadRivalBattleExitMovement2
	disappear VICTORYROAD_ETHAN
	setscene SCENE_VICTORYROAD_NOOP
	playmapmusic
	end

VictoryRoadRivalNext:
	turnobject PLAYER, DOWN
	playmusic MUSIC_RIVAL_ENCOUNTER
	opentext
	writetext VictoryRoadRivalBeforeText
	waitbutton
	closetext
	setevent EVENT_RIVAL_VICTORY_ROAD
	checkevent EVENT_GOT_TOTODILE_FROM_ELM
	iftrue .GotTotodile
	checkevent EVENT_GOT_CHIKORITA_FROM_ELM
	iftrue .GotChikorita
	winlosstext VictoryRoadRivalDefeatText, VictoryRoadRivalVictoryText
	setlasttalked VICTORYROAD_RIVAL
	loadtrainer RIVAL1, RIVAL1_5_CHIKORITA
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .AfterBattle

.GotTotodile:
	winlosstext VictoryRoadRivalDefeatText, VictoryRoadRivalVictoryText
	setlasttalked VICTORYROAD_RIVAL
	loadtrainer RIVAL1, RIVAL1_5_CYNDAQUIL
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .AfterBattle

.GotChikorita:
	winlosstext VictoryRoadRivalDefeatText, VictoryRoadRivalVictoryText
	setlasttalked VICTORYROAD_RIVAL
	loadtrainer RIVAL1, RIVAL1_5_TOTODILE
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .AfterBattle

.AfterBattle:
	playmusic MUSIC_RIVAL_AFTER
	opentext
	writetext VictoryRoadRivalAfterText
	waitbutton
	closetext
	end

VictoryRoadEthanNext:
	turnobject PLAYER, DOWN
	playmusic MUSIC_RIVAL_ENCOUNTER
	opentext
	writetext VictoryRoadEthanBeforeText
	waitbutton
	closetext
	checkevent EVENT_GOT_TOTODILE_FROM_ELM
	iftrue .GotTotodile
	checkevent EVENT_GOT_CHIKORITA_FROM_ELM
	iftrue .GotChikorita
	winlosstext VictoryRoadEthanDefeatText, VictoryRoadEthanVictoryText
	setlasttalked VICTORYROAD_ETHAN
	loadtrainer CAL, ETHAN_5_TOTODILE
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .AfterBattle

.GotTotodile:
	winlosstext VictoryRoadEthanDefeatText, VictoryRoadEthanVictoryText
	setlasttalked VICTORYROAD_ETHAN
	loadtrainer CAL, ETHAN_5_CHIKORITA
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump .AfterBattle

.GotChikorita:
	winlosstext VictoryRoadEthanDefeatText, VictoryRoadEthanVictoryText
	setlasttalked VICTORYROAD_ETHAN
	loadtrainer CAL, ETHAN_5_CYNDAQUIL
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
.AfterBattle:
	playmusic MUSIC_RIVAL_AFTER
	opentext
	writetext VictoryRoadEthanAfterText
	waitbutton
	closetext
	end

VictoryRoadTMEarthquake:
	itemball TM_EARTHQUAKE

VictoryRoadMaxRevive:
	itemball MAX_REVIVE

VictoryRoadFullRestore:
	itemball FULL_RESTORE

VictoryRoadFullHeal:
	itemball FULL_HEAL

VictoryRoadHPUp:
	itemball HP_UP

VictoryRoadHiddenMaxPotion:
	hiddenitem MAX_POTION, EVENT_VICTORY_ROAD_HIDDEN_MAX_POTION

VictoryRoadHiddenFullHeal:
	hiddenitem FULL_HEAL, EVENT_VICTORY_ROAD_HIDDEN_FULL_HEAL

VictoryRoadRivalBattleApproachMovement1:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step UP
	step UP
	step_end

VictoryRoadRivalBattleApproachMovement2:
	step UP
	step UP
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step UP
	step UP
	step_end

VictoryRoadRivalBattleExitMovement1:
	step DOWN
	step DOWN
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step_end

VictoryRoadRivalBattleExitMovement2:
	step DOWN
	step DOWN
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step DOWN
	step DOWN
	step_end

VictoryRoadEthanBeforeText:
	text "ヒビキ"
	line "「<PLAYER>！"
	cont "リーグのまえにもう"
	cont "ひとつかんもんだ！"
	para "シルバーとおなじで"
	line "きみをこえるために"
	cont "きたえてきたんだ。"
	para "全力の6ひきで"
	line "相手をしてやるぜ！"
	done

VictoryRoadEthanDefeatText:
	text "ヒビキ「やっぱ"
	line "り<……>かてないか！"
	done

VictoryRoadEthanVictoryText:
	text "ヒビキ「や<KOUGEKI>ぜ！"
	line "ついにか<KOUGEKI>ぞ！"
	done

VictoryRoadEthanAfterText:
	text "ヒビキ「12ひきもの"
	line "せいえいをたおすと"
	cont "はさすが<PLAYER>"
	cont "だな！"
	para "セキエイこうげんは"
	line "もうすぐだが"
	cont "んばれ！"
	done

VictoryRoadRivalBeforeText:
	text "まてよ"

	para "<……>今から<POKEMON>"
	line "りーグちょうせ"
	cont "んか？"

	para "<……>ふざけるなよ"
	line "オレよりも弱い"
	cont "くせに"

	para "今までのオレと"
	line "思うなよ！"

	para "最高最強の<POKEMON>"
	line "を手に入れた！"
	cont "オレにはだれもか"
	cont "てないぜ！"

	para "<PLAYER>！オレと"
	line "勝負しろ！"

	para "<PLAYER>！"
	line "勝負しろ！"
	done

VictoryRoadRivalDefeatText:
	text "<……>かてなか<KOUGEKI>"

	para "全力で戦<KOUGEKI>の"
	line "に<……>"

	para "おまえが持<TM>いて"
	line "オレにないもの<……>"

	para "あのドラゴンつか"
	line "いにいわれたことな"
	cont "んとなくわか<KOUGEKI>か"
	cont "もな<……>"
	done

VictoryRoadRivalAfterText:
	text "<……><……><……>"

	para "オレは最強の"
	line "<TRAINER>をあきら"
	cont "めたわけじゃない"

	para "今のオレがかてない"
	line "理由きっとみつけだ"
	cont "して強くなるそして"
	cont "おまえにいどむ"

	para "そのときはもてるち"
	line "からすべてだしてま"
	cont "かしてやるさ"

	para "<……>フン！せいぜい"
	line "がんばるがいいさ"
	done

VictoryRoadRivalVictoryText:
	text "<……>フン！"

	para "やっぱりだいじなの"
	line "は強さほかには"
	cont "なんにもいらないさ"

	para "ほかにはなにも"
	line "いらない。"
	done

VictoryRoad_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  9, 67, VICTORY_ROAD_GATE, 5
	warp_event  1, 49, VICTORY_ROAD, 3
	warp_event  1, 35, VICTORY_ROAD, 2
	warp_event 13, 31, VICTORY_ROAD, 5
	warp_event 13, 17, VICTORY_ROAD, 4
	warp_event 17, 33, VICTORY_ROAD, 7
	warp_event 17, 19, VICTORY_ROAD, 6
	warp_event  0, 11, VICTORY_ROAD, 9
	warp_event  0, 27, VICTORY_ROAD, 8
	warp_event 13,  5, ROUTE_23, 3

	def_coord_events
	coord_event 12,  8, SCENE_VICTORYROAD_RIVAL_BATTLE, VictoryRoadRivalLeft
	coord_event 13,  8, SCENE_VICTORYROAD_RIVAL_BATTLE, VictoryRoadRivalRight

	def_bg_events
	bg_event  3, 29, BGEVENT_ITEM, VictoryRoadHiddenMaxPotion
	bg_event  3, 65, BGEVENT_ITEM, VictoryRoadHiddenFullHeal

	def_object_events
	object_event 18, 13, SPRITE_RIVAL, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RIVAL_VICTORY_ROAD
	object_event  3, 28, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, VictoryRoadTMEarthquake, EVENT_VICTORY_ROAD_TM_EARTHQUAKE
	object_event 12, 48, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, VictoryRoadMaxRevive, EVENT_VICTORY_ROAD_MAX_REVIVE
	object_event 18, 29, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, VictoryRoadFullRestore, EVENT_VICTORY_ROAD_FULL_RESTORE
	object_event 15, 48, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, VictoryRoadFullHeal, EVENT_VICTORY_ROAD_FULL_HEAL
	object_event  7, 38, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, VictoryRoadHPUp, EVENT_VICTORY_ROAD_HP_UP
	object_event 18, 13, SPRITE_CHRIS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RIVAL_VICTORY_ROAD
