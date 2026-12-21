DEF BLUE_CARD_POINT_CAP EQU 30

	object_const_def
	const RADIOTOWER2F_SUPER_NERD
	const RADIOTOWER2F_TEACHER
	const RADIOTOWER2F_ROCKET1
	const RADIOTOWER2F_ROCKET2
	const RADIOTOWER2F_ROCKET3
	const RADIOTOWER2F_ROCKET_GIRL
	const RADIOTOWER2F_BLACK_BELT1
	const RADIOTOWER2F_BLACK_BELT2
	const RADIOTOWER2F_JIGGLYPUFF
	const RADIOTOWER2F_BUENA
	const RADIOTOWER2F_RECEPTIONIST

RadioTower2F_MapScripts:
	def_scene_scripts

	def_callbacks

RadioTower2FNoopScene: ; unreferenced
	end

RadioTower2FSuperNerdScript:
	jumptextfaceplayer RadioTower2FSuperNerdText

RadioTower2FTeacherScript:
	faceplayer
	opentext
	checkflag ENGINE_ROCKETS_IN_RADIO_TOWER
	iftrue .Rockets
	writetext RadioTower2FTeacherText
	waitbutton
	closetext
	end

.Rockets:
	writetext RadioTower2FTeacherText_Rockets
	waitbutton
	closetext
	end

RadioTowerJigglypuff:
	opentext
	writetext RadioTowerJigglypuffText
	cry JIGGLYPUFF
	waitbutton
	closetext
	end

RadioTower2FBlackBelt1Script:
	jumptextfaceplayer RadioTower2FBlackBelt1Text

RadioTower2FBlackBelt2Script:
	jumptextfaceplayer RadioTower2FBlackBelt2Text

TrainerGruntM4:
	trainer GRUNTM, GRUNTM_4, EVENT_BEAT_ROCKET_GRUNTM_4, GruntM4SeenText, GruntM4BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GruntM4AfterBattleText
	waitbutton
	closetext
	end

TrainerGruntM5:
	trainer GRUNTM, GRUNTM_5, EVENT_BEAT_ROCKET_GRUNTM_5, GruntM5SeenText, GruntM5BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GruntM5AfterBattleText
	waitbutton
	closetext
	end

TrainerGruntM6:
	trainer GRUNTM, GRUNTM_6, EVENT_BEAT_ROCKET_GRUNTM_6, GruntM6SeenText, GruntM6BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GruntM6AfterBattleText
	waitbutton
	closetext
	end

TrainerGruntF2:
	trainer GRUNTF, GRUNTF_2, EVENT_BEAT_ROCKET_GRUNTF_2, GruntF2SeenText, GruntF2BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GruntF2AfterBattleText
	waitbutton
	closetext
	end

Buena:
	faceplayer
	opentext
	checkflag ENGINE_ROCKETS_IN_RADIO_TOWER
	iftrue .MidRocketTakeover
	checkevent EVENT_MET_BUENA
	iffalse .Introduction
	checkflag ENGINE_BUENAS_PASSWORD_2
	iftrue .PlayedAlready
	readvar VAR_HOUR
	ifless NITE_HOUR, .TooEarly
	checkflag ENGINE_BUENAS_PASSWORD
	iffalse .TuneIn
	checkitem BLUE_CARD
	iffalse .NoBlueCard
	readvar VAR_BLUECARDBALANCE
	ifequal BLUE_CARD_POINT_CAP, .BlueCardCapped0
	playmusic MUSIC_BUENAS_PASSWORD
	writetext RadioTower2FBuenaDoYouKnowPasswordText
	special AskRememberPassword
	iffalse .ForgotPassword
	writetext RadioTower2FBuenaJoinTheShowText
	waitbutton
	closetext
	turnobject RADIOTOWER2F_BUENA, RIGHT
	readvar VAR_FACING
	ifnotequal RIGHT, .DontNeedToMove
	applymovement PLAYER, RadioTower2FPlayerWalksToMicrophoneMovement
