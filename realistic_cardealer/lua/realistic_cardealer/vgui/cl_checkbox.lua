--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/realistic_cardealer/lua/realistic_cardealer/vgui/cl_checkbox.lua
	trace: addons/realistic_cardealer/lua/autorun/rcd_loader.lua:85: in main chunk
]]

/*
    Addon id: 2b813340-177c-4a18-81fa-1b511607ebec
    Version: v1.8.3 (stable)
*/

local PANEL = {}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function PANEL:Init()
    self:SetText("")
    self:SetSize(RCD.ScrW*0.1949, RCD.ScrH*0.05)
    self.RCDLerp = 0
    self.RCDActivate = false
    self.RCDLerpColor = RCD.Colors["white0"]
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 70305369d6987e849793f19c9eaa33b33accabcd215f4daeef8397ff44191353
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 72039690859a6bdd654927456608d795ae8509ac96316301230f38dc81aaf552

function PANEL:Paint(w,h)
    self.RCDLerp = Lerp(FrameTime()*12, self.RCDLerp, self.RCDActivate and h/2 or 0)

    RCD.DrawCircle(w/2, h/2, h/2, 0, 360, RCD.Colors["grey84"])
    RCD.DrawCircle(w/2, h/2, self.RCDLerp, 0, 360, RCD.Colors["purple"])

    local scale = math.floor(self.RCDLerp)*1.2
    local divisedScale = math.floor(scale/2)

    self.RCDLerpColor = RCD.LerpColor(FrameTime()*12, self.RCDLerpColor, (self.RCDActivate and RCD.Colors["white200"] or RCD.Colors["white0"]))

    surface.SetDrawColor(self.RCDLerpColor)
	surface.SetMaterial(RCD.Materials["icon_check"])
	surface.DrawTexturedRect(w/2-h*0.3, h/2-h*0.3, h*0.6, h*0.6)
end

function PANEL:DoClick()
    self.RCDActivate = !self.RCDActivate
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

    self:OnChange(self.RCDActivate)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- dc4da6e877a8d4a4f239de368fbb7fe244bd4ecdbb8992a371907630c4aa5838

function PANEL:GetActive()
    return self.RCDActivate
end

function PANEL:SetActive(bool)
    self.RCDActivate = bool
end

derma.DefineControl("RCD:CheckBox", "RCD CheckBox", PANEL, "DButton")
