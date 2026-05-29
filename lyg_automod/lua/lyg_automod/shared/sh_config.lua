--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_automod/lua/lyg_automod/shared/sh_config.lua
	trace: addons/lyg_automod/lua/autorun/loader_ep_lyg_automod.lua:16: in function 'SharedFile'
	addons/lyg_automod/lua/autorun/loader_ep_lyg_automod.lua:28: in main chunk
]]


LYGAutoMod.Config = LYGAutoMod.Config or {}

LYGAutoMod.Config.Zones = {
    {
        name = "TacoBell",
        min = Vector(1568.203613, 1455.577881, 806.751831),
        max = Vector(2236.114014, 3702.570801, 518.244751),
    },
    {
        name = "zone casino",
        min = Vector(-8683.273438, 567.605164, 313.947327),
        max = Vector(-8067.835449, 1777.754639, -209.689362),
    },
    {
        name = "zone gm",
        min = Vector(-7783.272949, -2762.765869, 317.675140),
        max = Vector(-8653.416992, -4221.885742, -289.859375),
    },
}

LYGAutoMod.Config.WepBlackListOrange = {
    "m9k_acr",
    "m9k_ak47",
    "m9k_m416",
    "m9k_m4a1",
    "m9k_scar",
    "m9k_m16a4_acog",
    "m9k_ak74",
    "m9k_g36",
    "m9k_m14sp",
    "m9k_famas",
    "m9k_fal",
    "m9k_g3a3",
    "m9k_vector",
    "m9k_magpulpdr",
    "m9k_mp7",
    "m9k_mp9",
    "m9k_mp5sd",
    "m9k_mp40",
    "m9k_sten",
    "m9k_mp5",
    "m9k_ump45",
    "m9k_kac_pdw",
    "m9k_thompson",
    "m9k_smgp90",
    "m9k_tar21",
    "m9k_1887winchester",
    "m9k_m3",
    "m9k_ithacam37",
    "m9k_remington870",
    "m9k_mossberg590",
    "m9k_m24",
    "m9k_aw50",
    "m9k_intervention",
    "m9k_contender",
    "m9k_m98b",
    "m9k_remington7615p",
    "wf_wpn_smg04",
    "wf_wpn_smg31",
    "wf_wpn_smg38",
    "m9k_an94n",
    "m9k_m249lmg",
    "m9k_striker12",
    "wf_wpn_ar02_camo02",
    "wf_wpn_ar04_afro01",
    "wf_wpn_ar04_camo05",
    "wf_wpn_ar29_set10",
    "wf_wpn_smg31_ec02",
    "wf_wpn_smg31_lava01",
    "wf_wpn_smg44_bp05",
    "wf_wpn_smg44_set12",
    "wf_wpn_sr34_zsd02",
    "wf_wpn_ar04_xmas02",
    "wf_wpn_ar29_bp05",
    "wf_wpn_ar29_desert01",
    "wf_wpn_smg31_gold01",
    "wf_wpn_smg38_gold01",
    "wf_wpn_sr02_camo05",
    "wf_wpn_sr34_gold01",
    "wf_wpn_sr43_set12",
}

LYGAutoMod.Config.JobBlackListOrange = {
    ["Businessman"] = true,
    ["Chercheur d'or"] = true,
    ["Maitre brasseur"] = true, 
    ["Mineur Radioactif"] = true,
    ["Mineur de Bitcoin"] = true,
    ["Banquier"] = true,
    ["Patron de la Banque"] = true,
    ["Cambrioleur"] = true,
    ["Voleur"] = true,
    ["Armurier"] = true,
    ["Trafiquant d'armes"] = true,
    ["Bicraveur"] = true,
    ["Fabricant de Meth Expérimenté"] = true,
    ["Fabricant de Weed"] = true,
    ["Trafiquant d'organes"] = true,
    ["Quincailler"] = true,
}

LYGAutoMod.Config.JobBlackListBlack = {
    ["Garde Du Maire"] = true,
    ["Agent Secret V.I.P"] = true,
    ["Chef des Gangsters"] = true, 
    ["Gangster"] = true,
    ["Gangster V.I.P"] = true,
    ["Parrain"] = true,
    ["Mafieux"] = true,
    ["Mafieux V.I.P"] = true,
    ["Chef des Yakuza"] = true,
    ["Yakuza"] = true,
    ["Yakuza V.I.P"] = true,
    ["Chef des Braqueurs"] = true,
    ["Braqueur"] = true,
    ["Braqueur V.I.P"] = true,
    ["Chef du Cartel"] = true,
    ["Cartel"] = true,
    ["Chef du Cartel"] = true,
    ["Cartel"] = true,
    ["Cartel V.I.P"] = true,
    ["Chef Crips"] = true,
    ["Chef Bloods"] = true,
    ["Bloods"] = true,
    ["Bloods V.I.P"] = true,
    ["Crips V.I.P"] = true,
    ["Tueur a Gages V.I.P"] = true,
    ["Gun Dealer"] = true,
}

LYGAutoMod.Config.BanWorld = {
    "pute", "putain", "putin", "put1", "put3", "ptn",
    "fils de pute", "fils de put3", "fils2p", "fdp",
    "fils de chien", "fils de catin", "fils de garce",
    "enfant de putain", "enfant de viol", "batard", "bâtard", "btard",
    "enculé", "encule", "nculé", "ncul3", "encu", "encullé",

    "nique ta mère", "nique ta mere", "ntm", "nik ta mère", "nik ta mere",
    "n1que ta mere", "nik tm", "nique tm", "nique la daronne",

    "connard", "connasse", "c0nnard", "c0nnasse", "sale con", "sale c0n",
    "conne", "abruti", "abrutie", "imbécile", "débile", "crétin", "crétine",
    "ordure", "porc", "gros porc", "grosse vache", "bouffon", "bouffonne",

    "pd", "pédé", "pede", "tapette", "travelo", "gouine", "tafiole", "tantouze", "gay", "lesbienne",

    "négro", "negre", "nword", "bicot", "bougnoule", "raton", "chinetoque", "roumain", "romanos", "racailles",
    
    "ta gueule", "tg", "ferme ta gueule", "ftg", "ferme là", "ferme la", "crève", "va crever", "suce", "va te faire foutre", "vtff", "stfu",

    "noob", "l2p", "ezpz", "kys", "go kys", "die", "go die", "kid", "get cancer", "cancer",

    "t nul", "va mourir", "ta mère la", "ta mere la", "ta race", "ta lignée", "sale race", "sale chien", "ghack", "g hack", "g-hack", "gha", "viol", "violer", "viols", "violes", "viols", "violer", "viols", "violes",
}