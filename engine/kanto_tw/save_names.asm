; PKHeX-safe Chinese names. Written for this project.
;
; The save file stays a standard English Crystal save: before the game writes
; the save, every name field that holds CJK bytes ($01-$4F before the "@") is
; replaced by an English fallback (player RED, rival BLUE, nickname = English
; species name) and the Chinese name is kept in sKantoTWNames (SRAM bank 0,
; unused by Crystal and ignored by PKHeX). After saving and after loading, a
; Chinese name is put back only if the vanilla field still equals the English
; fallback recorded with it (so names edited in PKHeX win).
; Party nicknames are keyed per mon by OT ID + DVs, and an entry only applies
; to a mon whose vanilla nickname equals the entry's fallback (the English
; species name).  PKHeX gives every mon the same OT ID and often the same DVs
; (e.g. all $FF), so the key alone is not unique: each save rebuilds the table
; from the party, and each entry is used for at most one mon per restore.
; See docs/kanto_eras.md section 4.

DEF TWN_MAGIC0 EQU $4b ; 'K'
DEF TWN_MAGIC1 EQU $54 ; 'T'
DEF TWN_ENTRY_USED     EQU 0
DEF TWN_ENTRY_KEY      EQU 1
DEF TWN_ENTRY_FALLBACK EQU 5
DEF TWN_ENTRY_CJK      EQU 5 + NAME_LENGTH
DEF TWN_ENTRY_LENGTH   EQU 5 + 2 * NAME_LENGTH
DEF TWN_NUM_ENTRIES    EQU 32

TWNames_PreSave::
	call TWN_Open
	; player
	ld hl, wPlayerName
	call TWN_IsCJK
	jr nc, .player_plain
	ld hl, wPlayerName
	ld de, sTWPlayerCJK
	call TWN_CopyName
	ld hl, TWN_PlayerFallback
	ld de, sTWPlayerFallback
	call TWN_CopyName
	ld hl, TWN_PlayerFallback
	ld de, wPlayerName
	call TWN_CopyName
	jr .rival
.player_plain
	xor a
	ld [sTWPlayerFallback], a ; no Chinese player name
.rival
	ld hl, wRivalName
	call TWN_IsCJK
	jr nc, .rival_plain
	ld hl, wRivalName
	ld de, sTWRivalCJK
	call TWN_CopyName
	ld hl, TWN_RivalFallback
	ld de, sTWRivalFallback
	call TWN_CopyName
	ld hl, TWN_RivalFallback
	ld de, wRivalName
	call TWN_CopyName
	jr .party
.rival_plain
	xor a
	ld [sTWRivalFallback], a
.party
	; rebuild the nickname entries from the current party
	ld hl, sTWEntries
	ld de, TWN_ENTRY_LENGTH
	ld c, TWN_NUM_ENTRIES
	xor a
.wipe
	ld [hl], a
	add hl, de
	dec c
	jr nz, .wipe
	ld [sTWNextSlot], a
	ld [sTWCurMon], a
.mon_loop
	ld a, [sTWCurMon]
	ld hl, wPartyCount
	cp [hl]
	jp nc, CloseSRAM
	call TWN_MakeKey
	; OT name: any CJK OT becomes the player's fallback
	call TWN_GetOT
	push hl
	call TWN_IsCJK
	pop de
	jr nc, .ot_ok
	ld hl, TWN_PlayerFallback
	call TWN_CopyName
.ot_ok
	call TWN_GetNick
	push hl
	call TWN_IsCJK
	pop hl
	jr nc, .next ; plain nickname: nothing to keep
	push hl ; nickname
	call TWN_NewEntry
	push hl ; entry
	ld a, 1
	ld [hli], a
	ld de, sTWKey
	ld b, 4
.key
	ld a, [de]
	ld [hli], a
	inc de
	dec b
	jr nz, .key
	; hl = entry fallback
	push hl
	call TWN_SpeciesFallback ; de = English name (in sTWScratch)
	pop hl
	push hl
	ld d, h
	ld e, l
	ld hl, sTWScratch
	call TWN_CopyName
	pop hl
	ld de, NAME_LENGTH
	add hl, de ; entry cjk
	ld d, h
	ld e, l
	pop bc ; entry
	pop hl ; nickname
	push bc
	push hl
	call TWN_CopyName
	pop de ; nickname <- fallback
	ld hl, sTWScratch
	call TWN_CopyName
	pop hl ; entry
	call TWN_SealEntry
.next
	ld hl, sTWCurMon
	inc [hl]
	jp .mon_loop

