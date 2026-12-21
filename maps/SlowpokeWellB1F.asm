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
	text "ガンテツ「お、"
	line "<PLAYER>"
	cont "！"
	para "うえでみはりをして"
	line "た"
	cont "やつをどなりつけた"
	cont "んだ"
	para "そしたらあやまって"
	line "いどにおちてな。"
	para "こしをうって"
	line "うごけないんだよ。"
	para "くそっ！体が"
	line "うごけばオレの"
	cont "ポケモンでおしおき"
	cont "してやるところだが"
	cont "……"
	para "しかたない。"
	para "<PLAYER>、"
	line "オレのかわりに"
	cont "おまえのうでをみせ"
	cont "ろ！"
	done

KurtLeaveSlowpokeWellText:
	text "ガンテツ「よくやっ"
	line "た。"
	cont "<PLAYER>！"
	para "ガンテツ「よくやっ"
	line "た。"
	para "ロケットだんはにげ"
	line "た。"
	cont "こしもおさまってき"
	cont "た。"
	done

GruntM29SeenText:
	text "さあ、そとへでよう"
	line "。"
	cont "くそっ！うえで"
	para "みはりをしてたら、"
	line "じじいにどなられて"
	para "おどろいたんだ。"
	line "そのひょうしに"
	para "ここへおちちまった"
	line "。"
	cont "おまえにあたって"
	done

GruntM29BeatenText:
	text "きをはらしてやる！"
	line "ああっ！"
	done

GruntM29AfterBattleText:
	text "今日はついてないぜ"
	line "！"
	cont "そうさ、オレたちが"
	cont "ヤドンのしっぽを"
	para "きってうってるんだ"
	line "。"
	cont "ぜんぶかねのためさ"
	cont "。"
	para "そうさ！オレたちは"
	line "ロケットだん！"
	para "かねのためなら"
	line "なんでもやるぜ！"
	done

GruntM1SeenText:
	text "なんだと？"
	para "オレたちの仕事を"
	line "じゃまするなら"
	cont "ようしゃしないぞ！"
	done

GruntM1BeatenText:
	text "今日はゆるしてやる"
	line "、"
	cont "おぼえてろよ！"
	done

TrainerGruntM1WhenTalkText:
	text "3ねんまえに"
	line "かいさんしたさ。"
	para "でもオレたちはかげ"
	line "で"
	cont "ずっと勝つどうして"
	cont "る。"
	para "これからどうなるか"
	line "みていろよ！"
	done

GruntM2SeenText:
	text "おいしいしっぽを"
	line "取るなだって？"
	para "おまえのいうことを"
	line "きいたらロケットだ"
	cont "んの"
	cont "名前にキズがつくぜ"
	cont "！"
	done

GruntM2BeatenText:
	text "つ……つよすぎる…"
	line "…"
	done

GruntM2AfterBattleText:
	text "かねがいるから"
	line "しっぽをうってるけ"
	cont "ど…"
	para "したっぱは"
	line "つらいよなあ！"
	done

GruntF1SeenText:
	text "しっぽを取るなだと"
	line "？"
	para "だったらオレたちを"
	line "ぜんいんたおしてみ"
	cont "ろ！"
	done

GruntF1BeatenText:
	text "このクソガキめ！"
	done

GruntF1AfterBattleText:
	text "ヤドンのしっぽは"
	line "またすぐにはえてく"
	cont "る！"
	para "うってなにが"
	line "悪いんだ？"
	done

SlowpokeWellB1FSlowpokeWithMailText:
	text "しっぽをきられた"
	line "ヤドンがいる……"
	para "あれ？メールをもっ"
	line "てる"
	cont "よんでみますか？"
	done

SlowpokeWellB1FSlowpokeMailText:
	text "<PLAYER>はよんだ。"
	para "おりこうにして、"
	line "おじいちゃんとヤド"
	cont "ンと"
	cont "るすばんしてるんだ"
	cont "よ。"
	para "パパより"
	done

SlowpokeWellB1FTaillessSlowpokeText:
	text "しっぽをきられた"
	line "ヤドンがいる……"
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
