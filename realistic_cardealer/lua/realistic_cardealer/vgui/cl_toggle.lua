--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/realistic_cardealer/lua/realistic_cardealer/vgui/cl_toggle.lua
	trace: addons/realistic_cardealer/lua/autorun/rcd_loader.lua:79: in main chunk
]]

/*
    Addon id: 2b813340-177c-4a18-81fa-1b511607ebec
    Version: v1.8.3 (stable)
*/

local PANEL = {}

function PANEL:Init()
    self:SetSize(RCD.ScrW*0.023, RCD.ScrH*0.019)
    self:SetText("")
    self.RCDLerp = 0
    self.RCDActivate = true
    self.RCDLerpColor = RCD.Colors["purple"]
    self.RCDCanChange = true
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 302264eb83a8ea89521d112462809dfa0dfb9684fd6d1fd7f360547f42abb645

function PANEL:ChangeStatut(bool)
    self.RCDActivate = bool
end

function PANEL:GetStatut()
    return self.RCDActivate
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 70305369d6987e849793f19c9eaa33b33accabcd215f4daeef8397ff44191353
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function PANEL:CanChange(bool)
    self.RCDCanChange = bool
end

function PANEL:Paint(w,h)
    self.RCDLerp = Lerp(FrameTime()*5, self.RCDLerp, (self.RCDActivate and w*0.44 or 0))
    self.RCDLerpColor = RCD.LerpColor(FrameTime()*5, self.RCDLerpColor, (self.RCDActivate && self.RCDCanChange and RCD.Colors["purple"] or RCD.Colors["grey"]))

    RCD.DrawElipse(0, 0, w, h, self.RCDLerpColor, false, false)
    RCD.DrawCircle(w*0.28 + self.RCDLerp, h*0.5, h*0.4, 0, 360, RCD.Colors["white"])
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function PANEL:DoClick()
    if not self.RCDCanChange then return end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 302264eb83a8ea89521d112462809dfa0dfb9684fd6d1fd7f360547f42abb645

    self.RCDActivate = !self.RCDActivate
    self:OnChange()
end

derma.DefineControl("RCD:Toggle", "RCD Toggle", PANEL, "DButton")
