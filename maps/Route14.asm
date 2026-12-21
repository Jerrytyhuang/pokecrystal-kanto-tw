	object_const_def
	const ROUTE14_POKEFAN_M1
	const ROUTE14_YOUNGSTER
	const ROUTE14_POKEFAN_M2
	const ROUTE14_KIM

Route14_MapScripts:
	def_scene_scripts

	def_callbacks

Kim:
	faceplayer
	opentext
	trade NPC_TRADE_KIM
	waitbutton
	closetext
	end

TrainerPokefanmCarter:
	trainer POKEFANM, CARTER, EVENT_BEAT_POKEFANM_CARTER, PokefanmCarterSeenText, PokefanmCarterBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PokefanmCarterAfterBattleText
	waitbutton
	closetext
	end

TrainerBirdKeeperRoy:
	trainer BIRD_KEEPER, ROY, EVENT_BEAT_BIRD_KEEPER_ROY, BirdKeeperRoySeenText, BirdKeeperRoyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BirdKeeperRoyAfterBattleText
	waitbutton
	closetext
	end

TrainerPokefanmTrevor:
	trainer POKEFANM, TREVOR, EVENT_BEAT_POKEFANM_TREVOR, PokefanmTrevorSeenText, PokefanmTrevorBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PokefanmTrevorAfterBattleText
	waitbutton
	closetext
	end

PokefanmCarterSeenText:
	text "ここだけの話だが"
	line "ずいぶん苦労して"

	para "かわいいポケモンを"
	line "集めたんだぞ。"
	done

PokefanmCarterBeatenText:
	text "あわわわ！"
	done

PokefanmCarterAfterBattleText:
	text "ゼニガメ ヒトカゲ"
	line "それにフシギダネ…"
	cont "…"

	para "バランスのいい"
	line "組み合わせだと思う"
	cont "よ"
	done

BirdKeeperRoySeenText:
	text "愛しいとりポケモン"
	line "と"
	cont "いっしょに空を飛ぶ"
	cont "のが夢なんだ。"
	done

BirdKeeperRoyBeatenText:
	text "夢は見られるけど"
	line "飛べやしないよ……"
	done

BirdKeeperRoyAfterBattleText:
	text "そらをとぶを覚えた"
	line "ポケモンがいるのか"
	cont "？"

	para "うらやましいな。"
	done

PokefanmTrevorSeenText:
	text "ねえ 知ってる……"
	line "？"

	para "思い出の場所で"
	line "ポケモンを育てると"

	para "もっと仲良しに"
	line "なるらしいよ。"
	done

PokefanmTrevorBeatenText:
	text "このコダックは"
	line "どこで会ったかな？"
	done

PokefanmTrevorAfterBattleText:
	text "どこでつかまえたか"
	line "すぐわかる方法が"

	para "あればいいのに"
	line "なあ……"
	done

Route14_MapEvents:
	db 0, 0 ; filler

	def_warp_events

	def_coord_events

	def_bg_events

	def_object_events
	object_event 11, 15, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerPokefanmCarter, -1
	object_event 11, 27, SPRITE_YOUNGSTER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerBirdKeeperRoy, -1
	object_event  6, 11, SPRITE_POKEFAN_M, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerPokefanmTrevor, -1
	object_event  7,  5, SPRITE_TEACHER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 4, Kim, -1
