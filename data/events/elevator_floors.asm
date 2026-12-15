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

.B4F:  db "B4@"
.B3F:  db "B3@"
.B2F:  db "B2@"
.B1F:  db "B1@"
._1F:  db "1樓@"
._2F:  db "2樓@"
._3F:  db "3樓@"
._4F:  db "4樓@"
._5F:  db "5樓@"
._6F:  db "6樓@"
._7F:  db "7樓@"
._8F:  db "8樓@"
._9F:  db "9樓@"
._10F: db "10樓@"
._11F: db "11樓@"
.ROOF: db "屋頂@"
