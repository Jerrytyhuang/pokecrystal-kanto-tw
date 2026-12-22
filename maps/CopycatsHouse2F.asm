	object_const_def
	const COPYCATSHOUSE2F_COPYCAT1 ; if player is male
	const COPYCATSHOUSE2F_DODRIO
	const COPYCATSHOUSE2F_FAIRYDOLL ; lost item
	const COPYCATSHOUSE2F_MONSTERDOLL
	const COPYCATSHOUSE2F_BIRDDOLL
	const COPYCATSHOUSE2F_COPYCAT2 ; if player is female

CopycatsHouse2F_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, CopycatsHouse2FWhichGenderCallback

CopycatsHouse2FWhichGenderCallback:
	checkflag ENGINE_PLAYER_IS_FEMALE
	iftrue .Female
	disappear COPYCATSHOUSE2F_COPYCAT2
	appear COPYCATSHOUSE2F_COPYCAT1
	sjump .Done
.Female:
	disappear COPYCATSHOUSE2F_COPYCAT1
	appear COPYCATSHOUSE2F_COPYCAT2
.Done:
	endcallback

Copycat:
	faceplayer
	checkevent EVENT_GOT_PASS_FROM_COPYCAT
	iftrue .GotPass
	checkevent EVENT_RETURNED_LOST_ITEM_TO_COPYCAT
	iftrue .TryGivePassAgain
	checkitem LOST_ITEM
	iftrue .ReturnLostItem
	checkflag ENGINE_PLAYER_IS_FEMALE
	iftrue .Default_Female_1
	applymovement COPYCATSHOUSE2F_COPYCAT1, CopycatSpinAroundMovementData
	faceplayer
	variablesprite SPRITE_COPYCAT, SPRITE_CHRIS
	sjump .Default_Merge_1

.Default_Female_1:
	applymovement COPYCATSHOUSE2F_COPYCAT2, CopycatSpinAroundMovementData
	faceplayer
	variablesprite SPRITE_COPYCAT, SPRITE_KRIS
.Default_Merge_1:
	special LoadUsedSpritesGFX
	checkevent EVENT_RETURNED_MACHINE_PART
	iftrue .TalkAboutLostItem
	opentext
	checkflag ENGINE_PLAYER_IS_FEMALE
	iftrue .Default_Female_2a
	writetext CopycatText_Male_1
	sjump .Default_Merge_2a

.Default_Female_2a:
	writetext CopycatText_Female_1
.Default_Merge_2a:
	waitbutton
	closetext
	checkflag ENGINE_PLAYER_IS_FEMALE
	iftrue .Default_Female_3a
	applymovement COPYCATSHOUSE2F_COPYCAT1, CopycatSpinAroundMovementData
	sjump .Default_Merge_3a

.Default_Female_3a:
	applymovement COPYCATSHOUSE2F_COPYCAT2, CopycatSpinAroundMovementData
.Default_Merge_3a:
	faceplayer
	variablesprite SPRITE_COPYCAT, SPRITE_LASS
	special LoadUsedSpritesGFX
	opentext
	writetext CopycatText_QuickMimicking
	waitbutton
	closetext
	end

.TalkAboutLostItem:
	opentext
	checkflag ENGINE_PLAYER_IS_FEMALE
	iftrue .Default_Female_2b
	writetext CopycatText_Male_2
	sjump .Default_Merge_2b

.Default_Female_2b:
	writetext CopycatText_Female_2
.Default_Merge_2b:
	waitbutton
	closetext
	checkflag ENGINE_PLAYER_IS_FEMALE
	iftrue .Default_Female_3b
	applymovement COPYCATSHOUSE2F_COPYCAT1, CopycatSpinAroundMovementData
	sjump .Default_Merge_3b

.Default_Female_3b:
	applymovement COPYCATSHOUSE2F_COPYCAT2, CopycatSpinAroundMovementData
.Default_Merge_3b:
	faceplayer
	variablesprite SPRITE_COPYCAT, SPRITE_LASS
	special LoadUsedSpritesGFX
	opentext
	writetext CopycatText_Worried
	waitbutton
	closetext
	setevent EVENT_MET_COPYCAT_FOUND_OUT_ABOUT_LOST_ITEM
	end

