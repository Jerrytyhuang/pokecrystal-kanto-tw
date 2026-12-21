	object_const_def
	const RADIOTOWER1F_RECEPTIONIST
	const RADIOTOWER1F_LASS
	const RADIOTOWER1F_YOUNGSTER
	const RADIOTOWER1F_ROCKET
	const RADIOTOWER1F_LUCKYNUMBERMAN
	const RADIOTOWER1F_CARD_WOMAN

RadioTower1F_MapScripts:
	def_scene_scripts

	def_callbacks

RadioTower1FReceptionistScript:
	faceplayer
	opentext
	checkflag ENGINE_ROCKETS_IN_RADIO_TOWER
	iftrue .Rockets
	writetext RadioTower1FReceptionistWelcomeText
	waitbutton
	closetext
	end

.Rockets:
	writetext RadioTower1FReceptionistNoToursText
	waitbutton
	closetext
	end

RadioTower1FLuckyNumberManScript:
	faceplayer
	opentext
	writetext RadioTower1FLuckyNumberManAskToPlayText
	promptbutton
	special CheckLuckyNumberShowFlag
	iffalse .skip
	special ResetLuckyNumberShowFlag
.skip
	special PrintTodaysLuckyNumber
	checkflag ENGINE_LUCKY_NUMBER_SHOW
	iftrue .GameOver
	writetext RadioTower1FLuckyNumberManThisWeeksIdIsText
	promptbutton
	closetext
	applymovement RADIOTOWER1F_LUCKYNUMBERMAN, RadioTower1FLuckyNumberManGoToPCMovement
	opentext
	writetext RadioTower1FLuckyNumberManCheckIfMatchText
	promptbutton
	waitsfx
	writetext RadioTower1FLuckyNumberManDotDotDotText
	playsound SFX_DEX_FANFARE_20_49
	waitsfx
	promptbutton
	special CheckForLuckyNumberWinners
	closetext
	applymovement RADIOTOWER1F_LUCKYNUMBERMAN, RadioTower1FLuckyNumberManReturnToPlayerMovement
	opentext
	ifequal 1, .FirstPlace
	ifequal 2, .SecondPlace
	ifequal 3, .ThirdPlace
	sjump .NoPrize

.GameOver:
	writetext RadioTower1FLuckyNumberManComeAgainText
	waitbutton
	closetext
	end

.FirstPlace:
	writetext RadioTower1FLuckyNumberManPerfectMatchText
	playsound SFX_1ST_PLACE
	waitsfx
	promptbutton
	giveitem MASTER_BALL
	iffalse .BagFull
	itemnotify
	setflag ENGINE_LUCKY_NUMBER_SHOW
	sjump .GameOver

.SecondPlace:
	writetext RadioTower1FLuckyNumberManOkayMatchText
	playsound SFX_2ND_PLACE
	waitsfx
	promptbutton
	giveitem EXP_SHARE
	iffalse .BagFull
	itemnotify
	setflag ENGINE_LUCKY_NUMBER_SHOW
	sjump .GameOver

.ThirdPlace:
	writetext RadioTower1FLuckyNumberManWeakMatchText
	playsound SFX_3RD_PLACE
	waitsfx
	promptbutton
	giveitem PP_UP
	iffalse .BagFull
	itemnotify
	setflag ENGINE_LUCKY_NUMBER_SHOW
	sjump .GameOver

.NoPrize:
	writetext RadioTower1FLuckyNumberManNoneOfYourIDNumbersMatchText
	waitbutton
	closetext
	end

.BagFull:
	writetext RadioTower1FLuckyNumberManNoRoomForYourPrizeText
	waitbutton
	closetext
	end

RadioTower1FRadioCardWomanScript:
	faceplayer
	opentext
	checkflag ENGINE_RADIO_CARD
	iftrue .GotCard
	writetext RadioTower1FRadioCardWomanOfferQuizText
	yesorno
	iffalse .NoQuiz
	writetext RadioTower1FRadioCardWomanQuestion1Text
	yesorno
	iffalse .WrongAnswer
	playsound SFX_ELEVATOR_END
	waitsfx
	writetext RadioTower1FRadioCardWomanQuestion2Text
	yesorno
	iffalse .WrongAnswer
	playsound SFX_ELEVATOR_END
	waitsfx
	writetext RadioTower1FRadioCardWomanQuestion3Text
	yesorno
	iftrue .WrongAnswer
	playsound SFX_ELEVATOR_END
	waitsfx
	writetext RadioTower1FRadioCardWomanQuestion4Text
	yesorno
	iffalse .WrongAnswer
	playsound SFX_ELEVATOR_END
	waitsfx
	writetext RadioTower1FRadioCardWomanQuestion5Text
	yesorno
	iftrue .WrongAnswer
	playsound SFX_ELEVATOR_END
	waitsfx
	writetext RadioTower1FRadioCardWomanYouWinText
	promptbutton
	getstring STRING_BUFFER_4, .RadioCardText
	scall .ReceiveItem
	writetext RadioTower1FPokegearIsARadioText
	promptbutton
	setflag ENGINE_RADIO_CARD
