; 15 two-byte characters per page (5 columns × 3 rows).
; Common Traditional Chinese name characters plus frequent particles.

DEF TW_NAMING_CHARS_PER_PAGE EQU 15
DEF TW_NAMING_PAGE_BYTES     EQU TW_NAMING_CHARS_PER_PAGE * 2

TWNamingChars::
; page 0
	db "趙錢孫李周吳鄭王馮陳褚衛蔣沈韓"
; page 1
	db "楊朱秦尤許何呂施張孔曹嚴華金魏"
; page 2
	db "陶姜戚謝鄒喻柏水竇章雲蘇潘葛范"
; page 3
	db "彭郎魯韋昌馬苗鳳花方俞任袁柳史"
; page 4
	db "唐費薛雷賀倪湯滕殷羅畢郝安常樂"
; page 5
	db "于時傅皮齊康伍余元顧孟平黃和穆"
; page 6
	db "蕭尹姚邵汪祁毛禹狄米貝明計伏成"
; page 7
	db "戴談宋茅龐熊紀舒屈項祝董梁杜阮"
; page 8
	db "藍閔席季麻強賈路江童顏郭梅盛林"
; page 9
	db "鍾徐邱駱高夏蔡田樊胡凌霍小阿大"
; page 10
	db "中正志傑偉明德英玲芳玉珍淑惠君"
; page 11
	db "怡婷安宇軒宏達建國紅葉智茂綠金"
; page 12
	db "銀春夏秋冬山川水火木土天空星月"
; page 13
	db "雲風花雨一二三四五六七八九十百"
TWNamingCharsEnd::
	assert (TWNamingCharsEnd - TWNamingChars) % TW_NAMING_PAGE_BYTES == 0
DEF TW_NAMING_NUM_PAGES EQU (TWNamingCharsEnd - TWNamingChars) / TW_NAMING_PAGE_BYTES
