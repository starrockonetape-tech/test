--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_automod/lua/lyg_automod/client/cl_customcheck.lua
	trace: addons/lyg_automod/lua/autorun/loader_ep_lyg_automod.lua:8: in function 'ClientFile'
	addons/lyg_automod/lua/autorun/loader_ep_lyg_automod.lua:26: in main chunk
]]

hook.Add("PlayerBindPress", "LYGAutoMod:PreventShooting", function(ply, bind, pressed)
    if IsValid(ply:GetActiveWeapon()) then
        local weaponClass = ply:GetActiveWeapon():GetClass()
        local jobID = ply:Team()
        if not LYGAutoMod.Config.JobBlackListOrange[team.GetName(jobID)] then return end

        if table.HasValue(LYGAutoMod.Config.WepBlackListOrange, weaponClass) then
            if bind == "+attack" or bind == "+attack2" then
                local jobColor = team.GetColor(jobID)
                LYGUI.sendNotification("Vous n'avez pas le droit d'utiliser cette arme dans votre métier ! uniquement des armes de points (pistolet/couteau)", jobColor)
                return true
            end
        end
    end
end)


local function containsBannedWord(message)
    for _, word in ipairs(LYGAutoMod.Config.BanWorld) do
        if string.find(message:lower(), word) then
            return true
        end
    end
    return false
end

hook.Add("OnPlayerChat", "LYGAutoMod:CheckChatMessage", function(player, message, teamChat, isDead)
    if containsBannedWord(message) then
        return true
    end
end)

