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
	era_variant ROUTE_1,       Route1Gen1Header
	era_variant VIRIDIAN_CITY, ViridianCityGen1Header
	era_variant ROUTE_2,       Route2Gen1Header
	era_variant PEWTER_CITY,   PewterCityGen1Header
	era_variant PEWTER_GYM,    PewterGymGen1Header
	era_variant PALLET_TOWN,   PalletTownEra1Header
	era_variant ROUTE_22,      Route22Era1Header
	era_variant ROUTE_3,       Route3Era1Header
	era_variant ROUTE_4,       Route4Era1Header
	era_variant MOUNT_MOON,    MountMoonEra1Header
	; r1maps begin
	era_variant CERULEAN_CITY, CeruleanCityGen1Header
	era_variant ROUTE_24, Route24Gen1Header
	era_variant ROUTE_25, Route25Gen1Header
	era_variant CERULEAN_GYM, CeruleanGymGen1Header
	era_variant CERULEAN_POLICE_STATION, CeruleanTrashedHouseGen1Header
	era_variant CERULEAN_TRADE_SPEECH_HOUSE, CeruleanMelaniesHouseEra1Header
	era_variant CERULEAN_GYM_BADGE_SPEECH_HOUSE, CeruleanBadgeHouseEra1Header
	era_variant CERULEAN_POKECENTER_1F, CeruleanPokecenter1FEra1Header
	era_variant CERULEAN_MART, CeruleanMartEra1Header
	era_variant BILLS_HOUSE, BillsHouseEra1Header
	; r1maps end
	db 0 ; end

; Gen 1 headers (same format as MapGroup_* entries)
Route1Gen1Header:
	map Route1Gen1, TILESET_GEN1_OVERWORLD, ROUTE, LANDMARK_ROUTE_1, MUSIC_ROUTE_1, FALSE, PALETTE_AUTO, FISHGROUP_SHORE
ViridianCityGen1Header:
	map ViridianCityGen1, TILESET_GEN1_OVERWORLD, TOWN, LANDMARK_VIRIDIAN_CITY, MUSIC_VIRIDIAN_CITY, FALSE, PALETTE_AUTO, FISHGROUP_POND
Route2Gen1Header:
	map Route2Gen1, TILESET_GEN1_OVERWORLD, ROUTE, LANDMARK_ROUTE_2, MUSIC_ROUTE_2, FALSE, PALETTE_AUTO, FISHGROUP_SHORE
PewterCityGen1Header:
	map PewterCityGen1, TILESET_GEN1_OVERWORLD, TOWN, LANDMARK_PEWTER_CITY, MUSIC_VIRIDIAN_CITY, FALSE, PALETTE_AUTO, FISHGROUP_SHORE
PewterGymGen1Header:
	map PewterGymGen1, TILESET_GEN1_GYM, INDOOR, LANDMARK_PEWTER_CITY, MUSIC_GYM, TRUE, PALETTE_DAY, FISHGROUP_SHORE
PalletTownEra1Header:
	map PalletTownEra1, TILESET_KANTO, TOWN, LANDMARK_PALLET_TOWN, MUSIC_PALLET_TOWN, FALSE, PALETTE_AUTO, FISHGROUP_SHORE
Route22Era1Header:
	map Route22Era1, TILESET_KANTO, ROUTE, LANDMARK_ROUTE_22, MUSIC_ROUTE_3, FALSE, PALETTE_AUTO, FISHGROUP_POND
Route3Era1Header:
	map Route3Era1, TILESET_KANTO, ROUTE, LANDMARK_ROUTE_3, MUSIC_ROUTE_3, FALSE, PALETTE_AUTO, FISHGROUP_SHORE
Route4Era1Header:
	map Route4Era1, TILESET_KANTO, ROUTE, LANDMARK_ROUTE_4, MUSIC_ROUTE_3, FALSE, PALETTE_AUTO, FISHGROUP_NONE
MountMoonEra1Header:
	map MountMoonEra1, TILESET_GEN1_CAVERN, CAVE, LANDMARK_MT_MOON, MUSIC_MT_MOON, TRUE, PALETTE_NITE, FISHGROUP_SHORE
; r1maps begin
CeruleanCityGen1Header:
	map CeruleanCityGen1, TILESET_GEN1_OVERWORLD, TOWN, LANDMARK_CERULEAN_CITY, MUSIC_VIRIDIAN_CITY, FALSE, PALETTE_AUTO, FISHGROUP_SHORE
Route24Gen1Header:
	map Route24Gen1, TILESET_GEN1_OVERWORLD, ROUTE, LANDMARK_ROUTE_24, MUSIC_ROUTE_3, FALSE, PALETTE_AUTO, FISHGROUP_LAKE
Route25Gen1Header:
	map Route25Gen1, TILESET_GEN1_OVERWORLD, ROUTE, LANDMARK_ROUTE_25, MUSIC_ROUTE_3, FALSE, PALETTE_AUTO, FISHGROUP_LAKE
CeruleanGymGen1Header:
	map CeruleanGymGen1, TILESET_GEN1_GYM, INDOOR, LANDMARK_CERULEAN_CITY, MUSIC_GYM, TRUE, PALETTE_DAY, FISHGROUP_NONE
CeruleanTrashedHouseGen1Header:
	map CeruleanTrashedHouseGen1, TILESET_GEN1_HOUSE, INDOOR, LANDMARK_CERULEAN_CITY, MUSIC_VIRIDIAN_CITY, FALSE, PALETTE_DAY, FISHGROUP_SHORE
CeruleanMelaniesHouseEra1Header:
	map CeruleanMelaniesHouseEra1, TILESET_HOUSE, INDOOR, LANDMARK_CERULEAN_CITY, MUSIC_VIRIDIAN_CITY, FALSE, PALETTE_DAY, FISHGROUP_SHORE
CeruleanBadgeHouseEra1Header:
	map CeruleanBadgeHouseEra1, TILESET_HOUSE, INDOOR, LANDMARK_CERULEAN_CITY, MUSIC_VIRIDIAN_CITY, FALSE, PALETTE_DAY, FISHGROUP_SHORE
CeruleanPokecenter1FEra1Header:
	map CeruleanPokecenter1FEra1, TILESET_POKECENTER, INDOOR, LANDMARK_CERULEAN_CITY, MUSIC_POKEMON_CENTER, FALSE, PALETTE_DAY, FISHGROUP_SHORE
CeruleanMartEra1Header:
	map CeruleanMartEra1, TILESET_MART, INDOOR, LANDMARK_CERULEAN_CITY, MUSIC_VIRIDIAN_CITY, FALSE, PALETTE_DAY, FISHGROUP_SHORE
BillsHouseEra1Header:
	map BillsHouseEra1, TILESET_HOUSE, INDOOR, LANDMARK_ROUTE_25, MUSIC_VIRIDIAN_CITY, FALSE, PALETTE_DAY, FISHGROUP_SHORE
; r1maps end
