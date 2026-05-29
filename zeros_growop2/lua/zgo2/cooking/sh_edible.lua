--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_growop2/lua/zgo2/cooking/sh_edible.lua
	trace: addons/zeros_growop2/lua/autorun/zgo2_load.lua:32: in function 'LoadFiles'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:138: in function 'Initialize'
	addons/zeros_growop2/lua/autorun/zgo2_load.lua:191: in function <addons/zeros_growop2/lua/autorun/zgo2_load.lua:160>
]]

/*
    Addon id: 64edeaec-8955-454a-aac4-1d19d72ee4af
    Version: v1.6.4 (stable)
*/

zgo2 = zgo2 or {}
zgo2.Edible = zgo2.Edible or {}
zgo2.Edible.List = zgo2.Edible.List or {}

/*

	Edibles can be consumed by players and could make them high

*/
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- df9c6f1cb44ebbbee5a6ba3e765f9cf6d5c631571b0c88ce8fc38a548a92c4cf

                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 74dacb1b98ef4a36266b885f1ebfdca9e9b35fb1a6f3c10013ca65c4e495c0bc
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 559dd47062391625cd768f1400c65fc8acd7fb726ae373ad1e57d3270400b5e7


/*
	Get the UniqueID
*/
function zgo2.Edible.GetID(ListID)
    return zgo2.Edible.GetData(ListID).uniqueid
end

/*
	Get the list id
*/
function zgo2.Edible.GetListID(UniqueID)
    return zgo2.config.Edibles_ListID[UniqueID] or 0
end

/*
	Get the Edible config data
*/
function zgo2.Edible.GetData(UniqueID)
    if UniqueID == nil then return end

    // If its a list id then lets return its data
    if zgo2.config.Edibles[UniqueID] then return zgo2.config.Edibles[UniqueID] end

    // If its a uniqueid then lets get its list id and return the data
    local id = zgo2.Edible.GetListID(UniqueID)
    if UniqueID and id and zgo2.config.Edibles[id] then
        return zgo2.config.Edibles[id]
    end
end

/*
	Returns the name of the edible
*/
function zgo2.Edible.GetName(UniqueID)
	local dat = zgo2.Edible.GetData(UniqueID)
	if not dat then return "Unkown" end
	return dat.name
end

function zgo2.Edible.GetWeedCapacity(UniqueID)
	local dat = zgo2.Edible.GetData(UniqueID)
	if not dat then return 15 end
	return dat.weed_capacity
end

function zgo2.Edible.GetMixDuration(UniqueID)
	local dat = zgo2.Edible.GetData(UniqueID)
	if not dat then return 25 end
	return dat.mix_duration
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 559dd47062391625cd768f1400c65fc8acd7fb726ae373ad1e57d3270400b5e7

function zgo2.Edible.GetBakeDuration(UniqueID)
	local dat = zgo2.Edible.GetData(UniqueID)
	if not dat then return 45 end
	return dat.bake_duration
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 4ad90722fb4e69a385911ef52bdc190897cfd7da1dc360107bcfed72f39429cf
