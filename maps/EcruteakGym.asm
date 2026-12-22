	object_const_def
	const ECRUTEAKGYM_MORTY
	const ECRUTEAKGYM_SAGE1
	const ECRUTEAKGYM_SAGE2
	const ECRUTEAKGYM_GRANNY1
	const ECRUTEAKGYM_GRANNY2
	const ECRUTEAKGYM_GYM_GUIDE
	const ECRUTEAKGYM_GRAMPS

EcruteakGym_MapScripts:
	def_scene_scripts
	scene_script EcruteakGymForcedToLeaveScene, SCENE_ECRUTEAKGYM_FORCED_TO_LEAVE
	scene_script EcruteakGymNoopScene,          SCENE_ECRUTEAKGYM_NOOP

	def_callbacks

EcruteakGymForcedToLeaveScene:
	sdefer EcruteakGymClosed
	end

EcruteakGymNoopScene:
	end

EcruteakGymMortyScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_MORTY
	iftrue .FightDone
	writetext MortyIntroText
	waitbutton
	closetext
	winlosstext MortyWinLossText, 0
	loadtrainer MORTY, MORTY1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_MORTY
	opentext
	writetext Text_ReceivedFogBadge
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_FOGBADGE
	readvar VAR_BADGES
	scall EcruteakGymActivateRockets
	setmapscene ECRUTEAK_TIN_TOWER_ENTRANCE, SCENE_ECRUTEAKTINTOWERENTRANCE_NOOP
	setevent EVENT_RANG_CLEAR_BELL_1
	setevent EVENT_RANG_CLEAR_BELL_2
.FightDone:
	checkevent EVENT_GOT_TM30_SHADOW_BALL
	iftrue .GotShadowBall
	setevent EVENT_BEAT_SAGE_JEFFREY
	setevent EVENT_BEAT_SAGE_PING
	setevent EVENT_BEAT_MEDIUM_MARTHA
	setevent EVENT_BEAT_MEDIUM_GRACE
	writetext MortyText_FogBadgeSpeech
	promptbutton
	verbosegiveitem TM_SHADOW_BALL
	iffalse .NoRoomForShadowBall
	setevent EVENT_GOT_TM30_SHADOW_BALL
	writetext MortyText_ShadowBallSpeech
	waitbutton
	closetext
	end

.GotShadowBall:
	writetext MortyFightDoneText
	waitbutton
.NoRoomForShadowBall:
	closetext
	end

EcruteakGymActivateRockets:
	ifequal 7, .RadioTowerRockets
	ifequal 6, .GoldenrodRockets
	end

.GoldenrodRockets:
	jumpstd GoldenrodRocketsScript

.RadioTowerRockets:
	jumpstd RadioTowerRocketsScript

EcruteakGymClosed:
	applymovement PLAYER, EcruteakGymPlayerStepUpMovement
	applymovement ECRUTEAKGYM_GRAMPS, EcruteakGymGrampsSlowStepDownMovement
	opentext
	writetext EcruteakGymClosedText
	waitbutton
	closetext
	follow PLAYER, ECRUTEAKGYM_GRAMPS
	applymovement PLAYER, EcruteakGymPlayerSlowStepDownMovement
	stopfollow
	special FadeOutToWhite
	playsound SFX_ENTER_DOOR
	waitsfx
	warp ECRUTEAK_CITY, 6, 27
	end

TrainerSageJeffrey:
	trainer SAGE, JEFFREY, EVENT_BEAT_SAGE_JEFFREY, SageJeffreySeenText, SageJeffreyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SageJeffreyAfterBattleText
	waitbutton
	closetext
	end

TrainerSagePing:
	trainer SAGE, PING, EVENT_BEAT_SAGE_PING, SagePingSeenText, SagePingBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SagePingAfterBattleText
	waitbutton
	closetext
	end

TrainerMediumMartha:
	trainer MEDIUM, MARTHA, EVENT_BEAT_MEDIUM_MARTHA, MediumMarthaSeenText, MediumMarthaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext MediumMarthaAfterBattleText
	waitbutton
	closetext
	end

TrainerMediumGrace:
	trainer MEDIUM, GRACE, EVENT_BEAT_MEDIUM_GRACE, MediumGraceSeenText, MediumGraceBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext MediumGraceAfterBattleText
	waitbutton
	closetext
	end

EcruteakGymGuideScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_MORTY
	iftrue .EcruteakGymGuideWinScript
	writetext EcruteakGymGuideText
	waitbutton
	closetext
	end

.EcruteakGymGuideWinScript:
	writetext EcruteakGymGuideWinText
	waitbutton
	closetext
	end

EcruteakGymStatue:
	checkflag ENGINE_FOGBADGE
	iftrue .Beaten
	jumpstd GymStatue1Script
.Beaten:
	gettrainername STRING_BUFFER_4, MORTY, MORTY1
	jumpstd GymStatue2Script

EcruteakGymPlayerStepUpMovement:
	step UP
	step_end

EcruteakGymPlayerSlowStepDownMovement:
	fix_facing
	slow_step DOWN
	remove_fixed_facing
	step_end

EcruteakGymGrampsSlowStepDownMovement:
	slow_step DOWN
	step_end

MortyIntroText:
	text "よくきたね"

	para "エンジュでは昔から"
	line "<POKEMON>をかみさま"
	cont "としてまつ<TM>いた"

	para "そしてしんの実力を"
	line "もつ<TRAINER>の"
	cont "前ににじいろの"
	cont "<POKEMON>がまいおり"
	cont "る<……>そうつたえら"
	cont "れ<WATASHI>"

	para "ぼくはそのいいつ"
	line "たえをしんじうま"
	cont "れたときからずっと"
	cont "ここで秘密の修行を"
	cont "し<WATASHI>"

	para "そのおかげでほか"
	line "の人にはみえないも"
	cont "のもみえるように"
	cont "な<KOUGEKI>"

	para "もうすこし<……>"

	para "もうすこしでに"
	line "じいろの<POKEMON>に"
	cont "あえるそんなみらい"
	cont "がみえそうなんだ"

	para "そのための修行き"
	line "みにも協力しても"
	cont "らうよ"
	done

MortyWinLossText:
	text "まだたりないのか"

	para "わか<KOUGEKI>このバッジ"
	line "はきみのものだよ！"
	done

Text_ReceivedFogBadge:
	text "<PLAYER>は"
	line "マツバから"
	cont "ファントムバッジを"
	cont "もら<KOUGEKI>！"
	done

MortyText_FogBadgeSpeech:
	text "ファントムバッジを"
	line "持っ<WATASHI>とレべ"
	cont "ル50までの<POKEMON>"
	cont "ならどんな<POKEMON>"
	cont "もきみに下がう"

	para "あとなみのりと"
	line "いうわざがつか"
	cont "えるようになる"

	para "それからこれも"
	line "ゆずろう"
	done

MortyText_ShadowBallSpeech:
	text "なかみは"
	line "シャドーボール"

	para "ただこうげきする"
	line "だけでなくまれに"
	cont "とくしゅぼうぎょも"
	cont "さげる"
	done

MortyFightDoneText:
	text "そうか"

	para "きみはいろんなと"
	line "ころをぼうけんし"
	cont "ぼくの知らないも"
	cont "のをいろいろと"
	cont "みてきたんだね<……>"

	para "それもうらや"
	line "ましいな"

	para "正直うらやましいよ"
	line "…"
	done

SageJeffreySeenText:
	text "<POKEMON>といっしょ"
	line "にはるをすごしな"
	cont "つからあきそしてふ"
	cont "ゆするとまたはるが"
	cont "きて<……>"

	para "そうして私たちは"
	line "ずっと<POKEMON>と"
	cont "暮らしてきたのです"

	para "また春が来た。"
	line "ずっとずっといっ"
	cont "しょにいるのさ。"
	done

SageJeffreyBeatenText:
	text "かちもまけもいっぱ"
	line "いありましたよ"
	done

SageJeffreyAfterBattleText:
	text "<POKEMON>はどこか"
	line "らきたのかのう"
	done

SagePingSeenText:
	text "私たちの<POKEMON>に"
	line "ダメージをあたえら"
	cont "れるか？"
	done

SagePingBeatenText:
	text "おおなかなか！"
	done

SagePingAfterBattleText:
	text "私たちがくりだす"
	line "<POKEMON>は"
	cont "ゴーストタイプ"
	cont "ばかり"

	para "ノーマルタイプのこ"
	line "うげきじゃダメージ"
	cont "をあたえられない！"
	done

MediumMarthaSeenText:
	text "かっかーつっ！！"
	done

MediumMarthaBeatenText:
	text "まっ負けたー！"
	done