.DontNeedToMove:
	turnobject PLAYER, RIGHT
	opentext
	writetext RadioTower2FBuenaEveryoneSayPasswordText
	waitbutton
	closetext
	turnobject RADIOTOWER2F_BUENA, DOWN
	reanchormap
	special BuenasPassword
	closetext
	iffalse .WrongAnswer
	opentext
	writetext RadioTower2FBuenaCorrectAnswerText
	waitbutton
	closetext
	readvar VAR_BLUECARDBALANCE
	addval 1
	writevar VAR_BLUECARDBALANCE
	waitsfx
	playsound SFX_TRANSACTION
	setflag ENGINE_BUENAS_PASSWORD_2
	pause 20
	turnobject RADIOTOWER2F_BUENA, RIGHT
	opentext
	writetext RadioTower2FBuenaThanksForComingText
	waitbutton
	closetext
	special FadeOutMusic
	pause 20
	special RestartMapMusic
	readvar VAR_BLUECARDBALANCE
	ifequal BLUE_CARD_POINT_CAP, .BlueCardCapped1
	end

.Introduction:
	writetext RadioTower2FBuenaShowIntroductionText
	promptbutton
	setevent EVENT_MET_BUENA
	verbosegiveitem BLUE_CARD
.TuneIn:
	writetext RadioTower2FBuenaTuneInToMyShowText
	waitbutton
	closetext
	checkcellnum PHONE_BUENA
	iftrue .Registered0
	checkevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER
	iftrue .OfferedNumberBefore
.Registered0:
	turnobject RADIOTOWER2F_BUENA, RIGHT
	end

.ForgotPassword:
	writetext RadioTower2FBuenaComeBackAfterListeningText
	waitbutton
	closetext
	turnobject RADIOTOWER2F_BUENA, RIGHT
	special FadeOutMusic
	pause 20
	special RestartMapMusic
	end

.PlayedAlready:
	writetext RadioTower2FBuenaAlreadyPlayedText
	waitbutton
	closetext
	checkcellnum PHONE_BUENA
	iftrue .Registered1
	checkevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER
	iftrue .OfferedNumberBefore
.Registered1:
	turnobject RADIOTOWER2F_BUENA, RIGHT
	pause 10
	end

.WrongAnswer:
	setflag ENGINE_BUENAS_PASSWORD_2
	opentext
	writetext RadioTower2FBuenaDidYouForgetText
	waitbutton
	closetext
	turnobject RADIOTOWER2F_BUENA, RIGHT
	pause 20
	opentext
	writetext RadioTower2FBuenaThanksForComingText
	waitbutton
	closetext
	turnobject RADIOTOWER2F_BUENA, RIGHT
	special FadeOutMusic
	pause 20
	special RestartMapMusic
	end

.MidRocketTakeover:
	writetext RadioTower2FBuenaPasswordIsHelpText
	waitbutton
	closetext
	end

.NoBlueCard:
	writetext RadioTower2FBuenaNoBlueCardText
	waitbutton
	closetext
	checkcellnum PHONE_BUENA
	iftrue .Registered2
	checkevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER_NO_BLUE_CARD
	iftrue .OfferedNumberBefore
.Registered2:
	turnobject RADIOTOWER2F_BUENA, RIGHT
	end

.BlueCardCapped0:
	writetext RadioTower2FBuenaCardIsFullText
	waitbutton
	closetext
	checkcellnum PHONE_BUENA
	iftrue .Registered3
	checkevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER_NO_BLUE_CARD
	iftrue .OfferedNumberBefore
.Registered3:
	turnobject RADIOTOWER2F_BUENA, RIGHT
	end

.TooEarly:
	writetext RadioTower2FBuenaTuneInAfterSixText
	waitbutton
	closetext
	checkcellnum PHONE_BUENA
	iftrue .Registered4
	checkevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER
	iftrue .OfferedNumberBefore
.Registered4:
	end

