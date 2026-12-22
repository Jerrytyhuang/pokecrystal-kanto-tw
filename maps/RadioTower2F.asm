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
	line "きけるからね！"
	cont "どこでもラジオを"
	cont "聞いてくれよ！"
	done

RadioTower2FTeacherText:
	text "ラジオからなが"
	line "れるこもりうたで"
	cont "も<POKEMON>はねむっ"
	cont "ちゃうのよ"
	done

RadioTower2FTeacherText_Rockets:
	text "ラジオきょくを"
	line "せんりょうしてど"
	cont "うするつもりなのか"
	cont "しら<……>？"
	done

RadioTowerJigglypuffText:
	text "プりンちゃん「ぷ"
	line "う<……>ぷぷう<……>"
	done

RadioTower2FBlackBelt1Text:
	text "ここからうえは"
	line "かんけいしゃいが"
	cont "いたちいりきんしな"
	cont "んだ<……>"
	para "昔はそんなこと"
	line "なか<KOUGEKI>のにいまの"
	cont "きょくちょうおか"
	cont "しいよ"
	done

RadioTower2FBlackBelt2Text:
	text "どこでもけんがくじ"
	line "ゆうだよ昔のように"
	cont "優しいきょくちょう"
	cont "にもど<KOUGEKI>んだよ！"
	para "局長も元のように"
	line "優しくなりました。"
	done

GruntM4SeenText:
	text "3ねんまえロケット"
	line "団はかいさんに"
	cont "おいこまれた<……>"
	done

GruntM4BeatenText:
	text "ぐうかわいくな"
	line "いやつ"
	done

GruntM4AfterBattleText:
	text "おまえなんかに"
	line "復活のじゃまは"
	cont "させないぞ！"
	done

GruntM5SeenText:
	text "おれたちは"
	line "<POKEMON>マフィ"
	cont "ア<ROCKET>！悪い"
	cont "ことだいすきなのさ"
	para "おっとおじけづい"
	line "たか？"
	done

GruntM5BeatenText:
	text "せいぎのみかたの"
	line "つもりか？"
	done

GruntM5AfterBattleText:
	text "べつにおれたちは"
	line "悪いことしてる"
	cont "わけじゃない！"
	cont "ただすきなことを"
	cont "してるだけさ"
	done

GruntM6SeenText:
	text "おいおい！"
	line "おれたちのじゃまを"
	cont "するんじゃねえ"
	done

GruntM6BeatenText:
	text "うう<……>まい<KOUGEKI>"
	done

GruntM6AfterBattleText:
	text "かんぶたちはここを"
	line "のっとりでかいこと"
	cont "をするつもりらしい"
	cont "さーてなにをするの"
	cont "かな？"
	para "大きな計画があるみ"
	line "たいだけど何かな？"
	done

GruntF2SeenText:
	text "ほほほ！簡単に"
	line "せんりょうできてた"
	cont "いくつだ<KOUGEKI>の！"
	para "あなたたのしませて"
	line "くれる？"
	para "たいくつしのぎにな"
	line "れ！"
	done

GruntF2BeatenText:
	text "あなたなにもの！？"
	done

GruntF2AfterBattleText:
	text "私より強いなん"
	line "て<……>"
	done

RadioTower2FBuenaShowIntroductionText:
	text "アオイ「はーい"
	line "私アオイ！"
	para "あい言葉<TM>いう"
	line "ラジオばんぐみ"
	cont "知<TM>る？"
	para "このばんぐみで"
	line "ながれ<WATASHI>あい"
	cont "言葉を私に教えると"
	cont "ポイントをも"
	cont "らえるの"
	para "そのポイントをた"
	line "めるとそこにいるお"
	cont "姉さんがすてきなけ"
	cont "いひんと交換してく"
	cont "れるのよ！"
	para "はい！"
	done

RadioTower2FBuenaTuneInToMyShowText:
	text "アオイ「私のあい"
	line "言葉ばんぐみを"
	cont "よろしくね！"
	done

RadioTower2FBuenaDoYouKnowPasswordText:
	text "アオイ「私のラジオ"
	line "ばんぐみきいてくれ"
	cont "たかな？"
	para "今日のあい言葉覚え"
	line "てる？"
	done

RadioTower2FBuenaJoinTheShowText:
	text "アオイ「わーどうも"
	line "ありがとう！"
	cont "えっとーおなま"
	cont "えは？"
	para "<……><PLAY_G>ね！"
	para "それじゃ<PLAY_G>"
	line "もばんぐみにさんか"
	cont "してね！"
	para "さあ<PLAY_G>、"
	line "いっしょに参加し"
	cont "よう！"
	done