.ReturnLostItem:
	opentext
	writetext CopycatText_GiveDoll
	promptbutton
	takeitem LOST_ITEM
	setevent EVENT_RETURNED_LOST_ITEM_TO_COPYCAT
	clearevent EVENT_COPYCATS_HOUSE_2F_DOLL
	sjump .GivePass

.TryGivePassAgain:
	opentext
.GivePass:
	writetext CopycatText_GivePass
	promptbutton
	verbosegiveitem PASS
	iffalse .Cancel
	setevent EVENT_GOT_PASS_FROM_COPYCAT
	writetext CopycatText_ExplainPass
	waitbutton
	closetext
	end

.GotPass:
	checkflag ENGINE_PLAYER_IS_FEMALE
	iftrue .GotPass_Female_1
	applymovement COPYCATSHOUSE2F_COPYCAT1, CopycatSpinAroundMovementData
	faceplayer
	variablesprite SPRITE_COPYCAT, SPRITE_CHRIS
	sjump .GotPass_Merge_1

.GotPass_Female_1:
	applymovement COPYCATSHOUSE2F_COPYCAT2, CopycatSpinAroundMovementData
	faceplayer
	variablesprite SPRITE_COPYCAT, SPRITE_KRIS
.GotPass_Merge_1:
	special LoadUsedSpritesGFX
	opentext
	checkflag ENGINE_PLAYER_IS_FEMALE
	iftrue .GotPass_Female_2
	writetext CopycatText_Male_3
	sjump .GotPass_Merge_2

.GotPass_Female_2:
	writetext CopycatText_Female_3
.GotPass_Merge_2:
	waitbutton
	closetext
	checkflag ENGINE_PLAYER_IS_FEMALE
	iftrue .GotPass_Female_3
	applymovement COPYCATSHOUSE2F_COPYCAT1, CopycatSpinAroundMovementData
	sjump .GotPass_Merge_3

.GotPass_Female_3:
	applymovement COPYCATSHOUSE2F_COPYCAT2, CopycatSpinAroundMovementData
.GotPass_Merge_3:
	faceplayer
	variablesprite SPRITE_COPYCAT, SPRITE_LASS
	special LoadUsedSpritesGFX
	opentext
	writetext CopycatText_ItsAScream
	waitbutton
.Cancel:
	closetext
	end

CopycatsDodrio:
	opentext
	writetext CopycatsDodrioText1
	cry DODRIO
	promptbutton
	writetext CopycatsDodrioText2
	waitbutton
	closetext
	end

CopycatsHouse2FDoll:
	jumptext CopycatsHouse2FDollText

CopycatsHouse2FBookshelf:
	jumpstd PictureBookshelfScript

CopycatSpinAroundMovementData:
	turn_head DOWN
	turn_head LEFT
	turn_head UP
	turn_head RIGHT
	turn_head DOWN
	turn_head LEFT
	turn_head UP
	turn_head RIGHT
	turn_head DOWN
	step_end

CopycatText_Male_1:
	text "<PLAYER>「やあ！"
	line "こんにちは！きみ"
	cont "<POKEMON>すきかい？"

	para "<PLAYER>「ぼく"
	line "じゃなく<TM>きみに"
	cont "きいてるんだけど"

	para "<PLAYER>「<……>"
	line "えーなんだよ！"
	cont "へンなやつだなあ！"
	done

CopycatText_QuickMimicking:
	text "モノマネむすめ"
	line "「<……>なに？人の"
	cont "マネすんな<TM>？"

	para "だ<TM>あたしもの"
	line "まねしゅみなんだ"
	cont "もん！"
	done

CopycatText_Male_2:
	text "<PLAYER>「やあ！"
	line "こんにちは！"
	cont "ピッピにんぎょうを"
	cont "なくしてこま<TM>る"
	cont "みたいだね！"

	para "<PLAYER>「見つ"
	line "けてあげたらてい"
	cont "危険をもらえるの？"

	para "<PLAYER>「じゃ"
	line "あぼくが探してあげ"
	cont "よう！"

	para "クチバシティに"
	line "い<KOUGEKI>ときおと"
	cont "したかもしれないん"
	cont "だね！"
	done