TWNames_Restore::
	call TWN_Open
	ld a, [sTWPlayerFallback]
	and a
	jr z, .rival
	ld hl, wPlayerName
	ld de, sTWPlayerFallback
	call TWN_NameEq
	jr nz, .rival
	ld hl, sTWPlayerCJK
	ld de, wPlayerName
	call TWN_CopyName
.rival
	ld a, [sTWRivalFallback]
	and a
	jr z, .party
	ld hl, wRivalName
	ld de, sTWRivalFallback
	call TWN_NameEq
	jr nz, .party
	ld hl, sTWRivalCJK
	ld de, wRivalName
	call TWN_CopyName
.party
	xor a
	ld [sTWCurMon], a
	ld hl, sTWClaimed
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hl], a
.mon_loop
	ld a, [sTWCurMon]
	ld hl, wPartyCount
	cp [hl]
	jp nc, CloseSRAM
	call TWN_MakeKey
	; OT: own mon (OT ID = player ID) with the fallback OT -> Chinese player name
	ld a, [sTWPlayerFallback]
	and a
	jr z, .nick
	ld hl, sTWKey
	ld a, [wPlayerID]
	cp [hl]
	jr nz, .nick
	inc hl
	ld a, [wPlayerID + 1]
	cp [hl]
	jr nz, .nick
	call TWN_GetOT
	push hl
	ld de, sTWPlayerFallback
	call TWN_NameEq
	pop de
	jr nz, .nick
	ld hl, sTWPlayerCJK
	call TWN_CopyName
.nick
	; the entry must be for this mon's key and its current vanilla nickname
	; (a nickname changed in PKHeX no longer matches and wins)
	call TWN_GetNick
	ld de, sTWScratch
	call TWN_CopyName
	call TWN_FindEntry ; e = entry index
	jr nc, .default
	; an entry whose checksum is wrong (edited or corrupt side table) is dropped
	call TWN_EntryChecksum
	cp [hl]
	jr z, .entry_ok
	ld a, [hl]
	cp 1 ; entries written before the checksum existed carry 1
	jr z, .entry_ok
	xor a
	ld [hl], a
	jr .default
.entry_ok
	; claim it: clones with the same key and species each get their own entry
	push hl
	ld a, e
	call TWN_ClaimPtr
	or [hl]
	ld [hl], a
	call TWN_GetNick
	ld d, h
	ld e, l
	pop hl ; entry
	ld bc, TWN_ENTRY_CJK
	add hl, bc
	call TWN_CopyName
	jr .next
.default
	; No (valid) entry.  A Latin nickname that is just the English species name
	; (what PKHeX writes when the species is changed) shows the Chinese name.
	call TWN_GetNick
	push hl
	call TWN_SpeciesFallback
	pop hl
	push hl
	ld de, sTWScratch
	call TWN_NameEq ; advances hl/de
	pop hl
	jr nz, .next
	push hl
	call TWN_MonStruct
	ld a, [hl] ; MON_SPECIES
	ld [wNamedObjectIndex], a
	call GetPokemonName
	pop de
	ld hl, wStringBuffer1
	ld bc, MON_NAME_LENGTH
	call CopyBytes
.next
	ld hl, sTWCurMon
	inc [hl]
	jp .mon_loop

; --- helpers (SRAM bank 0 open) ---

TWN_Open:
	ld a, BANK(sKantoTWNames)
	call OpenSRAM
	ld a, [sKantoTWNames]
	cp TWN_MAGIC0
	jr nz, .init
	ld a, [sKantoTWNames + 1]
	cp TWN_MAGIC1
	ret z
.init
	ld hl, sKantoTWNames
	ld bc, sKantoTWNamesEnd - sKantoTWNames
	xor a
	call ByteFill
	ld a, TWN_MAGIC0
	ld [sKantoTWNames], a
	ld a, TWN_MAGIC1
	ld [sKantoTWNames + 1], a
	ret

TWN_EntryChecksum:
; a = non-zero checksum of the entry at hl (every byte after the used byte); keeps hl
	push hl
	inc hl
	ld b, TWN_ENTRY_LENGTH - 1
	xor a
.sum
	add [hl]
	inc hl
	dec b
	jr nz, .sum
	pop hl
	and a
	ret nz
	ld a, $a5
	ret

TWN_SealEntry:
	call TWN_EntryChecksum
	ld [hl], a
	ret

TWN_IsCJK:
; carry if the name at hl has a CJK lead byte before "@"
	ld b, NAME_LENGTH
.loop
	ld a, [hli]
	cp "@"
	jr z, .no
	and a
	jr z, .next
	cp $50
	ret c
.next
	dec b
	jr nz, .loop
.no
	and a
	ret

TWN_NameEq:
; z if the names at hl and de are equal (up to "@")
	ld b, NAME_LENGTH
