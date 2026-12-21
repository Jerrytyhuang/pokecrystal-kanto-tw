ItemPocketNames:
; entries correspond to item type constants
	table_width 2
	dw .Item
	dw .Key
	dw .Ball
	dw .TM
	assert_table_length NUM_ITEM_TYPES

.Item: db "道具@"
.Key:  db "大切@"
.Ball: db "ボール@"
.TM:   db "わざマシン@"
