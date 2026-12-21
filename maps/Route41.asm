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
	text "ここは あたたかく"
	line "て"
	cont "いい きぶん だわ。"
	cont "。"

	para "いいよ、相手に"
	line "なって あげる！"
	done

SwimmermCharlieBeatenText:
	text "うわ！ ゆびが"
	line "ふやけ ちゃった！"
	done

SwimmermCharlieAfterBattleText:
	text "うみに うかんでる"
	line "と"
	cont "リラックスするでし"
	cont "ょ？"
	done

SwimmermGeorgeSeenText:
	text "つかれ ちゃった。"
	line "かったら"
	cont "ポケモンに"
	cont "のせて もらおうか"
	cont "な。"
	done

SwimmermGeorgeBeatenText:
	text "ふう、ふう…"
	done

SwimmermGeorgeAfterBattleText:
	text "タンバは"
	line "まだとおいな"
	cont "。"

	para "アサギへ"
	line "もどるのも"
	cont "たいへん だ。"

	para "どうしよう かな？"
	done

SwimmermBerkeSeenText:
	text "うずまきに"
	line "かこまれた"
	cont "しまが みえるか？"

	para "きっと なにか"
	line "秘密が あるぞ！"
	done

SwimmermBerkeBeatenText:
	text "つよさの 秘密は"
	line "いったい なんだ？"
	done

SwimmermBerkeAfterBattleText:
	text "あらしの よる…"
	line "のこと だ…"

	para "おおきな"
	line "ポケモンが"
	cont "しまから"
	cont "とびだした。"
	cont "。"

	para "ぎんいろの"
	line "つばさから"
	cont "はねが おちていた"
	cont "ぞ。"
	done

SwimmermKirkSeenText:
	text "ここは なみが"
	line "たかい。"

	para "泳ぐと すぐ"
	line "つかれる ぞ。"
	done

SwimmermKirkBeatenText:
	text "つかれ はてた！"
	done

SwimmermKirkAfterBattleText:
	text "ながれが つよくて"
	line "あの しまには"
	cont "およげ ないぞ。"
	done

SwimmermMathewSeenText:
	text "うずまきじまの"
	line "秘密を さがしに？"
	cont "？"
	done

SwimmermMathewBeatenText:
	text "おお、スタミナが"
	line "すごい な！"
	done

SwimmermMathewAfterBattleText:
	text "うずまきじまの"
	line "秘密 だけど…"

	para "なかは まっくら"
	line "ぞ！"
	done

SwimmerfKayleeSeenText:
	text "うずまきじまへ"
	line "むかって"
	cont "いるんだ。"

	para "友達と 探検"
	line "するんだよ。"
	done

SwimmerfKayleeBeatenText:
	text "そうやって 戦う"
	line "のか？"
	done

SwimmerfKayleeAfterBattleText:
	text "うずまきじまの"
	line "おくに"
	cont "おおきな"
	cont "ポケモンが"
	cont "いる らしいよ。"

	para "どんな ポケモンか"
	line "きに なるなあ。"
	done

SwimmerfSusieSeenText:
	text "ポケモンに"
	line "のるすがた"
	cont "とっても"
	cont "エレガント"
	cont "ね。"
	done

SwimmerfSusieBeatenText:
	text "ぼろまけ だわ。"
	line "……"
	done

SwimmerfSusieAfterBattleText:
	text "昔 ラプラスに"
	line "のった 男の子の"
	cont "うたが あったよね"
	cont "。"
	done

SwimmerfDeniseSeenText:
	text "いい 天気で"
	line "ぼーっと するぜ！"
	done

SwimmerfDeniseBeatenText:
	text "おおおお！"
	done

SwimmerfDeniseAfterBattleText:
	text "ひやけは はだに"
	line "悪い からな。"

	para "でも ぬらないぞ。"
	line "。"

	para "うみを よごさない"
	line "ぞ。"
	done

SwimmerfKaraSeenText:
	text "つかれたら うみに"
	line "うかんで やすめ。"

	para "いきを ととのえて"
	line "体力を 回復"
	cont "できる ぞ。"
	done

SwimmerfKaraBeatenText:
	text "おっ！ 体力が"
	line "おれより あるな。"
	done

SwimmerfKaraAfterBattleText:
	text "しまの おくから"
	line "なきごえが"
	cont "きこえたぞ"
	done

SwimmerfWendySeenText:
	text "よるになるとヒトデ"
	line "マン"
	cont "が かいめんちかく"
	cont "に"
	cont "あつまる んだ。"
	done

SwimmerfWendyBeatenText:
	text "あらまぁ…"
	done

SwimmerfWendyAfterBattleText:
	text "ヒトデマンの"
	line "むれが"
	cont "ひかる ようすは、"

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