MediumMarthaAfterBattleText:
	text "最後はかちたいと"
	line "いう気持ちの強いほ"
	cont "うが勝つ！"
	done

MediumGraceSeenText:
	text "みえないゆかにと"
	line "まど<TM>おるな私に"
	cont "かてたらいいことを"
	cont "教えてやるぞよ！"

	para "ヒントが欲しいなら"
	line "私に勝<TM>ごらん！"
	done

MediumGraceBeatenText:
	text "なななんとっ！"
	done

MediumGraceAfterBattleText:
	text "よかろうみえないゆ"
	line "かのなぞおしえよう"

	para "私たちのめのまえそ"
	line "こに道はある！"
	done

EcruteakGymGuideText:
	text "ここの<TRAINER>"
	line "たちは秘密のもく"
	cont "てきがあ<TM>修行を"
	cont "つづけ<WATASHI>という"

	para "かてばエンジュの"
	line "秘密についてなに"
	cont "か教えてもらえる"
	cont "かもな"
	done

EcruteakGymGuideWinText:
	text "ふはー<PLAYER>"
	line "よくかてたな！"

	para "おれなんかこわく"
	line "てすみっこでふるえ"
	cont "てたぜ"
	done

EcruteakGymClosedText:
	text "今りーダーのマツバ"
	line "はおらんすまんが"
	cont "ひきと<TM>もらお"
	cont "うかの"

	para "ほっほっほっほ"

	para "ふふふふっ。"
	done

EcruteakGym_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 17, ECRUTEAK_CITY, 10
	warp_event  5, 17, ECRUTEAK_CITY, 10
	warp_event  4, 14, ECRUTEAK_GYM, 4
	warp_event  2,  4, ECRUTEAK_GYM, 3
	warp_event  3,  4, ECRUTEAK_GYM, 3
	warp_event  4,  4, ECRUTEAK_GYM, 3
	warp_event  4,  5, ECRUTEAK_GYM, 3
	warp_event  6,  7, ECRUTEAK_GYM, 3
	warp_event  7,  4, ECRUTEAK_GYM, 3
	warp_event  2,  6, ECRUTEAK_GYM, 3
	warp_event  3,  6, ECRUTEAK_GYM, 3
	warp_event  4,  6, ECRUTEAK_GYM, 3
	warp_event  5,  6, ECRUTEAK_GYM, 3
	warp_event  7,  6, ECRUTEAK_GYM, 3
	warp_event  7,  7, ECRUTEAK_GYM, 3
	warp_event  4,  8, ECRUTEAK_GYM, 3
	warp_event  5,  8, ECRUTEAK_GYM, 3
	warp_event  6,  8, ECRUTEAK_GYM, 3
	warp_event  7,  8, ECRUTEAK_GYM, 3
	warp_event  2,  8, ECRUTEAK_GYM, 3
	warp_event  2,  9, ECRUTEAK_GYM, 3
	warp_event  2, 10, ECRUTEAK_GYM, 3
	warp_event  2, 11, ECRUTEAK_GYM, 3
	warp_event  4, 10, ECRUTEAK_GYM, 3
	warp_event  5, 10, ECRUTEAK_GYM, 3
	warp_event  2, 12, ECRUTEAK_GYM, 3
	warp_event  3, 12, ECRUTEAK_GYM, 3
	warp_event  4, 12, ECRUTEAK_GYM, 3
	warp_event  5, 12, ECRUTEAK_GYM, 3
	warp_event  7, 10, ECRUTEAK_GYM, 3
	warp_event  7, 11, ECRUTEAK_GYM, 3
	warp_event  7, 12, ECRUTEAK_GYM, 3
	warp_event  7, 13, ECRUTEAK_GYM, 3

	def_coord_events

	def_bg_events
	bg_event  3, 15, BGEVENT_READ, EcruteakGymStatue
	bg_event  6, 15, BGEVENT_READ, EcruteakGymStatue

	def_object_events
	object_event  5,  1, SPRITE_MORTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, EcruteakGymMortyScript, -1
	object_event  2,  7, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerSageJeffrey, -1
	object_event  3, 13, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerSagePing, -1
	object_event  7,  5, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 1, TrainerMediumMartha, -1
	object_event  7,  9, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 1, TrainerMediumGrace, -1
	object_event  7, 15, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, EcruteakGymGuideScript, -1
	object_event  4, 14, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_ECRUTEAK_GYM_GRAMPS
