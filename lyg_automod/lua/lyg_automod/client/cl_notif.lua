--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_automod/lua/lyg_automod/client/cl_notif.lua
	trace: addons/lyg_automod/lua/autorun/loader_ep_lyg_automod.lua:8: in function 'ClientFile'
	addons/lyg_automod/lua/autorun/loader_ep_lyg_automod.lua:27: in main chunk
]]

local wasInZone = false
local lastPos = Vector(0, 0, 0)
local lastCheckTime = 0
local checkInterval = 0.5

local COLOR_DARK_BG = Color(45, 45, 45, 220)
local COLOR_TEXT = Color(255, 255, 255, 255)

EPLIB.Colors.Set("lygautomod_blue", Color(15, 68, 241))
EPLIB.Colors.Set("lygautomod_red", Color(200, 0, 0))
EPLIB.Colors.Set("lygautomod_orange", Color(255, 127, 0))
EPLIB.Colors.Set("lygautomod_yellow", Color(255, 215, 0))

hook.Add("Think", "LYGAutoMod:CheckPlayerInZone", function()
    local ply = LocalPlayer()
    if not IsValid(ply) then return end

    local jobName = team.GetName(ply:Team())
    if not LYGAutoMod.Config.JobBlackListBlack[jobName] then return end

    local pos = ply:GetPos()
    local curTime = CurTime()

    if pos == lastPos and (curTime - lastCheckTime) < checkInterval then return end

    lastPos = pos
    lastCheckTime = curTime

    wasInZone = false
    for _, zone in ipairs(LYGAutoMod.Config.Zones) do
        if pos:WithinAABox(zone.min, zone.max) then
            wasInZone = true
            break
        end
    end
end)

local function DrawNotification(colorName, icon, title, subtitle1, subtitle2)
    draw.RoundedBox(6, 150, 5, 520, 70, COLOR_DARK_BG)
    draw.RoundedBoxEx(6, 150, 5, 6, 70, EPLIB.Colors.Get(colorName), true, false, true, false)
    EPLIB.UI.drawRoundedMaterial(165, 15, 50, 50, 6, EPLIB.Materials.Get("line_patern"), EPLIB.Colors.Get(colorName), 100, 100)

    surface.SetDrawColor(COLOR_TEXT)
    surface.SetMaterial(EPLIB.Materials.Get(icon))
    surface.DrawTexturedRect(174, 24, 32, 32)

    draw.SimpleText(title, EPLIB.Fonts.Get(7), 225, 16, COLOR_TEXT, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    draw.SimpleText(subtitle1, EPLIB.Fonts.Get(5), 225, 36, COLOR_TEXT, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    draw.SimpleText(subtitle2, EPLIB.Fonts.Get(5), 225, 50, COLOR_TEXT, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
end

local cssContentChecked = false
local cssContentAvailable = false

local function CheckCSSContent()
    local testModel = "models/weapons/w_rif_ak47.mdl"
    cssContentAvailable = util.IsValidModel(testModel)
    cssContentChecked = true
end

hook.Add("HUDPaint", "LYGAutoMod:DrawAdvert", function()
    if not cssContentChecked then
        CheckCSSContent()
    end

    if wasInZone then
        DrawNotification(
            "lygautomod_red", "home",
            "Risque de sanction !",
            "Vous n'avez pas le droit de vous installer / braquer dans cette zone",
            "Uniquement les métiers en orange peuvent s'y installer (businessman, meth...)"
        )
        return
    end

    if GetGlobalBool("LYGGenCAP") then 
        DrawNotification(
            "lygautomod_blue", "warning",
            "Une CAP est en cours !",
            "Les gendarmes peuvent rentrer dans votre maison",
            "Sans votre accord !"
        )
        return
    end

    local ply = LocalPlayer()
    local weapon = ply:GetActiveWeapon()
    if IsValid(weapon) and weapon:GetClass() == "weapon_physgun" then
        DrawNotification(
            "lygautomod_orange", "key",
            "Pour un meilleur RP !",
            "Merci de ne pas vous balader avec le physgun/gravitygun",
            "Merci de prendre les clés si vous ne construisez pas."
        )
        return
    end

    -- if not cssContentAvailable then
    --     DrawNotification(
    --         "lygautomod_yellow", "arrow",
    --         "Contenu CSS manquant !",
    --         "Appuyez sur F4 => Commandes puis css",
    --         "Téléchargez les CSS pour éviter les erreurs !"
    --     )
    --     return 
    -- end
end)
