--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_businessman/lua/ep_business/shared/sh_config.lua
	trace: addons/lyg_businessman/lua/autorun/ep_businessman_loader.lua:16: in function 'SharedFile'
	addons/lyg_businessman/lua/autorun/ep_businessman_loader.lua:29: in main chunk
]]


EPBusiness.Config = EPBusiness.Config or {}
EPBusiness.Config.Model = EPBusiness.Config.Model or {}

-- Language of the addon, Available languages: "en", "fr", "ru", "es", "tr"
EPLIB.Lang.SetLang("fr")

-- Customize models for the workstation and worker
EPBusiness.Config.Model = {
    workstation = "models/jimmytxi/lyg/office/desk.mdl",
    worksit = "models/jimmytxi/lyg/office/chair.mdl",
    worker = {
        "models/player/gman_high.mdl",
        "models/player/kleiner.mdl",
    },

}


-- Bensh life
EPBusiness.Config.destructible = true -- If true, the workstation can be destroyed by players
EPBusiness.Config.destructibleHealth = 100 -- Health of the workstation if destructible is true

-- Customize difficulty levels for the workstation and worker
EPBusiness.Config.workstationLevelDifficulty = 1 -- 1 = easy, 2 = medium, 3 = hard (you can use 1.1 or 2.xxx)
EPBusiness.Config.workerLevelDifficulty = 1 -- 1 = easy, 2 = medium, 3 = hard (you can use 1.1 or 2.xxx)

EPBusiness.Config.workerSkillRandomMax = 10 -- Max skill level for workers is 10 and min is 1 
EPBusiness.Config.workstationBaseLevel = 20 -- Base level of the workstation 1 min 100 max

