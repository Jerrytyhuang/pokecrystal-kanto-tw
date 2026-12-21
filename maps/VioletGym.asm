	object_const_def
	const VIOLETGYM_FALKNER
	const VIOLETGYM_YOUNGSTER1
	const VIOLETGYM_YOUNGSTER2
	const VIOLETGYM_GYM_GUIDE

VioletGym_MapScripts:
	def_scene_scripts

	def_callbacks

VioletGymFalknerScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_FALKNER
	iftrue .FightDone
	writetext FalknerIntroText
	waitbutton
	closetext
	winlosstext FalknerWinLossText, 0
	loadtrainer FALKNER, FALKNER1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_FALKNER
	opentext
	writetext ReceivedZephyrBadgeText
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_ZEPHYRBADGE
	readvar VAR_BADGES
	scall VioletGymActivateRockets
.FightDone:
	checkevent EVENT_GOT_TM31_MUD_SLAP
	iftrue .SpeechAfterTM
	setevent EVENT_BEAT_BIRD_KEEPER_ROD
	setevent EVENT_BEAT_BIRD_KEEPER_ABE
	setmapscene ELMS_LAB, SCENE_ELMSLAB_NOOP
	specialphonecall SPECIALCALL_ASSISTANT
	writetext FalknerZephyrBadgeText
	promptbutton
	verbosegiveitem TM_MUD_SLAP
	iffalse .NoRoomForMudSlap
	setevent EVENT_GOT_TM31_MUD_SLAP
	writetext FalknerTMMudSlapText
	waitbutton
	closetext
	end

.SpeechAfterTM:
	writetext FalknerFightDoneText
	waitbutton
.NoRoomForMudSlap:
	closetext
	end

VioletGymActivateRockets:
	ifequal 7, .RadioTowerRockets
	ifequal 6, .GoldenrodRockets
	end

.GoldenrodRockets:
	jumpstd GoldenrodRocketsScript

.RadioTowerRockets:
	jumpstd RadioTowerRocketsScript

TrainerBirdKeeperRod:
	trainer BIRD_KEEPER, ROD, EVENT_BEAT_BIRD_KEEPER_ROD, BirdKeeperRodSeenText, BirdKeeperRodBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BirdKeeperRodAfterBattleText
	waitbutton
	closetext
	end

TrainerBirdKeeperAbe:
	trainer BIRD_KEEPER, ABE, EVENT_BEAT_BIRD_KEEPER_ABE, BirdKeeperAbeSeenText, BirdKeeperAbeBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BirdKeeperAbeAfterBattleText
	waitbutton
	closetext
	end

VioletGymGuideScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_FALKNER
	iftrue .VioletGymGuideWinScript
	writetext VioletGymGuideText
	waitbutton
	closetext
	end

.VioletGymGuideWinScript:
	writetext VioletGymGuideWinText
	waitbutton
	closetext
	end

VioletGymStatue:
	checkflag ENGINE_ZEPHYRBADGE
	iftrue .Beaten
	jumpstd GymStatue1Script
.Beaten:
	gettrainername STRING_BUFFER_4, FALKNER, FALKNER1
	jumpstd GymStatue2Script

FalknerIntroText:
	text "おれが キキョウ ポケモンジム"
	line "りーダーの ハヤト！"

	para "せけん じゃ"
	line "ひこうタイプの ポケモンなんか"
	cont "でんげきで いちころ<……>"

	para "そう とりポケモンを ばかにする"
	line "おれは それが ゆるせない！"

	para "おおぞらを かれいに まう"
	line "とりポケモンの ほんとうの すごさ"
	cont "おもいしらせて やるよ！"
	done

FalknerWinLossText:
	text "<……>ちくしょう"
	line "とうさんが たいせつに していた"
	cont "ポケモンが<……>"

	para "わかった"
	line "これを もっていけよ！"

	para "ポケモン りーグ こうにん"
	line "ウイングバッジ だ！"
	done

ReceivedZephyrBadgeText:
	text "<PLAYER>は ハヤトから"
	line "ウイングバッジを もらった！"
	done

FalknerZephyrBadgeText:
	text "ウイングバッジを もっていると"
	line "きみの ポケモンの"
	cont "こうげき りょくが アップする！"

	para "あと フラッシュ という"
	line "わざを おぼえている ポケモンは"
	cont "たたかっていない ときでも"
	cont "フラッシュが つかえる！"

	para "それから こいつも もっていけよ"
	done

FalknerTMMudSlapText:
	text "わざマシンを つかえば"
	line "いっしゅんで ポケモンに"
	cont "わざを おしえることが できる！"

	para "ただし つかいすて だから"
	line "よく かんがえて つかわないとな"

	para "ちなみに わざマシン３１の なかには"
	line "どろかけ が はいっている"

	para "あいての めいちゅうりつを さげつつ"
	line "ダメージを あたえる"

	para "つまり こうげきと まもりが"
	line "どうじに できる わざ さ"
	done

FalknerFightDoneText:
	text "このさき いろんな まちに"
	line "ポケモンジムが あるから"
	cont "そこで うでだめしを するといい"

	para "おれは さいきょうの"
	line "とりつかいに なるため"
	cont "ポケモンと おのれを きたえるよ！"
	done

BirdKeeperRodSeenText:
	text "あいことばは どこんじょうっ！！"

	para "ここに あつまった にんげんは"
	line "とりポケモンで さいきょうを めざし"
	cont "あさばん とっくん してる！"

	para "かかって こーいっ！"
	done

BirdKeeperRodBeatenText:
	text "がーん！！"
	done

BirdKeeperRodAfterBattleText:
	text "ハヤトさんの"
	line "じつりょくは ほんもの だ！"

	para "おれに かった ぐらいで"
	line "ちょうしに のるなよ！"
	done

BirdKeeperAbeSeenText:
	text "ハヤトさんに ちょうせん できるか"
	line "たしかめて やるぜ！"
	done

BirdKeeperAbeBeatenText:
	text "ほんとかよー！？"
	done

BirdKeeperAbeAfterBattleText:
	text "トレーナーに なったばかりの"
	line "やつに まけるとは なさけない<……>"
	done

VioletGymGuideText:
	text "おーっす！"
	line "おれは トレーナーじゃないが"
	cont "アドバイスは できるぜ！"

	para "しんじろよ！"
	line "しんじれば"
	cont "チャンピオンだって ゆめ じゃない！"

	para "そうか きいてくれるか！"
	line "いいか！"

	para "くさタイプは ひこうタイプに"
	line "ものすごく あいしょうが わるい"
	cont "ようちゅうい だぜ！"
	done

VioletGymGuideWinText:
	text "ナイス ファイト！"
	line "その ちょうしで いっきに"
	cont " "
	line "ポケモン チャンピオンだぜ！"
	done

VioletGym_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 15, VIOLET_CITY, 2
	warp_event  5, 15, VIOLET_CITY, 2

	def_coord_events

	def_bg_events
	bg_event  3, 13, BGEVENT_READ, VioletGymStatue
	bg_event  6, 13, BGEVENT_READ, VioletGymStatue

	def_object_events
	object_event  5,  1, SPRITE_FALKNER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, VioletGymFalknerScript, -1
	object_event  7,  6, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 2, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerBirdKeeperRod, -1
	object_event  2, 10, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 2, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerBirdKeeperAbe, -1
	object_event  7, 13, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, VioletGymGuideScript, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
