--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_camo/lua/lyg_camo/client/cl_functions.lua
	trace: addons/lyg_camo/lua/autorun/loader_ep_lyg_camo.lua:28: in function 'loadFiles'
	addons/lyg_camo/lua/autorun/loader_ep_lyg_camo.lua:39: in main chunk
]]

net.Receive("EP:setCamo", function(ply)
	local camo = net.ReadString()
	local pos = net.ReadUInt(2)
	EPCamo:SetCamo(ply, camo, pos)
end)

function EPCamo:CheckWepBase(wep)
	-- CW2.0
	if wep.CW_VM ~= nil then
		return wep.CW_VM
	end

	return wep
end

function EPCamo:SetCamo(ply, camo, pos)
	local wep = LocalPlayer():GetActiveWeapon()

	-- Check what base is it
	local wepModel = EPCamo:CheckWepBase(wep)

	if not IsValid(wepModel) then return end
	timer.Simple(0.3, function()
		wepModel:SetSubMaterial(pos, camo)
	end)
end