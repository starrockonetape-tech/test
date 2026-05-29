--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ep_jewelry/lua/entities/epj_showcase/cl_init.lua
	trace: [C]
]]

include("shared.lua")

function ENT:Initialize()
    self.Emitter = ParticleEmitter(self:GetPos())
    if not self.Emitter then end
    
    self.props = {
        {pos = Vector(15, 0, 33), ang = Angle(0, 0, 0)},
        {pos = Vector(0, 0, 33), ang = Angle(0, 45, 0)},  
        {pos = Vector(-15, 0, 33), ang = Angle(0, -45, 0)}
    }
    
    self.clientProps = {}
end

function ENT:DrawJewelry()
    for i = 1, 3 do
        local itemType = self:GetEPLibNWVar("item"..i, "")
        
        if itemType ~= ""  then
            local itemConfig = EPJewelry.Config.Item[itemType]
            
            if itemConfig then
                if not IsValid(self.clientProps[i]) then
                    self.clientProps[i] = ClientsideModel(itemConfig.model, RENDERGROUP_OPAQUE)
                    self.clientProps[i]:SetNoDraw(true)
                    self["LastItemType"..i] = itemType
                elseif self["LastItemType"..i] ~= itemType then
                    self.clientProps[i]:Remove()
                    self.clientProps[i] = ClientsideModel(itemConfig.model, RENDERGROUP_OPAQUE)
                    self.clientProps[i]:SetNoDraw(true)
                    self["LastItemType"..i] = itemType
                end
                
                local pos = self:LocalToWorld(self.props[i].pos)
                local ang = self:LocalToWorldAngles(self.props[i].ang)
                
                self.clientProps[i]:SetPos(pos)
                self.clientProps[i]:SetAngles(ang)
                render.SetColorModulation(itemConfig.color.r / 255, itemConfig.color.g / 255, itemConfig.color.b / 255)
                self.clientProps[i]:DrawModel()
                render.SetColorModulation(1, 1, 1)
            end
        else
            if IsValid(self.clientProps[i]) then
                self.clientProps[i]:Remove()
                self.clientProps[i] = nil
                self["LastItemType"..i] = nil
            end
        end
    end
end

function ENT:Draw()
    self:DrawModel()
    self:DrawJewelry()
end

function ENT:OnRemove()
    for i = 1, 3 do
        if IsValid(self.clientProps[i]) then
            self.clientProps[i]:Remove()
        end
    end
    
    if self.Emitter then
        self.Emitter:Finish()
    end
end

