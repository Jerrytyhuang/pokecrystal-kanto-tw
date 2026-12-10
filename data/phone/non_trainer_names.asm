NonTrainerCallerNames:
; entries correspond to PHONECONTACT_* constants (see constants/trainer_constants.asm)
	table_width 2
	dw .none
	dw .mom
	dw .bikeshop
	dw .bill
	dw .elm
	dw .buena
	assert_table_length NUM_NONTRAINER_PHONECONTACTS + 1

.none:     db "----------@"
.mom:      db "媽媽：@"
.bill:     db "正輝：@"
.elm:      db "空木博士：@"
.bikeshop: db "自行車店：@"
.buena:    db "葵妍：<LF>   ＤＪ@"