CopycatText_Worried:
	text "モノマネむすめ"
	line "「<……>なに？か<TM>"
	cont "にきめるな<TM>？"

	para "だ<TM>こま<TM>る"
	line "んだもん<……>だれか"
	cont "にひろわれたのか"
	cont "な<……>？"

	para "でも心配なの…"
	line "もしだれかに拾われ"
	cont "たら"
	cont "どうしよう？"
	done

CopycatText_GiveDoll:
	text "モノマネむすめ"
	line "「わあー！私の"
	cont "ピッピにんぎょう！"
	cont "ほらみぎあしのつ"
	cont "けねのキズ！これが"
	cont "しょうこなの！"

	para "右足のぬいめが"
	line "その確かな"
	cont "しょうこなの！"
	done

CopycatText_GivePass:
	text "約束どおりはいこ"
	line "れ！りニアのてい"
	cont "危険よ！"
	done

CopycatText_ExplainPass:
	text "モノマネむすめ「り"
	line "ニアにのるときつか"
	cont "うてい危険なの！"

	para "前にすんでいた家が"
	line "りニアのえきに"
	cont "なるときてつどうが"
	cont "いしゃの人がくれた"
	cont "ものなのよ"
	done

CopycatText_Male_3:
	text "<PLAYER>「やあ！"
	line "さっきはりニアの"
	cont "てい危険ありがと！"

	para "<PLAYER>「<……>"
	line "なーに？"

	para "<PLAYER>「ぼくの"
	line "まねしてそんなに"
	cont "楽しいかい？"
	done

CopycatText_ItsAScream:
	text "モノマネむすめ「う"
	line "ん<……>！と<TM>も"
	cont "楽しいー！"
	done

CopycatText_Female_1:
	text "<PLAYER>「こんに"
	line "ちは！<POKEMON>すき"
	cont "なんです<TM>？"

	para "<PLAYER>「私じゃ"
	line "なく<TM>あなたに"
	cont "きいてるんだけど"

	para "<PLAYER>「<……>"
	line "もーなによ！へンな"
	cont "女の子ね！"
	done

CopycatText_Female_2:
	text "<PLAYER>「ねえね"
	line "え！ピッピにんぎょ"
	cont "うなくした<TM>ほ"
	cont "んと？"

	para "<PLAYER>「見つ"
	line "けてあげたらてい"
	cont "危険をもらえるの？"

	para "<PLAYER>「じゃあ"
	line "私が探してきてあ"
	cont "げる！"

	para "クチバシティに"
	line "い<KOUGEKI>ときおとした"
	cont "かもしれないのね？"
	done

CopycatText_Female_3:
	text "<PLAYER>「さっ"
	line "きはりニアのてい"
	cont "危険ありがと！"

	para "<PLAYER>「<……>"
	line "なーに？"

	para "<PLAYER>「私の"
	line "まねするのそんなに"
	cont "楽しい？"
	done

CopycatsDodrioText1:
	text "ドードりオ"
	line "「ギーギーッ！"
	done

CopycatsDodrioText2:
	text "<……>カガミヨカガミ"
	line "！セカイデイチバン"
	cont "キレイナオンナノコ"
	cont "ハダーレ？"

	para "美しいのはだれ？"
	done

CopycatsHouse2FDollText:
	text "これはめずらしい"
	line "<POKEMON>！？<……>"
	cont "あれ？ぬいぐるみ"
	cont "だ<KOUGEKI>"

	para "ただの人形か…"
	done

CopycatsHouse2F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  3,  0, COPYCATS_HOUSE_1F, 3

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_READ, CopycatsHouse2FBookshelf
	bg_event  1,  1, BGEVENT_READ, CopycatsHouse2FBookshelf

	def_object_events
	object_event  4,  3, SPRITE_COPYCAT, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, Copycat, EVENT_COPYCAT_1
	object_event  6,  4, SPRITE_MOLTRES, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, CopycatsDodrio, -1
	object_event  6,  1, SPRITE_FAIRY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, CopycatsHouse2FDoll, EVENT_COPYCATS_HOUSE_2F_DOLL
	object_event  2,  1, SPRITE_MONSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, CopycatsHouse2FDoll, -1
	object_event  7,  1, SPRITE_BIRD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, CopycatsHouse2FDoll, -1
	object_event  4,  3, SPRITE_COPYCAT, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, Copycat, EVENT_COPYCAT_2
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
