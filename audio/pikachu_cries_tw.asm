; Yellow's Pikachu voice clips (pret/pokeyellow audio/pikachu_cries/*.wav),
; 1-bit PCM built by tools-tw/wav2pcm.py.  Played only for the player's own Pikachu.

; each clip: dw (number of bytes - 1), then the bytes (Yellow's layout)


SECTION "Pikachu PCM 1", ROMX

PikachuPCM1:
	dw PikachuPCM1End - PikachuPCM1 - 3
	INCBIN "audio/pikachu_cries/pikachu_cry_1.pcm"
PikachuPCM1End:
PikachuPCM3:
	dw PikachuPCM3End - PikachuPCM3 - 3
	INCBIN "audio/pikachu_cries/pikachu_cry_3.pcm"
PikachuPCM3End:
PikachuPCM4:
	dw PikachuPCM4End - PikachuPCM4 - 3
	INCBIN "audio/pikachu_cries/pikachu_cry_4.pcm"
PikachuPCM4End:

SECTION "Pikachu PCM 2", ROMX

PikachuPCM5:
	dw PikachuPCM5End - PikachuPCM5 - 3
	INCBIN "audio/pikachu_cries/pikachu_cry_5.pcm"
PikachuPCM5End:
PikachuPCM6:
	dw PikachuPCM6End - PikachuPCM6 - 3
	INCBIN "audio/pikachu_cries/pikachu_cry_6.pcm"
PikachuPCM6End:

SECTION "Pikachu PCM 3", ROMX

PikachuPCM9:
	dw PikachuPCM9End - PikachuPCM9 - 3
	INCBIN "audio/pikachu_cries/pikachu_cry_9.pcm"
PikachuPCM9End:
PikachuPCM10:
	dw PikachuPCM10End - PikachuPCM10 - 3
	INCBIN "audio/pikachu_cries/pikachu_cry_10.pcm"
PikachuPCM10End:

SECTION "Pikachu PCM 4", ROMX

PikachuPCM11:
	dw PikachuPCM11End - PikachuPCM11 - 3
	INCBIN "audio/pikachu_cries/pikachu_cry_11.pcm"
PikachuPCM11End:
PikachuPCM13:
	dw PikachuPCM13End - PikachuPCM13 - 3
	INCBIN "audio/pikachu_cries/pikachu_cry_13.pcm"
PikachuPCM13End:

SECTION "Pikachu PCM 5", ROMX

PikachuPCM15:
	dw PikachuPCM15End - PikachuPCM15 - 3
	INCBIN "audio/pikachu_cries/pikachu_cry_15.pcm"
PikachuPCM15End:
PikachuPCM18:
	dw PikachuPCM18End - PikachuPCM18 - 3
	INCBIN "audio/pikachu_cries/pikachu_cry_18.pcm"
PikachuPCM18End:

SECTION "Pikachu PCM 6", ROMX

PikachuPCM19:
	dw PikachuPCM19End - PikachuPCM19 - 3
	INCBIN "audio/pikachu_cries/pikachu_cry_19.pcm"
PikachuPCM19End:

SECTION "Pikachu PCM 7", ROMX

PikachuPCM20:
	dw PikachuPCM20End - PikachuPCM20 - 3
	INCBIN "audio/pikachu_cries/pikachu_cry_20.pcm"
PikachuPCM20End:
PikachuPCM25:
	dw PikachuPCM25End - PikachuPCM25 - 3
	INCBIN "audio/pikachu_cries/pikachu_cry_25.pcm"
PikachuPCM25End:

SECTION "Pikachu PCM 8", ROMX

PikachuPCM26:
	dw PikachuPCM26End - PikachuPCM26 - 3
	INCBIN "audio/pikachu_cries/pikachu_cry_26.pcm"
PikachuPCM26End:
PikachuPCM29:
	dw PikachuPCM29End - PikachuPCM29 - 3
	INCBIN "audio/pikachu_cries/pikachu_cry_29.pcm"
PikachuPCM29End:
PikachuPCM31:
	dw PikachuPCM31End - PikachuPCM31 - 3
	INCBIN "audio/pikachu_cries/pikachu_cry_31.pcm"
PikachuPCM31End:
PikachuPCM33:
	dw PikachuPCM33End - PikachuPCM33 - 3
	INCBIN "audio/pikachu_cries/pikachu_cry_33.pcm"
PikachuPCM33End:

SECTION "Pikachu PCM 9", ROMX

PikachuPCM34:
	dw PikachuPCM34End - PikachuPCM34 - 3
	INCBIN "audio/pikachu_cries/pikachu_cry_34.pcm"
PikachuPCM34End:
PikachuPCM35:
	dw PikachuPCM35End - PikachuPCM35 - 3
	INCBIN "audio/pikachu_cries/pikachu_cry_35.pcm"
PikachuPCM35End:

SECTION "Pikachu PCM 10", ROMX

PikachuPCM37:
	dw PikachuPCM37End - PikachuPCM37 - 3
	INCBIN "audio/pikachu_cries/pikachu_cry_37.pcm"
PikachuPCM37End:
PikachuPCM38:
	dw PikachuPCM38End - PikachuPCM38 - 3
	INCBIN "audio/pikachu_cries/pikachu_cry_38.pcm"
PikachuPCM38End:
PikachuPCM39:
	dw PikachuPCM39End - PikachuPCM39 - 3
	INCBIN "audio/pikachu_cries/pikachu_cry_39.pcm"
PikachuPCM39End:

SECTION "Pikachu PCM 11", ROMX

PikachuPCM40:
	dw PikachuPCM40End - PikachuPCM40 - 3
	INCBIN "audio/pikachu_cries/pikachu_cry_40.pcm"
PikachuPCM40End:

SECTION "Pikachu PCM Pointers", ROMX

PikachuPCMPointers::
; indexed by Yellow's cry number; bank 0 = no clip
	db 0
	dw 0
	dba PikachuPCM1
	db 0
	dw 0
	dba PikachuPCM3
	dba PikachuPCM4
	dba PikachuPCM5
	dba PikachuPCM6
	db 0
	dw 0
	db 0
	dw 0
	dba PikachuPCM9
	dba PikachuPCM10
	dba PikachuPCM11
	db 0
	dw 0
	dba PikachuPCM13
	db 0
	dw 0
	dba PikachuPCM15
	db 0
	dw 0
	db 0
	dw 0
	dba PikachuPCM18
	dba PikachuPCM19
	dba PikachuPCM20
	db 0
	dw 0
	db 0
	dw 0
	db 0
	dw 0
	db 0
	dw 0
	dba PikachuPCM25
	dba PikachuPCM26
	db 0
	dw 0
	db 0
	dw 0
	dba PikachuPCM29
	db 0
	dw 0
	dba PikachuPCM31
	db 0
	dw 0
	dba PikachuPCM33
	dba PikachuPCM34
	dba PikachuPCM35
	db 0
	dw 0
	dba PikachuPCM37
	dba PikachuPCM38
	dba PikachuPCM39
	dba PikachuPCM40
	db 0
	dw 0
DEF NUM_PIKACHU_PCM EQU 42
