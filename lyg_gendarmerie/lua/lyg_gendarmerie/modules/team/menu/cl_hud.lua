--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_gendarmerie/lua/lyg_gendarmerie/modules/team/menu/cl_hud.lua
	trace: addons/lyg_gendarmerie/lua/autorun/loader_ep_lyg_gen.lua:6: in function 'ClientFile'
	addons/lyg_gendarmerie/lua/autorun/loader_ep_lyg_gen.lua:52: in main chunk
]]


LYGGMEP = LYGGMEP or {}

-- ═══════════════════════════════════════════════════════════
-- Team HUD: Patrol list (DFrame EPHUD component)
-- ═══════════════════════════════════════════════════════════

local TEAM_COUNT = 8
local TEAM_COLORS = {
    [1] = Color(33, 150, 243),
    [2] = Color(76, 175, 80),
    [3] = Color(255, 193, 7),
    [4] = Color(244, 67, 54),
    [5] = Color(156, 39, 176),
    [6] = Color(121, 85, 72),
    [7] = Color(34, 170, 46),
    [8] = Color(255, 0, 255),
}

local TeamName = {
    [1] = "Alpha",
    [2] = "Bravo",
    [3] = "Charlie",
    [4] = "Delta",
    [5] = "Echo",
    [6] = "Inter. 1",
    [7] = "Inter. 2",
    [8] = "Inter. 3",
}

local function getTeam(ply)
    return (ply.GetEPLibNWVar and ply:GetEPLibNWVar("LYGGMEP:Team", 0)) or ply:GetNWInt("LYGGMEP:Team", 0)
end

local function IsGendarmeSafe(p)
    return IsValid(p) and p:IsPlayer() and DarkRP and p.isCP and p:isCP()
end

-- Sizing (in ss units, rendered inside Paint)
local HUD_W     = ss(280)
local PAD       = ss(6)
local GAP       = ss(3)
local BANNER_H  = ss(26)
local ROW_H     = ss(15)
local HEAD_H    = ss(18)
local STRIPE_W  = ss(3)
local MAX_NAMES = 5

-- Palette
local BG_MAIN    = Color(13, 13, 13, 200)
local BG_CARD    = Color(25, 25, 28, 220)
local BG_ROW_ALT = Color(255, 255, 255, 8)
local ACCENT     = Color(255, 153, 0)
local TEXT_SEC   = Color(180, 180, 180)
local TEXT_DIM   = Color(120, 120, 120)

-- Fonts
local FONT_BANNER = EPLIB.Fonts.Get(6.5, "Gotham Bold", true)
local FONT_TITLE  = EPLIB.Fonts.Get(5.5, "Gotham Bold", true)
local FONT_COUNT  = EPLIB.Fonts.Get(5, "Gotham Bold", true)
local FONT_NAME   = EPLIB.Fonts.Get(5, "Gotham Bold", true)
local FONT_NAME_2   = EPLIB.Fonts.Get(4.5, "Gotham Bold", true)

-- Cache
local teamCache = {}
local nextCache = 0

