--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/realistic_cardealer/lua/realistic_cardealer/vgui/cl_slider_button.lua
	trace: addons/realistic_cardealer/lua/autorun/rcd_loader.lua:81: in main chunk
]]

/*
    Addon id: 2b813340-177c-4a18-81fa-1b511607ebec
    Version: v1.8.3 (stable)
*/

local PANEL = {}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function PANEL:Init()
    self.Incline = 0
    self.RCDPoly = {}
    self.RCDColor = RCD.Colors["white"]
    self.RCDIcon = RCD.Materials["icon_car"]
    self.RCDIconColor = RCD.Colors["white"]
    self.RCDIconPosX = nil
    self.RCDValue = nil
    self.ColorLerp = 5
    self.MinMaxLerp = {0, 0}
    self:SetText("")
    self:SetSize(RCD.ScrH*0.1, RCD.ScrH*0.1)
end

function PANEL:InclineButton(number)
    self.Incline = (number or 0)
    self:ReloadPoly()
end

function PANEL:SetButtonColor(color)
    self.RCDColor = (color or RCD.Colors["white"])
end

function PANEL:SetIconColor(color)
    self.RCDIconColor = (color or RCD.Colors["white"])
end

function PANEL:SetCustomIconPos(value)
    self.RCDIconPosX = value
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

function PANEL:SetValue(value)
    self.RCDValue = value
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- dc4da6e877a8d4a4f239de368fbb7fe244bd4ecdbb8992a371907630c4aa5838

function PANEL:SetIconMaterial(mat)
    self.RCDIcon = mat
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 2a987c3ca5dbaf32b433ba980380741d2036ab94a1a7c490907192f1509f2029

function PANEL:ReloadPoly()
    local w, h = self:GetSize()
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 72039690859a6bdd654927456608d795ae8509ac96316301230f38dc81aaf552

    self.RCDPoly = {
        {x = self.Incline, y = 0},
        {x = w, y = 0},
        {x = w-self.Incline, y = h},
        {x = 0, y = h},
    }
end

function PANEL:OnSizeChanged(newWidth, newHeight)
    self:ReloadPoly()
end

function PANEL:Paint(w,h)
    self.ColorLerp = Lerp(FrameTime()*2, self.ColorLerp, (self:IsHovered() and self.MinMaxLerp[1] or self.MinMaxLerp[2]))

	surface.SetDrawColor(ColorAlpha(self.RCDColor, self.ColorLerp))
	draw.NoTexture()
	surface.DrawPoly(self.RCDPoly)
    
    local iconSizeX, iconSizeY, iconPosX, iconPosY
    if self.RCDIcon != nil then
        iconSizeX, iconSizeY = RCD.ScrH*0.02, RCD.ScrH*0.02
        iconPosX, iconPosY = (self.RCDIconPosX != nil and self.RCDIconPosX or (w/1.9-iconSizeX/2)), (h/2-iconSizeY/2)

        surface.SetDrawColor(self.RCDIconColor)
        surface.SetMaterial(self.RCDIcon)
        surface.DrawTexturedRect(iconPosX, iconPosY, iconSizeX, iconSizeY)
    end

    if self.RCDValue != nil then
        draw.SimpleText(self.RCDValue, "RCD:Font:04", (iconPosX or 0)+(iconSizeX or 0)+w*0.055, h/2, RCD.Colors["white"], TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end
end

derma.DefineControl("RCD:SlideButton", "RCD SlideButton", PANEL, "DButton")
