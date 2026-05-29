--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_mining/lua/ep_mining/shared/sh_functions.lua
	trace: addons/lyg_mining/lua/autorun/loader_ep_lyg_mining.lua:16: in function 'SharedFile'
	addons/lyg_mining/lua/autorun/loader_ep_lyg_mining.lua:30: in main chunk
]]

-----------------------------------
-- Desc : Function to add a new ore to the configuration
-- Arg : 
--       newOre : Type (table)
-----------------------------------
function EPMining.AddNewOre(newOre)
    local newID = #EPMining.Config.Mining.Ore + 1
    EPMining.Config.Mining.Ore[newID] = newOre
end

-----------------------------------
-- Desc : Function to remove an ore from the configuration
-- Arg : 
--       oreID : Type (number)
-----------------------------------
function EPMining.RemoveOre(oreID)
    if EPMining.Config.Mining.Ore[oreID] then
        EPMining.Config.Mining.Ore[oreID] = nil
    else
        print("ID Error.")
    end
end