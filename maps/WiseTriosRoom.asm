	object_const_def
	const WISETRIOSROOM_SAGE1
	const WISETRIOSROOM_SAGE2
	const WISETRIOSROOM_SAGE3
	const WISETRIOSROOM_SAGE4
	const WISETRIOSROOM_SAGE5
	const WISETRIOSROOM_SAGE6

WiseTriosRoom_MapScripts:
	def_scene_scripts
	scene_script WiseTriosRoomNoop1Scene, SCENE_WISETRIOSROOM_SAGE_BLOCKS
	scene_script WiseTriosRoomNoop2Scene, SCENE_WISETRIOSROOM_NOOP

	def_callbacks
	callback MAPCALLBACK_OBJECTS, WiseTriosRoomWiseTrioCallback

WiseTriosRoomNoop1Scene:
	end

WiseTriosRoomNoop2Scene:
	end

WiseTriosRoomWiseTrioCallback:
	checkevent EVENT_FOUGHT_SUICUNE
	iftrue .NoWiseTrio
	checkevent EVENT_KOJI_ALLOWS_YOU_PASSAGE_TO_TIN_TOWER
	iftrue .WiseTrio2
	checkitem CLEAR_BELL
	iftrue .WiseTrio2
	clearevent EVENT_WISE_TRIOS_ROOM_WISE_TRIO_1
	setevent EVENT_WISE_TRIOS_ROOM_WISE_TRIO_2
	endcallback

.WiseTrio2:
	setevent EVENT_WISE_TRIOS_ROOM_WISE_TRIO_1
	clearevent EVENT_WISE_TRIOS_ROOM_WISE_TRIO_2
	endcallback

.NoWiseTrio:
	setevent EVENT_WISE_TRIOS_ROOM_WISE_TRIO_1
	setevent EVENT_WISE_TRIOS_ROOM_WISE_TRIO_2
	endcallback

WiseTriosRoomSage1Script:
	jumptextfaceplayer WiseTriosRoomSage1Text

WiseTriosRoomSage2Script:
	jumptextfaceplayer WiseTriosRoomSage2Text

WiseTriosRoomSage3Script:
	jumptextfaceplayer WiseTriosRoomSage3Text

WiseTriosRoom_CannotEnterTinTowerScript:
	turnobject WISETRIOSROOM_SAGE3, UP
	turnobject PLAYER, DOWN
	showemote EMOTE_SHOCK, WISETRIOSROOM_SAGE3, 20
	follow PLAYER, WISETRIOSROOM_SAGE3
	applymovement PLAYER, WiseTriosRoomSageBlocksPlayerMovement
	stopfollow
	turnobject PLAYER, RIGHT
	opentext
	writetext WiseTriosRoomSage3BlocksExitText
	waitbutton
	closetext
	applymovement WISETRIOSROOM_SAGE3, WiseTriosRoomSageReturnsMovement
	turnobject WISETRIOSROOM_SAGE3, LEFT
	end

TrainerSageGaku:
	trainer SAGE, GAKU, EVENT_BEAT_SAGE_GAKU, SageGakuSeenText, SageGakuBeatenText, 0, .Script

.Script:
	opentext
	writetext SageGakuAfterBattleText
	waitbutton
	closetext
	end

TrainerSageMasa:
	trainer SAGE, MASA, EVENT_BEAT_SAGE_MASA, SageMasaSeenText, SageMasaBeatenText, 0, .Script

.Script:
	opentext
	writetext SageMasaAfterBattleText
	waitbutton
	closetext
	end

TrainerSageKoji:
	trainer SAGE, KOJI, EVENT_BEAT_SAGE_KOJI, SageKojiSeenText, SageKojiBeatenText, 0, .Script

.Script:
	checkevent EVENT_KOJI_ALLOWS_YOU_PASSAGE_TO_TIN_TOWER
	iftrue .KojiAllowsPassage
	pause 10
	showemote EMOTE_SHOCK, WISETRIOSROOM_SAGE6, 20
	opentext
	writetext SageKojiAfterBattleQuestionText
	promptbutton
	writetext SageKojiAfterBattleSpeechText
	waitbutton
	closetext
	applymovement WISETRIOSROOM_SAGE6, WiseTriosRoomSageAllowsPassageMovement
	turnobject WISETRIOSROOM_SAGE6, UP
	setevent EVENT_KOJI_ALLOWS_YOU_PASSAGE_TO_TIN_TOWER
	setscene SCENE_WISETRIOSROOM_NOOP
	end

.KojiAllowsPassage:
	opentext
	writetext SageKojiAfterBattleFinalText
	waitbutton
	closetext
	end

WiseTriosRoomSageBlocksPlayerMovement:
	step LEFT
	step LEFT
	step_end

WiseTriosRoomSageReturnsMovement:
	step RIGHT
	step DOWN
	step_end

WiseTriosRoomSageAllowsPassageMovement:
	step RIGHT
	step DOWN
	step_end

WiseTriosRoomSage1Text:
	text "なんということだ！"

	para "スイクンエン"
	line "テイライコウさまが"
	cont "めざめられたら"
	cont "しい…"

	para "あの伝説が起きると"
	line "いうのか？"
	done

WiseTriosRoomSage2Text:
	text "私たちもやけたと"
	line "うで修行をしてお"
	cont "りますがあながあい"
	cont "たなどきいたことも"
	cont "ございません"

	para "だれかがわざとあ"
	line "なを作<KOUGEKI>としかか"
	cont "んがえられません…"
	done

