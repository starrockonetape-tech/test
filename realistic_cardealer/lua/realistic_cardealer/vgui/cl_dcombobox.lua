--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/realistic_cardealer/lua/realistic_cardealer/vgui/cl_dcombobox.lua
	trace: addons/realistic_cardealer/lua/autorun/rcd_loader.lua:88: in main chunk
]]

/*
    Addon id: 2b813340-177c-4a18-81fa-1b511607ebec
    Version: v1.8.3 (stable)
*/

local PANEL = {}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 72039690859a6bdd654927456608d795ae8509ac96316301230f38dc81aaf552

function PANEL:Init()
    self:SetText("")
    self:SetSize(RCD.ScrW*0.1949, RCD.ScrH*0.05)
    self:SetFont("RCD:Font:13")
    self:SetTextColor(RCD.Colors["white100"])
    self.RCDRounded = 0
end

function PANEL:SetRounded(number)
    self.RCDRounded = (number or 0)
end

function PANEL:Paint(w,h)
    draw.RoundedBox(self.RCDRounded, 0, 0, w, h, RCD.Colors["white5"])
    self:DrawTextEntryText(RCD.Colors["white100"], RCD.Colors["white100"], RCD.Colors["white100"])
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- dc4da6e877a8d4a4f239de368fbb7fe244bd4ecdbb8992a371907630c4aa5838
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 70305369d6987e849793f19c9eaa33b33accabcd215f4daeef8397ff44191353
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 70305369d6987e849793f19c9eaa33b33accabcd215f4daeef8397ff44191353

derma.DefineControl("RCD:DComboBox", "RCD DComboBox", PANEL, "DComboBox")
