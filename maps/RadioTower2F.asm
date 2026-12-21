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
	line "きけるわよ。"
	cont "周波数を"
	cont "合わせてみてね！"
	done

RadioTower2FTeacherText:
	text "ラジオの子守うたな"
	line "ら"
	cont "ポケモンもねむるか"
	cont "も"
	cont "しれないね。"
	done

RadioTower2FTeacherText_Rockets:
	text "どうしてラジオとう"
	line "を"
	cont "せんりょうするんだ"
	cont "ろう？"
	done

RadioTowerJigglypuffText:
	text "プリン:プリーン…"
	done

RadioTower2FBlackBelt1Text:
	text "すみません、関係者"
	line "以外は立入禁止です"
	cont "。"
	para "前はちがったのに…"
	line "局長の様子が"
	cont "おかしいんです…"
	done

RadioTower2FBlackBelt2Text:
	text "ご自由に見学どうぞ"
	line "！"
	para "局長も元のように"
	line "優しくなりました。"
	done

GruntM4SeenText:
	text "3年前に解散させら"
	line "れ"
	cont "たが、ここで再び"
	cont "復活するのだ！"
	done

GruntM4BeatenText:
	text "うわ！調子に乗るな"
	line "！"
	done

GruntM4AfterBattleText:
	text "復活計画のじゃまは"
	line "絶対にさせないぞ！"
	done

GruntM5SeenText:
	text "ポケモンをうばいと"
	line "る"
	cont "ロケット団だ！"
	para "悪事は楽しいぜ！"
	line "こわいか？"
	done

GruntM5BeatenText:
	text "正義の味方の"
	line "つもりか？"
	done

GruntM5AfterBattleText:
	text "毎日悪事してる訳じ"
	line "ゃ"
	cont "ない。好きなことを"
	cont "やってるだけさ。"
	done

GruntM6SeenText:
	text "おいおいじゃまだぜ"
	line "！"
	done

GruntM6BeatenText:
	text "うわあ、降参だ。"
	done

GruntM6AfterBattleText:
	text "幹部がここをせんり"
	line "ょう"
	cont "している。"
	para "大きな計画がある"
	line "みたいだけど何かな"
	cont "？"
	done

GruntF2SeenText:
	text "ハハハ！"
	para "つまらんな、"
	line "せんりょうも"
	cont "簡単すぎるぜ！"
	para "たいくつしのぎにな"
	line "れ！"
	done

GruntF2BeatenText:
	text "な、何者だ！？"
	done

GruntF2AfterBattleText:
	text "オレに勝つとは…"
	line "この借りは忘れない"
	cont "ぞ"
	done

RadioTower2FBuenaShowIntroductionText:
	text "アオイ:やあアオイ"
	line "よ"
	para "「あい言葉」という"
	line "ラジオ番組知ってる"
	cont "？"
	para "番組で言った言葉を"
	line "教えてくれたら"
	cont "ポイントをあげるの"
	cont "。"
	para "ポイントを集めたら"
	line "あそこのお姉さんと"
	cont "景品に効果んできる"
	cont "よ！"
	para "ほら、これが専用の"
	line "ポイントカードよ！"
	done

RadioTower2FBuenaTuneInToMyShowText:
	text "アオイ:私の番組を"
	line "きいてね！"
	done

RadioTower2FBuenaDoYouKnowPasswordText:
	text "アオイ:やあ！番組"
	line "きいてくれた？"
	para "今日の合言葉は？"
	done

RadioTower2FBuenaJoinTheShowText:
	text "アオイ:わあ感謝！"
	para "お名前は？"
	para "……<PLAY_G>、オーケー"
	line "！"
	para "さあ<PLAY_G>、いっしょ"
	line "に"
	cont "参加しよう！"
	done

RadioTower2FBuenaEveryoneSayPasswordText:
	text "アオイ:みんな"
	line "準備はいい？"
	para "みんないっしょに"
	line "<PLAY_G>のためさけぼう"
	cont "さけぼう！"
	done

RadioTower2FBuenaComeBackAfterListeningText:
	text "アオイ:きいてから"
	line "また来てね！"
	cont "オーケー？"
	cont "！"
	done

RadioTower2FBuenaAlreadyPlayedText:
	text "アオイ:ごめんね…"
	para "1日1回だけなの。"
	line "。"
	para "また明日ちょうせん"
	line "してね！"
	done

RadioTower2FBuenaCorrectAnswerText:
	text "アオイ:正解！"
	para "本当にきいてるのね"
	line "！"
	cont "うれしいわ！"
	para "1点ゲット！"
	line "おめでとう"
	done

RadioTower2FBuenaDidYouForgetText:
	text "アオイ:あら…"
	line "ちがうみたいよ…"
	para "忘れちゃったかな？"
	done

RadioTower2FBuenaThanksForComingText:
	text "アオイ:大正解！"
	line "ゲストは<PLAY_G>！"
	cont "ありがとう！"
	para "リスナーのみんなも"
	line "遊びに来てね！"
	cont "待ってるよ！"
	done

RadioTower2FBuenaPasswordIsHelpText:
	text "アオイ:え？"
	line "今日は…"
	cont "？"
	para "「たすけて」だよ！"
	done

RadioTower2FBuenaCardIsFullText:
	text "アオイ:ポイントが"
	line "満タンになったよ！"
	para "すてきな景品と"
	line "効果んしてね！"
	done

RadioTower2FBuenaTuneInAfterSixText:
	text "アオイ:毎晩6じー"
	line "0じにきいてね！"
	cont "！"
	para "終わったらぜひ"
	line "遊びに来てね！"
	done

RadioTower2FBuenaNoBlueCardText:
	text "アオイ:ブルーカー"
	line "ド"
	cont "忘れちゃった？"
	para "カードがないと"
	line "あげられないの。"
	done

RadioTower2FBuenaOfferPhoneNumberText:
	text "アオイ:30点も"
	line "たまったんだね！"
	cont "すごいよ！"
	para "特別な景品はない"
	line "んだけど…"
	para "<PLAY_G>はよく"
	line "来てくれるから"
	cont "特別サービスするよ"
	cont "！"
	para "電話番号を"
	line "効果んしない？"
	done

RadioTower2FBuenaOfferNumberAgainText:
	text "アオイ:<PLAY_G>、"
	line "番号登録する？"
	cont "？"
	done

RadioTower2FRegisteredBuenasNumberText:
	text "<PLAYER>はアオイの"
	line "番号を登録した！"
	done

RadioTower2FBuenaCallMeText:
	text "アオイ:電話"
	line "待ってるからね！"
	done

RadioTower2FBuenaSadRejectedText:
	text "アオイ:あら…"
	line "特別なのに…"
	done

RadioTower2FBuenaYourPhoneIsFullText:
	text "アオイ:<PLAY_G>の"
	line "電話帳いっぱい"
	cont "みたいね…"
	done

RadioTower2FBuenaReceptionistPointsForPrizesText:
	text "貯めたポイントで"
	line "好きな景品と"
	cont "効果んできるわよ！"
	done

RadioTower2FBuenaReceptionistNoCardText:
	text "ブルーカードがない"
	line "と"
	cont "効果んできないよ。"
	cont "忘れないでね！"
	done

RadioTower2FSalesSignText:
	text "2階 はんばい部"
	done

RadioTower2FOaksPKMNTalkSignText:
	text "オーキド博士の"
	line "ポケモン講座"
	para "大人気ラジオ番組"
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
