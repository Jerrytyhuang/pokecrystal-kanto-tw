	object_const_def
	const CIANWOODGYM_CHUCK
	const CIANWOODGYM_BLACK_BELT1
	const CIANWOODGYM_BLACK_BELT2
	const CIANWOODGYM_BLACK_BELT3
	const CIANWOODGYM_BLACK_BELT4
	const CIANWOODGYM_BOULDER1
	const CIANWOODGYM_BOULDER2
	const CIANWOODGYM_BOULDER3
	const CIANWOODGYM_BOULDER4

CianwoodGym_MapScripts:
	def_scene_scripts

	def_callbacks

CianwoodGymChuckScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_CHUCK
	iftrue .FightDone
	writetext ChuckIntroText1
	waitbutton
	closetext
	turnobject CIANWOODGYM_CHUCK, RIGHT
	opentext
	writetext ChuckIntroText2
	waitbutton
	closetext
	applymovement CIANWOODGYM_BOULDER1, CianwoodGymMovement_ChuckChucksBoulder
	playsound SFX_STRENGTH
	earthquake 80
	disappear CIANWOODGYM_BOULDER1
	pause 30
	faceplayer
	opentext
	writetext ChuckIntroText3
	waitbutton
	closetext
	winlosstext ChuckLossText, 0
	loadtrainer CHUCK, CHUCK1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_CHUCK
	opentext
	writetext GetStormBadgeText
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_STORMBADGE
	readvar VAR_BADGES
	scall CianwoodGymActivateRockets
.FightDone:
	checkevent EVENT_GOT_TM01_DYNAMICPUNCH
	iftrue .AlreadyGotTM
	setevent EVENT_BEAT_BLACKBELT_YOSHI
	setevent EVENT_BEAT_BLACKBELT_LAO
	setevent EVENT_BEAT_BLACKBELT_NOB
	setevent EVENT_BEAT_BLACKBELT_LUNG
	writetext ChuckExplainBadgeText
	promptbutton
	verbosegiveitem TM_DYNAMICPUNCH
	iffalse .BagFull
	setevent EVENT_GOT_TM01_DYNAMICPUNCH
	writetext ChuckExplainTMText
	waitbutton
	closetext
	end

.AlreadyGotTM:
	writetext ChuckAfterText
	waitbutton
.BagFull:
	closetext
	end

CianwoodGymActivateRockets:
	ifequal 7, .RadioTowerRockets
	ifequal 6, .GoldenrodRockets
	end

.GoldenrodRockets:
	jumpstd GoldenrodRocketsScript

.RadioTowerRockets:
	jumpstd RadioTowerRocketsScript

TrainerBlackbeltYoshi:
	trainer BLACKBELT_T, YOSHI, EVENT_BEAT_BLACKBELT_YOSHI, BlackbeltYoshiSeenText, BlackbeltYoshiBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BlackbeltYoshiAfterText
	waitbutton
	closetext
	end

TrainerBlackbeltLao:
	trainer BLACKBELT_T, LAO, EVENT_BEAT_BLACKBELT_LAO, BlackbeltLaoSeenText, BlackbeltLaoBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BlackbeltLaoAfterText
	waitbutton
	closetext
	end

TrainerBlackbeltNob:
	trainer BLACKBELT_T, NOB, EVENT_BEAT_BLACKBELT_NOB, BlackbeltNobSeenText, BlackbeltNobBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BlackbeltNobAfterText
	waitbutton
	closetext
	end

TrainerBlackbeltLung:
	trainer BLACKBELT_T, LUNG, EVENT_BEAT_BLACKBELT_LUNG, BlackbeltLungSeenText, BlackbeltLungBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BlackbeltLungAfterText
	waitbutton
	closetext
	end

CianwoodGymBoulder:
	jumpstd StrengthBoulderScript

CianwoodGymStatue:
	checkflag ENGINE_STORMBADGE
	iftrue .Beaten
	jumpstd GymStatue1Script
.Beaten:
	gettrainername STRING_BUFFER_4, CHUCK, CHUCK1
	jumpstd GymStatue2Script

CianwoodGymMovement_ChuckChucksBoulder:
	set_sliding
	big_step LEFT
	big_step UP
	fast_jump_step RIGHT
	remove_sliding
	step_end

ChuckIntroText1:
	text "おっしゃ！ここまで"
	line "きたかーっ！いっと"
	cont "くがわしは強いぞ！"

	para "きたえた<POKEMON>は"
	line "いわをくだきホネを"
	cont "もこなみじんに"
	cont "する！"

	para "ちょっとみておれ"

	para "おれの<POKEMON>は"
	line "岩をもくだくぜ！"

	para "見ていろよ！"
	done

ChuckIntroText2:
	text "シジマ「う"
	line "うー<……><……><……>"

	para "どりゃああ！！"
	done

