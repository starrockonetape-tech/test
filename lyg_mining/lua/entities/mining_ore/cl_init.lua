--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_mining/lua/entities/mining_ore/cl_init.lua
	trace: [C]
]]

include("shared.lua")

function ENT:Initialize()
    self.Emitter = ParticleEmitter(self:GetPos())
    if not self.Emitter then end
end

function ENT:Draw()
    self:DrawModel()
    self:CreateSmokeEffect()
end

function ENT:CreateSmokeEffect()
    if not IsValid(self.Emitter) then return end

    if not self.NextSmokeEffect or self.NextSmokeEffect < CurTime() then
        local color = self:GetColor()
        local smokeColor = Vector(color.r / 255, color.g / 255, color.b / 255)

        local particle = self.Emitter:Add("particle/smokesprites_0003", self:GetPos() + VectorRand() * 10)
        
        if particle then
            particle:SetVelocity(VectorRand() * 10)
            particle:SetDieTime(math.Rand(1, 2))
            particle:SetStartAlpha(100)
            particle:SetEndAlpha(0)
            particle:SetStartSize(math.Rand(5, 10))
            particle:SetEndSize(math.Rand(20, 30))
            particle:SetRoll(math.Rand(-0.2, 0.2))
            particle:SetColor(smokeColor.x * 255, smokeColor.y * 255, smokeColor.z * 255)
            particle:SetGravity(Vector(0, 0, 10))
        else
            ErrorNoHalt("Failed to create particle in CreateSmokeEffect!")
        end

        self.NextSmokeEffect = CurTime() + 1  
    end
end

function ENT:OnRemove()
    if IsValid(self.Emitter) then
        self.Emitter:Finish()
    end
end
