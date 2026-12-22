	object_const_def
	const ROUTE41_OLIVINE_RIVAL1
	const ROUTE41_OLIVINE_RIVAL2
	const ROUTE41_OLIVINE_RIVAL3
	const ROUTE41_OLIVINE_RIVAL4
	const ROUTE41_OLIVINE_RIVAL5
	const ROUTE41_SWIMMER_GIRL1
	const ROUTE41_SWIMMER_GIRL2
	const ROUTE41_SWIMMER_GIRL3
	const ROUTE41_SWIMMER_GIRL4
	const ROUTE41_SWIMMER_GIRL5

Route41_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerSwimmerfKaylee:
	trainer SWIMMERF, KAYLEE, EVENT_BEAT_SWIMMERF_KAYLEE, SwimmerfKayleeSeenText, SwimmerfKayleeBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmerfKayleeAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmerfSusie:
	trainer SWIMMERF, SUSIE, EVENT_BEAT_SWIMMERF_SUSIE, SwimmerfSusieSeenText, SwimmerfSusieBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmerfSusieAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmerfDenise:
	trainer SWIMMERF, DENISE, EVENT_BEAT_SWIMMERF_DENISE, SwimmerfDeniseSeenText, SwimmerfDeniseBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmerfDeniseAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmerfKara:
	trainer SWIMMERF, KARA, EVENT_BEAT_SWIMMERF_KARA, SwimmerfKaraSeenText, SwimmerfKaraBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmerfKaraAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmerfWendy:
	trainer SWIMMERF, WENDY, EVENT_BEAT_SWIMMERF_WENDY, SwimmerfWendySeenText, SwimmerfWendyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmerfWendyAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmermCharlie:
	trainer SWIMMERM, CHARLIE, EVENT_BEAT_SWIMMERM_CHARLIE, SwimmermCharlieSeenText, SwimmermCharlieBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmermCharlieAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmermGeorge:
	trainer SWIMMERM, GEORGE, EVENT_BEAT_SWIMMERM_GEORGE, SwimmermGeorgeSeenText, SwimmermGeorgeBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmermGeorgeAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmermBerke:
	trainer SWIMMERM, BERKE, EVENT_BEAT_SWIMMERM_BERKE, SwimmermBerkeSeenText, SwimmermBerkeBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmermBerkeAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmermKirk:
	trainer SWIMMERM, KIRK, EVENT_BEAT_SWIMMERM_KIRK, SwimmermKirkSeenText, SwimmermKirkBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmermKirkAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmermMathew:
	trainer SWIMMERM, MATHEW, EVENT_BEAT_SWIMMERM_MATHEW, SwimmermMathewSeenText, SwimmermMathewBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmermMathewAfterBattleText
	waitbutton
	closetext
	end

Route41Rock: ; unreferenced
	jumpstd SmashRockScript

Route41HiddenMaxEther:
	hiddenitem MAX_ETHER, EVENT_ROUTE_41_HIDDEN_MAX_ETHER

SwimmermCharlieSeenText:
	text "ここいらの海は"
	line "暖かいからだも"
	cont "ほぐれていいか"
	cont "んじだちょっと"
	cont "相手してやろう！"

	para "いいよ、相手に"
	line "な<TM> あげる！"
	done

SwimmermCharlieBeatenText:
	text "ふふやけた<……>"
	done

SwimmermCharlieAfterBattleText:
	text "こうや<TM>うかんで"
	line "るとここちいいよな"
	done

SwimmermGeorgeSeenText:
	text "ちょっとつかれて"
	line "きたぼくがか<KOUGEKI>ら"
	cont "きみの<POKEMON>をか"
	cont "してくれない？"
	done

SwimmermGeorgeBeatenText:
	text "はあはあ"
	done

SwimmermGeorgeAfterBattleText:
	text "タンバまで遠いなあ"
	line "アサギにもどるのも"
	cont "つらそうだしどうし"
	cont "ようかな？"

	para "アサギへ"
	line "もどるのも"
	cont "たいへん だ。"

	para "どうしよう かな？"
	done

SwimmermBerkeSeenText:
	text "うずでかこまれたし"
	line "ま秘密があるとおも"
	cont "わんか？"

	para "きっと なにか"
	line "秘密が あるぞ！"
	done

SwimmermBerkeBeatenText:
	text "きみの強さきっと"
	line "秘密があるー！"
	done

SwimmermBerkeAfterBattleText:
	text "あらしの夜のは"
	line "なしだ"

	para "うずまきじまから"
	line "大きな<POKEMON>が"
	cont "ぎんいろのはねを"
	cont "ちらしながらとんで"
	cont "い<KOUGEKI>のみたこと"
	cont "あるよ"

	para "ぎんいろの"
	line "つばさから"
	cont "はねが おちていた"
	cont "ぞ。"
	done

SwimmermKirkSeenText:
	text "この海はなみがは"
	line "げしくて泳いでても"
	cont "つかれちゃうよ"

	para "泳ぐと すぐ"
	line "つかれる ぞ。"
	done

