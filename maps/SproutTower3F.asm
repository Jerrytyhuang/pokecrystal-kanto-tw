	object_const_def
	const SPROUTTOWER3F_SAGE1
	const SPROUTTOWER3F_SAGE2
	const SPROUTTOWER3F_SAGE3
	const SPROUTTOWER3F_SAGE4
	const SPROUTTOWER3F_POKE_BALL1
	const SPROUTTOWER3F_POKE_BALL2
	const SPROUTTOWER3F_RIVAL

SproutTower3F_MapScripts:
	def_scene_scripts
	scene_script SproutTower3FNoop1Scene, SCENE_SPROUTTOWER3F_RIVAL_ENCOUNTER
	scene_script SproutTower3FNoop2Scene, SCENE_SPROUTTOWER3F_NOOP

	def_callbacks

SproutTower3FNoop1Scene:
	end

SproutTower3FNoop2Scene:
	end

SproutTower3FRivalScene:
	turnobject PLAYER, UP
	showemote EMOTE_SHOCK, PLAYER, 15
	special FadeOutMusic
	playsound SFX_TACKLE
	playsound SFX_ELEVATOR
	earthquake 79
	pause 15
	playsound SFX_TACKLE
	playsound SFX_ELEVATOR
	earthquake 79
	applymovement PLAYER, SproutTower3FPlayerApproachesRivalMovement
	applymovement SPROUTTOWER3F_RIVAL, SproutTower3FRivalApproachesElderMovement
	opentext
	writetext SproutTowerElderLecturesRivalText
	waitbutton
	closetext
	showemote EMOTE_SHOCK, SPROUTTOWER3F_RIVAL, 15
	turnobject SPROUTTOWER3F_RIVAL, DOWN
	pause 15
	applymovement SPROUTTOWER3F_RIVAL, SproutTower3FRivalLeavesElderMovement
	playmusic MUSIC_RIVAL_ENCOUNTER
	opentext
	writetext SproutTowerRivalOnlyCareAboutStrongText
	waitbutton
	closetext
	turnobject SPROUTTOWER3F_RIVAL, UP
	opentext
	writetext SproutTowerRivalUsedEscapeRopeText
	pause 15
	closetext
	playsound SFX_WARP_TO
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	disappear SPROUTTOWER3F_RIVAL
	waitsfx
	special FadeInFromBlack
	setscene SCENE_SPROUTTOWER3F_NOOP
	special RestartMapMusic
	end

SageLiScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_HM05_FLASH
	iftrue .GotFlash
	writetext SageLiSeenText
	waitbutton
	closetext
	winlosstext SageLiBeatenText, 0
	loadtrainer SAGE, LI
	startbattle
	reloadmapafterbattle
	opentext
	checkitem HM_FLASH
	iftrue .AlreadyHaveFlashHM
	writetext SageLiTakeThisFlashText
	promptbutton
	verbosegiveitem HM_FLASH
	setevent EVENT_GOT_HM05_FLASH
	setevent EVENT_BEAT_SAGE_LI
	writetext SageLiFlashExplanationText
	waitbutton
	closetext
	end

.AlreadyHaveFlashHM:
	writetext SproutTowerAlreadyHaveHMText
	setevent EVENT_GOT_HM05_FLASH
	setevent EVENT_BEAT_SAGE_LI
	waitbutton
	closetext
	end

.GotFlash:
	writetext SageLiAfterBattleText
	waitbutton
	closetext
	end

TrainerSageJin:
	trainer SAGE, JIN, EVENT_BEAT_SAGE_JIN, SageJinSeenText, SageJinBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SageJinAfterBattleText
	waitbutton
	closetext
	end

TrainerSageTroy:
	trainer SAGE, TROY, EVENT_BEAT_SAGE_TROY, SageTroySeenText, SageTroyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SageTroyAfterBattleText
	waitbutton
	closetext
	end

TrainerSageNeal:
	trainer SAGE, NEAL, EVENT_BEAT_SAGE_NEAL, SageNealSeenText, SageNealBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SageNealAfterBattleText
	waitbutton
	closetext
	end

SproutTower3FPainting:
	jumptext SproutTower3FPaintingText

SproutTower3FStatue:
	jumptext SproutTower3FStatueText

SproutTower3FPotion:
	itemball POTION

SproutTower3FEscapeRope:
	itemball ESCAPE_ROPE

SproutTower3FPlayerApproachesRivalMovement:
	step UP
	step UP
	step UP
	step UP
	step_end

SproutTower3FRivalApproachesElderMovement:
	step UP
	step_end

SproutTower3FRivalLeavesElderMovement:
	step RIGHT
	step DOWN
	step_end

SproutTowerElderLecturesRivalText:
	text "ちょうろう「トレー"
	line "ナー"
	cont "としての うでは"
	cont "たしか だな。"
	para "約束 どおり"
	line "ひでんマシンを"
	cont "やろう。"
	para "しかし ひとことい"
	line "う:"
	cont "ポケモンを もっと"
	cont "大切に せい。"
	para "たたかいかたが"
	line "きびし すぎる。"
	para "ポケモンは"
	line "道具では"
	cont "ない のだ…"
	done