EPBusiness.Config.JobWorker = {
    ["legal"] = {
        [1] = {
            name = "Ingenieur", -- Name of the job
            desc = "Conception et construction de structures", -- Description 
            chance = 0.5,   -- chance to get the job
            productmoney = 1500,
            need = "Intelligence", -- Skill required to make job more fast [Intelligence,Manufacturing,Ideological,Creativity]
            productmdl = "models/props_c17/oildrum001.mdl", -- Model of the product
            customworkspace = { 
                [1] = {
                    mdl = "models/props/cs_office/computer_monitor.mdl",
                    pos = Vector(-5.36, -27.66, 33.86),
                    ang = Angle(-0.35, 28.98, 0.04)
                },
                [2] = {
                    mdl = "models/props/cs_office/computer_keyboard.mdl",
                    pos = Vector(6.11, -3.40, 33.84),
                    ang = Angle(-0.05, -0.07, -0.01)
                },
                [3] = {
                    mdl = "models/props/cs_office/computer_mouse.mdl",
                    pos = Vector(5.65, 17.63, 33.80),
                    ang = Angle(-0.06, -0.33, -0.23)
                },
                [4] = {
                    mdl = "models/props/cs_office/computer_monitor.mdl",
                    pos = Vector(-10.30, -0.91, 33.82),
                    ang = Angle(0.06, 1.72, 0.01)
                },
                [5] = {
                    mdl = "models/props_lab/cactus.mdl",
                    pos = Vector(-2.87, 28.60, 38.77),
                    ang = Angle(-0.12, -31.17, 0.08)
                },
                [6] = {
                    mdl = "models/props_lab/binderblue.mdl",
                    pos = Vector(3.67, 36.79, 33.88),
                    ang = Angle(-0.01, -45.03, 0.28)
                },
            }
            
        },
        [2] = {
            name = "Comptable",
            desc = "Gerer les registres et les transactions financieres",
            chance = 0.5,
            need = "Fabrication",
            productmoney = 1500,
            productmdl = "models/props_c17/oildrum001.mdl",
            customworkspace = {
                [1] = {
                    mdl = "models/props_junk/garbage_coffeemug001a.mdl",
                    pos = Vector(0.87, -19.93, 36.66),
                    ang = Angle(-0.13, -129.69, -0.28)
                },
                [2] = {
                    mdl = "models/props_lab/monitor02.mdl",
                    pos = Vector(-8.42, 37.86, 33.81),
                    ang = Angle(-0.44, -35.31, -0.68)
                },
                [3] = {
                    mdl = "models/props_c17/computer01_keyboard.mdl",
                    pos = Vector(7.10, 9.13, 33.17),
                    ang = Angle(-11.37, -4.77, 0.12)
                },
                [4] = {
                    mdl = "models/props_lab/harddrive02.mdl",
                    pos = Vector(1.82, -31.98, 9.86),
                    ang = Angle(0.32, 1.26, -0.49)
                },
                [5] = {
                    mdl = "models/props_lab/cactus.mdl",
                    pos = Vector(-11.22, -30.71, 38.76),
                    ang = Angle(-0.04, 28.35, 0.14)
                },
                [6] = {
                    mdl = "models/props_lab/binderbluelabel.mdl",
                    pos = Vector(13.71, -27.35, 35.39),
                    ang = Angle(-1.38, -66.88, 90.53)
                },
            }
            
        }
    },
    ["illegal"] = {
        [1] = {
            name = "Trafiquant de drogues",
            desc = "Fabriquer et distribuer des substances illegales",
            chance = 0.5,
            need = "Ideologique",
            productmoney = 2500,
            productmdl = "models/props_c17/oildrum001.mdl",
            customworkspace = {
                [1] = {
                    mdl = "models/props_junk/glassjug01.mdl",
                    pos = Vector(5.80, 41.60, 34.09),
                    ang = Angle(0.35, -14.77, 0.00)
                },
                [2] = {
                    mdl = "models/props_lab/jar01a.mdl",
                    pos = Vector(6.47, -29.97, 41.67),
                    ang = Angle(0.02, -195.20, 0.03)
                },
                [3] = {
                    mdl = "models/props_lab/jar01b.mdl",
                    pos = Vector(-4.88, -28.55, 39.32),
                    ang = Angle(0.07, -91.31, 0.17)
                },
                [4] = {
                    mdl = "models/props_junk/garbage_milkcarton001a.mdl",
                    pos = Vector(-11.87, 18.55, 42.15),
                    ang = Angle(-0.10, -158.92, 0.11)
                },
                [5] = {
                    mdl = "models/props_junk/metal_paintcan001a.mdl",
                    pos = Vector(-6.77, -37.86, 8.52),
                    ang = Angle(-0.06, -117.85, 0.04)
                },
                [6] = {
                    mdl = "models/props_junk/garbage_carboard002a.mdl",
                    pos = Vector(6.72, 2.71, 34.27),
                    ang = Angle(0.03, -180.16, 0.01)
                },
            }
        },
        [2] = {
            name = "Armurier illegal",
            desc = "Fabriquer et vendre des armes a feu",
            chance = 0.5,
            need = "Creativite",
            productmoney = 2500,
            productmdl = "models/props_c17/oildrum001.mdl",
            customworkspace = {
                [1] = {
                    mdl = "models/weapons/w_shotgun.mdl",
                    pos = Vector(-10.00, 56.35, 14.92),
                    ang = Angle(64.80, 52.85, 168.77)
                },
                [2] = {
                    mdl = "models/weapons/w_357.mdl",
                    pos = Vector(-9.37, 42.78, 35.40),
                    ang = Angle(9.58, -115.65, 74.55)
                },
                [3] = {
                    mdl = "models/items/boxmrounds.mdl",
                    pos = Vector(-0.24, -36.87, -0.03),
                    ang = Angle(-0.04, -61.55, -0.03)
                },
                [4] = {
                    mdl = "models/items/grenadeammo.mdl",
                    pos = Vector(-8.55, -34.49, 37.65),
                    ang = Angle(0.22, -183.83, 2.81)
                },
                [5] = {
                    mdl = "models/items/grenadeammo.mdl",
                    pos = Vector(-13.13, -26.44, 37.52),
                    ang = Angle(0.16, -168.85, -0.02)
                },
                [6] = {
                    mdl = "models/items/boxsrounds.mdl",
                    pos = Vector(-20.34, -31.21, -0.01),
                    ang = Angle(-0.20, -179.64, 0.05)
                },
                [7] = {
                    mdl = "models/weapons/w_annabelle.mdl",
                    pos = Vector(-1.55, -4.20, 35.28),
                    ang = Angle(-2.11, -50.75, 79.60)
                },
                [8] = {
                    mdl = "models/weapons/w_smg1.mdl",
                    pos = Vector(-5.88, 24.68, 35.97),
                    ang = Angle(-1.70, -195.25, -90.09)
                },
                [9] = {
                    mdl = "models/items/boxbuckshot.mdl",
                    pos = Vector(4.22, 37.42, 33.91),
                    ang = Angle(0.00, -45.59, -0.02)
                },
            }
            
        }
    }
}


EPBusiness.Config.debug = false
