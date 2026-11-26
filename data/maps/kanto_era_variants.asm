; Kanto map eras (see docs/kanto_eras.md).
;
; KantoEraVariants: maps that exist in two forms. Before round 3
; (wKantoEra != KANTO_ERA_GSC) the map id keeps its identity (scene vars,
; wild data, fly points, landmarks) but its header comes from here: Gen 1
; layout, events and scripts. In round 3 the vanilla (GSC) header is used.
;
; Era-invariant Gen 1 maps (Viridian Forest, Safari Zone, Cerulean Cave)
; are ordinary map ids with only a Gen 1 header, so they need no entry.

MACRO era_variant
;\1: map id (vanilla/GSC), \2: Gen 1 header label
	map_id \1
	dw \2
ENDM

KantoEraVariants::
	db 0 ; end

; Gen 1 headers (same format as MapGroup_* entries)
