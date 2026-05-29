--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_goldwasher/lua/entities/zgw_goldwasher/shared.lua
	trace: addons/zeros_goldwasher/lua/entities/zgw_goldwasher/cl_init.lua:6: in main chunk
]]

/*
    Addon id: fc93877c-2829-457a-90c5-e9b83cb3a3e8
    Version: v1.1.5 (stable)
*/

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.AutomaticFrameAdvance = true
ENT.Model = "models/zerochain/props_goldwash/zgw_goldwasher01.mdl"
ENT.Spawnable = true
ENT.AdminSpawnable = false
ENT.PrintName = "GoldWasher"
ENT.Category = "Zeros GoldWasher"
ENT.RenderGroup = RENDERGROUP_OPAQUE

function ENT:SetupDataTables()

    // Is the water turned on?
    self:NetworkVar("Bool", 1, "HasWater")

    // How much dirt/ mass is inside the machine
    self:NetworkVar("Int", 1, "Dirt")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 4facbe9c2c330f6d4909153c5b13d5893553aa25685283361b572adeedc27bc2

    // How much of the mass is gold?
    self:NetworkVar("Int",2, "GoldRatio")

    // Do we have the extension upgrade
    self:NetworkVar("Bool", 2, "HasExtension")

    // Defines how much dirt the machine can hold
    self:NetworkVar("Int", 3, "MaxDirt")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478


    if (SERVER) then
        self:SetHasWater(false)
        self:SetDirt(0)
        self:SetGoldRatio(0)
        self:SetMaxDirt(zgw.config.GoldWasher.MaxDirt)
        self:SetHasExtension(false)
    end
end

                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455


local function InField(lp,minLeft,maxLeft,minUp,maxUp,minDepth,maxDepth)
    if lp.x > minLeft and lp.x < maxLeft and lp.z > minUp and lp.z < maxUp and lp.y > minDepth  and lp.y < maxDepth then
        return true
    else
        return false
    end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- d5a7cae7b897b1e9d0f3b6278267dcf9f15fb8cba7ce26619ff3d9508fdf84f3

function ENT:OnWaterButton(ply)
    local trace = ply:GetEyeTrace()
    local lp = self:WorldToLocal(trace.HitPos)
    return InField(lp,20,28,16,23,-15,-14)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 4facbe9c2c330f6d4909153c5b13d5893553aa25685283361b572adeedc27bc2

function ENT:OnUpgradeButton(ply)
    local trace = ply:GetEyeTrace()
    local lp = self:WorldToLocal(trace.HitPos)
    return InField(lp,-10,-8,47.5,53,-7,7)
end
