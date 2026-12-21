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
	text "ぼく ツクシ！"
	line "むしポケモンの ことなら"
	cont "だれにも まけないよ！"

	para "なんたって しょうらいは"
	line "むしポケモン けんきゅうで"
	cont "えらい はかせに なるんだから！"

	para "というわけで ぼくの"
	line "けんきゅうの せいか みせてあげるよ"
	done

BugsyText_ResearchIncomplete:
	text "うわ すごい！"
	line "きみ ポケモンに くわしいんだね！"

	para "あーあ"
	line "ぼくの けんきゅうも まだまだだ！"

	para "うん！ わかったよ"
	line "この バッジを もっていってよ！"
	done

Text_ReceivedHiveBadge:
	text "<PLAYER>は ツクシから"
	line "インセクトバッジを もらった！"
	done

BugsyText_HiveBadgeSpeech:
	text "インセクトバッジの"
	line "こうかは しってる？"

	para "インセクトバッジをね つけてると"
	line "ひとから もらった ポケモンでも"
	cont "レべル ３０までの ポケモンが"
	cont "すなおに なるよ！"

	para "あとね いあいぎりを おぼえた"
	line "ポケモンは たたかっていないときでも"
	cont "その わざを つかえるんだよ！"

	para "それと これを もっていって！"
	done

BugsyText_FuryCutterSpeech:
	text "わざマシン４９の なかみは"
	line "れんぞくぎり だよ！"

	para "こうげきが はずれない かぎり"
	line "いりょくが どんどん あがる！"

	para "たたかいが ながく なるほど"
	line "ゆうりに なるんだ！"

	para "どう すごい でしょ！？"
	line "ぼくの はっけん なんだよ"
	done

BugsyText_BugMonsAreDeep:
	text "むしポケモンは おくが ふかいんだ"
	line "まだまだ けんきゅう することが"
	cont "いっぱい あるんだよ"

	para "きみも すきな ポケモン"
	line "てっていてきに しらべたら どう？"
	done

BugCatcherBennySeenText:
	text "むしポケモンは しんかが はやい！"
	line "わかる？ それだけ"
	cont "はやく つよくなるって ことだよ！"
	done

BugCatcherBennyBeatenText:
	text "しんか させただけじゃ だめかあ"
	done

BugCatcherBennyAfterBattleText:
	text "ポケモンが しんか すると"
	line "パワーアップ するのは ほんとだよ！"
	done

BugCatcherAlSeenText:
	text "かっこよくて つよい"
	line "むしポケモンの みりょく"
	cont "おしえてやるぜ！"
	done

BugCatcherAlBeatenText:
	text "きみの つよさを おしえられたぜ！"
	done

BugCatcherAlAfterBattleText:
	text "こんなに かっこいいのに"
	line "むしポケモン きらいって いう"
	cont "おんなのこ けっこう いるんだよ"
	cont "どうしてだか わかんないや"
	done

BugCatcherJoshSeenText:
	text "ヤドンを たすけたんだって？"
	line "なかなか やるな"

	para "でも おれの ポケモンも"
	line "そだってるから かなり つよいぜ！"
	done

BugCatcherJoshBeatenText:
	text "ぐぐぐ<……>"
	done

BugCatcherJoshAfterBattleText:
	text "もっと つよい わざを"
	line "おしえないと かてないのかなあ"
	done

TwinsAmyandmay1SeenText:
	text "クミ「えー りーダーに"
	line "ちょうせん ですかー？"
	cont "そんなの むりむり ですー"
	done

TwinsAmyandmay1BeatenText:
	text "クミとルミ「あらあら ですー"
	done

TwinsAmyandmay1AfterBattleText:
	text "クミ「すごいですー つよいですー"
	done

TwinsAmyandmay2SeenText:
	text "ルミ「えー りーダーに"
	line "ちょうせん ですかー？"
	cont "じゃあ さっそく たたかうですー"
	done

TwinsAmyandmay2BeatenText:
	text "クミとルミ「あらあら ですー"
	done

TwinsAmyandmay2AfterBattleText:
	text "ルミ「むしポケモンさん まけちゃった"
	line "ざんねん ですー"
	done

AzaleaGymGuideText:
	text "オッス"
	line "チャレンジャー！"

	para "ツクシは まだ おさないけれど"
	line "むしポケモンの ちしき なら"
	cont "おとなにだって まけてない！"

	para "アドバイスが ないと つらいだろ？"
	line "よーし まかせとけ！"

	para "そうだな！"
	line "むしポケモンは ほのおが きらいだ！"

	para "あと ひこうタイプの わざも"
	line "こうか ばつぐん だな！"
	done

AzaleaGymGuideWinText:
	text "やるじゃないか！"
	line "わかい トレーナーどうしの"
	cont "はげしい バトル<……>"

	para "ポケモンせかいの"
	line "みらいは あかるいな！"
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
