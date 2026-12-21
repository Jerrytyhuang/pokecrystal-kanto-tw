	object_const_def
	const AZALEAGYM_BUGSY
	const AZALEAGYM_BUG_CATCHER1
	const AZALEAGYM_BUG_CATCHER2
	const AZALEAGYM_BUG_CATCHER3
	const AZALEAGYM_TWIN1
	const AZALEAGYM_TWIN2
	const AZALEAGYM_GYM_GUIDE

AzaleaGym_MapScripts:
	def_scene_scripts

	def_callbacks

AzaleaGymBugsyScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_BUGSY
	iftrue .FightDone
	writetext BugsyText_INeverLose
	waitbutton
	closetext
	winlosstext BugsyText_ResearchIncomplete, 0
	loadtrainer BUGSY, BUGSY1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_BUGSY
	opentext
	writetext Text_ReceivedHiveBadge
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_HIVEBADGE
	readvar VAR_BADGES
	scall AzaleaGymActivateRockets
.FightDone:
	checkevent EVENT_GOT_TM49_FURY_CUTTER
	iftrue .GotFuryCutter
	setevent EVENT_BEAT_TWINS_AMY_AND_MAY
	setevent EVENT_BEAT_BUG_CATCHER_BENNY
	setevent EVENT_BEAT_BUG_CATCHER_AL
	setevent EVENT_BEAT_BUG_CATCHER_JOSH
	writetext BugsyText_HiveBadgeSpeech
	promptbutton
	verbosegiveitem TM_FURY_CUTTER
	iffalse .NoRoomForFuryCutter
	setevent EVENT_GOT_TM49_FURY_CUTTER
	writetext BugsyText_FuryCutterSpeech
	waitbutton
	closetext
	end

.GotFuryCutter:
	writetext BugsyText_BugMonsAreDeep
	waitbutton
.NoRoomForFuryCutter:
	closetext
	end

AzaleaGymActivateRockets:
	ifequal 7, .RadioTowerRockets
	ifequal 6, .GoldenrodRockets
	end

.GoldenrodRockets:
	jumpstd GoldenrodRocketsScript

.RadioTowerRockets:
	jumpstd RadioTowerRocketsScript

TrainerTwinsAmyandmay1:
	trainer TWINS, AMYANDMAY1, EVENT_BEAT_TWINS_AMY_AND_MAY, TwinsAmyandmay1SeenText, TwinsAmyandmay1BeatenText, 0, .AfterScript

.AfterScript:
	endifjustbattled
	opentext
	writetext TwinsAmyandmay1AfterBattleText
	waitbutton
	closetext
	end

TrainerTwinsAmyandmay2:
	trainer TWINS, AMYANDMAY2, EVENT_BEAT_TWINS_AMY_AND_MAY, TwinsAmyandmay2SeenText, TwinsAmyandmay2BeatenText, 0, .AfterScript

.AfterScript:
	endifjustbattled
	opentext
	writetext TwinsAmyandmay2AfterBattleText
	waitbutton
	closetext
	end

TrainerBugCatcherBenny:
	trainer BUG_CATCHER, BUG_CATCHER_BENNY, EVENT_BEAT_BUG_CATCHER_BENNY, BugCatcherBennySeenText, BugCatcherBennyBeatenText, 0, .AfterScript

.AfterScript:
	endifjustbattled
	opentext
	writetext BugCatcherBennyAfterBattleText
	waitbutton
	closetext
	end

TrainerBugCatcherAl:
	trainer BUG_CATCHER, AL, EVENT_BEAT_BUG_CATCHER_AL, BugCatcherAlSeenText, BugCatcherAlBeatenText, 0, .AfterScript

.AfterScript:
	endifjustbattled
	opentext
	writetext BugCatcherAlAfterBattleText
	waitbutton
	closetext
	end

TrainerBugCatcherJosh:
	trainer BUG_CATCHER, JOSH, EVENT_BEAT_BUG_CATCHER_JOSH, BugCatcherJoshSeenText, BugCatcherJoshBeatenText, 0, .AfterScript

.AfterScript:
	endifjustbattled
	opentext
	writetext BugCatcherJoshAfterBattleText
	waitbutton
	closetext
	end

AzaleaGymGuideScript:
	faceplayer
	checkevent EVENT_BEAT_BUGSY
	iftrue .AzaleaGymGuideWinScript
	opentext
	writetext AzaleaGymGuideText
	waitbutton
	closetext
	end

.AzaleaGymGuideWinScript:
	opentext
	writetext AzaleaGymGuideWinText
	waitbutton
	closetext
	end

AzaleaGymStatue:
	checkflag ENGINE_HIVEBADGE
	iftrue .Beaten
	jumpstd GymStatue1Script
.Beaten:
	gettrainername STRING_BUFFER_4, BUGSY, BUGSY1
	jumpstd GymStatue2Script

BugsyText_INeverLose:
	text "ぼくはツクシ！"
	line "むしポケモンなら"
	cont "まけないよ。"
	para "研究して"
	line "むしポケモンの"
	cont "けんいになるんだ！"
	para "研究の"
	line "成果を見せるよ。"
	done

