--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_goldwasher/lua/zgoldwash/util/sh_materials.lua
	trace: addons/zeros_goldwasher/lua/autorun/zgw_load.lua:34: in function 'LoadFiles'
	addons/zeros_goldwasher/lua/autorun/zgw_load.lua:70: in function 'Initialize'
	addons/zeros_goldwasher/lua/autorun/zgw_load.lua:125: in function <addons/zeros_goldwasher/lua/autorun/zgw_load.lua:95>
]]

/*
    Addon id: fc93877c-2829-457a-90c5-e9b83cb3a3e8
    Version: v1.1.5 (stable)
*/

zgw = zgw or {}

zgw.default_materials = zgw.default_materials or {}
zgw.default_materials["arrow"] = Material("materials/zerochain/zgw/zgw_arrow.png", "smooth")
zgw.default_materials["circle"] = Material("materials/zerochain/zgw/zgw_circle_thick.png", "smooth")
zgw.default_materials["upgrade_speed"] = Material("materials/zerochain/zgw/zgw_upgrade_speed.png", "smooth")
zgw.default_materials["upgrade_inv"] = Material("materials/zerochain/zgw/zgw_upgrade_inv.png", "smooth")
zgw.default_materials["upgrade_extension"] = Material("materials/zerochain/zgw/zgw_upgrade_extension.png", "smooth")
zgw.default_materials["upgrade_armor"] = Material("materials/zerochain/zgw/zgw_upgrade_armor.png", "smooth")
zgw.default_materials["goldvein"] = Material("materials/zerochain/zgw/zgw_goldvein_icon.png", "smooth")
zgw.default_materials["restricted"] = Material("materials/zerochain/zgw/zgw_restricted.png", "smooth")
zgw.default_materials["bucket_follow"] = Material("materials/zerochain/zgw/zgw_bucket_follow.png", "smooth")
zgw.default_materials["bucket_idle"] = Material("materials/zerochain/zgw/zgw_bucket_idle.png", "smooth")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 39350e8cd2ff69783bd74a83de8053cb76fb3be04aefe386381d80776547757a

zgw.default_colors = zgw.default_colors or {}
zgw.default_colors["ui_black"] = Color(38, 35, 29, 255)
zgw.default_colors["ui_black_alpha"] = Color(38, 35, 29, 215)
zgw.default_colors["blue01"] = Color(31, 33, 71, 255)
zgw.default_colors["red01"] = Color(242, 48, 65, 170)
zgw.default_colors["green01"] = Color(173, 227, 94, 255)
zgw.default_colors["yellow01"] = Color(234, 189, 53, 255)
zgw.default_colors["orange01"] = Color(255, 150, 0)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 5fe487fb9242d8a4bfe4f2ad5f94c9c56743e3fe3d6b5657e9bee3dfa78c803e

zgw.default_colors["black01"] = Color(0, 0, 0, 255)
zgw.default_colors["black02"] = Color(0, 0, 0, 55)
zgw.default_colors["black03"] = Color(0, 0, 0, 150)
zgw.default_colors["black04"] = Color(0, 0, 0, 200)
zgw.default_colors["white01"] = Color(255, 255, 255, 255)
zgw.default_colors["white02"] = Color(255, 255, 255, 15)
zgw.default_colors["white03"] = Color(255, 255, 255, 100)
zgw.default_colors["dirt"] = Color(163, 131, 94, 255)
zgw.default_colors["gold"] = Color(255, 150, 0, 255)
zgw.default_colors["lantern_light"] = Color(255, 125, 0)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 5fe487fb9242d8a4bfe4f2ad5f94c9c56743e3fe3d6b5657e9bee3dfa78c803e
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- b7ef7eb9f43b248071d1526b297611893613fab832ee148f25ac2c954adb953a

zgw.default_colors["grey01"] = Color(75, 75, 75, 255)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- b7ef7eb9f43b248071d1526b297611893613fab832ee148f25ac2c954adb953a
