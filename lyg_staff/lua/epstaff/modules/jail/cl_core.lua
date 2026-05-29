--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_staff/lua/epstaff/modules/jail/cl_core.lua
	trace: addons/lyg_staff/lua/autorun/load_ep_staff.lua:7: in function 'ClientFile'
	addons/lyg_staff/lua/autorun/load_ep_staff.lua:43: in main chunk
]]

local ACCENT = EPLIB.Colors.Get("orange") or Color(235, 145, 50)
local BG_DARK = Color(25, 25, 28, 250)
local TEXT_PRIMARY = Color(235, 240, 245)

local function ssx(n) return (ss and ss(n)) or n end
local function getFont(sz, bold)
    if  EPLIB.Fonts and EPLIB.Fonts.Get then
        return EPLIB.Fonts.Get(sz or 7, "Gotham Bold", true)
    end
    return "DermaDefault"
end

local function showJailRules()
    local sW, sH = ScrW(), ScrH()

    local frame = vgui.Create("DFrame")
    frame:SetSize(sW, sH)
    frame:SetTitle("")
    frame:SetVisible(true)
    frame:SetDraggable(false)
    frame:ShowCloseButton(false)
    frame:Center()
    frame:MakePopup()
    frame.CloseTime = CurTime() + 300

    frame.Paint = function(self, w, h)
        draw.RoundedBox(0, 0, 0, w, h, BG_DARK)

        
        local timeLeft = math.max(0, math.ceil((frame.CloseTime or 0) - CurTime()))
        local minutes = math.floor(timeLeft / 60)
        local seconds = timeLeft % 60

        
        draw.RoundedBox(0, 0, 0, w, ssx(60), Color(35, 35, 40, 255))
        surface.SetDrawColor(ACCENT)
        surface.DrawRect(0, ssx(60), w, ssx(2))

        draw.SimpleText("VOUS ETES EN JAIL", getFont(12, true), w / 2, ssx(18), ACCENT, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
        draw.SimpleText(string.format("Temps restant: %02d:%02d", minutes, seconds), getFont(8, true), w / 2, ssx(40), TEXT_PRIMARY, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
    end

    local htmlPanel = vgui.Create("DHTML", frame)
    htmlPanel:SetPos(0, ssx(66))
    htmlPanel:SetSize(sW, sH - ssx(66))
    htmlPanel:OpenURL("https://liveyourgame.fr/regles1")

    timer.Simple(300, function()
        if not IsValid(frame) then return end
        frame:Close()
    end)
end

net.Receive("EPStaff:Jail", showJailRules)