SproutTowerRivalOnlyCareAboutStrongText:
	text "……"
	line "…ふん！"
	para "ちょうろうと"
	line "なのって"
	cont "このていど かよ。"
	para "あたりまえ だ。"
	para "ポケモンを"
	line "やさしく"
	cont "しろなんて バカな"
	cont "ヤツには"
	cont "まけないぞ。"
	para "かてる 強いポケモ"
	line "ン"
	cont "だけ あればいい。"
	para "弱い ポケモンなん"
	line "か"
	cont "しらない ね。"
	done

SproutTowerRivalUsedEscapeRopeText:
	text "シルバーは"
	line "あなぬけのヒモを使"
	cont "う"
	done

SageLiSeenText:
	text "よく ここまで"
	line "きた！"
	para "マダツボミのとう"
	line "は"
	cont "しゅぎょうの"
	cont "場所。"
	para "人と ポケモンが"
	line "きずなを ためし、"
	cont "あかるい みらいを"
	cont "作る のじゃ。"
	para "わしが 最後だ。"
	para "きみと ポケモンの"
	line "きずなを"
	cont "みせて みよ！"
	done

SageLiBeatenText:
	text "おお、みごと"
	line "じゃ！"
	done

SageLiTakeThisFlashText:
	text "きみたち なら"
	line "この わざを"
	cont "むりなく"
	cont "つ変える だろう。"
	para "フラッシュの"
	line "ひでんマシンじゃ。"
	done

SageLiFlashExplanationText:
	text "フラッシュはくらや"
	line "みを"
	cont "あかるく てらす。"
	para "ただし いどうちゅ"
	line "うに"
	cont "使う なら"
	cont "キキョウジムの"
	cont "バッジが いるぞ。"
	done

SageLiAfterBattleText:
	text "たびを つづけて"
	line "せいちょう"
	cont "するのじゃ"
	done

SageJinSeenText:
	text "ポケモンと"
	line "いっしょに"
	cont "さとりを"
	cont "ひらくぞ！"
	done

SageJinBeatenText:
	text "まだまだ"
	line "しゅぎょうが"
	cont "たりない…"
	done

SageJinAfterBattleText:
	text "ポケモンがつよくな"
	line "ると"
	cont "トレーナーもつよく"
	cont "なる"
	para "いや、まて。"
	line "トレーナーが強いと"
	cont "ポケモンも"
	cont "つよくなる"
	done

SageTroySeenText:
	text "ポケモンを"
	line "しんじる"
	cont "心を みせてみよ。"
	done

SageTroyBeatenText:
	text "うむ、しんらいは"
	line "ほんもの じゃ！"
	done

SageTroyAfterBattleText:
	text "ちょうろうは"
	line "すぐ そこだ。"
	done

SageNealSeenText:
	text "ちょうろうの"
	line "マシンは"
	cont "まっくらな やみも"
	cont "てらせる ぞ。"
	done

SageNealBeatenText:
	text "ひかって いるのは"
	line "わしの 頭じゃ！"
	done

SageNealAfterBattleText:
	text "たびじに 光が"
	line "あります ように。"
	done

SproutTower3FPaintingText:
	text "いさましい"
	line "マダツボミの"
	cont "えだ。"
	done

SproutTower3FStatueText:
	text "ポケモンの ぞう…"
	para "おごそかな"
	line "かんじだ。"
	done

SproutTowerAlreadyHaveHMText:
	text "もう もってるのか"
	line "？"
	cont "べつの ひとへ"
	cont "やろう。"
	done

SproutTower3F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 10, 14, SPROUT_TOWER_2F, 4

	def_coord_events
	coord_event 11,  9, SCENE_SPROUTTOWER3F_RIVAL_ENCOUNTER, SproutTower3FRivalScene

	def_bg_events
	bg_event  8,  1, BGEVENT_READ, SproutTower3FStatue
	bg_event 11,  1, BGEVENT_READ, SproutTower3FStatue
	bg_event  9,  0, BGEVENT_READ, SproutTower3FPainting
	bg_event 10,  0, BGEVENT_READ, SproutTower3FPainting
	bg_event  5, 15, BGEVENT_READ, SproutTower3FStatue
	bg_event 14, 15, BGEVENT_READ, SproutTower3FStatue

	def_object_events
	object_event  8, 13, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerSageJin, -1
	object_event  8,  8, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 2, TrainerSageTroy, -1
	object_event 10,  2, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, SageLiScript, -1
	object_event 11, 11, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerSageNeal, -1
	object_event  6, 14, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SproutTower3FPotion, EVENT_SPROUT_TOWER_3F_POTION
	object_event 14,  1, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SproutTower3FEscapeRope, EVENT_SPROUT_TOWER_3F_ESCAPE_ROPE
	object_event 10,  4, SPRITE_RIVAL, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RIVAL_SPROUT_TOWER
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
