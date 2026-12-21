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
	text "どこでも ラジオは きけるからね！"
	line "どこでも ラジオを きいてくれよ！"
	done

RadioTower2FTeacherText:
	text "ラジオから ながれる こもりうたでも"
	line "ポケモンは ねむっちゃうのよ"
	done

RadioTower2FTeacherText_Rockets:
	text "ラジオきょくを せんりょう して"
	line "どうする つもり なのかしら<……>？"
	done

RadioTowerJigglypuffText:
	text "プりンちゃん「ぷう<……> ぷぷう<……>"
	done

RadioTower2FBlackBelt1Text:
	text "ここからうえは かんけいしゃ いがい"
	line "たちいりきんし なんだ<……>"

	para "むかしは そんなこと なかったのに"
	line "いまの きょくちょう おかしいよ"
	done

RadioTower2FBlackBelt2Text:
	text "どこでも けんがく じゆう だよ"
	line "むかしの ように やさしい"
	cont "きょくちょうに もどったんだよ！"
	done

GruntM4SeenText:
	text "３ねんまえ ロケットだんは"
	line "かいさんに おいこまれた<……>"

	para "だが われわれは"
	line "ここで ふっかつ するのだ！"
	done

GruntM4BeatenText:
	text "ぐう"
	line "かわいくない やつ"
	done

GruntM4AfterBattleText:
	text "おまえ なんかに"
	line "ふっかつの じゃまは させないぞ！"
	done

GruntM5SeenText:
	text "おれたちは"
	line "ポケモン マフィア ロケットだん！"
	cont "わるいこと だいすき なのさ"

	para "おっと おじけづいたか？"
	done

GruntM5BeatenText:
	text "せいぎの みかたの つもりか？"
	done

GruntM5AfterBattleText:
	text "べつに おれたちは"
	line "わるいこと してるわけ じゃない！"
	cont "ただ すきなことを してるだけさ"
	done

GruntM6SeenText:
	text "おいおい！"
	line "おれたちの じゃまを するんじゃねえ"
	done

GruntM6BeatenText:
	text "うう<……> まいった"
	done

GruntM6AfterBattleText:
	text "かんぶたちは ここを のっとり"
	line "でかいことを する つもりらしい"
	cont "さーて なにを するのかな？"
	done

GruntF2SeenText:
	text "ほほほ！"
	line "かんたんに せんりょう できて"
	cont "たいくつ だったの！"

	para "あなた たのしませて くれる？"
	done

GruntF2BeatenText:
	text "あなた なにもの！？"
	done

GruntF2AfterBattleText:
	text "わたしより つよいなんて<……>"

	para "ゆるせない！"
	done

RadioTower2FBuenaShowIntroductionText:
	text "アオイ「はーい わたし アオイ！"

	para "あいことば っていう"
	line "ラジオばんぐみ しってる？"

	para "この ばんぐみで ながれている"
	line "あいことばを わたしに おしえると"
	cont "ポイントを もらえるの"

	para "その ポイントを ためると"
	line "そこにいる おねえさんが"
	cont "すてきな けいひんと"
	cont "こうかん してくれるのよ！"

	para "はい！"

	para "これが ポイントを ためる"
	line "カードよ！"

	para "あなたに あげるね！"
	done

RadioTower2FBuenaTuneInToMyShowText:
	text "アオイ「わたしの あいことば"
	line "ばんぐみを よろしくね！"
	done

RadioTower2FBuenaDoYouKnowPasswordText:
	text "アオイ「わたしの ラジオばんぐみ"
	line "きいて くれたかな？"

	para "きょうの あいことば おぼえてる？"
	done

RadioTower2FBuenaJoinTheShowText:
	text "アオイ「わー どうも ありがとう！"
	line "えっとー おなまえは？"

	para "<……><PLAY_G>ね！"

	para "それじゃ <PLAY_G>も"
	line "ばんぐみに さんかしてね！"
	done

RadioTower2FBuenaEveryoneSayPasswordText:
	text "アオイ「みんな いくわよ！"

	para "<PLAY_G>が こたえる"
	line "きょうの あいことば"

	para "いっちゃってー！"
	done

RadioTower2FBuenaComeBackAfterListeningText:
	text "アオイ「それじゃ"
	line "ばんぐみを きいたら"
	cont "また きてね！"
	done

RadioTower2FBuenaAlreadyPlayedText:
	text "アオイ「ごめんねー"
	line "もんだいに こたえられるのは"
	cont "いちにち いっかい だけなの"

	para "また あした きてね！"
	done

RadioTower2FBuenaCorrectAnswerText:
	text "アオイ「きゃー せいかいよ！"

	para "ちゃんと きいて くれたのね！"
	line "うれしいなー"

	para "はい １ポイント あげまーす！"
	line "おめでとう！！"
	done

RadioTower2FBuenaDidYouForgetText:
	text "アオイ「あーん"
	line "ざんねん はずれでーす！"

	para "あいことば わすれちゃったかな？"
	done

RadioTower2FBuenaThanksForComingText:
	text "アオイ「はい！"
	line "いま こたえて くれたのは"
	cont "<PLAY_G> でしたー！"
	cont "どうも ありがとう"

	para "みんなも きてね！"
	line "まってまーす！"
	done

RadioTower2FBuenaPasswordIsHelpText:
	text "アオイ「えっ！"
	line "きょうの あいことば？"

	para "もちろん たすけてー でしょ！"
	done

RadioTower2FBuenaCardIsFullText:
	text "アオイ「ポイントが"
	line "もう いっぱいです！"

	para "けいひんと こうかん してね！"
	done

RadioTower2FBuenaTuneInAfterSixText:
	text "アオイ「あいことば ばんぐみは"
	line "まいにち ごご６じから"
	cont "０じまで やってまーす！"

	para "ばんぐみ きいたら きてね！"
	done

RadioTower2FBuenaNoBlueCardText:
	text "アオイ「あら？"
	line "ブルーカードを もってくるの"
	cont "わすれちゃったかな？"

	para "ブルーカードが ないと"
	line "ポイントを あげられないの…"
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
	text "アオイ「<PLAY_G>"
	line "わたしの でんわばんごう"
	cont "とうろく する？"
	done

RadioTower2FRegisteredBuenasNumberText:
	text "<PLAYER>は アオイの"
	line "でんわばんごうを とうろく した！"
	done

RadioTower2FBuenaCallMeText:
	text "アオイ「でんわ まってるね！"
	done

RadioTower2FBuenaSadRejectedText:
	text "アオイ「えー とくべつ"
	line "だいサービス なのになあ…"
	done

RadioTower2FBuenaYourPhoneIsFullText:
	text "アオイ「<PLAY_G>の でんわ"
	line "いっぱいで とうろく できないよー"
	done

RadioTower2FBuenaReceptionistPointsForPrizesText:
	text "たまった ポイントを つかえば"
	line "こちらで おすきな けいひんと"
	cont "こうかん できます！"
	done

RadioTower2FBuenaReceptionistNoCardText:
	text "ブルーカードを もっていないと"
	line "けいひんと こうかん できません"

	para "ブルーカードを わすれずに"
	line "また きてくださいね！"
	done

RadioTower2FSalesSignText:
	text "２かい <……> えいぎょうぶ"
	done

RadioTower2FOaksPKMNTalkSignText:
	text "オーキドはかせの ポケモンこうざ"
	line "こうひょう ほうそうちゅう！"
	done

RadioTower2FPokemonRadioSignText:
	text "２４じかん いつでも"
	line "どこでも ポケモンラジオ"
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