WiseTriosRoomSage3BlocksExitText:
	text "スズのとうは"
	line "エンジュの"
	cont "ジムバッジを持<TM>"
	cont "いればはいれるの"
	cont "じゃが"

	para "スイクンエン"
	line "テイライコウさまが"
	cont "めざめられたいま"
	done

WiseTriosRoomSage3Text:
	text "私たちは伝説の"
	line "<POKEMON>を守<TM>い"
	cont "る3にんしゅうじゃ"
	done

SageGakuSeenText:
	text "伝説では<POKEMON>と"
	line "心をかよわせるじ"
	cont "んぶつがあらわれ"
	cont "たとき"

	para "スズのとうでその"
	line "じんぶつをためすと"
	cont "ある<……>"

	para "その伝説どおり"

	para "<POKEMON>…スイクン"
	line "さまがおこしに"
	cont "な<KOUGEKI>！"

	para "私たち3にんしゅう"
	line "がきみにそのしか"
	cont "くがあるのかたしか"
	cont "める！"
	done

SageGakuBeatenText:
	text "よそう以上に"
	line "強い<……>…も"
	cont "しや<……>"
	done

SageGakuAfterBattleText:
	text "きみがおや"
	line "すみにな<TM>いた"
	cont "スイクンエン"
	cont "テイライコウさまを"
	cont "みたというかたか"

	para "しんじられん！"

	para "伝説ではおやすみに"
	line "なられ<WATASHI>ときは"
	cont "みえないとあるの"
	cont "に<……>"
	done

SageMasaSeenText:
	text "あなたにしんじつを"
	line "つたえてよいものか"
	cont "どうか"

	para "おちからはいけんい"
	line "たします"
	done

SageMasaBeatenText:
	text "<……><……>しんじつを"
	line "おはなししましょう"
	done

SageMasaAfterBattleText:
	text "昔は9じゅうのと"
	line "うが2つありました"

	para "<POKEMON>をおこすと"
	line "うといわれたか"
	cont "ねのとう"

	para "<POKEMON>をやすめ"
	line "るとうといわれた"
	cont "スズのとうです"

	para "それは素晴らしい"
	line "けしきだ<KOUGEKI>にちが"
	cont "いありません"

	para "そのころのかねの"
	line "とうには大きなぎん"
	cont "いろの<POKEMON>がは"
	cont "ねをやすめていたそ"
	cont "うです"

	para "ところが…"

	para "今からおよそ150"
	line "ねんまえ1つのと"
	cont "うにかみなりが"
	cont "おちたそうです"

	para "そのためとうはも"
	line "のすごいほのおに"
	cont "つつまれ3にちもも"
	cont "えつづけたそうです"

	para "そして…"

	para "とつぜんのおおあ"
	line "めによ<TM>きえたそ"
	cont "うです"
	done

SageKojiSeenText:
	text "きみの力見せても"
	line "らうぞ！"
	done

SageKojiBeatenText:
	text "つ強い…つよすぎる"
	line "なぜだ！？"
	done

SageKojiAfterBattleQuestionText:
	text "きみ！もしや！？"
	line "伝説の<POKEMON>"
	cont "たちがまっ<WATASHI>か"
	cont "たか！？"
	done

SageKojiAfterBattleSpeechText:
	text "なるほど<……>"

	para "私たち3にんしゅう"
	line "は伝説の<POKEMON>を"
	cont "おまもりし"

	para "しんじつのちからと"
	line "心を持<KOUGEKI>人をと"
	cont "おすようにいわれて"
	cont "います"

	para "どうぞおとおりく"
	line "ださい"

	para "そしてこのさきの"
	line "スズのとうにおは"
	cont "いりください"
	done

SageKojiAfterBattleFinalText:
	text "どうぞおとおりく"
	line "ださい"

	para "スイクンさまは"
	line "あなたをおためしに"
	cont "なるでしょう"
	done

WiseTriosRoom_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  7,  4, ECRUTEAK_CITY, 4
	warp_event  7,  5, ECRUTEAK_CITY, 5
	warp_event  1,  4, ECRUTEAK_TIN_TOWER_ENTRANCE, 5

	def_coord_events
	coord_event  7,  4, SCENE_WISETRIOSROOM_SAGE_BLOCKS, WiseTriosRoom_CannotEnterTinTowerScript

	def_bg_events

	def_object_events
	object_event  6,  2, SPRITE_SAGE, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, WiseTriosRoomSage1Script, EVENT_WISE_TRIOS_ROOM_WISE_TRIO_1
	object_event  6,  7, SPRITE_SAGE, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, WiseTriosRoomSage2Script, EVENT_WISE_TRIOS_ROOM_WISE_TRIO_1
	object_event  7,  5, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, WiseTriosRoomSage3Script, EVENT_WISE_TRIOS_ROOM_WISE_TRIO_1
	object_event  4,  2, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerSageGaku, EVENT_WISE_TRIOS_ROOM_WISE_TRIO_2
	object_event  4,  6, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerSageMasa, EVENT_WISE_TRIOS_ROOM_WISE_TRIO_2
	object_event  6,  4, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerSageKoji, EVENT_WISE_TRIOS_ROOM_WISE_TRIO_2
