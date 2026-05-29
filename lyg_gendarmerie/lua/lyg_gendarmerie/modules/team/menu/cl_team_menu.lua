--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_gendarmerie/lua/lyg_gendarmerie/modules/team/menu/cl_team_menu.lua
	trace: addons/lyg_gendarmerie/lua/autorun/loader_ep_lyg_gen.lua:6: in function 'ClientFile'
	addons/lyg_gendarmerie/lua/autorun/loader_ep_lyg_gen.lua:53: in main chunk
]]



local function IsGendarme(ply)
    if not IsValid(ply) or not ply:IsPlayer() then return false end
    if DarkRP and ply.isCP then return ply:isCP() end
    return false
end

local TEAM_COUNT = 8
local TEAM_COLORS = {
    [1] = Color(33,150,243),
    [2] = Color(76,175,80),
    [3] = Color(255,193,7),
    [4] = Color(244,67,54),
    [5] = Color(156,39,176),
    [6] = Color(121,85,72),
    [7] = Color(34,170,46),
    [8] = Color(255,0,255),
}

local TeamName = {
    [1] = "Patrouille Alpha",
    [2] = "Patrouille Bravo",
    [3] = "Patrouille Charlie",
    [4] = "Patrouille Delta",
    [5] = "Patrouille Echo",
    [6] = "Intervention N°1",
    [7] = "Intervention N°2",
    [8] = "Intervention N°3",
}

local LEFT_W       = ss(420)
local TEAM_BOX_H   = ss(300)
local GRID_SPACE   = ss(12)

local dragTag       = "lyg_patrol_drag"
local draggingCount = 0
local refreshEvery  = 2.0

local function AssignTeam(ply, teamId)
    net.Start("LYGGMEP:SetTeam")
    net.WriteEntity(ply)
    net.WriteUInt(teamId, 4)
    net.SendToServer()
end

LYGGMEP = LYGGMEP or {}
LYGGMEP.PatrolFrame = LYGGMEP.PatrolFrame or nil

