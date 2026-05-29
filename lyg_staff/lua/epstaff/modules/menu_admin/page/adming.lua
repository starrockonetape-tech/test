--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_staff/lua/epstaff/modules/menu_admin/page/adming.lua
	trace: addons/lyg_staff/lua/autorun/load_ep_staff.lua:7: in function 'ClientFile'
	addons/lyg_staff/lua/autorun/load_ep_staff.lua:36: in main chunk
]]

local COLORS = EPStaff.COLORS or {
    bg_dark       = Color(13, 13, 13, 157),
    bg_dark_solid = Color(30, 30, 30, 200),
    bg_row_odd    = Color(50, 50, 50, 100),
    bg_header_even = Color(70, 70, 70, 80),
    bg_row_hover  = Color(60, 60, 60, 180),
    orange        = Color(255, 153, 0),
    white         = Color(255, 255, 255),
    text_hint     = Color(214, 214, 214, 159),
    text_gray     = Color(150, 150, 150),
}

local function getFont(sz)
    if  EPLIB.Fonts and EPLIB.Fonts.Get then
        return EPLIB.Fonts.Get(sz or 7, "Gotham Bold", true)
    end
    return "DermaDefault"
end

function EPStaff.MenuAdming(frame)
    
    local header = vgui.Create("DPanel", frame)
    header:Dock(TOP)
    header:SetTall(ss(40))
    header:DockMargin(0, 0, 0, ss(5))
    header.Paint = function(_, w, h)
        draw.SimpleText("Armes AdminG", getFont(9), 0, 0, COLORS.white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        draw.SimpleText("Equipement de service staff", getFont(5.5), 0, ss(26), COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    end

    
    local colHeader = vgui.Create("DPanel", frame)
    colHeader:Dock(TOP)
    colHeader:SetTall(ss(25))
    colHeader:DockMargin(ss(5), 0, ss(12), 0)
    colHeader.Paint = function(_, w, h)
        draw.SimpleText("MODELE", getFont(5), ss(10), h / 2, COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText("NOM", getFont(5), ss(80), h / 2, COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText("CLASSE", getFont(5), ss(320), h / 2, COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText("ACTION", getFont(5), ss(560), h / 2, COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end

    
    local scroll = vgui.Create("DScrollPanel", frame)
    scroll:Dock(FILL)

    local sbar = scroll:GetVBar()
    sbar:SetHideButtons(true)
    sbar:SetWide(ss(8))
    sbar.Paint = function(_, w, h) draw.RoundedBox(6, 0, 0, w, h, COLORS.bg_dark) end
    sbar.btnGrip.Paint = function(_, w, h) draw.RoundedBox(6, 0, 0, w, h, COLORS.orange) end

    scroll.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, COLORS.bg_dark)
    end

    local rowIdx = 0
    for index, data in pairs(EPStaff.Config.AdminWep) do
        local wepClass = data.wep_id
        if weapons.Get(wepClass) == nil then continue end

        local wepData = weapons.Get(wepClass)
        rowIdx = rowIdx + 1
        local i = rowIdx

        local row = vgui.Create("DPanel", scroll)
        row:Dock(TOP)
        row:SetTall(ss(60))
        row:DockMargin(ss(5), ss(3), ss(12), ss(0))

        local rowHovered = false

        row.Paint = function(self, w, h)
            local bgColor = rowHovered and COLORS.bg_row_hover or ((i % 2 == 0) and COLORS.bg_header_even or COLORS.bg_row_odd)
            draw.RoundedBox(6, 0, 0, w, h, bgColor)

            
            if data.color then
                surface.SetDrawColor(data.color)
                surface.DrawRect(0, 0, ss(3), h)
            end

            
            local displayName = wepData.PrintName or wepClass
            draw.SimpleText(displayName, getFont(6), ss(80), ss(15), COLORS.white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
            draw.SimpleText(wepClass, getFont(5), ss(80), ss(35), COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

            
            draw.SimpleText(wepData.Category or "Arme", getFont(5.5), ss(320), h / 2, COLORS.text_gray, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        end

        row.OnCursorEntered = function() rowHovered = true end
        row.OnCursorExited = function() rowHovered = false end

        
        local mdl = vgui.Create("DModelPanel", row)
        mdl:SetPos(ss(10), ss(5))
        mdl:SetSize(ss(55), ss(50))
        mdl:SetModel(wepData.WorldModel or "models/weapons/w_pistol.mdl")
        mdl:SetFOV(25)
        mdl:SetCamPos(Vector(50, 50, 50))
        mdl:SetLookAt(Vector(0, 0, 0))
        mdl.LayoutEntity = function() end

        
        local equipBtn = vgui.Create("LYG:Button", row)
        equipBtn:SetPos(ss(560), ss(12))
        equipBtn:SetSize(ss(100), ss(35))
        equipBtn:SetLabel("Equiper")
        equipBtn:SetButtonStyle("primary")
        equipBtn.DoClick = function()
            net.Start("EPStaff:Staff")
            net.WriteUInt(8, 6)
            net.WriteInt(tonumber(index), 6)
            net.SendToServer()
        end
    end
end