.BlueCardCapped1:
	checkcellnum PHONE_BUENA
	iftrue .HasNumber
	pause 20
	turnobject RADIOTOWER2F_BUENA, DOWN
	pause 15
	turnobject PLAYER, UP
	pause 15
	checkevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER_NO_BLUE_CARD
	iftrue .OfferedNumberBefore
	showemote EMOTE_SHOCK, RADIOTOWER2F_BUENA, 15
	setevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER_NO_BLUE_CARD
	setevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER
	opentext
	writetext RadioTower2FBuenaOfferPhoneNumberText
	sjump .AskForNumber

.OfferedNumberBefore:
	opentext
	writetext RadioTower2FBuenaOfferNumberAgainText
.AskForNumber:
	askforphonenumber PHONE_BUENA
	ifequal PHONE_CONTACTS_FULL, .PhoneFull
	ifequal PHONE_CONTACT_REFUSED, .NumberDeclined
	writetext RadioTower2FRegisteredBuenasNumberText
	playsound SFX_REGISTER_PHONE_NUMBER
	waitsfx
	promptbutton
	writetext RadioTower2FBuenaCallMeText
	waitbutton
	closetext
	turnobject RADIOTOWER2F_BUENA, RIGHT
	addcellnum PHONE_BUENA
	end

.NumberDeclined:
	writetext RadioTower2FBuenaSadRejectedText
	waitbutton
	closetext
	turnobject RADIOTOWER2F_BUENA, RIGHT
	end

.PhoneFull:
	writetext RadioTower2FBuenaYourPhoneIsFullText
	waitbutton
	closetext
	turnobject RADIOTOWER2F_BUENA, RIGHT
.HasNumber:
	end

RadioTowerBuenaPrizeReceptionist:
	faceplayer
	opentext
	checkitem BLUE_CARD
	iffalse .NoCard
	writetext RadioTower2FBuenaReceptionistPointsForPrizesText
	promptbutton
	special BuenaPrize
	closetext
	end

.NoCard:
	writetext RadioTower2FBuenaReceptionistNoCardText
	promptbutton
	closetext
	end

RadioTower2FSalesSign:
	jumptext RadioTower2FSalesSignText

RadioTower2FOaksPKMNTalkSign:
	jumptext RadioTower2FOaksPKMNTalkSignText

RadioTower2FPokemonRadioSign:
	jumptext RadioTower2FPokemonRadioSignText

RadioTower2FBookshelf:
	jumpstd MagazineBookshelfScript

RadioTower2FPlayerWalksToMicrophoneMovement:
	slow_step DOWN
	slow_step RIGHT
	step_end

RadioTower2FSuperNerdText:
	text "どこでもラジオは"
	line "きけるわよ。しゅうはすうを"
	cont "あわせてみてね！"
	done

RadioTower2FTeacherText:
	text "ラジオのこもりうたなら"
	line "ポケモンもねむるかも"
	cont "しれないね。"
	done

RadioTower2FTeacherText_Rockets:
	text "どうしてラジオとうを"
	line "せんりょうするんだろう？"
	done

RadioTowerJigglypuffText:
	text "プリン：プリーン…"
	done

RadioTower2FBlackBelt1Text:
	text "すみません かんけいしゃ"
	line "いがいはたちいりきんしです。"
	para "まえはちがったのに…"
	line "きょくちょうのようすが"
	cont "おかしいんです…"
	done

RadioTower2FBlackBelt2Text:
	text "ごじゆうにけんがくどうぞ！"
	para "きょくちょうももとのように"
	line "やさしくなりました。"
	done

GruntM4SeenText:
	text "3ねんまえにかいさんさせられ"
	line "たが ここでふたたび"
	cont "ふっかつするのだ！"
	done

GruntM4BeatenText:
	text "うわ！ちょうしにのるな！"
	done

GruntM4AfterBattleText:
	text "ふっかつけいかくのじゃまは"
	line "ぜったいにさせないぞ！"
	done

