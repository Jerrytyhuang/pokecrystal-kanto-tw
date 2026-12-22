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
	text "おれがキキョウポ"
	line "ケモンジムりーダー"
	cont "のハヤト！"
	para "せけんじゃひこう"
	line "タイプの<POKEMON>"
	cont "なんかでんげきで"
	cont "いちころ<……>"
	para "そうとり<POKEMON>を"
	line "ばかにするおれは"
	cont "それがゆるせない！"
	para "おおぞらをかれいに"
	line "まうとり<POKEMON>の"
	cont "本当のすごさおも"
	cont "いしらせてやるよ！"
	done

FalknerWinLossText:
	text "<……>ちくしょうと"
	line "うさんが大切にして"
	cont "いた<POKEMON>が<……>"
	para "わか<KOUGEKI>これを"
	line "持<TM>いけよ！"
	para "<POKEMON>"
	line "りーグこうにん"
	cont "ウイングバッジだ！"
	done

ReceivedZephyrBadgeText:
	text "<PLAYER>はハヤト"
	line "からウイングバッジ"
	cont "をもら<KOUGEKI>！"
	done

FalknerZephyrBadgeText:
	text "ウイングバッジを"
	line "持っ<WATASHI>と"
	cont "きみの<POKEMON>の"
	cont "こうげきりょくが"
	cont "アップする！"
	para "あとフラッシュと"
	line "いうわざを覚え"
	cont "<WATASHI><POKEMON>は"
	cont "戦<TM>いないときで"
	cont "もフラッシュがつか"
	cont "える！"
	para "それからこいつも"
	line "持<TM>いけよ"
	done

FalknerTMMudSlapText:
	text "わざマシンをつか"
	line "えばいっしゅんで"
	cont "<POKEMON>にわざを教"
	cont "えることができる！"
	para "ただしつかいすてだ"
	line "からよく考えてつか"
	cont "わないとな"
	para "ちなみにわざマシン"
	line "31の中にはどろか"
	cont "けが入っ<WATASHI>"
	para "相手の命中りつを"
	line "さげつつダメージを"
	cont "あたえる"
	para "つまりこうげきと"
	line "まもりがどうじにで"
	cont "きるわざさ"
	done

FalknerFightDoneText:
	text "このさきいろんな"
	line "町に<POKEMON>ジムが"
	cont "あるからそこでうで"
	cont "だめしをするといい"
	para "おれは最強のと"
	line "りつかいになるため"
	cont "<POKEMON>とおのれを"
	cont "きたえるよ！"
	para "おれももっとしゅ"
	line "ぎょうして最強のと"
	cont "りつかいだ！"
	done

BirdKeeperRodSeenText:
	text "あい言葉はどこん"
	line "じょうっ！！"
	para "ここにあつま<KOUGEKI>に"
	line "んげんはとり"
	cont "<POKEMON>で最強を"
	cont "めざしあさばん"
	cont "特訓してる！"
	para "かか<TM>こーいっ！"
	done

BirdKeeperRodBeatenText:
	text "がーん！！"
	done

BirdKeeperRodAfterBattleText:
	text "ハヤトさんの実力は"
	line "ほんものだ！"
	para "おれにか<KOUGEKI>ぐら"
	line "いでちょうしにの"
	cont "るなよ！"
	done

BirdKeeperAbeSeenText:
	text "ハヤトさんにちょう"
	line "せんできるかたしか"
	cont "めてやるぜ！"
	done

BirdKeeperAbeBeatenText:
	text "ほんとかよー！？"
	done

BirdKeeperAbeAfterBattleText:
	text "<TRAINER>に"
	line "な<KOUGEKI>ばかりの"
	cont "やつに負けるとは"
	cont "なさけない<……>"
	done

VioletGymGuideText:
	text "おーっす！おれは"
	line "<TRAINER>じゃな"
	cont "いがアドバイスはで"
	cont "きるぜ！"
	para "しんじろよ！しん"
	line "じればチャンピオン"
	cont "だ<TM>夢じゃない！"
	para "そうか聞いてくれる"
	line "か！いいか！"
	para "くさタイプはひこう"
	line "タイプにものすごく"
	cont "あいしょうが悪いよ"
	cont "宇宙いだぜ！"
	done

VioletGymGuideWinText:
	text "ナイスファイト！"
	line "そのちょうしでいっ"
	cont "きに<POKEMON>チャ"
	cont "ンピオンだぜ！"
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
