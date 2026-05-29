--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/realistic_cardealer/lua/realistic_cardealer/vgui/cl_button.lua
	trace: addons/realistic_cardealer/lua/autorun/rcd_loader.lua:78: in main chunk
]]

/*
    Addon id: 2b813340-177c-4a18-81fa-1b511607ebec
    Version: v1.8.3 (stable)
*/

local PANEL = {}

function PANEL:Init()
    self:SetSize(RCD.ScrH*0.03, RCD.ScrH*0.03)
    self:SetText("")
    self.RCDBackgroundColor = RCD.Colors["white100"]
    self.RCDHoveredAlpha = 0
    self.RCDIcon = nil
    self.RCDAlignement = TEXT_ALIGN_LEFT
    self.RCDTextPos = 0
    self.RCDMinMaxLerp = {60, 0}
    self.RCDValue = RCD.GetSentence("invalidText")

    self:SetFont("RCD:Font:09")
end

function PANEL:SetValue(value)
    self.RCDValue = value
end

function PANEL:GetValue()
    return self.RCDValue or ""
end

function PANEL:SetBackgroundColor(color)
    self.RCDBackgroundColor = color
end

function PANEL:SetHoveredColor(color)
    self.RCDHoveredColor = color
end

function PANEL:SetIconMaterial(mat)
    self.RCDIcon = mat
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 302264eb83a8ea89521d112462809dfa0dfb9684fd6d1fd7f360547f42abb645
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 70305369d6987e849793f19c9eaa33b33accabcd215f4daeef8397ff44191353

function PANEL:SetTextAlignement(align) 
    self.RCDAlignement = align
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- dc4da6e877a8d4a4f239de368fbb7fe244bd4ecdbb8992a371907630c4aa5838

function PANEL:Paint(w, h)
    self.RCDHoveredAlpha = Lerp(FrameTime()*3, self.RCDHoveredAlpha, (self:IsHovered() and self.RCDMinMaxLerp[1] or self.RCDMinMaxLerp[2]))

    surface.SetDrawColor(ColorAlpha(self.RCDBackgroundColor, self.RCDHoveredAlpha))
    surface.DrawRect(0, 0, w, h)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

    if self.RCDIcon then
        self.RCDTextPos = RCD.ScrW*0.025

        RCD.DrawCircle(RCD.ScrW*0.012, h/2, h*0.4, 0, 360, RCD.Colors["white30"])
        
        surface.SetMaterial(self.RCDIcon)
        surface.SetDrawColor(RCD.Colors["white100"])
        surface.DrawTexturedRect(RCD.ScrW*0.012 - h*0.18, h/2-h*0.4/2, h*0.4, h*0.4)
    else
        self.RCDTextPos = self.RCDAlignement == TEXT_ALIGN_CENTER and w/2 or RCD.ScrW*0.005
    end

    draw.SimpleText(self.RCDValue, self:GetFont(), self.RCDTextPos, h/2, RCD.Colors["white"], self.RCDAlignement, TEXT_ALIGN_CENTER)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- dc4da6e877a8d4a4f239de368fbb7fe244bd4ecdbb8992a371907630c4aa5838

derma.DefineControl("RCD:Button", "RCD Button", PANEL, "DButton")