local function OpenPatrolFrame()
    if not (IsValid(LocalPlayer()) and LocalPlayer():IsPlayer() and LocalPlayer():isCP()) then return end

    if IsValid(LYGGMEP.PatrolFrame) then
        LYGGMEP.PatrolFrame:Remove()
        return
    end

    LYGGMEP.PatrolFrame = vgui.Create("LYG:Panel")
    LYGGMEP.PatrolFrame:SetHeader("Gestion des patrouilles")
    LYGGMEP.PatrolFrame:SetFrameSize(ss(1300), ss(700))
    LYGGMEP.PatrolFrame:Center()
    LYGGMEP.PatrolFrame:MakePopup()

    local root = vgui.Create("DPanel", LYGGMEP.PatrolFrame)
    root:Dock(FILL)
    root:DockMargin(ss(16), ss(16), ss(16), ss(16))
    root.Paint = nil

    local left = vgui.Create("DPanel", root)
    left:SetWide(LEFT_W)
    left:Dock(LEFT)
    left:DockMargin(0, 0, ss(12), 0)
    left.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, Color(43,43,43))
        EPLIB.UI.drawRoundedMaterial(0, ss(80), w, h - ss(80), 6, EPLIB.Materials.Get("line_big_patern"), Color(71,71,71), h, h)
        draw.RoundedBox(6, 0, 0, ss(80), ss(70), EPLIB.Colors.Get("orange"))
        draw.RoundedBoxEx(6, ss(4), 0, w-ss(4), ss(70), Color(63,63,63),false,true,false,true)
    
        draw.RoundedBox(6, ss(15), ss(10), ss(50), ss(50), Color(43,43,43))
        surface.SetDrawColor(255, 255, 255)
        surface.SetMaterial(EPLIB.Materials.Get("peoples"))
        surface.DrawTexturedRect(ss(18), ss(12), ss(45), ss(45))

    end

    local lt = vgui.Create("DLabel", left)
    lt:Dock(TOP)
    lt:DockMargin(ss(80), ss(8), ss(14), ss(8))
    lt:SetFont(EPLIB.Fonts.Get(12, "Gotham Bold", true))
    lt:SetText("Gendarmes")
    lt:SetTextColor(color_white)
    lt:SetTall(ss(32))

    local lt2 = vgui.Create("DLabel", left)
    lt2:Dock(TOP)
    lt2:DockMargin(ss(80), ss(-12), ss(5), ss(8))
    lt2:SetFont(EPLIB.Fonts.Get(7, "Gotham Bold", true))
    lt2:SetText("Gendarmes qui n'ont pas de patrouille")
    lt2:SetTextColor(Color(210,210,210,142))
    lt2:SetTall(ss(36))

    local pool = vgui.Create("DScrollPanel", left)
    pool:Dock(FILL)
    pool:DockMargin(ss(12), ss(15), ss(12), ss(12))
    pool:GetVBar():SetWide(ss(6))

    -- Colonne droite (grille responsive 2 colonnes)
    local right = vgui.Create("DPanel", root)
    right:Dock(FILL)
    right.Paint = function(self, w, h)
        surface.SetDrawColor(28,28,30,255)
        surface.DrawRect(0,0,w,h)
    end

    local gridWrap = vgui.Create("DScrollPanel", right)
    gridWrap:Dock(FILL)
    gridWrap:DockMargin(ss(4), ss(4), ss(4), ss(4))
    gridWrap:GetVBar():SetWide(0)
    local vbar = gridWrap:GetVBar()
    vbar:SetWide(0)
    vbar.Paint = function() end
    vbar.btnUp.Paint = function() end
    vbar.btnDown.Paint = function() end
    vbar.btnGrip.Paint = function() end

    local grid = vgui.Create("DGrid", gridWrap)
    grid:Dock(TOP)
    grid:SetCols(2)

    local teamLists = {}
    local teamCells = {}

    local function MakeTeamCell(i)
        local pnl = vgui.Create("DPanel", grid)
        pnl:SetSize(ss(400), TEAM_BOX_H)
        pnl.Paint = function(self, w, h)
            local c = TEAM_COLORS[i] or color_white
            surface.SetDrawColor(c.r, c.g, c.b, 28)
            surface.DrawRect(0,0,w,h)
            surface.SetDrawColor(c.r, c.g, c.b, 200)
            surface.DrawOutlinedRect(0,0,w,h,2)
        end

        local title = vgui.Create("DLabel", pnl)
        title:Dock(TOP)
        title:DockMargin(ss(10), ss(10), ss(10), ss(6))
        title:SetFont(EPLIB.Fonts.Get(12, "Gotham Bold", true))
        title:SetText(TeamName[i] or ("Équipe "..i))
        title:SetTextColor(color_white)
        title:SetTall(ss(30))

        local list = vgui.Create("DScrollPanel", pnl)
        list:Dock(FILL)
        list:DockMargin(ss(10), 0, ss(10), ss(10))
        list:GetVBar():SetWide(ss(6))

        list:Receiver(dragTag, function(self, panels, dropped)
            if not dropped then return end
            for _, p in ipairs(panels) do
                if IsValid(p) and IsValid(p._ply) and IsValid(p._ply) then
                    AssignTeam(p._ply, i)
                    p:SetParent(self:GetCanvas())
                    if p._SetTeamText then p:_SetTeamText(i) end
                    self:GetCanvas():InvalidateLayout(true)
                else
                    if IsValid(p) then
                        p:Remove()
                    end
                end
            end
        end)

        teamCells[i] = pnl
        teamLists[i] = list
        grid:AddItem(pnl)
    end

    for i = 1, TEAM_COUNT do
        MakeTeamCell(i)
    end

    local function ResizeTeamGrid()
        if not IsValid(gridWrap) or not IsValid(grid) then return end
        local avail = gridWrap:GetWide()
        if avail <= 0 then return end
        local space = GRID_SPACE
        local colW = math.floor((avail - space) / 2)
        local rowH = TEAM_BOX_H
        grid:SetColWide(colW + space)
        grid:SetRowHeight(rowH + space)
        for i = 1, TEAM_COUNT do
            local pnl = teamCells[i]
            if IsValid(pnl) then pnl:SetSize(colW, rowH) end
        end
        grid:InvalidateLayout(true)
    end

    gridWrap.OnSizeChanged = function() ResizeTeamGrid() end
    right.OnSizeChanged    = function() ResizeTeamGrid() end
    timer.Simple(0, ResizeTeamGrid)

    local function MakePlayerItem(parent, ply)
        local btn = vgui.Create("DButton", parent)
        btn:Dock(TOP)
        btn:DockMargin(0, 0, 0, ss(6))
        btn:SetTall(ss(44))
        btn:SetText("")
        btn._ply = ply
        btn:Droppable(dragTag)

        local av = vgui.Create("AvatarImage", btn)
        av:SetSize(ss(36), ss(36))
        av:SetPlayer(ply, 64)
        av:SetPos(ss(8), ss(4))

        local name = vgui.Create("DLabel", btn)
        name:SetPos(ss(48), ss(6))
        name:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true))
        name:SetTextColor(color_white)
        name:SetText(ply:Nick())
        name:SizeToContents()

        local sub = vgui.Create("DLabel", btn)
        sub:SetPos(ss(48), ss(22))
        sub:SetFont(EPLIB.Fonts.Get(5, "Gotham Bold", true))
        sub:SetTextColor(Color(210,210,210))
        local teamNW = (ply.GetEPLibNWVar and ply:GetEPLibNWVar("LYGGMEP:Team", 0)) or 0
        sub:SetText(team.GetName(ply:Team()) or "Non assigné")
        sub:SizeToContents()
        btn._sub = sub

        btn.Paint = function(self, w, h)
            draw.RoundedBox(6, 0, 0, ss(10), h, EPLIB.Colors.Get("orange"))
            draw.RoundedBox(2, ss(4), 0, w-ss(4), h, Color(43,43,43))
            if self:IsHovered() then
                draw.RoundedBox(2, ss(4), 0, w-ss(4), h, Color(48,48,48))
            end
        end

        function btn:OnMousePressed(mc)
            if mc == MOUSE_LEFT then
                draggingCount = draggingCount + 1
                self:DragMousePress(mc)
            end
        end
        function btn:OnMouseReleased(mc)
            if mc == MOUSE_LEFT then
                self:DragMouseRelease(mc)
                timer.Simple(0, function()
                    draggingCount = math.max(0, draggingCount - 1)
                end)
            end
        end

        function btn:_SetTeamText(teamId)
            if not IsValid(self._sub) then return end
            self._sub:SetText(team.GetName(ply:Team()) or "Non assigné")
            self._sub:SizeToContents()
        end

        return btn
    end

    pool:Receiver(dragTag, function(self, panels, dropped)
        if not dropped then return end
        for _, p in ipairs(panels) do
            if IsValid(p) and IsValid(p._ply) then
                AssignTeam(p._ply, 0)
                p:SetParent(self:GetCanvas())
                if p._SetTeamText then p:_SetTeamText(0) end
                self:GetCanvas():InvalidateLayout(true)
            end
        end
    end)

    local function Rebuild()
        if draggingCount > 0 then return end
        pool:Clear()
        for i = 1, TEAM_COUNT do
            if IsValid(teamLists[i]) then teamLists[i]:Clear() end
        end
        for _, ply in ipairs(player.GetAll()) do
            if IsGendarme(ply) then
                local teamNW = (ply.GetEPLibNWVar and ply:GetEPLibNWVar("LYGGMEP:Team", 0)) or 0
                local parent = (teamNW >= 1 and teamNW <= TEAM_COUNT) and teamLists[teamNW]:GetCanvas() or pool:GetCanvas()
                local it = MakePlayerItem(parent, ply)
                it:_SetTeamText(teamNW)
            end
        end
        ResizeTeamGrid()
    end

    timer.Create("lyg_patrol_fixed_refresh", refreshEvery, 0, function()
        if not IsValid(LYGGMEP.PatrolFrame) then
            timer.Remove("lyg_patrol_fixed_refresh")
            return
        end
        Rebuild()
    end)

    Rebuild()
