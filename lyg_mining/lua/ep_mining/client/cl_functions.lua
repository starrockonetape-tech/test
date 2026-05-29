--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_mining/lua/ep_mining/client/cl_functions.lua
	trace: addons/lyg_mining/lua/autorun/loader_ep_lyg_mining.lua:8: in function 'ClientFile'
	addons/lyg_mining/lua/autorun/loader_ep_lyg_mining.lua:38: in main chunk
]]

EPMining.LastClickTime = EPMining.LastClickTime or {}
EPMining.KeyDownState = EPMining.KeyDownState or {}

-----------------------------------
-- Desc : Function to show the mining crystal with the color of the ore.
-- Arg : 
--       self : Type (Entity)
-----------------------------------
function EPMining.CustomCristalDraw(self)
    local mat = Material("models/jimmytxi/lpdrp/crusher/minerai_crystal")
    if not mat then return end

    local customMat = CreateMaterial("Custom_Crystal_Material_" .. self:EntIndex(), "VertexLitGeneric", {
        ["$basetexture"] = mat:GetString("$basetexture")
    })
    local ore = self:GetEPLibNWVar("OreTypeID")
    self:SetSubMaterial(3, "!" .. customMat:GetName())
    if not ore or ore == 0 then
        customMat:SetVector("$color2", Vector(1, 1, 1))
    else
        local oreColor = EPMining.Config.Mining.Ore[ore].color
        customMat:SetVector("$color2", Vector(oreColor.r / 255, oreColor.g / 255, oreColor.b / 255))
    end
end
