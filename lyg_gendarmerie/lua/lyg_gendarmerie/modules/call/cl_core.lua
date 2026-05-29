--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_gendarmerie/lua/lyg_gendarmerie/modules/call/cl_core.lua
	trace: addons/lyg_gendarmerie/lua/autorun/loader_ep_lyg_gen.lua:6: in function 'ClientFile'
	addons/lyg_gendarmerie/lua/autorun/loader_ep_lyg_gen.lua:57: in main chunk
]]

LYGGMEP = LYGGMEP or {}
LYGGMEP.activeCalls = LYGGMEP.activeCalls or {}
local activeCalls = LYGGMEP.activeCalls

local CALL_COLORS = {
    Color(220, 60, 60),
    Color(255, 153, 0),
    Color(60, 160, 255),
    Color(80, 220, 120),
    Color(180, 90, 255),
    Color(255, 80, 180),
}

local function GetCallColor(id)
    local hash = 0

    for i = 1, #id do
        hash = hash + string.byte(id, i)
    end

    return CALL_COLORS[(hash % #CALL_COLORS) + 1]
end

-- Layout
local HUD_W    = ss(280)
local PAD      = ss(6)
local GAP      = ss(3)
local BANNER_H = ss(26)
local CARD_H   = ss(55)
local STRIPE_W = ss(3)

-- Palette
local BG_MAIN   = Color(13, 13, 13, 200)
local BG_CARD   = Color(25, 25, 28, 220)
local ACCENT    = Color(255, 153, 0)
local COL_TIMER = Color(220, 60, 60)
local TEXT_SEC  = Color(180, 180, 180)

-- Fonts
local FONT_BANNER = EPLIB.Fonts.Get(6.5, "Gotham Bold", true)
local FONT_CALLER = EPLIB.Fonts.Get(5.5, "Gotham Bold", true)
local FONT_MSG    = EPLIB.Fonts.Get(4.5, "Gotham Bold", true)
local FONT_INFO   = EPLIB.Fonts.Get(5, "Gotham Bold", true)
local FONT_MARKER = EPLIB.Fonts.Get(5, "Gotham Bold", true)

local function unitsToMeters(u) return u / 52.4934 end

net.Receive("LYGGM:Call112", function()
    local id     = net.ReadString()
    local caller = net.ReadString()
    local msg    = net.ReadString()
    local pos    = net.ReadVector()
    local srvNow = net.ReadFloat()

activeCalls[#activeCalls + 1] = {
    id = id,
    caller = caller,
    msg = msg,
    pos = pos,
    srvNow = srvNow,
    color = GetCallColor(id)
}
end)

local function txt(s, max)
    if not s then return "" end
    if #s <= max then return s end
    return string.sub(s, 1, max - 1) .. "…"
end

local function IsGendarmeSafe(p)
    return IsValid(p) and p:IsPlayer() and DarkRP and p.isCP and p:isCP()
end

local function computeCallsHeight()
    local h = BANNER_H + GAP
    local count = 0
    for i = 1, #activeCalls do
        local call = activeCalls[i]
        if (call.srvNow + 180) > CurTime() then
            h = h + CARD_H + GAP
            count = count + 1
        end
    end
    if count == 0 then h = BANNER_H end
    return h
end

hook.Add("InitPostEntity", "LYGGMEP:HookCallsSpawn", function()
    if not EPHUD then return end

    local originalSpawn = EPHUD.SpawnComponents
    function EPHUD:SpawnComponents()
        originalSpawn(self)

        self:AddComponent("Interventions 112", 1620, 420, 290, 200, nil, true, true, function(s, w, h)
            local lp = LocalPlayer()
            if not IsGendarmeSafe(lp) then return end
            if not LYGGMEP.hudVisible then return end

            if EPHUD and IsValid(EPHUD.editPanel) then
                draw.RoundedBox(4, 0, 0, w, h, Color(13, 13, 13, 220))
                surface.SetDrawColor(220, 60, 60)
                surface.DrawRect(0, h - 2, w, 2)
                draw.SimpleText("Interventions 112", EPLIB.Fonts.Get(5, "Gotham Bold", true), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
                return
            end

            local oy = 0

            -- Banner
            draw.RoundedBox(6, 0, oy, HUD_W, BANNER_H, BG_MAIN)
            surface.SetDrawColor(COL_TIMER)
            surface.DrawRect(0, oy + BANNER_H - 2, HUD_W, 2)

            if EPLIB and EPLIB.Materials then
                surface.SetDrawColor(255, 255, 255)
                surface.SetMaterial(EPLIB.Materials.Get("chat"))
                surface.DrawTexturedRect(PAD, oy + (BANNER_H - ss(16)) / 2, ss(16), ss(16))
            end

            draw.SimpleText("Interventions", FONT_BANNER, PAD + ss(20), oy + BANNER_H / 2, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            draw.SimpleText(#activeCalls, FONT_INFO, HUD_W - PAD, oy + BANNER_H / 2, TEXT_SEC, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)

            oy = oy + BANNER_H + GAP

            -- Call cards
            local lpPos = lp:GetPos()
            for i = #activeCalls, 1, -1 do
                local call = activeCalls[i]
                local timeLeft = math.floor((call.srvNow + 180) - CurTime())
                local callColor = call.color or COL_TIMER
                
                if timeLeft <= 0 then
                    table.remove(activeCalls, i)
                else
                    local distM = math.max(0, math.floor(unitsToMeters(lpPos:Distance(call.pos))))

                    draw.RoundedBox(6, 0, oy, HUD_W, CARD_H, BG_CARD)
                    draw.RoundedBoxEx(6, 0, oy, STRIPE_W, CARD_H, COL_TIMER, true, false, true, false)

                    draw.RoundedBoxEx(6, 0, oy, STRIPE_W, CARD_H, callColor, true, false, true, false)
                    draw.SimpleText(timeLeft .. "s", FONT_INFO, HUD_W - PAD, oy + PAD - 1, callColor, TEXT_ALIGN_RIGHT, TEXT_ALIGN_TOP)
                    draw.SimpleText(txt(call.msg, 30), FONT_MSG, STRIPE_W + PAD, oy + PAD + ss(12), TEXT_SEC, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
                    draw.SimpleText(distM .. " m", FONT_INFO, HUD_W - PAD, oy + PAD + ss(12), ACCENT, TEXT_ALIGN_RIGHT, TEXT_ALIGN_TOP)

                    oy = oy + CARD_H + GAP
                end
            end

            local needed = computeCallsHeight()
            if math.abs(h - needed) > 2 then
                s:SetTall(needed)
            end
        end)
    end
end)

hook.Add("HUDPaint", "LYGGMEP_CallsMarkers", function()
    local lp = LocalPlayer()
    if not IsGendarmeSafe(lp) then return end
    if #activeCalls == 0 then return end

    local scrW, scrH = ScrW(), ScrH()
    local eyePos = EyePos()
    local eyeAng = EyeAngles()
    local forward = eyeAng:Forward()
    local margin = ss(32)
    local markerW, markerH = ss(52), ss(16)

    for i = #activeCalls, 1, -1 do
        local call = activeCalls[i]

        if (call.srvNow + 180) <= CurTime() then
            table.remove(activeCalls, i)
        else
            local callColor = call.color or COL_TIMER

            local pos3d = call.pos + Vector(0, 0, 40)
            local vecTo = pos3d - eyePos
            local distM = math.max(0, math.floor(unitsToMeters(vecTo:Length())))
            local dot = forward:Dot(vecTo:GetNormalized())

            local sc = pos3d:ToScreen()
            local sx, sy = sc.x, sc.y

            if dot < 0 then
                sx = scrW - sx
                sy = scrH - sy
            end

            sx = math.Clamp(sx, margin, scrW - margin)
            sy = math.Clamp(sy, margin, scrH - margin)

            draw.RoundedBox(4, sx - markerW / 2, sy + ss(10), markerW, markerH, Color(13, 13, 13, 220))
            draw.RoundedBoxEx(4, sx - markerW / 2, sy + ss(10), 3, markerH, callColor, true, false, true, false)

            surface.SetDrawColor(callColor)
            surface.DrawRect(sx - ss(1), sy - ss(6), ss(2), ss(12))
            surface.DrawRect(sx - ss(6), sy - ss(1), ss(12), ss(2))

            draw.SimpleText(distM .. "m", FONT_MARKER, sx + 2, sy + ss(10) + markerH / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
    end
end)