BugsyText_ResearchIncomplete:
	text "わあ、すごい！"
	line "ポケモン博士だね！"
	para "ぼくの研究も"
	line "まだとちゅうだった"
	cont "。"
	para "わかった、負けだ。"
	line "これを受け取って。"
	done

Text_ReceivedHiveBadge:
	text "<PLAYER>は"
	line "インセクトバッジ入"
	cont "手"
	done

BugsyText_HiveBadgeSpeech:
	text "インセクトバッジの"
	line "効果を知ってる？"
	para "レベル30以下の"
	line "ポケモンが"
	para "効果んしたものも"
	line "言うことを聞くよ。"
	para "いあいぎりを"
	line "せんとうの外でも"
	cont "使えるようになるよ"
	cont "。"
	para "ほら、これも"
	line "あげるよ。"
	done

BugsyText_FuryCutterSpeech:
	text "わざマシン49は"
	line "れんぞくぎりだよ。"
	para "はずさなければ"
	line "毎ターンいりょくが"
	cont "上がっていくんだ。"
	para "戦いが長引くほど"
	line "強くなるよ。"
	para "すごいでしょ？"
	line "ぼくが見つけたんだ"
	cont "！"
	done

BugsyText_BugMonsAreDeep:
	text "むしポケモンは"
	line "おくふかくて、まだ"
	cont "なぞがいっぱいさ。"
	para "好きなポケモンを"
	line "よく研究してね。"
	done

BugCatcherBennySeenText:
	text "むしポケモンは"
	line "早く進化するから"
	para "強くなるのも"
	line "すごく早いよ。"
	done

BugCatcherBennyBeatenText:
	text "進化だけじゃ"
	line "足りないのか！"
	done

BugCatcherBennyAfterBattleText:
	text "進化すれば"
	line "ポケモンは強くなる"
	cont "。"
	cont "本当だよ！"
	done

BugCatcherAlSeenText:
	text "むしポケモンは"
	line "カッコよくて強い！"
	para "証明してみせる！"
	done

BugCatcherAlBeatenText:
	text "きみの強さが"
	line "証明されたね…"
	done

BugCatcherAlAfterBattleText:
	text "むしポケモンは"
	line "カッコいいのに"
	cont "女の子には不人気さ"
	cont "。"
	para "なんでかなあ…"
	done

BugCatcherJoshSeenText:
	text "ヤドンを助けたのは"
	line "きみ？わあ、"
	cont "すごいんだね！"
	para "でもぼくの"
	line "ポケモンも強いよ！"
	done

BugCatcherJoshBeatenText:
	text "うううっ！"
	done

BugCatcherJoshAfterBattleText:
	text "もっといい技を"
	line "覚えさせないと…"
	done

TwinsAmyandmay1SeenText:
	text "アヤ:やあ！"
	line "リーダーにいどむの"
	cont "？"
	cont "だめだよ！"
	done

TwinsAmyandmay1BeatenText:
	text "アヤとミチ:"
	line "二人とも負けちゃっ"
	cont "た"
	done

TwinsAmyandmay1AfterBattleText:
	text "アヤ:ほんとに"
	line "強いんだね！"
	done

TwinsAmyandmay2SeenText:
	text "ミチ:リーダーに？"
	line "先に私たちをたおし"
	cont "て！"
	done

TwinsAmyandmay2BeatenText:
	text "アヤとミチ:"
	line "二人とも負けちゃっ"
	cont "た"
	done

TwinsAmyandmay2AfterBattleText:
	text "ミチ:私たちの"
	line "むしポケモンが！"
	cont "残念だわ。"
	done

AzaleaGymGuideText:
	text "よう、ちょうせん者"
	line "！"
	para "ツクシは若いが"
	line "むしポケモンの"
	cont "知識は本物だぜ。"
	para "オレの助言なしじゃ"
	line "苦戦するかもな。"
	para "そうだな…"
	line "むしはほのおに弱い"
	cont "ぞ。"
	para "飛行タイプの技も"
	line "効果ばつぐんだぜ。"
	done

AzaleaGymGuideWinText:
	text "いい戦いだった！"
	line "若いトレーナー"
	cont "同士のすばらしい"
	cont "勝負だったぜ。"
	para "きみたちみたいな"
	line "人がいるなら"
	cont "未来は明るいぜ！"
	done

AzaleaGym_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 15, AZALEA_TOWN, 5
	warp_event  5, 15, AZALEA_TOWN, 5

	def_coord_events

	def_bg_events
	bg_event  3, 13, BGEVENT_READ, AzaleaGymStatue
	bg_event  6, 13, BGEVENT_READ, AzaleaGymStatue

	def_object_events
	object_event  5,  7, SPRITE_BUGSY, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, AzaleaGymBugsyScript, -1
	object_event  5,  3, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 2, TrainerBugCatcherBenny, -1
	object_event  8,  8, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 3, TrainerBugCatcherAl, -1
	object_event  0,  2, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 3, TrainerBugCatcherJosh, -1
	object_event  4, 10, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerTwinsAmyandmay1, -1
	object_event  5, 10, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerTwinsAmyandmay2, -1
	object_event  7, 13, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, AzaleaGymGuideScript, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
