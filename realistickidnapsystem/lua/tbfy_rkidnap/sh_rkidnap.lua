--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/realistickidnapsystem/lua/tbfy_rkidnap/sh_rkidnap.lua
	trace: addons/realistickidnapsystem/lua/autorun/sh_loadrealistickidnapsystem.lua:21: in main chunk
]]


local PLAYER = FindMetaTable("Player")

function PLAYER:RKSAccess()
	if RKidnapConfig.RestrictToJobs then
		return RKidnapConfig.Jobs[self:Team()]
	else
		return true
	end	
end

function PLAYER:RKS_GetRestrainTime()
	if RKidnapConfig.Jobs[self:Team()] then
		return RKidnapConfig.Jobs[self:Team()].RestrainTime
	else
		return RKidnapConfig.RestrainTime
	end	
end

function PLAYER:RKS_CanRestrain()
	local JobInf = RKidnapConfig.Jobs[self:Team()]
	if JobInf then
		return JobInf
	elseif RKidnapConfig.RestrictToJobs then
		return false
	else
		return true
	end		
end

function PLAYER:RKS_CanKO()
	local JobInf = RKidnapConfig.Jobs[self:Team()]
	if JobInf then
		return JobInf.CanKnockout
	elseif RKidnapConfig.RestrictToJobs then
		return false
	else
		return true
	end	
end

function PLAYER:RKS_CanSteal()
	local JobInf = RKidnapConfig.Jobs[self:Team()]
	if JobInf then
		return JobInf.CanSteal
	elseif RKidnapConfig.RestrictToJobs then
		return false
	else
		return true
	end		
end

function PLAYER:RKS_CanBlind()
	local JobInf = RKidnapConfig.Jobs[self:Team()]
	if JobInf then
		return JobInf.CanBlind
	elseif RKidnapConfig.RestrictToJobs then
		return false
	else
		return true
	end			
end

function PLAYER:RKS_CanGag()
	local JobInf = RKidnapConfig.Jobs[self:Team()]
	if JobInf then
		return JobInf.CanGag
	elseif RKidnapConfig.RestrictToJobs then
		return false
	else
		return true
	end		
end

function PLAYER:RKSImmune()
	return RKidnapConfig.ImmuneJobs[self:Team()]
end

function PLAYER:TBFY_CanSurrender()
	if !self:Alive() or self:InVehicle() or self.Restrained or self.RKRestrained then return false end
	
	local Wep = self:GetActiveWeapon()
	if !IsValid(Wep) or RKidnapConfig.SurrenderWeaponWhitelist[Wep:GetClass()] then
		return false
	else
		return true	
	end
end

hook.Add("canRequestHit", "RKS_RestrictHitMenu", function(Hitman, Player)
	if Hitman:GetNWBool("rks_restrained", false) then
		return false
	end
end)