--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_gendarmerie/lua/entities/gen_camera/cl_init.lua
	trace: [C]
]]

include("shared.lua")

function ENT:Initialize()
    
end

function ENT:Draw()
    self:DrawModel()
    
    if self:GetCameraDisabled() then
        local dlight = DynamicLight(self:EntIndex())
        if dlight then
            dlight.pos = self:GetPos()
            dlight.r = 255
            dlight.g = 50
            dlight.b = 50
            dlight.brightness = 2
            dlight.decay = 1000
            dlight.size = 64
            dlight.dietime = CurTime() + 0.1
        end
    end
end

function ENT:DrawTranslucent()
    self:Draw()
end