end

concommand.Add("lyg_gm_openPatrouille", OpenPatrolFrame)

-- OpenPatrolFrame()



local function IsGendarme(ply)
    return IsValid(ply) and ply:IsPlayer() and DarkRP and ply.isCP and ply:isCP()
end

local TEAM_COLORS = TEAM_COLORS or {
    [0] = Color(200,200,200),
    [1] = Color(33,150,243),
    [2] = Color(76,175,80),
    [3] = Color(255,193,7),
    [4] = Color(244,67,54),
    [5] = Color(156,39,176),
    [6] = Color(121,85,72),
}

local function GetTeam(ply)
    return (ply.GetEPLibNWVar and ply:GetEPLibNWVar("LYGGMEP:Team", 0)) or ply:GetNWInt("LYGGMEP:Team", 0)
end

local mapMat = Material("materials/lyg_complexe/rp_rockford_v2b.png")
local mapMin = Vector(-15205, -15215, 0)
local mapMax = Vector( 14600,  15215, 0)
local mapSize = mapMax - mapMin 
local MAP_ASPECT = math.max(0.0001, (mapMax.x - mapMin.x) / math.max(1, (mapMax.y - mapMin.y))) -- largeur/hauteur monde

local DOT_SIZE   = ss and ss(8) or 8
local PAD        = ss and ss(12) or 12
local BORDER_R   = ss and ss(6) or 10
local REFRESH_S  = 0.5
local LBL_FONT   = EPLIB and EPLIB.Fonts.Get(7, "Gotham Bold", true) or "DermaLarge"

