--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_growop2/lua/sh_zgo2_config_rack.lua
	trace: addons/zeros_growop2/lua/autorun/zgo2_load.lua:19: in function 'PreLoadFile'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:75: in function 'Initialize'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:191: in function <addons/zeros_growop2/lua/autorun/zgo2_load.lua:160>
]]

/*
    Addon id: 64edeaec-8955-454a-aac4-1d19d72ee4af
    Version: v1.6.4 (stable)
*/

zgo2 = zgo2 or {}
zgo2.config = zgo2.config or {}
zgo2.config.Racks = {}
zgo2.config.Racks_ListID = zgo2.config.Racks_ListID or {}

local function AddRack(data)
	local PlantID = table.insert(zgo2.config.Racks,data)
	zgo2.config.Racks_ListID[data.uniqueid] = PlantID
	return PlantID
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- a16625da4881422ce6e73af668b92cf7ce2c302565d145913781c8d4735dcaa7

AddRack({
	uniqueid = "fasdgalkj343",
	class = "zgo2_rack",
	name = zgo2.language[ "Rack" ],
	mdl = "models/zerochain/props_growop2/zgo2_rack01.mdl",
	price = 1000,
	jobs = zgo2.config.Jobs.Pro,
	PotPositions = {
		[ 1 ] = { Vector(30, 0, 12), Angle(0, -90, 0) },
		[ 2 ] = { Vector(-30, 0, 12), Angle(0, -90, 0) }
	}
})
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

AddRack({
	uniqueid = "fsk48ffsf588",
	class = "zgo2_rack",
	name = zgo2.language[ "Rack" ],
	mdl = "models/zerochain/props_growop2/zgo2_rack.mdl",
	price = 2000,
	jobs = zgo2.config.Jobs.Pro,
	PotPositions = {
		[ 1 ] = { Vector(30, 30, 12), Angle(0, -90, 0) },
		[ 2 ] = { Vector(-30, 30, 12), Angle(0, -90, 0) },
		[ 3 ] = { Vector(30, 0, 41), Angle(0, -90, 0) },
		[ 4 ] = { Vector(-30, 0, 41), Angle(0, -90, 0) },
	}
})
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 4ad90722fb4e69a385911ef52bdc190897cfd7da1dc360107bcfed72f39429cf
