--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_hudv2/lua/ep_hud/hud/client/cl_retry.lua
	trace: addons/lyg_hudv2/lua/autorun/loader_ep_hud.lua:8: in function 'ClientFile'
	addons/lyg_hudv2/lua/autorun/loader_ep_hud.lua:36: in main chunk
]]

local RETRY_DELAY = 160
local RETRY_TIMER_NAME = "AutoRetry"

local bg = Material("materials/queue/background.jpg")
local logo = Material("materials/icons/lygico.png")
local logoh = Material("materials/icons/logo.png")
local color1 = Color(37, 37, 37)
local color2 = Color(51, 51, 51)
local function CheckConnection()
    local isTimingOut, pingDelay = GetTimeoutInfo()
    if isTimingOut and pingDelay > 0 then
        if not timer.Exists(RETRY_TIMER_NAME) then
            timer.Create(RETRY_TIMER_NAME, RETRY_DELAY, 1, function()
                LocalPlayer():ConCommand("retry")
            end)
        end
    else
        if timer.Exists(RETRY_TIMER_NAME) then
            timer.Remove(RETRY_TIMER_NAME)
        end
    end
end

hook.Add("Think", "AutoRetryThink", CheckConnection)

hook.Add("HUDPaint", "DrawRetryTimer", function()
    if not timer.Exists(RETRY_TIMER_NAME) then return end

    local t        = timer.TimeLeft(RETRY_TIMER_NAME) or 0
    local progress = math.Clamp((RETRY_DELAY - t) / RETRY_DELAY, 0, 1)
    local cw, ch   = ScrW(), ScrH()

    draw.RoundedBox(0, 0, 0, cw, ch, color_white)
    surface.SetDrawColor(color_white)
    surface.SetMaterial(bg)
    surface.DrawTexturedRect(0, 0, cw, ch)
    surface.SetMaterial(logo)
    surface.DrawTexturedRect(cw/2 - 140, ch/2 - 280, 285, 170)

    draw.RoundedBox(6, cw/2 - 275, ch/2 - 60, 550, 165, EPLIB.Colors.Get("orange"))
    draw.RoundedBox(0, cw/2 - 271, ch/2 - 60, 542, 165, color1)

    draw.DrawText("Reconnexion au serveur", EPLIB.Fonts.Get(12), cw/2, ch/2 - 45, color_white, TEXT_ALIGN_CENTER)

    local countdown = ("Reconnexion dans : %ds"):format(math.ceil(t))
    surface.SetFont(EPLIB.Fonts.Get(9))
    local tw, th = surface.GetTextSize(countdown)
    local padW, padH = 20, 10
    local boxW, boxH = tw + padW * 2, th + padH * 2
    local boxX, boxY = cw/2 - boxW/2, ch/2

    draw.RoundedBox(6, boxX, boxY + 2, boxW, boxH + 1, EPLIB.Colors.Get("orange"))
    draw.RoundedBoxEx(6, boxX, boxY, boxW, boxH, color2, true, true)
    draw.DrawText(countdown, EPLIB.Fonts.Get(9), cw/2, boxY + boxH/2 - th/2, color_white, TEXT_ALIGN_CENTER)

    local barW, barH = 400, 20
    local barX, barY = cw/2 - barW/2, ch/2 + 65

    draw.RoundedBox(6, barX + 2, barY + 2, barW - 4, barH - 4, color2)
    draw.RoundedBox(6, barX + 2, barY + 2, (barW - 4) * progress, barH - 4, EPLIB.Colors.Get("green"))
end)
