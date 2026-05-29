--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_other/lua/other/sh_citizenhooks.lua
	trace: addons/lyg_other/lua/autorun/lyg_other.lua:15: in function 'recursiveLoad'
	addons/lyg_other/lua/autorun/lyg_other.lua:34: in main chunk
]]

hook.Add("postLoadCustomDarkRPItems", "citizenTeam", function()
	hook.Add("PlayerShouldTakeDamage", "citizenCantDamage", function(ply, ent)
		if not IsValid(ent) or not ent:IsPlayer() or ent:IsSuperAdmin() or ent:Team() ~= TEAM_CITIZEN then return end

		return false
	end)

	local function notForCitizen(ply)
		if ply:IsSuperAdmin() or ply:Team() ~= TEAM_CITIZEN then return end

		return false
	end

	hook.Add("CanTool", "BlockCitizen", notForCitizen)

	hook.Add("PlayerSpawnProp", "citizenTeam", notForCitizen)
end)

-- >> Addon gendarme

hook.Add("canLockpick", "cantLockpickCPs", function(ply, ent)
	if not ent:IsVehicle() or not IsValid(ent:CPPIGetOwner()) or not ent:CPPIGetOwner():isCP() then return end
	ply:ChatPrint("Vous ne pouvez pas lockpick un véhicule de fonction")
	return false
end)
