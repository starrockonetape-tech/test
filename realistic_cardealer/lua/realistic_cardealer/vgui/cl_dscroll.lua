--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/realistic_cardealer/lua/realistic_cardealer/vgui/cl_dscroll.lua
	trace: addons/realistic_cardealer/lua/autorun/rcd_loader.lua:86: in main chunk
]]

/*
    Addon id: 2b813340-177c-4a18-81fa-1b511607ebec
    Version: v1.8.3 (stable)
*/

local PANEL = {}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 72039690859a6bdd654927456608d795ae8509ac96316301230f38dc81aaf552
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 72039690859a6bdd654927456608d795ae8509ac96316301230f38dc81aaf552
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 72039690859a6bdd654927456608d795ae8509ac96316301230f38dc81aaf552

function PANEL:Init()
    local sbar = self:GetVBar()
    sbar:SetWide(RCD.ScrW*0.003)

    function sbar:Paint(w, h)
        draw.RoundedBox(0, 0, 0, w, h, RCD.Colors["grey30"])
    end
    function sbar.btnUp:Paint(w, h)
        draw.RoundedBox(0, 0, 0, w, h, RCD.Colors["grey30"])
    end
    function sbar.btnDown:Paint(w, h)
        draw.RoundedBox(0, 0, 0, w, h, RCD.Colors["grey30"])
    end
    function sbar.btnGrip:Paint(w, h)
        draw.RoundedBox(0, 0, 0, w, h, RCD.Colors["grey30"])
    end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- dc4da6e877a8d4a4f239de368fbb7fe244bd4ecdbb8992a371907630c4aa5838

derma.DefineControl("RCD:DScroll", "RCD DScroll", PANEL, "DScrollPanel")
