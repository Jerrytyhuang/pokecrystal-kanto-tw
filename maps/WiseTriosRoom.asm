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

	para "スイクン エンテイ ライコウさまが"
	line "めざめられた らしい…"

	para "あの でんせつが おきるというのか？"
	done

WiseTriosRoomSage2Text:
	text "わたしたちも やけたとうで"
	line "しゅぎょうを しておりますが"
	cont "あなが あいたなど きいたことも"
	cont "ございません"

	para "だれかが わざと あなを"
	line "つくったとしか かんがえられません…"
	done

WiseTriosRoomSage3BlocksExitText:
	text "スズのとうは エンジュの"
	line "ジムバッジを もっていれば"
	cont "はいれるのじゃが"

	para "スイクン エンテイ ライコウさまが"
	line "めざめられた いま"

	para "ごえんりょ ねがいたい！"
	done

WiseTriosRoomSage3Text:
	text "わたしたちは でんせつの ポケモンを"
	line "まもっている ３にんしゅうじゃ"
	done

SageGakuSeenText:
	text "でんせつでは ポケモンと"
	line "こころを かよわせる"
	cont "じんぶつが あらわれたとき"

	para "スズのとうで そのじんぶつを ためす"
	line "と ある<……>"

	para "その でんせつどおり"

	para "ポケモン… スイクンさまが"
	line "おこしに なった！"

	para "わたしたち ３にんしゅうが"
	line "きみに その しかくが あるのか"
	cont "たしかめる！"
	done

SageGakuBeatenText:
	text "よそう いじょうに つよい…"
	line "<……> もしや<……>"
	done

SageGakuAfterBattleText:
	text "きみが おやすみに なっていた"
	line "スイクン エンテイ ライコウさまを"
	cont "みた という かたか"

	para "しんじられん！"

	para "でんせつでは おやすみに"
	line "なられているときは みえない"
	cont "と あるのに<……>"
	done

SageMasaSeenText:
	text "あなたに しんじつを つたえて"
	line "よいものか どうか"

	para "おちから はいけん いたします"
	done

SageMasaBeatenText:
	text "<……><……>"
	line "しんじつを おはなし しましょう"
	done

SageMasaAfterBattleText:
	text "むかしは ９じゅうの とうが"
	line "２つ ありました"

	para "ポケモンを おこす とう と"
	line "いわれた かねのとう"

	para "ポケモンを やすめる とう と"
	line "いわれた スズのとう です"

	para "それは すばらしい けしき"
	line "だったに ちがいありません"

	para "そのころの かねのとうには"
	line "おおきな ぎんいろの ポケモンが"
	cont "はねを やすめていた そうです"

	para "ところが…"

	para "いまから およそ１５０ねん まえ"
	line "１つの とう に"
	cont "かみなりが おちたそうです"

	para "そのため とう は"
	line "ものすごい ほのおに つつまれ"
	cont "３にちも もえつづけた そうです"

	para "そして…"

	para "とつぜんの おおあめに よって"
	line "きえたそうです"

	para "それが いまの やけたとう なのです"
	done

SageKojiSeenText:
	text "きみの ちから みせてもらうぞ！"
	done

SageKojiBeatenText:
	text "つ つよい… つよすぎる"
	line "なぜだ！？"
	done

SageKojiAfterBattleQuestionText:
	text "きみ！ もしや！？"
	line "でんせつの ポケモンたちが"
	cont "まっている かたか！？"
	done

SageKojiAfterBattleSpeechText:
	text "なるほど<……>"

	para "わたしたち ３にんしゅうは"
	line "でんせつの ポケモンを おまもりし"

	para "しんじつの ちからと こころを"
	line "もった ひとを とおすように"
	cont "いわれています"

	para "どうぞ おとおり ください"

	para "そして このさきの"
	line "スズのとうに おはいりください"

	para "スイクンさまは あなたを おためしに"
	line "なるでしょう"
	done

SageKojiAfterBattleFinalText:
	text "どうぞ おとおり ください"

	para "スイクンさまは あなたを おためしに"
	line "なるでしょう"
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
