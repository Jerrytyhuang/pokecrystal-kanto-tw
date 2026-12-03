; Gen 1 Kanto layouts (round 1). See docs/kanto_eras.md.

DEF Route1Gen1_MapScripts EQUS "Route1_MapScripts"
DEF ViridianCityGen1_MapScripts EQUS "ViridianCity_MapScripts"
DEF PewterCityGen1_MapScripts EQUS "PewterCity_MapScripts"
DEF PewterGymGen1_MapScripts EQUS "PewterGym_MapScripts"
DEF PalletTownEra1_Blocks EQUS "PalletTown_Blocks"
DEF PalletTownEra1_MapScripts EQUS "PalletTown_MapScripts"
DEF PalletTownEra1_MapEvents EQUS "PalletTown_MapEvents"
DEF Route22Era1_Blocks EQUS "Route22_Blocks"
DEF Route3Era1_Blocks EQUS "Route3_Blocks"
DEF Route4Era1_Blocks EQUS "Route4_Blocks"

	map_attributes Route1Gen1, ROUTE_1_GEN1, $0f
	connection north, ViridianCityGen1, VIRIDIAN_CITY_GEN1, -5
	connection south, PalletTownEra1, PALLET_TOWN_ERA1, 1 ; Crystal Pallet exit is 1 block west of Gen 1

	map_attributes ViridianCityGen1, VIRIDIAN_CITY_GEN1, $0f
	connection north, Route2Gen1, ROUTE_2_GEN1, 5
	connection south, Route1Gen1, ROUTE_1_GEN1, 5
	connection west, Route22Era1, ROUTE_22_ERA1, 4

	map_attributes Route2Gen1, ROUTE_2_GEN1, $0f
	connection north, PewterCityGen1, PEWTER_CITY_GEN1, -5
	connection south, ViridianCityGen1, VIRIDIAN_CITY_GEN1, -5

	map_attributes PewterCityGen1, PEWTER_CITY_GEN1, $0a
	connection south, Route2Gen1, ROUTE_2_GEN1, 5
	connection east, Route3Era1, ROUTE_3_ERA1, 4

	map_attributes PewterGymGen1, PEWTER_GYM_GEN1, $03
	map_attributes ViridianForest, VIRIDIAN_FOREST, $03
	map_attributes ViridianForestSouthGate, VIRIDIAN_FOREST_SOUTH_GATE, $0a
	map_attributes ViridianForestNorthGate, VIRIDIAN_FOREST_NORTH_GATE, $0a
	map_attributes PewterMuseum1F, PEWTER_MUSEUM_1F, $0a
	map_attributes PewterMuseum2F, PEWTER_MUSEUM_2F, $0a
	map_attributes ViridianSchoolHouse, VIRIDIAN_SCHOOL_HOUSE, $00

; Vanilla blocks/scripts/events, but connected to the Gen 1 neighbours.
	map_attributes PalletTownEra1, PALLET_TOWN_ERA1, $0f
	connection north, Route1Gen1, ROUTE_1_GEN1, -1
	connection south, Route21, ROUTE_21, 0

	map_attributes Route22Era1, ROUTE_22_ERA1, $2c
	connection east, ViridianCityGen1, VIRIDIAN_CITY_GEN1, -4

	map_attributes Route3Era1, ROUTE_3_ERA1, $2c
	connection west, PewterCityGen1, PEWTER_CITY_GEN1, -4
	connection east, Route4Era1, ROUTE_4_ERA1, 0

	map_attributes Route4Era1, ROUTE_4_ERA1, $2c
	connection west, Route3Era1, ROUTE_3_ERA1, 0
	connection east, CeruleanCityGen1, CERULEAN_CITY_GEN1, -2

	map_attributes MountMoonEra1, MOUNT_MOON_ERA1, $03
	map_attributes MountMoonB1FGen1, MOUNT_MOON_B1F_GEN1, $03
	map_attributes MountMoonB2FGen1, MOUNT_MOON_B2F_GEN1, $03

; r1maps begin
	map_attributes CeruleanCityGen1, CERULEAN_CITY_GEN1, $0a
	connection north, Route24Gen1, ROUTE_24_GEN1, 5
	connection west, Route4Era1, ROUTE_4_ERA1, 2

	map_attributes Route24Gen1, ROUTE_24_GEN1, $2c
	connection south, CeruleanCityGen1, CERULEAN_CITY_GEN1, -5
	connection east, Route25Gen1, ROUTE_25_GEN1, 0

	map_attributes Route25Gen1, ROUTE_25_GEN1, $2c
	connection west, Route24Gen1, ROUTE_24_GEN1, 0

	map_attributes CeruleanGymGen1, CERULEAN_GYM_GEN1, $03

	map_attributes CeruleanTrashedHouseGen1, CERULEAN_TRASHED_HOUSE_GEN1, $0a

DEF CeruleanMelaniesHouseEra1_Blocks EQUS "CeruleanTradeSpeechHouse_Blocks"

	map_attributes CeruleanMelaniesHouseEra1, CERULEAN_MELANIES_HOUSE_ERA1, $00

DEF CeruleanBadgeHouseEra1_Blocks EQUS "CeruleanGymBadgeSpeechHouse_Blocks"

	map_attributes CeruleanBadgeHouseEra1, CERULEAN_BADGE_HOUSE_ERA1, $00

DEF CeruleanPokecenter1FEra1_Blocks EQUS "CeruleanPokecenter1F_Blocks"

	map_attributes CeruleanPokecenter1FEra1, CERULEAN_POKECENTER_1F_ERA1, $00

DEF CeruleanMartEra1_Blocks EQUS "CeruleanMart_Blocks"

	map_attributes CeruleanMartEra1, CERULEAN_MART_ERA1, $00

DEF BillsHouseEra1_Blocks EQUS "BillsHouse_Blocks"

	map_attributes BillsHouseEra1, BILLS_HOUSE_ERA1, $00

DEF CeruleanBikeShopGen1_Blocks EQUS "GoldenrodBikeShop_Blocks"

	map_attributes CeruleanBikeShopGen1, CERULEAN_BIKE_SHOP_G1, $00
; r1maps end
