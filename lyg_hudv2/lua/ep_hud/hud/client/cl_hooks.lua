--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_hudv2/lua/ep_hud/hud/client/cl_hooks.lua
	trace: addons/lyg_hudv2/lua/autorun/loader_ep_hud.lua:8: in function 'ClientFile'
	addons/lyg_hudv2/lua/autorun/loader_ep_hud.lua:35: in main chunk
]]

local function RX(x) return EPHUD.w / 1920 * x end
local function RY(y) return EPHUD.h / 1080 * y end

hook.Add("HUDPaint", "EPHUD:AddComponents", function()
    EPHUD:SpawnComponents()

    hook.Remove("HUDPaint", "EPHUD:AddComponents")
end)

local hide = {
    ["DarkRP_HUD"]             = true,
    ["DarkRP_LocalPlayerHUD"]  = true,
    ["DarkRP_Hungermod"]       = true,
    ["CHudHealth"]             = true,
    ["CHudBattery"]            = true,
    ["CHudSuitPower"]          = true,
    ["CHudAmmo"]               = true,
    ["CHudVoiceStatus"]        = true,
    ["DarkRP_ArrestedHUD"]     = true,
    ["DarkRP_LockdownHUD"]     = true,
    ["DarkRP_EntityDisplay"]   = true,
}

hook.Add("HUDShouldDraw", "EPHUD:ShouldDraw", function(name)
    if hide[name] then return false end
end)

EPHUD.w, EPHUD.h = ScrW(), ScrH()
hook.Add("OnScreenSizeChanged", "EPHUD:OnScreenSizeChanged", function(w, h)
    EPHUD.w, EPHUD.h = w, h
    table.Empty(EPHUD.Fonts)
    EPHUD:SpawnComponents()
end)

for _, commandName in ipairs(EPHUD.Config.EditCommands) do 
    concommand.Add(commandName, function() EPHUD:Edit() end)
end

EPHUD.FPS = math.Round(1 / RealFrameTime())
timer.Create("EPHUD:RefreshFPS", 1, 0, function()
    EPHUD.FPS = math.Round(1 / RealFrameTime())
end)

EPHUD.Cartoon = {
    ["$pp_colour_addr"] = 0.01,
    ["$pp_colour_addg"] = 0.005,
    ["$pp_colour_addb"] = 0.014,
    ["$pp_colour_brightness"] = 0.04,
    ["$pp_colour_contrast"] = 0.85,
    ["$pp_colour_colour"] = 3,
    ["$pp_colour_mulr"] = 1,
    ["$pp_colour_mulg"] = 0.01,
    ["$pp_colour_mulb"] = 0.1
}
hook.Add("RenderScreenspaceEffects", "EPHUD:Render", function()
    if istable(EP.config.cartoon) then return end
    if not EP.config.cartoon then return end
    DrawColorModify(EPHUD.Cartoon)
end)

hook.Add("HUDPaint", "EPHUD:CustomCrosshair", function()
    if istable(EP.config.crosshair) then return end
    if not EP.config.crosshair then return end
    local crosshairColor = EP.configCrossHair["color"] or color_white
    local crosshairSize = EP.configCrossHair["size"] or 30
    local materialChoice = EP.configCrossHair["choice"] or "crosshair1"

    local centerX, centerY = ScrW() / 2, ScrH() / 2

    local texW, texH = crosshairSize, crosshairSize
    local imageX = centerX - texW / 2
    local imageY = centerY - texH / 2

    surface.SetDrawColor(crosshairColor)
    surface.SetMaterial(EPLIB.Materials.Get(materialChoice))
    surface.DrawTexturedRect(imageX, imageY, texW, texH)
end)