.GotCard:
	writetext RadioTower1FRadioCardWomanTuneInText
	waitbutton
	closetext
	end

.RadioCardText:
	db "アールエーディーアイオー シーエーアールディー@"

.ReceiveItem:
	jumpstd ReceiveItemScript
	end

.WrongAnswer:
	playsound SFX_WRONG
	writetext RadioTower1FRadioCardWomanWrongAnswerText
	waitbutton
	closetext
	end

.NoQuiz:
	writetext RadioTower1FRadioCardWomanNotTakingQuizText
	waitbutton
	closetext
	end

RadioTower1FLassScript:
	jumptextfaceplayer RadioTower1FLassText

RadioTower1FYoungsterScript:
	jumptextfaceplayer RadioTower1FYoungsterText

TrainerGruntM3:
	trainer GRUNTM, GRUNTM_3, EVENT_BEAT_ROCKET_GRUNTM_3, GruntM3SeenText, GruntM3BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GruntM3AfterBattleText
	waitbutton
	closetext
	end

RadioTower1FDirectory:
	jumptext RadioTower1FDirectoryText

RadioTower1FLuckyChannelSign:
	jumptext RadioTower1FLuckyChannelSignText

RadioTower1FLuckyNumberManGoToPCMovement:
	step RIGHT
	turn_head UP
	step_end

RadioTower1FLuckyNumberManReturnToPlayerMovement:
	step LEFT
	turn_head UP
	step_end

RadioTower1FReceptionistWelcomeText:
	text "いらっしゃいませ！"
	done

RadioTower1FReceptionistNoToursText:
	text "もうしわけありません"
	line "きょうはけんがくできません"
	done

RadioTower1FLuckyNumberManAskToPlayText:
	text "こんにちは ラッキー"
	line "ナンバーショーです！"
	para "ポケモンのアイディーばんごうを"
	line "かくにんしますか？"
	para "みごとあたれば"
	line "しょうひんをプレゼント！"
	done

RadioTower1FLuckyNumberManThisWeeksIdIsText:
	text "いましゅうのばんごうは"
	line "@"
	text_ram wStringBuffer3
	text "。"
	done

RadioTower1FLuckyNumberManCheckIfMatchText:
	text "あたっているか"
	line "しらべてみましょう！"
	done

RadioTower1FLuckyNumberManDotDotDotText:
	text "<……>"
	line "<……>"
	done

RadioTower1FLuckyNumberManComeAgainText:
	text "またらいしゅう"
	line "ちょうせんしてくださいね！"
	done

RadioTower1FLuckyNumberManPerfectMatchText:
	text "わあ！5ケタ"
	line "すべていっちです！"
	para "とくしょうがでました！"
	para "マスターボールどうぞ"
	done

RadioTower1FLuckyNumberManOkayMatchText:
	text "おっ した3ケタいっち！"
	line "！"
	para "2とうのがくしゅう"
	line "そうちをどうぞ！"
	done

RadioTower1FLuckyNumberManWeakMatchText:
	text "あっ した2ケタいっち！"
	line "！"
	para "3とうのポイントアップ"
	line "をどうぞ！"
	done

RadioTower1FLuckyNumberManNoneOfYourIDNumbersMatchText:
	text "ざんねんですがいっちした"
	line "アイディーはありませんでした"
	done

RadioTower1FLuckyNumberManNoRoomForYourPrizeText:
	text "バッグがいっぱいで"
	line "うけとれませんよ。"
	para "そらきをつくってから"
	line "またきてくださいね。"
	done

RadioTower1FRadioCardWomanOfferQuizText:
	text "ただいまとくべつクイズ"
	line "をかいさいちゅうです！"
	para "5もんつづけてせいかいで"
	line "ラジオカードしんてい！"
	para "ポケギアにさせば"
	line "いつでもどこでも"
	cont "ラジオがきけますよ！"
	para "ちょうせんしますか？"
	done

