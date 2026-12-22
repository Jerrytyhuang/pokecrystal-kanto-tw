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
	text "ぼくツクシ！"
	line "むし<POKEMON>の"
	cont "ことならだれにも"
	cont "まけないよ！"
	para "なんた<TM>しょう"
	line "らいはむし<POKEMON>"
	cont "研究でえらい博士に"
	cont "なるんだから！"
	para "というわけでぼくの"
	line "研究のせいか見せて"
	cont "あげるよ"
	done

BugsyText_ResearchIncomplete:
	text "うわすごい！"
	line "きみ<POKEMON>に"
	cont "くわしいんだね！"
	para "あーあぼくの研究も"
	line "まだまだだ！"
	para "うん！わか<KOUGEKI>よ"
	line "このバッジを持<TM>"
	cont "い<TM>よ！"
	done

Text_ReceivedHiveBadge:
	text "<PLAYER>は"
	line "ツクシから"
	cont "インセクトバッジを"
	cont "もら<KOUGEKI>！"
	done

BugsyText_HiveBadgeSpeech:
	text "インセクトバッジの"
	line "こうかは知<TM>る？"
	para "インセクトバッジを"
	line "ねつけてるとひとか"
	cont "らもら<KOUGEKI><POKEMON>"
	cont "でもレべル30までの"
	cont "<POKEMON>がすなおに"
	cont "なるよ！"
	para "あとねいあいぎりを"
	line "覚えた<POKEMON>は"
	cont "戦<TM>いないときで"
	cont "もそのわざをつか"
	cont "えるんだよ！"
	para "それとこれを持<TM>"
	line "い<TM>！"
	para "ほら、これも"
	line "あげるよ。"
	done

BugsyText_FuryCutterSpeech:
	text "わざマシン49のなか"
	line "みはれんぞくぎり"
	cont "だよ！"
	para "こうげきがはずれな"
	line "いかぎりいりょくが"
	cont "どんどんあがる！"
	para "た高いがなが"
	line "くなるほどゆうりに"
	cont "なるんだ！"
	para "どうすごい"
	line "でしょ！？ぼくの"
	cont "発見なんだよ"
	done

BugsyText_BugMonsAreDeep:
	text "むし<POKEMON>はお"
	line "くがふかいんだまだ"
	cont "まだ研究することが"
	cont "いっぱいあるんだよ"
	para "きみもすきな"
	line "<POKEMON>て<TM>い"
	cont "てきにしらべたら"
	cont "どう？"
	done

BugCatcherBennySeenText:
	text "むし<POKEMON>は"
	line "進化が早い！わか"
	cont "る？それだけはや"
	cont "く強くなる<TM>こと"
	cont "だよ！"
	para "強くなるのも"
	line "すごく早いよ。"
	done

BugCatcherBennyBeatenText:
	text "しんかさせただけ"
	line "じゃだめかあ"
	done

BugCatcherBennyAfterBattleText:
	text "<POKEMON>がしんかす"
	line "るとパワーアップす"
	cont "るのはほんとだよ！"
	done

BugCatcherAlSeenText:
	text "かっこよくて強いむ"
	line "し<POKEMON>のみりょ"
	cont "く教えてやるぜ！"
	para "証明してみせる！"
	done

BugCatcherAlBeatenText:
	text "きみの強さをおしえ"
	line "られたぜ！"
	done

BugCatcherAlAfterBattleText:
	text "こんなにかっこい"
	line "いのにむし<POKEMON>"
	cont "きらい<TM>いう女の"
	cont "子けっこういるんだ"
	cont "よどうしてだかわか"
	cont "んないや"
	para "なんでかなあ…"
	done

BugCatcherJoshSeenText:
	text "ヤドンをたすけた"
	line "んだ<TM>？なかなか"
	cont "やるな"
	para "でもおれの<POKEMON>"
	line "もそだ<TM>るからか"
	cont "なり強いぜ！"
	done

BugCatcherJoshBeatenText:
	text "ぐぐぐ<……>"
	done

BugCatcherJoshAfterBattleText:
	text "もっと強いわざを"
	line "おしえないとか"
	cont "てないのかなあ"
	done

TwinsAmyandmay1SeenText:
	text "クミ「えーりーダー"
	line "にちょうせんです"
	cont "かー？そんなの"
	cont "むりむりですー"
	done

TwinsAmyandmay1BeatenText:
	text "クミとルミ「あらあ"
	line "らですー"
	done

TwinsAmyandmay1AfterBattleText:
	text "クミ「すごいですー"
	line "強いですー"
	done

TwinsAmyandmay2SeenText:
	text "ルミ「えーりーダー"
	line "にちょうせんです"
	cont "かー？じゃあさっそ"
	cont "く戦うですー"
	done

TwinsAmyandmay2BeatenText:
	text "クミとルミ「あらあ"
	line "らですー"
	done

TwinsAmyandmay2AfterBattleText:
	text "ルミ「むし<POKEMON>"
	line "さんまけちゃ<KOUGEKI>"
	cont "残念ですー"
	done

AzaleaGymGuideText:
	text "オッスチャ"
	line "レンジャー！"
	para "ツクシはまだお"
	line "さないけれどむし"
	cont "<POKEMON>のちしき"
	cont "なら大人にだ<TM>"
	cont "負けてない！"
	para "アドバイスが"
	line "ないとつらいだろ？"
	cont "よーしまかせとけ！"
	para "そうだな！むし"
	line "<POKEMON>はほのおが"
	cont "きらいだ！"
	para "あとひこうタイプの"
	line "わざもこうかばつぐ"
	cont "んだな！"
	done

AzaleaGymGuideWinText:
	text "やるじゃないか！"
	line "わかい<TRAINER>"
	cont "どうしの激しい"
	cont "バトル<……>"
	para "<POKEMON>世界の"
	line "みらいは明るいな！"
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
