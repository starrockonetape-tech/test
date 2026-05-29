--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_bodygroup/lua/lyg_bodygroup/client/cl_function.lua
	trace: addons/lyg_bodygroup/lua/autorun/loader_ep_lyg_bodygroup.lua:33: in function 'loadFiles'
	addons/lyg_bodygroup/lua/autorun/loader_ep_lyg_bodygroup.lua:45: in main chunk
]]

-- hook.Add("PlayerSpawn", "SetBodyGroupsOnSpawn", function(ply)
--     if IsValid(ply) and ply:IsPlayer() then
--         local playerModel = ply:GetModel()

--         local existingData = {}
--         if file.Exists("LYG_bodygroup.txt", "DATA") then
--             local existingJson = file.Read("LYG_bodygroup.txt", "DATA")
--             existingData = util.JSONToTable(existingJson)
--         end

--         if existingData[playerModel] then
--             local bodyGroupsData = existingData[playerModel].bodyGroups

--             for bodyGroupId, bodyGroupValue in pairs(bodyGroupsData) do
--                 ply:SetBodygroup(bodyGroupId, bodyGroupValue)
--             end
--         end
--     end
-- end)

concommand.Add("LYG_BodyGroup", function()
    LYGBodyGroup:Menu()
end)
