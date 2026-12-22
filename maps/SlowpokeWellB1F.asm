	object_const_def
	const SLOWPOKEWELLB1F_ROCKET1
	const SLOWPOKEWELLB1F_ROCKET2
	const SLOWPOKEWELLB1F_ROCKET3
	const SLOWPOKEWELLB1F_ROCKET_GIRL
	const SLOWPOKEWELLB1F_SLOWPOKE1
	const SLOWPOKEWELLB1F_SLOWPOKE2
	const SLOWPOKEWELLB1F_KURT
	const SLOWPOKEWELLB1F_BOULDER
	const SLOWPOKEWELLB1F_POKE_BALL

SlowpokeWellB1F_MapScripts:
	def_scene_scripts

	def_callbacks

SlowpokeWellB1FKurtScript:
	jumptextfaceplayer SlowpokeWellB1FKurtText

TrainerGruntM29:
	trainer GRUNTM, GRUNTM_29, EVENT_BEAT_ROCKET_GRUNTM_29, GruntM29SeenText, GruntM29BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GruntM29AfterBattleText
	waitbutton
	closetext
	end

TrainerGruntM1:
	trainer GRUNTM, GRUNTM_1, EVENT_BEAT_ROCKET_GRUNTM_1, GruntM1SeenText, GruntM1BeatenText, 0, .Script

.Script:
	opentext
	writetext TrainerGruntM1WhenTalkText
	waitbutton
	closetext
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	disappear SLOWPOKEWELLB1F_ROCKET1
	disappear SLOWPOKEWELLB1F_ROCKET2
	disappear SLOWPOKEWELLB1F_ROCKET3
	disappear SLOWPOKEWELLB1F_ROCKET_GIRL
	pause 15
	special FadeInFromBlack
	disappear SLOWPOKEWELLB1F_KURT
	moveobject SLOWPOKEWELLB1F_KURT, 11, 6
	appear SLOWPOKEWELLB1F_KURT
	applymovement SLOWPOKEWELLB1F_KURT, KurtSlowpokeWellVictoryMovementData
	turnobject PLAYER, RIGHT
	opentext
	writetext KurtLeaveSlowpokeWellText
	waitbutton
	closetext
	setevent EVENT_CLEARED_SLOWPOKE_WELL
	variablesprite SPRITE_AZALEA_ROCKET, SPRITE_RIVAL
	setmapscene AZALEA_TOWN, SCENE_AZALEATOWN_RIVAL_BATTLE
	clearevent EVENT_ILEX_FOREST_APPRENTICE
	clearevent EVENT_ILEX_FOREST_FARFETCHD
	setevent EVENT_CHARCOAL_KILN_FARFETCH_D
	setevent EVENT_CHARCOAL_KILN_APPRENTICE
	setevent EVENT_SLOWPOKE_WELL_SLOWPOKES
	setevent EVENT_SLOWPOKE_WELL_KURT
	clearevent EVENT_AZALEA_TOWN_SLOWPOKES
	clearevent EVENT_KURTS_HOUSE_SLOWPOKE
	clearevent EVENT_KURTS_HOUSE_KURT_1
	special FadeOutToWhite
	special HealParty
	pause 15
	warp KURTS_HOUSE, 3, 3
	end

TrainerGruntM2:
	trainer GRUNTM, GRUNTM_2, EVENT_BEAT_ROCKET_GRUNTM_2, GruntM2SeenText, GruntM2BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GruntM2AfterBattleText
	waitbutton
	closetext
	end

TrainerGruntF1:
	trainer GRUNTF, GRUNTF_1, EVENT_BEAT_ROCKET_GRUNTF_1, GruntF1SeenText, GruntF1BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GruntF1AfterBattleText
	waitbutton
	closetext
	end

SlowpokeWellB1FSlowpokeWithMailScript:
	faceplayer
	opentext
	cry SLOWPOKE
	writetext SlowpokeWellB1FSlowpokeWithMailText
	yesorno
	iftrue .ReadMail
	closetext
	end

.ReadMail:
	writetext SlowpokeWellB1FSlowpokeMailText
	waitbutton
	closetext
	end

SlowpokeWellB1FTaillessSlowpokeScript:
	faceplayer
	opentext
	writetext SlowpokeWellB1FTaillessSlowpokeText
	cry SLOWPOKE
	waitbutton
	closetext
	end

SlowpokeWellB1FBoulder:
	jumpstd StrengthBoulderScript

SlowpokeWellB1FSuperPotion:
	itemball SUPER_POTION

KurtSlowpokeWellVictoryMovementData:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step UP
	step_sleep 8
	step_sleep 8
	step_sleep 8
	step LEFT
	step UP
	step UP
	step_sleep 8
	step_sleep 8
	step_sleep 8
	turn_head LEFT
	step_end

SlowpokeWellB1FKurtText:
	text "ガンテツ「おう"
	line "<PLAYER>か"
	para "上でみは<TM>たや"
	line "つはおおごえでしか"
	cont "りとばしたらに"
	cont "げよ<KOUGEKI>がな<……>"
	para "わしいどからおちて"
	line "しもてこしをう<TM>"
	cont "うごけんのじゃ"
	para "くそう<……>元気な"
	line "らわしの<POKEMON>が"
	cont "ちょちょいとこらし"
	cont "めたのに<……>"
	para "まあええ"
	line "<PLAYER>！わしの"
	cont "かわりに<TRAINER>"
	cont "だましいを見せるの"
	cont "じゃ！"
	para "しかたない。"
	para "<PLAYER>、"
	line "オレのかわりに"
	cont "おまえのうでをみせ"
	cont "ろ！"
	done

