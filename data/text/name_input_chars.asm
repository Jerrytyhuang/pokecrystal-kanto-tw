; see engine/menus/naming_screen.asm
; 4 pages x (5 rows of 17 bytes for standard, 6 rows of 17 bytes for box).
; Notice each (NameInputPageN, BoxNameInputPageN) pair has identical offset (85 bytes).

NameInputUpper:
NameInputPage0:
	db "あ い う え お か き く け@"
	db "こ さ し す せ そ た ち つ@"
	db "て と な に ぬ ね の は ひ@"
	db "ふ へ ほ ま み む め も ー@"
	db "かえる    けす   おわり  @"

BoxNameInputUpper:
BoxNameInputPage0:
	db "あ い う え お か き く け@"
	db "こ さ し す せ そ た ち つ@"
	db "て と な に ぬ ね の は ひ@"
	db "ふ へ ほ ま み む め も ー@"
	db "０ １ ２ ３ ４ ５ ６ ７ ８@"
	db "かえる    けす   おわり  @"

NameInputLower:
NameInputPage1:
	db "や ゆ よ ら り る れ ろ わ@"
	db "を ん っ ゃ ゅ ょ ﾞ ﾟ 　@"
	db "０ １ ２ ３ ４ ５ ６ ７ ８@"
	db "９ ー ！ ？ 。 ・ ♂ ♀ 　@"
	db "カナへ    けす   おわり  @"

BoxNameInputLower:
BoxNameInputPage1:
	db "や ゆ よ ら り る れ ろ わ@"
	db "を ん っ ゃ ゅ ょ ﾞ ﾟ 　@"
	db "０ １ ２ ３ ４ ５ ６ ７ ８@"
	db "９ ー ！ ？ 。 ・ ♂ ♀ 　@"
	db "ぁ ぇ ぉ 「 」 『 』 × ／@"
	db "カナへ    けす   おわり  @"

NameInputPage2:
	db "ア イ ウ エ オ カ キ ク ケ@"
	db "コ サ シ ス セ ソ タ チ ツ@"
	db "テ ト ナ ニ ヌ ネ ノ ハ ヒ@"
	db "フ ヘ ホ マ ミ ム メ モ ー@"
	db "かえる    けす   おわり  @"

BoxNameInputPage2:
	db "ア イ ウ エ オ カ キ ク ケ@"
	db "コ サ シ ス セ ソ タ チ ツ@"
	db "テ ト ナ ニ ヌ ネ ノ ハ ヒ@"
	db "フ ヘ ホ マ ミ ム メ モ ー@"
	db "０ １ ２ ３ ４ ５ ６ ７ ８@"
	db "かえる    けす   おわり  @"

NameInputPage3:
	db "ヤ ユ ヨ ラ リ ル レ ロ ワ@"
	db "ヲ ン ッ ャ ュ ョ ﾞ ﾟ 　@"
	db "ァ ィ ゥ ェ ォ ！ ？ 。 ・@"
	db "０ １ ２ ３ ４ ５ ６ ７ ８@"
	db "かなへ    けす   おわり  @"

BoxNameInputPage3:
	db "ヤ ユ ヨ ラ リ ル レ ロ ワ@"
	db "ヲ ン ッ ャ ュ ョ ﾞ ﾟ 　@"
	db "ァ ィ ゥ ェ ォ ！ ？ 。 ・@"
	db "０ １ ２ ３ ４ ５ ６ ７ ８@"
	db "９ ー ♂ ♀ 「 」 × ／ 　@"
	db "かなへ    けす   おわり  @"
