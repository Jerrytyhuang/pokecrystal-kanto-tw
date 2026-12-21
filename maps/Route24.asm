	object_const_def
	const ROUTE24_ROCKET

Route24_MapScripts:
	def_scene_scripts

	def_callbacks

Route24RocketScript:
	faceplayer
	playmusic MUSIC_ROCKET_ENCOUNTER
	opentext
	writetext Route24RocketSeenText
	waitbutton
	closetext
	winlosstext Route24RocketBeatenText, -1
	loadtrainer GRUNTM, GRUNTM_31
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	playmusic MUSIC_ROCKET_ENCOUNTER
	opentext
	writetext Route24RocketAfterBattleText
	promptbutton
	special FadeOutMusic
	writetext Route24RocketDisappearsText
	waitbutton
	closetext
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	disappear ROUTE24_ROCKET
	pause 25
	special FadeInFromBlack
	playmapmusic
	end

Route24RocketSeenText:
	text "へーイ キッド！"
	line "わたし ロケットだん メンバーね！"

	para "いこくの カントりーから カミング"
	line "ナンバーワン トレーナーよ！"

	para "わたし ひとりで シンキング"
	line "ストップ ザ エネルギーで"
	cont "ピープル おどろき もものき！"
	cont "パニックに なるね！"

	para "マイ オぺレーション"
	line "ユーに おしえる できませーん！"

	para "しかーし！"
	line "わたしに ウイン できたなら"
	cont "わたし おとこらしく シークレット"
	cont "ユーに おしえまーす！"

	para "へイ！ キッド！"
	line "レッツ バトル ビギンよ！"
	done

Route24RocketBeatenText:
	text "オー ノー！"
	line "キャント ビりーブ！"

	para "ユーは ブルーべりー ストロべりー！"
	line "<……>ソーりー ミステイク！"
	cont "ユーは べりー ストロング！"
	cont "はが たちませーん！"
	done

Route24RocketAfterBattleText:
	text "わかりました<……>"
	line "マイ シークレット おしえまーす"

	para "マシンのぶひん ぬすんで かくした"
	line "イン ザ ジム オブ ハナダ！"

	para "みずのなか ルック フォー すれば"
	line "ユーは きっと みつけるでしょう"
	cont "ジャスト センター あたり でーす！"

	para "しかーし！"
	line "ドント フォーゲット！"

	para "ロケットだん ユーを かならず"
	line "たおしてごらんにいれまーす！"
	cont "ジョウトの マイ フレンド"
	cont "みんな ここに やってきまーす！"
	done

Route24RocketDisappearsText:
	text "<……> <……> <……>"
	line "<……> <……> <……>"
	cont "フォワット？"
	cont "ロケットだん ブロークン？"
	cont "きえて なくなった ですかー？"

	para "オー！ ノー！"
	line "わたし これから"
	cont "どーすれば いい ですかー！？"
	done

Route24_MapEvents:
	db 0, 0 ; filler

	def_warp_events

	def_coord_events

	def_bg_events

	def_object_events
	object_event  8,  7, SPRITE_ROCKET, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route24RocketScript, EVENT_ROUTE_24_ROCKET