.loop
	ld a, [de]
	cp [hl]
	ret nz
	cp "@"
	ret z
	inc de
	inc hl
	dec b
	jr nz, .loop
	xor a
	ret

TWN_CopyName:
	ld bc, NAME_LENGTH
	jp CopyBytes

TWN_MonStruct:
; hl = party mon [sTWCurMon]
	ld a, [sTWCurMon]
	ld hl, wPartyMon1
	ld bc, PARTYMON_STRUCT_LENGTH
	jp AddNTimes

TWN_GetNick:
	ld a, [sTWCurMon]
	ld hl, wPartyMonNicknames
	ld bc, MON_NAME_LENGTH
	jp AddNTimes

TWN_GetOT:
	ld a, [sTWCurMon]
	ld hl, wPartyMonOTs
	ld bc, NAME_LENGTH
	jp AddNTimes

TWN_MakeKey:
; sTWKey = OT ID (2) + DVs (2) of the current party mon
	call TWN_MonStruct
	push hl
	ld bc, MON_OT_ID
	add hl, bc
	ld a, [hli]
	ld [sTWKey + 0], a
	ld a, [hl]
	ld [sTWKey + 1], a
	pop hl
	ld bc, MON_DVS
	add hl, bc
	ld a, [hli]
	ld [sTWKey + 2], a
	ld a, [hl]
	ld [sTWKey + 3], a
	ret

TWN_FindEntry:
; carry, hl = the first unclaimed entry with key sTWKey whose fallback equals
; the name in sTWScratch; e = its index
	ld hl, sTWEntries
	ld e, 0
.loop
	ld a, [hl]
	and a
	jr z, .skip
	push hl
	ld a, e
	call TWN_ClaimPtr
	and [hl]
	pop hl
	jr nz, .skip ; already used by an earlier party mon
	push hl
	push de
	inc hl
	ld de, sTWKey
	ld b, 4
.cmp
	ld a, [de]
	cp [hl]
	jr nz, .diff
	inc de
	inc hl
	dec b
	jr nz, .cmp
	ld de, sTWScratch ; hl = entry fallback
	call TWN_NameEq
	jr nz, .diff
	pop de
	pop hl
	scf
	ret
.diff
	pop de
	pop hl
.skip
	push de
	ld de, TWN_ENTRY_LENGTH
	add hl, de
	pop de
	inc e
	ld a, e
	cp TWN_NUM_ENTRIES
	jr c, .loop
	and a
	ret

TWN_ClaimPtr:
; a = entry index -> hl = its byte in sTWClaimed, a = its bit (clobbers bc)
	ld b, a
	and 7
	ld c, a
	inc c
	ld a, $80 ; the first rlca moves it to bit 0
.bit
	rlca
	dec c
	jr nz, .bit
	push af
	ld a, b
	rrca
	rrca
	rrca
	and 3
	ld c, a
	ld b, 0
	ld hl, sTWClaimed
	add hl, bc
	pop af
	ret

TWN_NewEntry:
; hl = a free entry, or the next one round-robin if the table is full
	ld hl, sTWEntries
	ld c, TWN_NUM_ENTRIES
	ld de, TWN_ENTRY_LENGTH
.loop
	ld a, [hl]
	and a
	ret z
	add hl, de
	dec c
	jr nz, .loop
	ld a, [sTWNextSlot]
	inc a
	cp TWN_NUM_ENTRIES
	jr c, .ok
	xor a
.ok
	ld [sTWNextSlot], a
	ld hl, sTWEntries
	ld bc, TWN_ENTRY_LENGTH
	jp AddNTimes

TWN_SpeciesFallback:
; sTWScratch = English name of the current party mon's species ("EGG" for an egg,
; which is what PKHeX expects an egg to be called)
	ld a, [sTWCurMon]
	ld c, a
	ld b, 0
	ld hl, wPartySpecies
	add hl, bc
	ld a, [hl]
	cp EGG
	jr nz, .not_egg
	ld hl, TWN_EggFallback
	ld de, sTWScratch
	ld bc, NAME_LENGTH
	jp CopyBytes
.not_egg
	call TWN_MonStruct
	ld a, [hl] ; MON_SPECIES
	dec a
	ld hl, EnglishMonNames
	ld bc, NAME_LENGTH - 1
	call AddNTimes
	ld de, sTWScratch
	ld bc, NAME_LENGTH - 1
	call CopyBytes
	ld a, "@"
	ld [de], a
	ret

TWN_PlayerFallback:
	db "RED@@@@@@@@"
TWN_RivalFallback:
	db "BLUE@@@@@@@"
TWN_EggFallback:
	db "EGG@@@@@@@@"

INCLUDE "data/kanto_tw/english_mon_names.asm"
