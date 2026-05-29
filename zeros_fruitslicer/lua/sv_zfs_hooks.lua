--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_fruitslicer/lua/sv_zfs_hooks.lua
	trace: addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:20: in function 'PreLoadFile'
	addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:71: in function 'Initialize'
	addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:133: in function <addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:102>
]]

/*
    Addon id: ed875db8-901f-4a77-9a9e-38679a156e38
    Version: 3.1.0 (stable)
*/

if not SERVER then return end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 6525853e5c47462f4957a4607ff2f12e4d9303c8162af0bc9f81aea2a40a9df3
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 87ec6a1a43fc7b35ae3d8fa59d7b8de741ddee7dbbd229803ee724069df147d0

// Here are some Hooks you can use for Custom Code
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 87ec6a1a43fc7b35ae3d8fa59d7b8de741ddee7dbbd229803ee724069df147d0

// Called when a player makes a smoothie
hook.Add("zfs_OnSmoothieMade", "zfs_OnSmoothieMade_Test", function(ply, Smoothie, SmoothieID)
	/*
	print("zfs_OnSmoothieMade")
	print("Player who made the Smoothie: " .. tostring(ply))
	print("Smoothie: " .. tostring(Smoothie))
	print("SmoothieID: " .. SmoothieID)
	print("SmoothiePrice: " .. Smoothie:GetPrice())
	print("////////////////")
	*/
end)

// Called when a player buys a smoothie
hook.Add("zfs_OnSmoothieSold", "zfs_OnSmoothieSold_Test", function(ply, Price, Smoothie, SmoothieID)
	/*
	print("zfs_OnSmoothieSold")
	print("Player who bought the Smoothie: " .. tostring(ply))
	print("Smoothie: " .. tostring(Smoothie))
	print("SmoothieID: " .. SmoothieID)
	print("Price: " .. Price)
	print("////////////////")
	*/
end)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478
