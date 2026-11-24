MACRO landmark
; x, y, name
	db \1 + 8, \2 + 16
	dw \3
ENDM

Landmarks:
; entries correspond to constants/landmark_constants.asm
	table_width 4
	landmark  -8, -16, SpecialMapName
	landmark 140, 100, NewBarkTownName
	landmark 128, 100, Route29Name
	landmark 100, 100, CherrygroveCityName
	landmark 100,  80, Route30Name
	landmark  96,  60, Route31Name
	landmark  84,  60, VioletCityName
	landmark  85,  58, SproutTowerName
	landmark  84,  92, Route32Name
	landmark  76,  76, RuinsOfAlphName
	landmark  84, 124, UnionCaveName
	landmark  82, 124, Route33Name
	landmark  68, 124, AzaleaTownName
	landmark  70, 122, SlowpokeWellName
	landmark  52, 120, IlexForestName
	landmark  52, 112, Route34Name
	landmark  52,  92, GoldenrodCityName
	landmark  50,  92, RadioTowerName
	landmark  52,  76, Route35Name
	landmark  52,  60, NationalParkName
	landmark  64,  60, Route36Name
	landmark  68,  52, Route37Name
	landmark  68,  44, EcruteakCityName
	landmark  70,  42, TinTowerName
	landmark  66,  42, BurnedTowerName
	landmark  52,  44, Route38Name
	landmark  36,  48, Route39Name
	landmark  36,  60, OlivineCityName
	landmark  38,  62, LighthouseName
	landmark  28,  56, BattleTowerName
	landmark  28,  64, Route40Name
	landmark  28,  92, WhirlIslandsName
	landmark  28, 100, Route41Name
	landmark  20, 100, CianwoodCityName
	landmark  92,  44, Route42Name
	landmark  84,  44, MtMortarName
	landmark 108,  44, MahoganyTownName
	landmark 108,  36, Route43Name
	landmark 108,  28, LakeOfRageName
	landmark 120,  44, Route44Name
	landmark 130,  38, IcePathName
	landmark 132,  44, BlackthornCityName
	landmark 132,  36, DragonsDenName
	landmark 132,  64, Route45Name
	landmark 112,  72, DarkCaveName
	landmark 124,  88, Route46Name
	landmark 148,  68, SilverCaveName
	assert_table_length KANTO_LANDMARK
	landmark  52, 108, PalletTownName
	landmark  52,  92, Route1Name
	landmark  52,  76, ViridianCityName
	landmark  52,  64, Route2Name
	landmark  52,  52, PewterCityName
	landmark  64,  52, Route3Name
	landmark  76,  52, MtMoonName
	landmark  88,  52, Route4Name
	landmark 100,  52, CeruleanCityName
	landmark 100,  44, Route24Name
	landmark 108,  36, Route25Name
	landmark 100,  60, Route5Name
	landmark 108,  76, UndergroundName
	landmark 100,  76, Route6Name
	landmark 100,  84, VermilionCityName
	landmark  88,  60, DiglettsCaveName
	landmark  88,  68, Route7Name
	landmark 116,  68, Route8Name
	landmark 116,  52, Route9Name
	landmark 132,  52, RockTunnelName
	landmark 132,  56, Route10Name
	landmark 132,  60, PowerPlantName
	landmark 132,  68, LavenderTownName
	landmark 140,  68, LavRadioTowerName
	landmark  76,  68, CeladonCityName
	landmark 100,  68, SaffronCityName
	landmark 116,  84, Route11Name
	landmark 132,  80, Route12Name
	landmark 124, 100, Route13Name
	landmark 116, 112, Route14Name
	landmark 104, 116, Route15Name
	landmark  68,  68, Route16Name
	landmark  68,  92, Route17Name
	landmark  80, 116, Route18Name
	landmark  92, 116, FuchsiaCityName
	landmark  92, 128, Route19Name
	landmark  76, 132, Route20Name
	landmark  68, 132, SeafoamIslandsName
	landmark  52, 132, CinnabarIslandName
	landmark  52, 120, Route21Name
	landmark  36,  68, Route22Name
	landmark  28,  52, VictoryRoadName
	landmark  28,  44, Route23Name
	landmark  28,  36, IndigoPlateauName
	landmark  28,  92, Route26Name
	landmark  20, 100, Route27Name
	landmark  12, 100, TohjoFallsName
	landmark  20,  68, Route28Name
	landmark 140, 116, FastShipName
	assert_table_length NUM_LANDMARKS