SwimmermKirkBeatenText:
	text "ばばてた"
	done

SwimmermKirkAfterBattleText:
	text "しおのながれにじゃ"
	line "まされてあのしまに"
	cont "たどりつけないんだ"
	done

SwimmermMathewSeenText:
	text "きみもうずまきじ"
	line "まの秘密をさぐりに"
	cont "きたのか？"
	done

SwimmermMathewBeatenText:
	text "ううてごわい"
	done

SwimmermMathewAfterBattleText:
	text "うずまきじまの"
	line "秘密<……>とりあえず"
	cont "中はまっくらだ！"

	para "なかは まっくら"
	line "ぞ！"
	done

SwimmerfKayleeSeenText:
	text "友達といっしょに"
	line "うずまきじまを"
	cont "探検するの！"

	para "友達と 探検"
	line "するんだよ。"
	done

SwimmerfKayleeBeatenText:
	text "ふーんそうなんだ"
	done

SwimmerfKayleeAfterBattleText:
	text "うずまきじまの"
	line "ちかにはおっきな"
	cont "<POKEMON>がいる"
	cont "らしいけどどんな"
	cont "<POKEMON>かしら？"

	para "どんな <POKEMON>か"
	line "きに なるなあ。"
	done

SwimmerfSusieSeenText:
	text "あら？<POKEMON>に"
	line "の<TM>なんだか"
	cont "ゆうがですわね"
	done

SwimmerfSusieBeatenText:
	text "がっかりですわ"
	done

SwimmerfSusieAfterBattleText:
	text "ラプラスにの<KOUGEKI>"
	line "少年そんなうたな"
	cont "か<KOUGEKI>かしら？"
	done

SwimmerfDeniseSeenText:
	text "いい天気なの"
	line "よね<……>うっと"
	cont "りしちゃう"
	done

SwimmerfDeniseBeatenText:
	text "やーん"
	done

SwimmerfDeniseAfterBattleText:
	text "ひやけはおはだの"
	line "てんてき"

	para "だから<TM>クりーム"
	line "はぬ<TM>ないわうみ"
	cont "がよごれちゃうもの"

	para "うみを よごさない"
	line "ぞ。"
	done

SwimmerfKaraSeenText:
	text "およぎながら休むと"
	line "きはたちおよぎを"
	cont "すればいいの"
	cont "よつかれもとれて"
	cont "元気いっぱい！"

	para "いきを ととのえて"
	line "体力を 回復"
	cont "できる ぞ。"
	done

SwimmerfKaraBeatenText:
	text "もう！あなたのほう"
	line "が元気いっぱいね！"
	done

SwimmerfKaraAfterBattleText:
	text "そういえばしまの"
	line "おくからなにかの"
	cont "なきごえがきこえて"
	cont "きたわ"
	done

SwimmerfWendySeenText:
	text "夜になるとね"
	line "ヒトデマンが"
	cont "すいめん近くに"
	cont "あつま<TM>くるのよ"
	done

SwimmerfWendyBeatenText:
	text "<……>あらあら"
	done

SwimmerfWendyAfterBattleText:
	text "あつま<KOUGEKI>"
	line "ヒトデマンいっ"
	cont "せいに光だすの！"
	cont "こわい暗いにきれい"
	cont "だ<KOUGEKI>わ！"

	para "こわい くらい"
	line "きれい なのよ。"
	done

Route41_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 12, 17, WHIRL_ISLAND_NW, 1
	warp_event 36, 19, WHIRL_ISLAND_NE, 1
	warp_event 12, 37, WHIRL_ISLAND_SW, 1
	warp_event 36, 45, WHIRL_ISLAND_SE, 1

	def_coord_events

	def_bg_events
	bg_event  9, 35, BGEVENT_ITEM, Route41HiddenMaxEther

	def_object_events
	object_event 32,  6, SPRITE_OLIVINE_RIVAL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerSwimmermCharlie, -1
	object_event 46,  8, SPRITE_OLIVINE_RIVAL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerSwimmermGeorge, -1
	object_event 20, 26, SPRITE_OLIVINE_RIVAL, SPRITEMOVEDATA_SPINCOUNTERCLOCKWISE, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerSwimmermBerke, -1
	object_event 32, 30, SPRITE_OLIVINE_RIVAL, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerSwimmermKirk, -1
	object_event 19, 46, SPRITE_OLIVINE_RIVAL, SPRITEMOVEDATA_SPINCOUNTERCLOCKWISE, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerSwimmermMathew, -1
	object_event 17,  4, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 3, TrainerSwimmerfKaylee, -1
	object_event 23, 19, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 3, TrainerSwimmerfSusie, -1
	object_event 27, 34, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 3, TrainerSwimmerfDenise, -1
	object_event 44, 28, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 4, TrainerSwimmerfKara, -1
	object_event  9, 50, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 2, TrainerSwimmerfWendy, -1