GruntM5SeenText:
	text "ポケモンをうばいとる"
	line "ロケットだんだ！"
	para "あくことはたのしいぜ！"
	line "こわいか？"
	done

GruntM5BeatenText:
	text "せいぎのみかたの"
	line "つもりか？"
	done

GruntM5AfterBattleText:
	text "まいにちあくことしてるわけじゃ"
	line "ない。すきなことを"
	cont "やってるだけさ。"
	done

GruntM6SeenText:
	text "おいおいじゃまだぜ！"
	done

GruntM6BeatenText:
	text "うわあ こうさんだ。"
	done

GruntM6AfterBattleText:
	text "かんぶがここをせんりょう"
	line "している。"
	para "おおきなけいかくがある"
	line "みたいだけどなんかな？"
	done

GruntF2SeenText:
	text "ハハハ！"
	para "つまらんな せんりょうも"
	line "かんたんすぎるぜ！"
	para "たいくつしのぎになれ！"
	done

GruntF2BeatenText:
	text "な なにものだ！？"
	done

GruntF2AfterBattleText:
	text "オレにかつとは…"
	line "このかりはわすれないぞ"
	done

RadioTower2FBuenaShowIntroductionText:
	text "アオイ：やあアオイよ"
	para "「あいことば」という"
	line "ラジオばんぐみしってる？"
	para "ばんぐみでいったことばを"
	line "おしえてくれたら"
	cont "ポイントをあげるの。"
	para "ポイントをあつめたら"
	line "あそこのおあねさんと"
	cont "けいひんにこうかんできるよ！"
	para "ほら これがせんようの"
	line "ポイントカードよ！"
	done

RadioTower2FBuenaTuneInToMyShowText:
	text "アオイ：わたくしのばんぐみを"
	line "きいてね！"
	done

RadioTower2FBuenaDoYouKnowPasswordText:
	text "アオイ：やあ！ばんぐみ"
	line "きいてくれた？"
	para "きょうのあいことばは？"
	done

RadioTower2FBuenaJoinTheShowText:
	text "アオイ：わあかんしゃ！"
	para "おなまえは？"
	para "……<PLAY_G> オーケー！"
	para "さあ<PLAY_G> いっしょに"
	line "さんかしよう！"
	done

RadioTower2FBuenaEveryoneSayPasswordText:
	text "アオイ：みんな"
	line "じゅんびはいい？"
	para "みんないっしょに"
	line "<PLAY_G>のためさけぼう"
	cont "さけぼう！"
	done

RadioTower2FBuenaComeBackAfterListeningText:
	text "アオイ：きいてから"
	line "またきてね！オーケー？"
	cont "！"
	done

RadioTower2FBuenaAlreadyPlayedText:
	text "アオイ：ごめんね…"
	para "1か1かいだけなの。"
	line "。"
	para "またあしたちょうせんしてね！"
	done

RadioTower2FBuenaCorrectAnswerText:
	text "アオイ：せいかい！"
	para "ほんとうにきいてるのね！"
	line "うれしいわ！"
	para "1てんゲット！おめでとう"
	done

RadioTower2FBuenaDidYouForgetText:
	text "アオイ：あら…"
	line "ちがうみたいよ…"
	para "わすれちゃったかな？"
	done

RadioTower2FBuenaThanksForComingText:
	text "アオイ：だいせいかい！"
	line "ゲストは<PLAY_G>！"
	cont "ありがとう！"
	para "リスナーのみんなも"
	line "あそびにきてね！"
	cont "まってるよ！"
	done

RadioTower2FBuenaPasswordIsHelpText:
	text "アオイ：え？きょうは…"
	line "？"
	para "「たすけて」だよ！"
	done

RadioTower2FBuenaCardIsFullText:
	text "アオイ：ポイントが"
	line "まんたんになったよ！"
	para "すてきなけいひんと"
	line "こうかんしてね！"
	done

RadioTower2FBuenaTuneInAfterSixText:
	text "アオイ：まいばん6じー"
	line "0じにきいてね！"
	cont "！"
	para "おわったらぜひ"
	line "あそびにきてね！"
	done

