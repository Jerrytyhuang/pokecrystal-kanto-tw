; 15 two-byte characters per page (5 columns x 3 rows).
; Japanese Hiragana, Katakana, Dakuten/Handakuten, small kana, and full-width alphanumerics.

DEF TW_NAMING_CHARS_PER_PAGE EQU 15
DEF TW_NAMING_PAGE_BYTES     EQU TW_NAMING_CHARS_PER_PAGE * 2

TWNamingChars::
; page 0 (ひらがな あ〜そ)
	db "あいうえおかきくけこさしすせそ"
; page 1 (ひらがな た〜ほ)
	db "たちつてとなにぬねのはひふへほ"
; page 2 (ひらがな ま〜を)
	db "まみむめもやゆよらりるれろわを"
; page 3 (ひらがな ん＋濁音)
	db "んがぎぐげござじずぜぞだぢづで"
; page 4 (ひらがな 濁音・半濁音・小文字)
	db "どばびぶべぼぱぴぷぺぽゃゅょっ"
; page 5 (カタカナ ア〜ソ)
	db "アイウエオカキクケコサシスセソ"
; page 6 (カタカナ タ〜ホ)
	db "タチツテトナニヌネノハヒフヘホ"
; page 7 (カタカナ マ〜ヲ)
	db "マミムメモヤユヨラリルレロワヲ"
; page 8 (カタカナ ン＋濁音)
	db "ンガギグゲゴザジズゼゾダヂヅデ"
; page 9 (カタカナ 濁音・半濁音・小文字)
	db "ドバビブベボパピプペポャュョッ"
; page 10 (小文字・記号)
	db "ぁぃぅぇぉァィゥェォー・！？★"
; page 11 (数字・英字)
	db "０１２３４５６７８９ＡＢＣＤＥ"
; page 12 (英字)
	db "ＦＧＨＩＪＫＬＭＮＯＰＱＲＳＴ"
; page 13 (英字・漢字)
	db "ＵＶＷＸＹＺ赤青緑黄光星花月風"
TWNamingCharsEnd::
	assert (TWNamingCharsEnd - TWNamingChars) % TW_NAMING_PAGE_BYTES == 0
DEF TW_NAMING_NUM_PAGES EQU (TWNamingCharsEnd - TWNamingChars) / TW_NAMING_PAGE_BYTES
