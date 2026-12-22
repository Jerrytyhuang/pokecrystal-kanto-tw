	object_const_def
	const OLIVINELIGHTHOUSE3F_SAILOR
	const OLIVINELIGHTHOUSE3F_GENTLEMAN
	const OLIVINELIGHTHOUSE3F_YOUNGSTER
	const OLIVINELIGHTHOUSE3F_POKE_BALL

OlivineLighthouse3F_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerBirdKeeperTheo:
	trainer BIRD_KEEPER, THEO, EVENT_BEAT_BIRD_KEEPER_THEO, BirdKeeperTheoSeenText, BirdKeeperTheoBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BirdKeeperTheoAfterBattleText
	waitbutton
	closetext
	end

TrainerGentlemanPreston:
	trainer GENTLEMAN, PRESTON, EVENT_BEAT_GENTLEMAN_PRESTON, GentlemanPrestonSeenText, GentlemanPrestonBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GentlemanPrestonAfterBattleText
	waitbutton
	closetext
	end

TrainerSailorTerrell:
	trainer SAILOR, TERRELL, EVENT_BEAT_SAILOR_TERRELL, SailorTerrellSeenText, SailorTerrellBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SailorTerrellAfterBattleText
	waitbutton
	closetext
	end

OlivineLighthouse3FEther:
	itemball ETHER

BirdKeeperTheoSeenText:
	text "きみはなんなんだ？"
	line "おみまいか？ひやか"
	cont "しか？ひやかしなら"
	cont "かえ<TM>もらうよ！"
	done

BirdKeeperTheoBeatenText:
	text "ほんきだねおみまい"
	line "するんだね"
	done

BirdKeeperTheoAfterBattleText:
	text "どうや<TM>上にの"
	line "ぼるんだ？おみま"
	cont "いにいきたいのに"
	cont "いけなくてこま<TM>"
	cont "るんだよ"

	para "びょうきの<POKEMON>"
	line "を"
	cont "みまいしたいのに"
	cont "のぼれないんだよ…"
	cont "…"
	done

SailorTerrellSeenText:
	text "海のおとこは強さと"
	line "やさしさその2つを"
	cont "かねそなえ<WATASHI>き"
	cont "みはどうなんだ？"
	done

SailorTerrellBeatenText:
	text "きみのた高いかた"
	line "強さとやさしさがか"
	cont "んじられる"
	done

SailorTerrellAfterBattleText:
	text "アサギにもどるたび"
	line "<POKEMON>ジムに"
	cont "よ<TM>たのだが<……>"

	para "ジムりーダーの使う"
	line "<POKEMON>のタイプが"
	cont "いつのまにかか"
	cont "わ<TM>たよ"
	done

GentlemanPrestonSeenText:
	text "私は世界をたびして"
	line "<POKEMON>をきた"
	cont "え<WATASHI>ちょっと"
	cont "勝負してもらい"
	cont "ますぞ"
	done

GentlemanPrestonBeatenText:
	text "はあ<……>まだまだ"
	line "修行がたりないな"
	done

GentlemanPrestonAfterBattleText:
	text "ミカンさんはも"
	line "ともとイワーク"
	cont "などいわタイプの"
	cont "<POKEMON>をつかう"
	cont "<POKEMON><TRAINER>"
	cont "だ<KOUGEKI>のだ"
	done

OlivineLighthouse3F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 13,  3, OLIVINE_LIGHTHOUSE_4F, 1
	warp_event  5,  3, OLIVINE_LIGHTHOUSE_2F, 2
	warp_event  9,  5, OLIVINE_LIGHTHOUSE_4F, 4
	warp_event 16, 11, OLIVINE_LIGHTHOUSE_2F, 5
	warp_event 17, 11, OLIVINE_LIGHTHOUSE_2F, 6
	warp_event 16,  9, OLIVINE_LIGHTHOUSE_4F, 5
	warp_event 17,  9, OLIVINE_LIGHTHOUSE_4F, 6
	warp_event  8,  3, OLIVINE_LIGHTHOUSE_4F, 7
	warp_event  9,  3, OLIVINE_LIGHTHOUSE_4F, 8

	def_coord_events

	def_bg_events

	def_object_events
	object_event  9,  2, SPRITE_SAILOR, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerSailorTerrell, -1
	object_event 13,  5, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 4, TrainerGentlemanPreston, -1
	object_event  3,  9, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerBirdKeeperTheo, -1
	object_event  8,  2, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, OlivineLighthouse3FEther, EVENT_OLIVINE_LIGHTHOUSE_3F_ETHER