RadioTower2FBuenaNoBlueCardText:
	text "アオイ：ブルーカード"
	line "わすれちゃった？"
	para "カードがないと"
	line "あげられないの。"
	done

RadioTower2FBuenaOfferPhoneNumberText:
	text "アオイ：30てんも"
	line "たまったんだね！"
	cont "すごいよ！"
	para "とくべつなけいひんはない"
	line "んだけど…"
	para "<PLAY_G>はよく"
	line "きてくれるから"
	cont "とくべつサービスするよ！"
	para "でんわばんごうを"
	line "こうかんしない？"
	done

RadioTower2FBuenaOfferNumberAgainText:
	text "アオイ：<PLAY_G> "
	line "ばんごうとうろくする？"
	cont "？"
	done

RadioTower2FRegisteredBuenasNumberText:
	text "<PLAYER>はアオイの"
	line "ばんごうをとうろくした！"
	done

RadioTower2FBuenaCallMeText:
	text "アオイ：でんわ"
	line "まってるからね！"
	done

RadioTower2FBuenaSadRejectedText:
	text "アオイ：あら…"
	line "とくべつなのに…"
	done

RadioTower2FBuenaYourPhoneIsFullText:
	text "アオイ：<PLAY_G>の"
	line "でんわちょういっぱい"
	cont "みたいね…"
	done

RadioTower2FBuenaReceptionistPointsForPrizesText:
	text "ためたポイントで"
	line "すきなけいひんと"
	cont "こうかんできるわよ！"
	done

RadioTower2FBuenaReceptionistNoCardText:
	text "ブルーカードがないと"
	line "こうかんできないよ。"
	cont "わすれないでね！"
	done

RadioTower2FSalesSignText:
	text "2かい はんばいぶ"
	done

RadioTower2FOaksPKMNTalkSignText:
	text "オーキドはかせの"
	line "ポケモンこうざ"
	para "おとなきラジオばんぐみ"
	line "！"
	done

RadioTower2FPokemonRadioSignText:
	text "いつでもどこでも"
	line "ポケモンラジオ"
	done

RadioTower2F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  0,  0, RADIO_TOWER_3F, 1
	warp_event 15,  0, RADIO_TOWER_1F, 3

	def_coord_events

	def_bg_events
	bg_event  3,  0, BGEVENT_READ, RadioTower2FSalesSign
	bg_event  5,  0, BGEVENT_READ, RadioTower2FOaksPKMNTalkSign
	bg_event  9,  1, BGEVENT_READ, RadioTower2FBookshelf
	bg_event 10,  1, BGEVENT_READ, RadioTower2FBookshelf
	bg_event 11,  1, BGEVENT_READ, RadioTower2FBookshelf
	bg_event 13,  0, BGEVENT_READ, RadioTower2FPokemonRadioSign

	def_object_events
	object_event  6,  6, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, RadioTower2FSuperNerdScript, EVENT_GOLDENROD_CITY_CIVILIANS
	object_event 17,  2, SPRITE_TEACHER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, RadioTower2FTeacherScript, -1
	object_event  1,  4, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerGruntM4, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event  8,  4, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerGruntM5, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event  4,  1, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerGruntM6, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event 10,  5, SPRITE_ROCKET_GIRL, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerGruntF2, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event  0,  1, SPRITE_BLACK_BELT, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, RadioTower2FBlackBelt1Script, EVENT_RADIO_TOWER_BLACKBELT_BLOCKS_STAIRS
	object_event  1,  1, SPRITE_BLACK_BELT, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, RadioTower2FBlackBelt2Script, EVENT_RADIO_TOWER_CIVILIANS_AFTER
	object_event 12,  1, SPRITE_JIGGLYPUFF, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, RadioTowerJigglypuff, -1
	object_event 14,  5, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, Buena, -1
	object_event 12,  7, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, RadioTowerBuenaPrizeReceptionist, EVENT_GOLDENROD_CITY_CIVILIANS