local function rebuildCache()
    teamCache = {}
    for i = 1, TEAM_COUNT do teamCache[i] = {} end

    for _, ply in ipairs(player.GetAll()) do
        if IsGendarmeSafe(ply) and ply:Alive() then
            local t = getTeam(ply)
            if t >= 1 and t <= TEAM_COUNT then
                teamCache[t][#teamCache[t] + 1] = ply
            end
        end
    end

    for i = 1, TEAM_COUNT do
        table.sort(teamCache[i], function(a, b) return a:Nick() < b:Nick() end)
    end
    nextCache = CurTime() + 2
end

LYGGMEP.hudVisible = true
rebuildCache()

local function txt(s, max)
    if not s then return "" end
    if #s <= max then return s end
    return string.sub(s, 1, max - 1) .. "…"
end

-- Compute total height needed for current teams
local function computeTotalHeight()
    local h = BANNER_H + GAP
    for i = 1, TEAM_COUNT do
        local members = teamCache[i]
        if members and #members > 0 then
            local shown = math.min(#members, MAX_NAMES)
            local extra = (#members > MAX_NAMES) and ROW_H or 0
            h = h + HEAD_H + (shown * ROW_H) + extra + PAD + GAP
        end
    end
    return h
end

-- Hook into EPHUD:SpawnComponents (same pattern as all other HUD components)
hook.Add("InitPostEntity", "LYGGMEP:HookPatrolSpawn", function()
    if not EPHUD then return end

    local originalSpawn = EPHUD.SpawnComponents
    function EPHUD:SpawnComponents()
        originalSpawn(self)

        self:AddComponent("Patrouilles GM", 1620, 16, 290, 400, nil, true, true, function(s, w, h)
            local lp = LocalPlayer()
            if not IsGendarmeSafe(lp) then return end
            if not LYGGMEP.hudVisible then return end

            -- Edit mode: show placeholder
            if EPHUD and IsValid(EPHUD.editPanel) then
                draw.RoundedBox(4, 0, 0, w, h, Color(13, 13, 13, 220))
                surface.SetDrawColor(255, 153, 0)
                surface.DrawRect(0, h - 2, w, 2)
                draw.SimpleText("Patrouilles GM", EPLIB.Fonts.Get(6, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
                return
            end

            -- Refresh cache
            if CurTime() >= nextCache then rebuildCache() end

            local lpTeam = math.Clamp(getTeam(lp) or 0, 0, TEAM_COUNT)
            local oy = 0

            -- Banner
            draw.RoundedBox(6, 0, oy, HUD_W, BANNER_H, BG_MAIN)
            surface.SetDrawColor(ACCENT)
            surface.DrawRect(0, oy + BANNER_H - 2, HUD_W, 2)

            if EPLIB and EPLIB.Materials then
                surface.SetDrawColor(255, 255, 255)
                surface.SetMaterial(EPLIB.Materials.Get("peoples"))
                surface.DrawTexturedRect(PAD, oy + (BANNER_H - ss(16)) / 2, ss(16), ss(16))
            end

            draw.SimpleText("Patrouilles", FONT_BANNER, PAD + ss(20), oy + BANNER_H / 2, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            oy = oy + BANNER_H + GAP

            -- Team cards
            for i = 1, TEAM_COUNT do
                local members = teamCache[i]
                if not members or #members == 0 then continue end

                local col = TEAM_COLORS[i] or color_white
                local shown = math.min(#members, MAX_NAMES)
                local extra = (#members > MAX_NAMES) and ROW_H or 0
                local cardH = HEAD_H + (shown * ROW_H) + extra + PAD

                draw.RoundedBox(6, 0, oy, HUD_W, cardH, BG_CARD)
                draw.RoundedBoxEx(6, 0, oy, STRIPE_W, cardH, col, true, false, true, false)

                draw.SimpleText(TeamName[i] or ("Éq. " .. i), FONT_TITLE, STRIPE_W + PAD, oy + PAD, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
                draw.SimpleText(#members, FONT_COUNT, HUD_W - PAD, oy + PAD, TEXT_SEC, TEXT_ALIGN_RIGHT, TEXT_ALIGN_TOP)

                local cy = oy + HEAD_H
                local count = 0
                for _, ply in ipairs(members) do
                    if not IsValid(ply) then continue end
                    if count >= MAX_NAMES then
                        draw.SimpleText("+" .. (#members - MAX_NAMES) .. " autres", FONT_NAME, STRIPE_W + PAD, cy + 1, TEXT_DIM)
                        break
                    end

                    draw.SimpleText(txt(ply:Nick(), 30), FONT_NAME_2, STRIPE_W + PAD, cy + 1, (lpTeam == i) and color_white or TEXT_SEC)
                    cy = cy + ROW_H
                    count = count + 1
                end

                oy = oy + cardH + GAP
            end

            -- Resize frame to fit content
            local needed = computeTotalHeight()
            if math.abs(h - needed) > 2 then
                s:SetTall(needed)
            end

            -- Export bottom Y for calls HUD positioning
            local sx, sy = s:GetPos()
            LYGGMEP.TeamHudFullSize = sy + needed
        end)
    end
end)
