; Viridian Forest, Gen 1 layout (era-invariant).
	object_const_def
	const VIRIDIANFOREST_YOUNGSTER1
	const VIRIDIANFOREST_BUG_CATCHER1
	const VIRIDIANFOREST_BUG_CATCHER2
	const VIRIDIANFOREST_BUG_CATCHER3
	const VIRIDIANFOREST_LASS
	const VIRIDIANFOREST_BUG_CATCHER4
	const VIRIDIANFOREST_POKE_BALL1
	const VIRIDIANFOREST_POKE_BALL2
	const VIRIDIANFOREST_POKE_BALL3
	const VIRIDIANFOREST_YOUNGSTER2
	const VIRIDIANFOREST_PIKACHU

ViridianForest_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, ViridianForestPikachuCallback

ViridianForestPikachuCallback:
	special InitFollowerPikachu
	endcallback

TrainerBugCatcherVF1:
	trainer BUG_CATCHER, BUG_CATCHER_VF1, EVENT_BEAT_VF_BUG_CATCHER_1, VFBugCatcher1SeenText, VFBugCatcher1BeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer VFBugCatcher1AfterText

TrainerBugCatcherVF2:
	trainer BUG_CATCHER, BUG_CATCHER_VF2, EVENT_BEAT_VF_BUG_CATCHER_2, VFBugCatcher2SeenText, VFBugCatcher2BeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer VFBugCatcher2AfterText

TrainerBugCatcherVF3:
	trainer BUG_CATCHER, BUG_CATCHER_VF3, EVENT_BEAT_VF_BUG_CATCHER_3, VFBugCatcher3SeenText, VFBugCatcher3BeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer VFBugCatcher3AfterText

TrainerLassVF:
	trainer LASS, LASS_VF, EVENT_BEAT_VF_LASS, VFLassSeenText, VFLassBeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer VFLassAfterText

TrainerBugCatcherVF4:
	trainer BUG_CATCHER, BUG_CATCHER_VF4, EVENT_BEAT_VF_BUG_CATCHER_4, VFBugCatcher4SeenText, VFBugCatcher4BeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer VFBugCatcher4AfterText

ViridianForestYoungster1Script:
	jumptextfaceplayer VFYoungster1Text

ViridianForestYoungster2Script:
	jumptextfaceplayer VFYoungster2Text

ViridianForestPotion1:
	itemball POTION

ViridianForestPotion2:
	itemball POTION

ViridianForestPokeBall:
	itemball POKE_BALL

ViridianForestTrainerTips1:
	jumptext VFTrainerTips1Text

ViridianForestAntidoteSign:
	jumptext VFAntidoteSignText

ViridianForestTrainerTips2:
	jumptext VFTrainerTips2Text

ViridianForestTrainerTips3:
	jumptext VFTrainerTips3Text

ViridianForestTrainerTips4:
	jumptext VFTrainerTips4Text

ViridianForestLeavingSign:
	jumptext VFLeavingSignText

VFYoungster1Text:
	text "友だちとみんなで"
	line "来たんだ！"
	para "みんなここで"
	line "勝負してるんだぜ！"
	done

VFBugCatcher1SeenText:
	text "おい！ポケモンだ！"
	line "よし！"
	cont "勝負しようぜ！"
	done

VFBugCatcher1BeatenText:
	text "うそだろ！キャタ"
	line "ピーじゃ無理だ"
	done

VFBugCatcher1AfterText:
	text "しーっ！虫がにげて"
	line "しまうだろ！"
	done

VFBugCatcher2SeenText:
	text "よーし！トレーナー"
	line "はサボってちゃダメ"
	cont "なんだぜ！"
	done

VFBugCatcher2BeatenText:
	text "あれ？ポケモンが"
	line "みんなたおれたぞ！"
	done

VFBugCatcher2AfterText:
	text "くそっ！もっと強い"
	line "ポケモンつかまえ"
	cont "よ！"
	done

VFBugCatcher3SeenText:
	text "おい、ちょっと待"
	line "て！何を急いでるん"
	cont "だ？"
	done

VFBugCatcher3BeatenText:
	text "参ったぜ！"
	line "お前強いんだな！"
	done

