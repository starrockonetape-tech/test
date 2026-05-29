--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_growop2/lua/zgo2/backpack/items/sh_weed.lua
	trace: addons/zeros_growop2/lua/autorun/zgo2_load.lua:32: in function 'LoadFiles'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:137: in function 'Initialize'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:191: in function <addons/zeros_growop2/lua/autorun/zgo2_load.lua:160>
]]

/*
    Addon id: 64edeaec-8955-454a-aac4-1d19d72ee4af
    Version: v1.6.4 (stable)
*/


/*

	Here we register a custom Backpack item class to overwrite
		What custom data we wanna send to the client
		How the item looks in the slot
		When it can be pickedup or dropped from the inventory
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

*/
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- a16625da4881422ce6e73af668b92cf7ce2c302565d145913781c8d4735dcaa7

local function SnapshotPanel(itm,SlotData)
	local imgpnl = vgui.Create("DImage", itm)
	imgpnl:Dock(FILL)

	local img = zclib.Snapshoter.Get({
		class = SlotData.Class,
		model = SlotData.Model,
		PlantID = SlotData.weed_id,
	}, imgpnl)

	imgpnl:SetImage(img and img or "materials/zerochain/zerolib/ui/icon_loading.png")
	return imgpnl
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478


zgo2.Backpack.RegisterItem("zgo2_jar",{
	CanPickUp = function(ent) return ent:GetWeedID() > 0 end,

	CanDrop = function(ply, data)
		if zgo2.Jar.ReachedSpawnLimit(ply) then
			zclib.Notify(ply, zgo2.language[ "Spawnlimit" ], 1)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

			return
		end
		return true
	end,

	GetData = function(slot_data) return { weed_id = slot_data.DT.WeedID, weed_amount = slot_data.DT.WeedAmount or 1 } end,

	DisplayOverwrite = function(itm,SlotData) return SnapshotPanel(itm,SlotData) end
})

zgo2.Backpack.RegisterItem("zgo2_weedblock",{
	CanPickUp = function(ent) return ent:GetWeedID() > 0 end,

	CanDrop = function(ply, data)
		if zgo2.Weedblock.ReachedSpawnLimit(ply) then
			zclib.Notify(ply, zgo2.language[ "Spawnlimit" ], 1)

			return
		end
		return true
	end,

	GetData = function(slot_data) return { weed_id = slot_data.DT.WeedID, weed_amount = slot_data.DT.WeedAmount or 1 } end,

	DisplayOverwrite = function(itm,SlotData) return SnapshotPanel(itm,SlotData) end
})
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 559dd47062391625cd768f1400c65fc8acd7fb726ae373ad1e57d3270400b5e7
