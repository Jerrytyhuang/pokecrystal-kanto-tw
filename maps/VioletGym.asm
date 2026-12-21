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
	text "キキョウジムの"
	line "リーダーのハヤトだ"
	cont "！"
	para "でんげきでとりのは"
	line "ねを"
	cont "おれるなどと"
	cont "いうやつがいるが…"
	cont "…"
	para "とりポケモンを"
	line "バカにするな！"
	para "とりポケモンの"
	line "本当のつよさを"
	cont "みせてやる！"
	done

FalknerWinLossText:
	text "……くそっ！"
	line "ちちの大切な"
	cont "とりポケモンが……"
	para "わかった、"
	line "これをうけとれ。"
	para "ポケモンリーグに"
	line "みとめられた"
	cont "ウイングバッジだ。"
	done

ReceivedZephyrBadgeText:
	text "<PLAYER>は"
	line "ウイングバッジかく"
	cont "とく！"
	done

FalknerZephyrBadgeText:
	text "ウイングバッジで"
	line "こうげきがあがる。"
	para "それにいつでも"
	line "フラッシュが"
	cont "つ変えるようになる"
	cont "ぞ。"
	para "ほれ、これも"
	line "もっていけ。"
	done

FalknerTMMudSlapText:
	text "わざマシンなら"
	line "すぐにわざを"
	cont "覚えられるぞ。"
	para "ただし1かいしか"
	line "つかえないから"
	cont "よくかんがえろ。"
	para "わざマシン31は"
	line "どろかけだ。"
	para "ダメージをあたえて"
	line "相手のめいちゅうを"
	cont "さげるわざだ。"
	para "つまり"
	line "こうしゅけんびさ。"
	done

FalknerFightDoneText:
	text "このさきのまちにも"
	line "ジムはある。"
	para "そこでうでを"
	line "ためして見るがいい"
	cont "。"
	para "おれももっと"
	line "しゅぎょうして"
	cont "最強のとりつかいだ"
	cont "！"
	done

BirdKeeperRodSeenText:
	text "大事なのはこんじょ"
	line "う！"
	para "みんな毎日"
	line "とりマスターをめざ"
	cont "して"
	cont "しゅぎょうしている"
	cont "。"
	para "いくぞ！"
	done

BirdKeeperRodBeatenText:
	text "ぐあああ！"
	done

BirdKeeperRodAfterBattleText:
	text "ハヤトのじつりょく"
	line "は"
	cont "ほんものだぞ！"
	para "おれにかっ宝と"
	line "ゆだんするなよ！"
	done

BirdKeeperAbeSeenText:
	text "ハヤトにいどむ"
	line "しかくがあるか"
	cont "ためしてやる！"
	done

BirdKeeperAbeBeatenText:
	text "そんなばかな！"
	done

BirdKeeperAbeAfterBattleText:
	text "しんじんに"
	line "負けるとは"
	cont "なさけない……"
	done

VioletGymGuideText:
	text "おっ！アドバイス"
	line "してやるよ！"
	cont "きいてくれ！"
	para "おれをしんじろ！"
	line "信じればチャンピオ"
	cont "ンの"
	cont "ゆめもかなうぞ。"
	para "しんじるかい？"
	line "じゃあきけよ。"
	para "くさタイプは"
	line "飛行に弱い。"
	cont "おぼえておけよ。"
	done

VioletGymGuideWinText:
	text "いい勝負だった！"
	line "そのちょうしで"
	cont "チャンピオンを"
	cont "めざせ！"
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