local cache = { players = {}, nextAt = 0 }
local function RefreshGendarmes()
    local t = {}
    for _, p in ipairs(player.GetAll()) do
        if IsGendarme(p) and p:Alive() then
            t[#t+1] = p
        end
    end
    cache.players = t
    cache.nextAt  = CurTime() + REFRESH_S
end

local function ComputeMapRect(w, h)
    local innerW, innerH = w - PAD*2, h - PAD*2
    if innerW <= 0 or innerH <= 0 then
        return { x = PAD, y = PAD, w = 0, h = 0 }
    end

    local texAspect = MAP_ASPECT 
    local drawW, drawH

    if innerW / innerH > texAspect then
        drawH = innerH
        drawW = innerH * texAspect
    else
        drawW = innerW
        drawH = innerW / texAspect
    end

    local x = (w - drawW) * 0.5
    local y = (h - drawH) * 0.5
    return { x = x, y = y, w = drawW, h = drawH }
end

local function WorldToRect(pos, rect)
    local nx = (pos.x - mapMin.x) / math.max(1e-6, mapSize.x)
    local ny = (pos.y - mapMin.y) / math.max(1e-6, mapSize.y)

    nx = math.Clamp(nx, 0, 1)
    ny = math.Clamp(ny, 0, 1)

    local x = rect.x + nx * rect.w
    local y = rect.y + (1 - ny) * rect.h
    return x, y
end

local function DrawDot(x, y, col, size)
    surface.SetDrawColor(col or color_white)
    surface.DrawRect(x - size/2, y - size/2, size, size)
end

local function DrawCallIcon(x, y, col, size)
    draw.RoundedBox(size/2, x - size/2, y - size/2, size, size, col)
    draw.RoundedBox(size/2 - 2, x - size/2 + 2, y - size/2 + 2, size - 4, size - 4, Color(30, 30, 32, 200))
    draw.SimpleText("!", EPLIB.Fonts.Get(6, "Gotham Bold", true), x, y, col, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
end

local CALL_COLORS = {
    [1] = Color(0, 150, 136, 255),
    [2] = Color(33, 150, 243, 255),
    [3] = Color(255, 193, 7, 255),
    [4] = Color(244, 67, 54, 255),
    [5] = Color(156, 39, 176, 255),
    [6] = Color(121, 85, 72, 255),
    [7] = Color(255, 255, 255, 255),
    [8] = Color(255, 120, 60, 255),
    [9] = Color(255, 255, 255, 255),
}

-- === FRAME UI ===
LYGGMEP = LYGGMEP or {}
LYGGMEP.MapFrame = LYGGMEP.MapFrame or nil

local function OpenPatrolLiveMap()
    if IsValid(LYGGMEP.MapFrame) then
        LYGGMEP.MapFrame:Remove()
        return
    end

    if not IsGendarme(LocalPlayer()) then
        return
    end

    RefreshGendarmes()

    local frame = vgui.Create("LYG:Panel")
    LYGGMEP.MapFrame = frame
    frame:SetHeader("Carte en direct — Patrouille")
    frame:SetFrameSize(ss and ss(1300) or 1500, ss and ss(700) or 900)
    frame:Center()
    frame:MakePopup()

    local root = vgui.Create("DPanel", frame)
    root:Dock(FILL)
    root:DockMargin(PAD, PAD, PAD, PAD)
    root.Paint = nil

    local banner = vgui.Create("DPanel", root)
    banner:Dock(TOP)
    banner:SetTall(ss and ss(44) or 44)
    banner:DockMargin(0, 0, 0, PAD)
    banner.Paint = function(self, w, h)
        draw.RoundedBox(BORDER_R, 0, ss(5), w, h, EPLIB and EPLIB.Colors.Get("orange") or Color(255,140,0))
        draw.SimpleText("Patrouille de gendarmes", LBL_FONT, w/2, h/2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end

    local mapPanel = vgui.Create("DPanel", root)
    mapPanel:Dock(FILL)
    mapPanel.Paint = function(self, w, h)
        if CurTime() >= cache.nextAt then RefreshGendarmes() end

        local rect = ComputeMapRect(w, h)

        surface.SetMaterial(mapMat)
        surface.SetDrawColor(255,255,255,255)
        surface.DrawTexturedRectUV(rect.x, rect.y, rect.w, rect.h, 0, 0, 1, 1)

        surface.SetDrawColor(255,255,255,20)
        surface.DrawOutlinedRect(rect.x, rect.y, rect.w, rect.h, 2)

        local size = DOT_SIZE
        for i = 1, #cache.players do
            local p = cache.players[i]
            if IsValid(p) then
                local x, y = WorldToRect(p:GetPos(), rect)
                local t = math.Clamp(GetTeam(p) or 0, 0, 6)
                local col = TEAM_COLORS[t] or TEAM_COLORS[0]
                DrawDot(x, y, col, size)
            end
        end

        -- Draw call 112 markers
        local calls = LYGGMEP.activeCalls or {}
        for i, call in ipairs(calls) do
            if call.pos and (call.srvNow + 180) > CurTime() then
                local x, y = WorldToRect(call.pos, rect)
                local col = CALL_COLORS[i] or Color(244, 67, 54, 255)
                DrawCallIcon(x, y, col, ss(20))
            end
        end
    end
end

concommand.Add("lyg_gm_openPatrolMap", OpenPatrolLiveMap)

