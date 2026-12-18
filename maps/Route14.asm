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
	text "告訴你，我可是"
	line "費了好大一番功夫"

	para "才抓到這些心愛的"
	line "寶可夢。"
	done

PokefanmCarterBeatenText:
	text "啊哇哇！"
	done

PokefanmCarterAfterBattleText:
	text "傑尼龜、小火龍"
	line "還有妙蛙種子…"

	para "我覺得這組合"
	line "非常均衡。"
	done

BirdKeeperRoySeenText:
	text "我的夢想是和心愛"
	line "的鳥寶可夢一起"
	cont "飛上天空。"
	done

BirdKeeperRoyBeatenText:
	text "雖然能做夢，但我"
	line "永遠飛不起來…"
	done

BirdKeeperRoyAfterBattleText:
	text "你有會秘傳招式"
	line "飛翔的寶可夢吧？"

	para "真羨慕你。"
	done

PokefanmTrevorSeenText:
	text "嗨，你知道嗎…？"

	para "在寶可夢記憶中的"
	line "地方訓練牠們，"

	para "牠們會變得更加"
	line "親密喔。"
	done

PokefanmTrevorBeatenText:
	text "我是在哪裡遇到"
	line "這隻可達鴨的？"
	done

PokefanmTrevorAfterBattleText:
	text "如果有個簡單的"
	line "方法能知道寶可夢"

	para "是在哪裡收服的"
	line "就好了…"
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
