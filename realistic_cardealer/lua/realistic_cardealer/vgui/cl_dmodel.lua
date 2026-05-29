--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/realistic_cardealer/lua/realistic_cardealer/vgui/cl_dmodel.lua
	trace: addons/realistic_cardealer/lua/autorun/rcd_loader.lua:80: in main chunk
]]

/*
    Addon id: 2b813340-177c-4a18-81fa-1b511607ebec
    Version: v1.8.3 (stable)
*/

local PANEL = {}

function PANEL:Init()
    self:SetSize(RCD.ScrW*0.4, RCD.ScrH*0.525)
    self:SetModel("models/airboat.mdl")
    self.RCDZoom = true
    self.RCDCanRotate = true
    self.RCDFocusEnt = nil
    self.RCDLerpFOV = 43
    self.RCDFOVBase = 43
    self.RCDLerpScale = 1
    self.RCDScale = 1
    self.RCDLerpVector = RCD.Constants["vectorOrigin"]
    self.RCDVector = RCD.Constants["vectorOrigin"]
    self.RCDStartAng = 0
    self.MinMaxLerp = {0, 0}
    
    if IsValid(self.Entity) then
        local mn, mx = self.Entity:GetRenderBounds()
        local size = 0
        size = math.max(size, math.abs(mn.x)+math.abs(mx.x))
        size = math.max(size, math.abs(mn.y)+math.abs(mx.y))
        size = math.max(size, math.abs(mn.z)+math.abs(mx.z))
    
        self:SetFOV(43)
        self:SetCamPos(Vector(size, size, 100))
        self:SetLookAt((mn+mx) * 0.3)
    end
end

function PANEL:Zoom()
    self.RCDZoom = !self.RCDZoom
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function PANEL:CanRotateCamera(bool)
    self.RCDCanRotate = bool
end

function PANEL:SetFocusEntity(ent)
    self.RCDFocusEnt = ent
end

function PANEL:RCDSetFOV(number)
    self.RCDFOV = number
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 70305369d6987e849793f19c9eaa33b33accabcd215f4daeef8397ff44191353

function PANEL:RCDSetFOVBase(number)
    self.RCDFOVBase = number
end

function PANEL:RCDSetScale(number)
    self.RCDScale = number
    self.RCDScale = number
end

function PANEL:Think()
    -- if isnumber(self.RCDFOV) then
    --     self.RCDLerpFOV = Lerp(FrameTime()*3, self.RCDLerpFOV, self.RCDFOV)
    --     self:SetFOV(self.RCDLerpFOV)
    -- end

    if isnumber(self.RCDScale) then
        self.RCDLerpScale = Lerp(FrameTime()*3, self.RCDLerpScale, self.RCDScale)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 70305369d6987e849793f19c9eaa33b33accabcd215f4daeef8397ff44191353
    
        if IsValid(self.Entity) then
            self.Entity:SetModelScale(self.RCDLerpScale)
        end
    end

    if isvector(self.RCDVector) then
        self.RCDLerpVector = LerpVector(FrameTime()*3, self.RCDLerpVector, self.RCDVector)
    end

    if not self:IsHovered() && not isnumber(self.RCDStartAng) or not IsValid(self.RCDFocusEnt) then return end

    local CurX, CurY = self:ScreenToLocal(gui.MouseX(), gui.MouseY())

    if input.IsMouseDown(MOUSE_LEFT) && self.RCDCanRotate then
        if not self.forceRotate then
            if not LocalPlayer():RCDCanAccessVehicle(RCD.ClientTable["vehicleId"]) then return end
        end

        if not isnumber(self.RCDStartAng) then self.RCDStartAng = CurX end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- dc4da6e877a8d4a4f239de368fbb7fe244bd4ecdbb8992a371907630c4aa5838
        
        local ang = self.RCDFocusEnt:GetAngles()
        local newAng = ang.yaw-((self.RCDStartAng-CurX)/self:GetWide())*2
        
        self.RCDFocusEnt:SetAngles(Angle(ang.pitch, newAng, ang.roll))

    else
        self.RCDStartAng = nil
    end
end

function PANEL:DrawModel()
    if not IsValid(self.Entity) then return end
    
    self.Entity:DrawModel()

    for k, wheel in ipairs(self.Entity["wheels"] or {}) do
        if not IsValid(wheel) then continue end

        wheel:DrawModel()
    end
end

function PANEL:RemoveWheels()
    for k, wheel in ipairs(self.Entity["wheels"] or {}) do
        if not IsValid(wheel) then continue end

        wheel:Remove()
    end
end

function PANEL:SetParams(paramsTbl, ent, bool, withoutLerp)
    if not IsValid(ent) then return end
    if not istable(paramsTbl) then return end

    -- if isnumber(paramsTbl["fov"]) then
    --     if withoutLerp then
    --         self:SetFOV(self.RCDFOVBase + paramsTbl["fov"])
    --     else
    --         self:RCDSetFOV(self.RCDFOVBase + paramsTbl["fov"])
    --     end
    -- end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- dc4da6e877a8d4a4f239de368fbb7fe244bd4ecdbb8992a371907630c4aa5838

    if isnumber(paramsTbl["scale"]) then
        if withoutLerp then
            ent:SetModelScale(paramsTbl["scale"])
            self.RCDLerpScale = paramsTbl["scale"]
            self.RCDScale = paramsTbl["scale"]
        else
            self:RCDSetScale(paramsTbl["scale"])
        end
    end
    if isangle(paramsTbl["angle"]) then
        ent:SetAngles(paramsTbl["angle"]+(!bool and RCD.Constants["angleParams"] or RCD.Constants["angleOrigin"]))
    end
    if isvector(paramsTbl["vector"]) then
        local vector = (paramsTbl["addon"] == "simfphys") and Vector(0, paramsTbl["vector"].y, paramsTbl["vector"].z) or paramsTbl["vector"]

        if withoutLerp then
            self:SetLookAt(vector)
        else
            self.RCDVector = vector
        end
    end
    if istable(paramsTbl["defaultColor"]) then
        ent.RCDColor = paramsTbl["defaultColor"]
        if IsValid(panel) then panel:SetColor(paramsTbl["defaultColor"]) end
    end
    if isnumber(paramsTbl["skin"]) then
        ent:SetSkin(paramsTbl["skin"])
    end

    timer.Simple(0, function()
        if not IsValid(ent) then return end
        ent.RCDVisible = true
    end)
end

function PANEL:LayoutEntity()
    return
end

function PANEL:DoClick()
    if not IsValid(self.Entity) then return end
    
    self.RCDStartAng = self.Entity:GetAngles().yaw
end

derma.DefineControl("RCD:DModel", "RCD DModel", PANEL, "DModelPanel")
