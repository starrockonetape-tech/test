--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/realistic_cardealer/lua/realistic_cardealer/vgui/cl_slider.lua
	trace: addons/realistic_cardealer/lua/autorun/rcd_loader.lua:90: in main chunk
]]

/*
    Addon id: 2b813340-177c-4a18-81fa-1b511607ebec
    Version: v1.8.3 (stable)
*/

local PANEL = {}

function PANEL:Init()
    self:SetSize(RCD.ScrW*0.1949, RCD.ScrH*0.5)
    self:SetMinMax(0, 1)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- dc4da6e877a8d4a4f239de368fbb7fe244bd4ecdbb8992a371907630c4aa5838
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- dc4da6e877a8d4a4f239de368fbb7fe244bd4ecdbb8992a371907630c4aa5838

    function self.Slider.Knob:Paint(w, h)
	    draw.NoTexture()
        RCD.DrawCircle(w/2, h/2, h/3.5, 0, 360, RCD.Colors["white"])
    end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

    function self.Slider:Paint() end
    
    function self:Paint(w,h)
        local coef = math.Remap(self:GetValue(), self:GetMin(), self:GetMax(), 0, 1)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 72039690859a6bdd654927456608d795ae8509ac96316301230f38dc81aaf552

        draw.RoundedBox(0, 0, h*0.5-RCD.ScrH*0.005/2, w*0.99, RCD.ScrH*0.005, RCD.Colors["grey"])
        draw.RoundedBox(0, 0, h*0.5-RCD.ScrH*0.005/2, w*coef*0.99, RCD.ScrH*0.005, RCD.Colors["purple"])
    end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 70305369d6987e849793f19c9eaa33b33accabcd215f4daeef8397ff44191353

    self.TextArea:SetVisible(false)
    self.Label:SetVisible(false)
end

derma.DefineControl("RCD:Slider", "RCD Slider", PANEL, "DNumSlider")