NewBarkTownName:     db "若葉鎮@"
CherrygroveCityName: db "吉花市@"
VioletCityName:      db "桔梗市@"
AzaleaTownName:      db "檜皮鎮@"
GoldenrodCityName:   db "滿金市@"
EcruteakCityName:    db "圓朱市@"
OlivineCityName:     db "淺蔥市@"
CianwoodCityName:    db "湛藍市@"
MahoganyTownName:    db "卡吉鎮@"
BlackthornCityName:  db "煙墨市@"
LakeOfRageName:      db "憤怒之湖@"
SilverCaveName:      db "白銀山@"
SproutTowerName:     db "喇叭芽之塔@"
RuinsOfAlphName:     db "阿爾夫遺跡@"
UnionCaveName:       db "連接洞窟@"
SlowpokeWellName:    db "呆呆獸之井@"
RadioTowerName:      db "廣播塔@"
PowerPlantName:      db "發電廠@"
NationalParkName:    db "自然公園@"
TinTowerName:        db "鈴鐺塔@"
LighthouseName:      db "燈塔@"
WhirlIslandsName:    db "漩渦列島@"
MtMortarName:        db "擂缽山@"
DragonsDenName:      db "龍穴@"
IcePathName:         db "冰之通道@"
NotApplicableName:   db "？？？@" ; unreferenced ; "オバケやしき" ("HAUNTED HOUSE") in Japanese
PalletTownName:      db "真新鎮@"
ViridianCityName:    db "常青市@"
PewterCityName:      db "尼比市@"
CeruleanCityName:    db "華藍市@"
LavenderTownName:    db "紫苑鎮@"
VermilionCityName:   db "枯葉市@"
CeladonCityName:     db "玉虹市@"
SaffronCityName:     db "金黃市@"
FuchsiaCityName:     db "淺紅市@"
CinnabarIslandName:  db "紅蓮島@"
IndigoPlateauName:   db "石英高原@"
VictoryRoadName:     db "冠軍之路@"
MtMoonName:          db "月見山@"
RockTunnelName:      db "岩山隧道@"
LavRadioTowerName:   db "紫苑廣播塔@"
SilphCoName:         db "西爾佛公司@" ; unreferenced
SafariZoneName:      db "狩獵地帶@" ; unreferenced
SeafoamIslandsName:  db "雙子島@"
PokemonMansionName:  db "寶可夢屋@" ; unreferenced
CeruleanCaveName:    db "華藍洞窟@" ; unreferenced
Route1Name:          db "1號道路@"
Route2Name:          db "2號道路@"
Route3Name:          db "3號道路@"
Route4Name:          db "4號道路@"
Route5Name:          db "5號道路@"
Route6Name:          db "6號道路@"
Route7Name:          db "7號道路@"
Route8Name:          db "8號道路@"
Route9Name:          db "9號道路@"
Route10Name:         db "10號道路@"
Route11Name:         db "11號道路@"
Route12Name:         db "12號道路@"
Route13Name:         db "13號道路@"
Route14Name:         db "14號道路@"
Route15Name:         db "15號道路@"
Route16Name:         db "16號道路@"
Route17Name:         db "17號道路@"
Route18Name:         db "18號道路@"
Route19Name:         db "19號道路@"
Route20Name:         db "20號道路@"
Route21Name:         db "21號道路@"
Route22Name:         db "22號道路@"
Route23Name:         db "23號道路@"
Route24Name:         db "24號道路@"
Route25Name:         db "25號道路@"
Route26Name:         db "26號道路@"
Route27Name:         db "27號道路@"
Route28Name:         db "28號道路@"
Route29Name:         db "29號道路@"
Route30Name:         db "30號道路@"
Route31Name:         db "31號道路@"
Route32Name:         db "32號道路@"
Route33Name:         db "33號道路@"
Route34Name:         db "34號道路@"
Route35Name:         db "35號道路@"
Route36Name:         db "36號道路@"
Route37Name:         db "37號道路@"
Route38Name:         db "38號道路@"
Route39Name:         db "39號道路@"
Route40Name:         db "40號道路@"
Route41Name:         db "41號道路@"
Route42Name:         db "42號道路@"
Route43Name:         db "43號道路@"
Route44Name:         db "44號道路@"
Route45Name:         db "45號道路@"
Route46Name:         db "46號道路@"
DarkCaveName:        db "暗黑洞窟@"
IlexForestName:      db "榕樹林@"
BurnedTowerName:     db "燒焦之塔@"
FastShipName:        db "高速船@"
ViridianForestName:  db "常青森林@" ; unreferenced
DiglettsCaveName:    db "地鼠洞窟@"
TohjoFallsName:      db "東城瀑布@"
UndergroundName:     db "地下通道@"
BattleTowerName:     db "對戰塔@"
SpecialMapName:      db "？？？@"
