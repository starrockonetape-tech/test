--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_fruitslicer/lua/darkrp_modules/zfs/sh_zfs_darkrp.lua
	trace: gamemodes/darkrp/gamemode/libraries/modificationloader.lua:87: in function 'loadModules'
	gamemodes/darkrp/gamemode/libraries/modificationloader.lua:148: in function 'Call'
	gamemodes/darkrp/gamemode/cl_init.lua:57: in main chunk
]]

/*
    Addon id: ed875db8-901f-4a77-9a9e-38679a156e38
    Version: 3.1.0 (stable)
*/

hook.Add("loadCustomDarkRPItems", "zfs", function()
	DarkRP.createEntity("Bar à Smoothies", {
		ent = "zfs_shop",
		model = "models/zerochain/fruitslicerjob/fs_shop.mdl",
		price = 4000,
		max = 1,
		cmd = "buyzfs_shop",
		allowed = TEAM_SMOOTHIE
	})

	timer.Simple(1, function()
		for k, v in pairs(zfs.config.Fruits) do
			DarkRP.createEntity(v.Name, {
				ent = "zfs_fruitbox",
				model = "models/zerochain/fruitslicerjob/fs_cardboardbox.mdl",
				price = 1000,
				max = 5,
				cmd = "buy" .. v.Name,
				allowed = TEAM_SMOOTHIE,
				spawn = function(ply, tr, tblEnt)
					local ent = ents.Create("zfs_fruitbox")
					ent:SetFruitID(k)
					ent:SetPos(tr.HitPos + Vector(0,0,10))
					ent:Spawn()
					ent:Activate()
					ent:SetFruitID(k)
					return ent
				end
			})
		end
	end)
end)
