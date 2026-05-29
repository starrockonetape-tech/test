--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_growop2/lua/zgo2/generator/sh_generator.lua
	trace: addons/zeros_growop2/lua/autorun/zgo2_load.lua:32: in function 'LoadFiles'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:95: in function 'Initialize'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:191: in function <addons/zeros_growop2/lua/autorun/zgo2_load.lua:160>
]]

/*
    Addon id: 64edeaec-8955-454a-aac4-1d19d72ee4af
    Version: v1.6.4 (stable)
*/

zgo2 = zgo2 or {}
zgo2.Generator = zgo2.Generator or {}
zgo2.Generator.List = zgo2.Generator.List or {}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- df9c6f1cb44ebbbee5a6ba3e765f9cf6d5c631571b0c88ce8fc38a548a92c4cf

/*

	Generators provide power and refill over time

*/
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455



/*
	Get the UniqueID
*/
function zgo2.Generator.GetID(ListID)
    return zgo2.Generator.GetData(ListID).uniqueid
end

/*
	Get the list id
*/
function zgo2.Generator.GetListID(UniqueID)
    return zgo2.config.Generators_ListID[UniqueID] or 0
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- a16625da4881422ce6e73af668b92cf7ce2c302565d145913781c8d4735dcaa7

/*
	Get the Generator config data
*/
function zgo2.Generator.GetData(UniqueID)
    if UniqueID == nil then return end

    // If its a list id then lets return its data
    if zgo2.config.Generators[UniqueID] then return zgo2.config.Generators[UniqueID] end

    // If its a uniqueid then lets get its list id and return the data
    local id = zgo2.Generator.GetListID(UniqueID)
    if UniqueID and id and zgo2.config.Generators[id] then
        return zgo2.config.Generators[id]
    end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

/*
	Returns if the generator can be connected to this entity
*/
function zgo2.Generator.CanConnect(Generator,ent)
	if not IsValid(ent) then return false end
	if ent:GetClass() == "zgo2_lamp" then return true end
	if ent:GetClass() == "zgo2_pump" then return true end
	if ent:GetClass() == "zgo2_clipper" and ent:GetHasMotor() then return true end
	return false
end

/*
	Returns how much fuel the generator can hold
*/
function zgo2.Generator.GetFuelCapacity(Generator)
	local dat = zgo2.Generator.GetData(Generator:GetGeneratorID())
	return dat.Capacity or 2000
end

/*
	Returns how much power the generator produces per second
*/
function zgo2.Generator.GetPowerRate(Generator)
	local dat = zgo2.Generator.GetData(Generator:GetGeneratorID())
	return dat.PowerRate or 2000
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

/*
	Returns how much energy is currently needed from the ConnectedEntities
*/
function zgo2.Generator.GetPowerNeed(Generator)
	local val = 0
	if Generator.ConnectedEntities then
		for ent,_ in pairs(Generator.ConnectedEntities) do
			if not IsValid(ent) then continue end
			val = val + ent:GetPowerNeed()
		end
	end
	return val
end

/*
	Returns if the generator is full of fuel
*/
function zgo2.Generator.FuelLimitReached(Generator)
	return Generator:GetFuel() >= zgo2.Generator.GetFuelCapacity(Generator)
end

function zgo2.Generator.GetName(UniqueID)
	local dat = zgo2.Generator.GetData(UniqueID)
	if not dat then return "Unkown" end
	return dat.name
end
