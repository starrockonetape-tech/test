--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_gendarmerie/lua/lyg_gendarmerie/config/sh_config.lua
	trace: addons/lyg_gendarmerie/lua/autorun/loader_ep_lyg_gen.lua:14: in function 'SharedFile'
	addons/lyg_gendarmerie/lua/autorun/loader_ep_lyg_gen.lua:31: in main chunk
]]

LYGGMEP = LYGGMEP or {}
LYGGMEP.Config = LYGGMEP.Config or {}

LYGGMEP.Config.Server = 1
LYGGMEP.Config.Spike = "sv_spikestrip_spawner"
LYGGMEP.Config.GMIcon = "icons/fk.png"

LYGGMEP.Config.CamPos = {
    {
        name = "A1 Banque",
        pos = Vector(-2050.157715, -2164.350098, 422.929016),
        ang = Angle(8.473562, -143.665405, 0),
        fov = 100
    },
    {
        name = "A2 Hôpital",
        pos = Vector(-895.723633, -6043.355469, 709.171143),
        ang = Angle(23.105835, 170.880463, 0),
        fov = 100
    },
    {
        name = "A3 Gendarmerie",
        pos = Vector(-9830.847656, -7367.583008, 1186.478516),
        ang = Angle(35.171261, 43.265537, 0),
        fov = 100
    },
    {
        name = "A4 Boite de nuit",
        pos = Vector(-8934.991211, -2011.188965, 269.733337),
        ang = Angle(10.247392, 110.779259, 0),
        fov = 100
    },
    {
        name = "A4 Rockford Custom",
        pos = Vector(-6409.650879, -2686.958252, 272.107239),
        ang = Angle(25.075750, 128.929428, 0),
        fov = 100
    },
    {
        name = "B1 Zone Industriel",
        pos = Vector(-9787.679688, 9095.592773, 993.879089),
        ang = Angle(40.100815, -42.423851, 0),
        fov = 100
    },
    {
        name = "B2 Zone Indus hangar U",
        pos = Vector(-6504.062500, 4537.718750, 426.968750),
        ang = Angle(40.204468, 121.404419, -0.703125),
        fov = 100
    },
    {
        name = "C1 HLM Taco Bell",
        pos = Vector(-3112.618408, 7183.585938, 1364.270752),
        ang = Angle(35.028851, 0.786283, 0),
        fov = 100
    },
    {
        name = "C2 RTA",
        pos = Vector(-1144.854248, 4751.629395, 726.935974),
        ang = Angle(5.902729, -33.830093, 0),
        fov = 100
    },
    {
        name = "C3 cinema",
        pos = Vector(-762.576721, 2214.187744, 1164.865112),
        ang = Angle(25.205843, -41.139904, 0),
        fov = 100
    },
    {
        name = "C4 Magasin TacoBell",
        pos = Vector(2250.048096, 1412.073486, 806.791321),
        ang = Angle(17.438999, 38.090763, 0),
        fov = 100
    },
    {
        name = "C5 Montée quartier riche",
        pos = Vector(4473.664062, 8884.173828, 2181.717773),
        ang = Angle(35.802807, -102.019760, 0),
        fov = 100
    },
    {
        name = "C6 HLM Taco Parking",
        pos = Vector(2248.125000 , 8905.718750, 1030.687500),
        ang = Angle(37.282104, -164.322510, 0),
        fov = 100
    },
    {
        name = "D1 Quartier Riche",
        pos = Vector(6890.143066, 4974.198730, 2074.238770),
        ang = Angle(30.395531, -48.785061, 0),
        fov = 100
    },
    {
        name = "D2 Maison Balcon",
        pos = Vector(12277.201172, 6973.300781, 1806.132935),
        ang = Angle(6.677660, -144.030609, 0),
        fov = 100
    },
    {
        name = "D3 QR Maison cheminé",
        pos = Vector(9784.156250, 2731.468750, 2017.281250),
        ang = Angle(45.000000, -90.944824, 0),
        fov = 100
    },
    {
        name = "E1 Château d'eau",
        pos = Vector(13763.691406, -763.093079, 1872.422607),
        ang = Angle(10.936984, -54.151661, 0),
        fov = 100
    },
    {
        name = "E2 Montée chalet",
        pos = Vector(4983.014648, -2186.146240, 2330.413330),
        ang = Angle(20.719696, -39.377674, 0),
        fov = 100
    },
    {
        name = "E3 hangar gris",
        pos = Vector(4403.405273, -13310.646484, 1056.289917),
        ang = Angle(8.807252, 72.857101, 0),
        fov = 100
    },
    {
        name = "E4 Chalet",
        pos = Vector(13691.892578, -8117.545410, 1116.086792),
        ang = Angle(24.446384, -171.212463, 0),
        fov = 100
    },
    {
        name = "E5 STOP Ext. Ville Hôpital",
        pos = Vector(-2400.211182, -12034.856445, 432.587463),
        ang = Angle(44.450684, 88.813477, 0),
        fov = 100
    },
    {
        name = "E5 Maison délabrée",
        pos = Vector(-13003.168945, -13068.918945, 857.767700),
        ang = Angle(22.117050, 61.011463, 0),
        fov = 100
    },
    {
        name = "E5 Sortie ext ville shell",
        pos = Vector(-12780.687500, -2589.164551, 416.329529),
        ang = Angle(6.278111, 104.969162, 0),
        fov = 100
    },
    {
        name = "E6 Shell ext",
        pos = Vector(-13731.250000, 3028.810547, 576.953674),
        ang = Angle(2.218827, -61.933697, 0),
        fov = 100
    },
    {
        name = "E7 Hangar jaune et shell",
        pos = Vector(-12790.880859, 6703.089355, 421.585754),
        ang = Angle(3.350204, 108.234200, 0),
        fov = 100
    },
    {
        name = "E8 Hangar jaune ext",
        pos = Vector(-13331.458008, 13263.884766, 936.701721),
        ang = Angle(22.716263, -42.537109, 0),
        fov = 100
    },
    {
        name = "E9 Hangar Rouge",
        pos = Vector(-2398.605713, 13344.514648, 1019.916077),
        ang = Angle(29.570787, -132.911819, 0),
        fov = 100
    },
    {
        name = "F1 Ville coté ravin",
        pos = Vector(7264.599121, 13242.075195, 1943.741455),
        ang = Angle(1.952614, -92.648674, 0),
        fov = 100
    },
    {
        name = "F2 Caméra zone formation",
        pos = Vector(13812.877930, 10147.617188, 1873.471802),
        ang = Angle(3.949119, 84.205643, 0),
        fov = 100
    },
    {
        name = "G1 Coffre Banque",
        pos = Vector(-3883.018066, -4180.506348, 182.531769),
        ang = Angle(16.327360, -160.494537, 0),
        fov = 100
    },
    {
        name = "G2 Banque Hall",
        pos = Vector(-3950.740479, -2782.396240, 278.634338),
        ang = Angle(34.628738, -38.441574, 0),
        fov = 100
    },
    {
        name = "G3 Banque Hall-Coffre",
        pos = Vector(-3724.027344, -3355.473633, 283.029846),
        ang = Angle(15.078735, -139.740601, 0),
        fov = 100
    },
    {
        name = "H1 Salle d'Arrestation GM",
        pos = Vector(-7526.843750, -5748.531250,  166.656250),
        ang = Angle(34.788208, 53.393555, -1.263428),
        fov = 100
    },
    {
        name = "H2 Prison GM",
        pos = Vector(-7387.156250, -5868.062500, -1258.468750),
        ang = Angle(25.252075, 90.994263, -0.411987),
        fov = 100
    },
    {
        name = "H3 Armurerie GM",
        pos = Vector(-7155.281250, -4653.875000, 174.156250),
        ang = Angle(41.830444, -140.103149, -0.411987),
        fov = 100
    },
}

if SERVER then
    LYGGMEP.PlayerPVS = {}
end