--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_fruitslicer/lua/zfruitslicer/util/sh_util.lua
	trace: addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:20: in function 'PreLoadFile'
	addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:74: in function 'Initialize'
	addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:133: in function <addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:102>
]]

/*
    Addon id: ed875db8-901f-4a77-9a9e-38679a156e38
    Version: 3.1.0 (stable)
*/

zfs = zfs or {}
zfs.util = zfs.util or {}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

zfs.dist_interaction = 300
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 597a892acf193b8f46a8eb9839ed62297494283674525009f3e5e66ed26c352b

function zfs.Print(msg)
	print("[Zero´s FruitSlicer] " .. msg)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function zfs.UseHungermod()
	if DarkRP and DarkRP.disabledDefaults and DarkRP.disabledDefaults["modules"] and DarkRP.disabledDefaults["modules"]["hungermod"] ~= true then
		return true
	else
		return false
	end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