VFBugCatcher3AfterText:
	text "地面に道具が落ちて"
	line "いることもあるぜ！"
	para "おれも落とした物を"
	line "探してるんだ！"
	done

VFLassSeenText:
	text "やあ、きみピカチュ"
	line "ウ持ってる？"
	done

VFLassBeatenText:
	text "うそだろ、"
	line "本当にいるのか？"
	done

VFLassAfterText:
	text "ずっと探してるけど"
	line "ここではピカチュウ"
	cont "が見つからないん"
	cont "だ！"
	done

VFBugCatcher4SeenText:
	text "最強を目指すんだ！"
	line "絶対に負けないぜ！"
	done

VFBugCatcher4BeatenText:
	text "あんなにがんばった"
	line "のに"
	done

VFBugCatcher4AfterText:
	text "トランセルはかっこ"
	line "いいこうげきそのも"
	cont "のがぼうぎょなんだ"
	cont "からな！"
	done

VFYoungster2Text:
	text "ボールがなくなって"
	line "ポケモンがつかまえ"
	cont "られないんだ！"
	para "多めに持ってくる方"
	line "がいいぞ！"
	done

VFTrainerTips1Text:
	text "トレーナーへの助言"
	para "勝負したくないなら"
	line "草むらをさけろ！"
	done

VFAntidoteSignText:
	text "毒になったら"
	line "どくけしを使おう！"
	para "フレンドリィショッ"
	line "プで売っているぞ！"
	done

VFTrainerTips2Text:
	text "トレーナーへの助言"
	para "パソコンからオーキ"
	line "ド博士にれんらくす"
	cont "るとずかんを評価し"
	cont "てもらえるぞ！"
	done

VFTrainerTips3Text:
	text "トレーナーへの助言"
	para "人のポケモンをう"
	line "ばってはいけない！"
	para "野生のポケモンだけ"
	line "をつかまえよう！"
	done

VFTrainerTips4Text:
	text "トレーナーへの助言"
	para "つかまえる前にまず"
	line "弱らせよう！"
	para "元気なままだとにげ"
	line "ることもあるぞ！"
	done

VFLeavingSignText:
	text "トキワの森出口"
	para "この先ニビシティ"
	done

ViridianForest_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  1,  0, VIRIDIAN_FOREST_NORTH_GATE, 3
	warp_event  2,  0, VIRIDIAN_FOREST_NORTH_GATE, 4
	warp_event 15, 47, VIRIDIAN_FOREST_SOUTH_GATE, 1
	warp_event 16, 47, VIRIDIAN_FOREST_SOUTH_GATE, 2
	warp_event 17, 47, VIRIDIAN_FOREST_SOUTH_GATE, 2
	warp_event 18, 47, VIRIDIAN_FOREST_SOUTH_GATE, 2

	def_coord_events

	def_bg_events
	bg_event 24, 40, BGEVENT_READ, ViridianForestTrainerTips1
	bg_event 16, 32, BGEVENT_READ, ViridianForestAntidoteSign
	bg_event 26, 17, BGEVENT_READ, ViridianForestTrainerTips2
	bg_event  4, 24, BGEVENT_READ, ViridianForestTrainerTips3
	bg_event 18, 45, BGEVENT_READ, ViridianForestTrainerTips4
	bg_event  2,  1, BGEVENT_READ, ViridianForestLeavingSign

	def_object_events
	object_event 16, 43, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, ViridianForestYoungster1Script, -1
	object_event 30, 33, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 4, TrainerBugCatcherVF1, -1
	object_event 30, 19, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 4, TrainerBugCatcherVF2, -1
	object_event  2, 18, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 1, TrainerBugCatcherVF3, -1
	object_event  2, 41, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 0, TrainerLassVF, -1
	object_event 13, 17, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 4, TrainerBugCatcherVF4, -1
	object_event 25, 11, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, ViridianForestPotion1, EVENT_VF_POTION_1
	object_event 12, 29, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, ViridianForestPotion2, EVENT_VF_POTION_2
	object_event  1, 31, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, ViridianForestPokeBall, EVENT_VF_POKE_BALL
	object_event 27, 40, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, ViridianForestYoungster2Script, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
