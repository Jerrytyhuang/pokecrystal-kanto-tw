ElevatorFloorNames:
; entries correspond to FLOOR_* constants
	table_width 2
	dw .B4F
	dw .B3F
	dw .B2F
	dw .B1F
	dw ._1F
	dw ._2F
	dw ._3F
	dw ._4F
	dw ._5F
	dw ._6F
	dw ._7F
	dw ._8F
	dw ._9F
	dw ._10F
	dw ._11F
	dw .ROOF
	assert_table_length NUM_FLOORS

.B4F:  db "ビー4@"
.B3F:  db "ビー3@"
.B2F:  db "ビー2@"
.B1F:  db "ビー1@"
._1F:  db "1階@"
._2F:  db "2階@"
._3F:  db "3階@"
._4F:  db "4階@"
._5F:  db "5階@"
._6F:  db "6階@"
._7F:  db "7階@"
._8F:  db "8階@"
._9F:  db "9階@"
._10F: db "10階@"
._11F: db "11階@"
.ROOF: db "屋上@"
