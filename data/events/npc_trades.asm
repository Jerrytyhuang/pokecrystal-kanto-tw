MACRO npctrade
; dialog set, requested mon, offered mon, nickname, dvs, item, OT ID, OT name, gender requested
	db \1, \2, \3
	dname \4, NAME_LENGTH
	db \5, \6, \7
	dw \8
	dname \9, NAME_LENGTH
	db \<10>, 0
ENDM

NPCTrades:
; entries correspond to NPCTRADE_* constants
	table_width NPCTRADE_STRUCT_LENGTH
	npctrade TRADE_DIALOGSET_COLLECTOR, ABRA,       MACHOP,     "肌肉", $37, $66, GOLD_BERRY,   37460, "麥克",   TRADE_GENDER_EITHER
	npctrade TRADE_DIALOGSET_COLLECTOR, BELLSPROUT, ONIX,       "小岩",  $96, $66, BITTER_BERRY, 48926, "凱爾",   TRADE_GENDER_EITHER
	npctrade TRADE_DIALOGSET_HAPPY,     KRABBY,     VOLTORB,    "小電",  $98, $88, PRZCUREBERRY, 29189, "提姆",    TRADE_GENDER_EITHER
	npctrade TRADE_DIALOGSET_GIRL,      DRAGONAIR,  DODRIO,     "朵莉",  $77, $66, SMOKE_BALL,   00283, "艾咪",    TRADE_GENDER_FEMALE
	npctrade TRADE_DIALOGSET_NEWBIE,    HAUNTER,    XATU,       "保羅",   $96, $86, MYSTERYBERRY, 15616, "克里斯",  TRADE_GENDER_EITHER
	npctrade TRADE_DIALOGSET_GIRL,      CHANSEY,    AERODACTYL, "翼翼",  $96, $66, GOLD_BERRY,   26491, "金",    TRADE_GENDER_EITHER
	npctrade TRADE_DIALOGSET_COLLECTOR, DUGTRIO,    MAGNETON,   "小磁", $96, $66, METAL_COAT,   50082, "佛瑞斯特", TRADE_GENDER_EITHER
	assert_table_length NUM_NPC_TRADES