KurtLeaveSlowpokeWellText:
	text "ガンテツ"
	line "「<PLAYER>よう"
	cont "や<KOUGEKI>なロケット"
	cont "団のやつらにげてい"
	cont "きお<KOUGEKI>わい"
	para "こしのぐあいもよく"
	line "な<KOUGEKI>しわしらもか"
	cont "えるとしようぞ"
	para "ロケットだんはにげ"
	line "た。"
	cont "こしもおさま<TM>き"
	cont "た。"
	done

GruntM29SeenText:
	text "ちくしょう上で"
	line "みは<TM>いたのに"
	cont "なんだあのじいさん"
	para "いきなりおおごえだ"
	line "すからおどろいてい"
	cont "どにおちてしま<KOUGEKI>"
	para "ええいうさばらしに"
	line "おまえをいじめると"
	cont "するか！"
	para "ここへおちち"
	line "ま<KOUGEKI>。おまえに"
	cont "あた<TM>"
	done

GruntM29BeatenText:
	text "あーもーぜんぜんだ"
	line "めだめだ！"
	done

GruntM29AfterBattleText:
	text "そうだよおれたちが"
	line "ヤドンのシッポを"
	cont "き<TM>はう<TM>いた"
	cont "んだよ"
	para "それもこれもかねも"
	line "うけのためさそうか"
	cont "ねのためならな"
	cont "んだ<TM>するのが"
	cont "<ROCKET>！"
	para "そうさ！オレたちは"
	line "ロケットだん！"
	para "かねのためなら"
	line "なんでもやるぜ！"
	done

GruntM1SeenText:
	text "なんだ？"
	para "おれたちの仕事じゃ"
	line "まするならようしゃ"
	cont "はしないぞ！"
	done

GruntM1BeatenText:
	text "くっ！なかなかや"
	line "るなだがつぎからは"
	cont "そうはいかないぜ"
	done

TrainerGruntM1WhenTalkText:
	text "たしかにわれら"
	line "<ROCKET>は3ねん"
	cont "まえにかいさんした"
	para "だがなこうしてちか"
	line "にもぐり活動を"
	cont "つづけていたのだ"
	para "これからなにが"
	line "起きるかたのしみに"
	cont "してるがいいぜ！"
	done

GruntM2SeenText:
	text "シッポをとるのをや"
	line "めろ<TM>？"
	para "人にいわれてやめ"
	line "てたら<ROCKET>の"
	cont "ながすたるぜ！"
	done

GruntM2BeatenText:
	text "つつよすぎる<……>"
	done

GruntM2AfterBattleText:
	text "かねもうけとはいえ"
	line "ヤドンのシッポを"
	cont "うるなんて<……>"
	para "したっぱはつらい"
	line "ぜ<……>"
	done

GruntF1SeenText:
	text "シッポをとるのをや"
	line "めろ<TM>？"
	para "じゃあ私たちぜん"
	line "いんをたおしてご"
	cont "らん！"
	done

GruntF1BeatenText:
	text "まあこにくたらしい"
	done

GruntF1AfterBattleText:
	text "ヤドンのシッポ"
	line "なんてすぐには"
	cont "えてくるじゃない"
	cont "それをう<TM>なにが"
	cont "悪いのよ！"
	para "う<TM>なにが"
	line "悪いんだ？"
	done

SlowpokeWellB1FSlowpokeWithMailText:
	text "ヤドンだ<……>シッポ"
	line "をきられ<WATASHI><……>"
	para "おやメールを持<TM>"
	line "いるよんでみる？"
	done

SlowpokeWellB1FSlowpokeMailText:
	text "<PLAYER>はメール"
	line "をよんでみた！"
	para "おじいさんと"
	line "ヤドンとなかよく"
	cont "おるすばんしてねお"
	cont "父さんより"
	para "パパより"
	done

SlowpokeWellB1FTaillessSlowpokeText:
	text "ヤドンだ<……>シッポ"
	line "をきられ<WATASHI><……>"
	done

SlowpokeWellB1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 17, 15, AZALEA_TOWN, 6
	warp_event  7, 11, SLOWPOKE_WELL_B2F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 15,  7, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerGruntM29, EVENT_SLOWPOKE_WELL_ROCKETS
	object_event  5,  2, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 1, TrainerGruntM1, EVENT_SLOWPOKE_WELL_ROCKETS
	object_event  5,  6, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerGruntM2, EVENT_SLOWPOKE_WELL_ROCKETS
	object_event 10,  4, SPRITE_ROCKET_GIRL, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 4, TrainerGruntF1, EVENT_SLOWPOKE_WELL_ROCKETS
	object_event  7,  4, SPRITE_SLOWPOKE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, SlowpokeWellB1FSlowpokeWithMailScript, EVENT_SLOWPOKE_WELL_SLOWPOKES
	object_event  6,  2, SPRITE_SLOWPOKE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, SlowpokeWellB1FTaillessSlowpokeScript, EVENT_SLOWPOKE_WELL_SLOWPOKES
	object_event 16, 14, SPRITE_KURT, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SlowpokeWellB1FKurtScript, EVENT_SLOWPOKE_WELL_KURT
	object_event  3,  2, SPRITE_BOULDER, SPRITEMOVEDATA_STRENGTH_BOULDER, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SlowpokeWellB1FBoulder, -1
	object_event 10,  3, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SlowpokeWellB1FSuperPotion, EVENT_SLOWPOKE_WELL_B1F_SUPER_POTION
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