RadioTower2FBuenaEveryoneSayPasswordText:
	text "アオイ「みんないく"
	line "わよ！"
	para "<PLAY_G>がこたえ"
	line "るきょうのあい言葉"
	done

RadioTower2FBuenaComeBackAfterListeningText:
	text "アオイ「それじゃば"
	line "んぐみをきいたらま"
	cont "たきてね！"
	done

RadioTower2FBuenaAlreadyPlayedText:
	text "アオイ「ごめんねー"
	line "問題にこたえられる"
	cont "のはいちにちいっか"
	cont "いだけなの"
	para "また明日きてね！"
	para "また明日ちょうせん"
	line "してね！"
	done

RadioTower2FBuenaCorrectAnswerText:
	text "アオイ「きゃーせい"
	line "かいよ！"
	para "ちゃんと聞い"
	line "てくれたのね！"
	cont "うれしいなー"
	para "はい1ポイントあげ"
	line "まーす！おめでと"
	cont "う！！"
	done

RadioTower2FBuenaDidYouForgetText:
	text "アオイ「あーん"
	line "残念はずれでーす！"
	para "あい言葉わすれ"
	line "ちゃ<KOUGEKI>かな？"
	done

RadioTower2FBuenaThanksForComingText:
	text "アオイ「はい！"
	line "今こたえてくれたの"
	cont "は<PLAY_G>"
	cont "でしたー！どうも"
	cont "ありがとう"
	para "みんなもきてね！"
	line "ま<TM>まーす！"
	done

RadioTower2FBuenaPasswordIsHelpText:
	text "アオイ「えっ！"
	line "今日のあい言葉？"
	para "もちろんたすけてー"
	line "でしょ！"
	done

RadioTower2FBuenaCardIsFullText:
	text "アオイ「ポイントが"
	line "もういっぱいです！"
	para "けいひんと"
	line "交換してね！"
	done

RadioTower2FBuenaTuneInAfterSixText:
	text "アオイ「あい言葉ば"
	line "んぐみは毎日ごご"
	cont "6じから0じまで"
	cont "や<TM>まーす！"
	para "ばんぐみきいたらき"
	line "てね！"
	done

RadioTower2FBuenaNoBlueCardText:
	text "アオイ「あら？"
	line "ブルーカードを"
	cont "持<TM>くるのわすれ"
	cont "ちゃ<KOUGEKI>かな？"
	para "ブルーカードが"
	line "ないとポイントを"
	cont "あげられないの…"
	done

RadioTower2FBuenaOfferPhoneNumberText:
	text "アオイ：30てんも"
	line "たま<KOUGEKI>んだね！"
	cont "すごいよ！"
	para "特別なけいひんは"
	line "ないんだけど…"
	para "<PLAY_G>はよく"
	line "きてくれるから特別"
	cont "サービスするよ！"
	para "電話番号を交換し"
	line "ない？"
	done

RadioTower2FBuenaOfferNumberAgainText:
	text "アオイ「<PLAY_G>"
	line "私の電話番号と"
	cont "うろくする？"
	done

RadioTower2FRegisteredBuenasNumberText:
	text "<PLAYER>はアオイ"
	line "の電話番号をと"
	cont "うろく下！"
	done

RadioTower2FBuenaCallMeText:
	text "アオイ「電話ま<TM>"
	line "るね！"
	done

RadioTower2FBuenaSadRejectedText:
	text "アオイ「えー特別だ"
	line "いサービスなのに"
	cont "なあ…"
	done

RadioTower2FBuenaYourPhoneIsFullText:
	text "アオイ「<PLAY_G>"
	line "のでんわいっぱいで"
	cont "とうろくできな"
	cont "いよー"
	done

RadioTower2FBuenaReceptionistPointsForPrizesText:
	text "たま<KOUGEKI>ポイントを"
	line "つかえばこちらで"
	cont "おすきなけいひんと"
	cont "交換できます！"
	done

RadioTower2FBuenaReceptionistNoCardText:
	text "ブルーカードを"
	line "持<TM>いない時計ひ"
	cont "んと交換できません"
	done

RadioTower2FSalesSignText:
	text "2かい<……>えい"
	line "ぎょうぶ"
	done

RadioTower2FOaksPKMNTalkSignText:
	text "オーキド博士の"
	line "<POKEMON>こうざこう"
	cont "ひょうほうそ宇宙！"
	para "大人気ラジオ番組！"
	done

RadioTower2FPokemonRadioSignText:
	text "24時間いつでもどこ"
	line "でも<POKEMON>ラジオ"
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
