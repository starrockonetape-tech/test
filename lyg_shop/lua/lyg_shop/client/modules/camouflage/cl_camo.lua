--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_shop/lua/lyg_shop/client/modules/camouflage/cl_camo.lua
	trace: addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:7: in function 'ClientFile'
	addons/lyg_shop/lua/autorun/loader_ep_lyg_shop.lua:69: in main chunk
]]

LYGShop = LYGShop or {}
LYGShop.config = LYGShop.config or {}
LYGShop.config.Skins = LYGShop.config.Skins or {}

function LYGShop:CheckWepBase(wep)
	if wep.CW_VM then
		return wep.CW_VM
	end
	if wep.VM then
		return wep.VM
	end
	if wep == LocalPlayer():GetActiveWeapon() then
		return LocalPlayer():GetViewModel()
	end
	return nil
end

function LYGShop:ResetCamo(wep)
	local vmEnt = self:CheckWepBase(wep)
	if not IsValid(vmEnt) then return end

	local materials = vmEnt:GetMaterials() or {}
	for i = 0, #materials - 1 do
		vmEnt:SetSubMaterial(i, nil)
	end
end

function LYGShop:ApplyCamo(camo, wep)
	local class = wep:GetClass()
	local conf  = LYGShop.config.Skins[class]
	if not conf then
		self:ResetCamo(wep)
		return
	end

	local vmIndices = conf.vm
	if type(vmIndices) ~= "table" then
		vmIndices = { vmIndices }
	end

	local vmEnt = self:CheckWepBase(wep)
	if not IsValid(vmEnt) then return end

	timer.Simple(0, function()
		if not IsValid(wep) or wep ~= LocalPlayer():GetActiveWeapon() then
			return
		end

		self:ResetCamo(wep)

		for _, id in ipairs(vmIndices) do
			if id == "models/weapons/v_models/hands/v_hands" then
				continue
			end
			vmEnt:SetSubMaterial(id, camo)
		end
	end)
end

hook.Add("PlayerSwitchWeapon", "LYGSHOP_CamoSwitch", function(ply, oldWep, newWep)
	-- print(LocalPlayer():GetEPLibNWVar("camo", ""))
	if ply ~= LocalPlayer() then return end

	timer.Simple(0, function()
		if IsValid(oldWep) then
			LYGShop:ResetCamo(oldWep)
		end

		if not IsValid(newWep) then return end

		local class = newWep:GetClass()
		if LYGShop.config.Skins[class] then
			LYGShop:ApplyCamo(LocalPlayer():GetEPLibNWVar("camo", ""), newWep)
		else
			LYGShop:ResetCamo(newWep)
		end
	end)
end)

timer.Create("LYGSHOP:CamoEnsure", 2.5, 0, function()
	local ply = LocalPlayer()
	if not IsValid(ply) then return end
	
	local wep = ply:GetActiveWeapon()
	if not IsValid(wep) then return end
	
	local class = wep:GetClass()
	if LYGShop.config.Skins[class] then
		LYGShop:ApplyCamo(ply:GetEPLibNWVar("camo", ""), wep)
	end
end)