ChuckIntroText3:
	text "どうだ！おじけづい"
	line "たろ！"

	para "なに<POKEMON>と"
	line "はかんけいない？"
	cont "それもそうだ！では"
	cont "勝負といくかあ！"

	para "よし、勝負だ！"
	done

ChuckLossText:
	text "おりょ？わしが"
	line "負けるとは<……>"

	para "こりゃまい<KOUGEKI>！"
	line "よーしっ！この"
	cont "ショックバッジはお"
	cont "まえにふさわしい！"
	done

GetStormBadgeText:
	text "<PLAYER>はシジマ"
	line "からショックバッジ"
	cont "をもら<KOUGEKI>！"
	done

ChuckExplainBadgeText:
	text "ショックバッジが"
	line "あればひとからも"
	cont "ら<KOUGEKI><POKEMON>で"
	cont "もレべル70までなら"
	cont "言うことを聞く"

	para "<POKEMON>のわざで"
	line "空をとべる！"

	para "うむっついでだこい"
	line "つも持<TM>け！"
	done

ChuckExplainTMText:
	text "わざマシン01の"
	line "なかみはばくれつ"
	cont "パンチ！！"

	para "あたるかどうかいち"
	line "かばちかだがあたれ"
	cont "ば絶対にこんらんさ"
	cont "せるほどのいちげき"
	cont "をおみまいするぞ！"
	done

ChuckAfterText:
	text "わはは！わしたの"
	line "しか<KOUGEKI>よ！"

	para "でもまけはまけだか"
	line "らなああしたか"
	cont "ら24時間特訓だ！"

	para "今日からおれは"
	line "1日24時間修行する"
	cont "ぞ"
	done

BlackbeltYoshiSeenText:
	text "わしと<POKEMON>は"
	line "あついゆうじょうで"
	cont "むすばれとる！"
	cont "だれにもやぶること"
	cont "はできんぞ！"

	para "このきずなは絶対に"
	line "くだけやしない！"
	done

BlackbeltYoshiBeatenText:
	text "ほんとかー！？"
	done

BlackbeltYoshiAfterText:
	text "おまえと<POKEMON>も"
	line "なかなか強いむすび"
	cont "つきのようだな！"
	done

BlackbeltLaoSeenText:
	text "おれたちかくと"
	line "うかにこわいもの"
	cont "なんてないぞ！"
	done

BlackbeltLaoBeatenText:
	text "ががーん！"
	done

BlackbeltLaoAfterText:
	text "かくとう<POKEMON>は"
	line "ちょう能力がこわい"
	cont "んだよな"
	done

BlackbeltNobSeenText:
	text "はだかいっかん！"
	line "言葉はいらないこぶ"
	cont "しでかたろう！"
	done

BlackbeltNobBeatenText:
	text "<……><……><……>"
	done

BlackbeltNobAfterText:
	text "負けたら話すことは"
	line "ない！"
	done

BlackbeltLungSeenText:
	text "うなるこぶしでおま"
	line "えの<POKEMON>をこな"
	cont "ごなにしてやろう！"
	done

BlackbeltLungBeatenText:
	text "ここなごなだ<……>"
	done

BlackbeltLungAfterText:
	text "じまんの<POKEMON>が"
	line "負けるなんて"
	cont "プライドこなごなだ"
	cont "な<……>"
	done

CianwoodGym_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 17, CIANWOOD_CITY, 2
	warp_event  5, 17, CIANWOOD_CITY, 2

	def_coord_events

	def_bg_events
	bg_event  3, 15, BGEVENT_READ, CianwoodGymStatue
	bg_event  6, 15, BGEVENT_READ, CianwoodGymStatue

	def_object_events
	object_event  4,  1, SPRITE_CHUCK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, CianwoodGymChuckScript, -1
	object_event  2, 12, SPRITE_BLACK_BELT, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 3, TrainerBlackbeltYoshi, -1
	object_event  7, 12, SPRITE_BLACK_BELT, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 3, TrainerBlackbeltLao, -1
	object_event  3,  9, SPRITE_BLACK_BELT, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 2, TrainerBlackbeltNob, -1
	object_event  5,  5, SPRITE_BLACK_BELT, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 1, TrainerBlackbeltLung, -1
	object_event  5,  1, SPRITE_BOULDER, SPRITEMOVEDATA_STRENGTH_BOULDER, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CianwoodGymBoulder, -1
	object_event  3,  7, SPRITE_BOULDER, SPRITEMOVEDATA_STRENGTH_BOULDER, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CianwoodGymBoulder, -1
	object_event  4,  7, SPRITE_BOULDER, SPRITEMOVEDATA_STRENGTH_BOULDER, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CianwoodGymBoulder, -1
	object_event  5,  7, SPRITE_BOULDER, SPRITEMOVEDATA_STRENGTH_BOULDER, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CianwoodGymBoulder, -1