RadioTower1FRadioCardWomanQuestion1Text:
	text "だい1もん:"
	para "あさにしかでてこない"
	line "ポケモンはいる？"
	done

RadioTower1FRadioCardWomanQuestion2Text:
	text "せいかい！だい2もん:"
	para "これはほんとう？"
	para "「ショップではきのみ"
	line "はかえない。」"
	done

RadioTower1FRadioCardWomanQuestion3Text:
	text "だいせいかい！だい3もん:"
	para "ひでんマシン01は"
	line "フラッシュである？"
	done

RadioTower1FRadioCardWomanQuestion4Text:
	text "いいちょうし！だい4もん:"
	line "どうぞ！"
	para "キキョウジムの"
	line "とりつかいリーダーの"
	cont "なまえはハヤト？"
	done

RadioTower1FRadioCardWomanQuestion5Text:
	text "すごい！またせいかい！"
	line "さいごのもんだいです:"
	para "コガネゲームコーナー"
	line "のスロットのえがらに"
	cont "ヒトカゲはある？"
	done

RadioTower1FRadioCardWomanYouWinText:
	text "ピンポーン！ぜんもんせいかい"
	line "！"
	para "しょうひんのラジオカードを"
	line "どうぞ！"
	done

RadioTower1FPokegearIsARadioText:
	text "<PLAYER>のポケギア"
	line "がラジオとして"
	cont "つかえるようになった！"
	done

RadioTower1FRadioCardWomanTuneInText:
	text "これからもラジオを"
	line "よろしくおねがいします"
	done

RadioTower1FRadioCardWomanWrongAnswerText:
	text "あーっ ざんねんはずれ！"
	line "またちょうせんしてね。"
	cont "！"
	done

RadioTower1FRadioCardWomanNotTakingQuizText:
	text "そうですか。きが"
	line "むいたらまたどうぞ。"
	cont "。"
	done

RadioTower1FLassText:
	text "マイクっていいディージェイね"
	line "あまいこえでうっとり"
	cont "しちゃうわ！"
	done

RadioTower1FYoungsterText:
	text "ポケモンこうざの"
	line "クルミちゃんだいすき！"
	para "まだこえしかきいたこと"
	line "ないんだけどね。"
	done

GruntM3SeenText:
	text "ラジオとうを"
	line "のっとったぜ！"
	para "ロケットだんのほんとうの"
	line "おそろしさをおしえてやる"
	cont "！"
	para "おれたちのつよさを"
	line "おもいしらせてやる！"
	done

GruntM3BeatenText:
	text "つよいな！おまえには"
	line "ちゅういしないとな……"
	done

GruntM3AfterBattleText:
	text "けいかくがじゃまされる。"
	line "ほかのやつらに"
	cont "しらせないと……"
	done

RadioTower1FDirectoryText:
	text "１かい うけつけ"
	line "２かい はんばいぶ"
	para "３かい じんじぶ"
	line "４かい せいさくぶ"
	para "５かい きょくちょうしつ"
	done

RadioTower1FLuckyChannelSignText:
	text "ラッキーチャンネル！"
	para "アイディーばんごうでしょうひんを"
	line "あてよう！"
	para "どんどんこうかんして"
	line "いろんなアイディーばんごうを"
	cont "あつめよう！"
	done

RadioTower1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, GOLDENROD_CITY, 11
	warp_event  3,  7, GOLDENROD_CITY, 11
	warp_event 15,  0, RADIO_TOWER_2F, 2

	def_coord_events

	def_bg_events
	bg_event  3,  0, BGEVENT_READ, RadioTower1FDirectory
	bg_event 13,  0, BGEVENT_READ, RadioTower1FLuckyChannelSign

	def_object_events
	object_event  5,  6, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, RadioTower1FReceptionistScript, -1
	object_event 16,  4, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, RadioTower1FLassScript, EVENT_GOLDENROD_CITY_CIVILIANS
	object_event 15,  4, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, RadioTower1FYoungsterScript, EVENT_GOLDENROD_CITY_CIVILIANS
	object_event 14,  1, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerGruntM3, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event  8,  6, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, RadioTower1FLuckyNumberManScript, EVENT_GOLDENROD_CITY_CIVILIANS
	object_event 12,  6, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, RadioTower1FRadioCardWomanScript, EVENT_GOLDENROD_CITY_CIVILIANS
