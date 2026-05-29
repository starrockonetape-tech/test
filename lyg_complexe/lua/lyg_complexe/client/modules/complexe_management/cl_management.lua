--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/lyg_complexe/client/modules/complexe_management/cl_management.lua
	trace: addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:7: in function 'ClientFile'
	addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:63: in main chunk
]]

local customizeFrame = nil
local logoEditorFrame = nil

-- ═══════════════════════════════════════════════════════════
-- Logo palette (index 0 = empty/transparent)
-- ═══════════════════════════════════════════════════════════
local LOGO_SIZE = 64
local LOGO_PALETTE = {
    [0] = Color(0, 0, 0, 0),        -- transparent (eraser)
    [1] = Color(255, 255, 255),      -- blanc
    [2] = Color(30, 30, 30),         -- noir
    [3] = Color(220, 40, 40),        -- rouge
    [4] = Color(40, 140, 220),       -- bleu
    [5] = Color(72, 223, 147),       -- vert
    [6] = Color(255, 200, 0),        -- jaune
    [7] = Color(140, 0, 255),        -- violet
    [8] = Color(255, 130, 0),        -- orange
    [9] = Color(255, 70, 180),       -- rose
    [10] = Color(0, 200, 200),       -- cyan
    [11] = Color(100, 60, 30),       -- marron
    [12] = Color(80, 80, 80),        -- gris foncé
    [13] = Color(160, 160, 160),     -- gris clair
    [14] = Color(0, 80, 160),        -- bleu foncé
    [15] = Color(0, 120, 50),        -- vert foncé
    [16] = Color(120, 0, 0),         -- rouge foncé
}

-- Char encoding: 0='0', 1='1', ... 9='9', 10='a', 11='b', ... 16='g'
local function PixelToChar(idx)
    if idx < 10 then return string.char(48 + idx) end
    return string.char(87 + idx) -- 'a' = 97, so 97 - 10 = 87
end

local function CharToPixel(ch)
    local b = string.byte(ch)
    if b >= 48 and b <= 57 then return b - 48 end
    if b >= 97 and b <= 103 then return b - 87 end
    return 0
end

local function EncodeGrid(grid)
    local chars = {}
    for y = 1, LOGO_SIZE do
        for x = 1, LOGO_SIZE do
            chars[#chars + 1] = PixelToChar(grid[y][x] or 0)
        end
    end
    return table.concat(chars)
end

local function DecodeGrid(str)
    local grid = {}
    for y = 1, LOGO_SIZE do
        grid[y] = {}
        for x = 1, LOGO_SIZE do
            local i = (y - 1) * LOGO_SIZE + x
            grid[y][x] = CharToPixel(str:sub(i, i))
        end
    end
    return grid
end

-- Shared cache for logo render targets
LYGComplexe.LogoCache = LYGComplexe.LogoCache or {}

net.Receive("LYGComplexe:LogoUpdate", function()
    local ownerSid = net.ReadString()
    local logoData = net.ReadString()
    LYGComplexe.LogoCache[ownerSid] = {data = logoData, dirty = true}
end)

-- ═══════════════════════════════════════════════════════════
-- Logo Pixel Editor
-- ═══════════════════════════════════════════════════════════
-- Tool constants
local TOOL_PENCIL = 1
local TOOL_RECT = 2
local TOOL_FILL = 3
local TOOL_LINE = 4
local TOOL_CIRCLE = 5

local TOOLS = {
    {id = TOOL_PENCIL, name = "Crayon", icon = "pencil-sharp.png"},
    {id = TOOL_RECT, name = "Rectangle", icon = "square-sharp.png"},
    {id = TOOL_FILL, name = "Pot de peinture", icon = "color-fill-sharp.png"},
    {id = TOOL_LINE, name = "Ligne", icon = "remove-sharp.png"},
    {id = TOOL_CIRCLE, name = "Cercle", icon = "ellipse-outline.png"},
}

function LYGComplexe:OpenLogoEditor()
    if IsValid(logoEditorFrame) then logoEditorFrame:Remove() end

    local gridSize = LOGO_SIZE
    local cellSize = ss(10)
    local gridPx = cellSize * gridSize
    local paletteW = ss(40)
    local toolbarH = ss(44)
    local toolsH = ss(44)
    local padding = ss(15)
    local frameW = gridPx + paletteW + padding * 4
    local frameH = gridPx + toolbarH + toolsH + padding * 4 + ss(45)

    local frame = vgui.Create("LYG:Panel")
    logoEditorFrame = frame
    frame:SetHeader("Éditeur de Logo")
    frame:SetSize(frameW, frameH)
    frame:Center()

    -- Load existing data
    local existingData = nil
    if LYGComplexe.pData and LYGComplexe.pData.data and LYGComplexe.pData.data.logo then
        existingData = LYGComplexe.pData.data.logo
    end

    local grid = {}
    if existingData and #existingData == LOGO_SIZE * LOGO_SIZE then
        grid = DecodeGrid(existingData)
    else
        for y = 1, gridSize do
            grid[y] = {}
            for x = 1, gridSize do
                grid[y][x] = 0
            end
        end
    end

    -- Undo history
    local history = {}
    local maxHistory = 30

    local function SaveSnapshot()
        local snap = {}
        for y = 1, gridSize do
            snap[y] = {}
            for x = 1, gridSize do
                snap[y][x] = grid[y][x]
            end
        end
        table.insert(history, snap)
        if #history > maxHistory then table.remove(history, 1) end
    end

    local function Undo()
        if #history == 0 then return end
        local snap = table.remove(history)
        for y = 1, gridSize do
            for x = 1, gridSize do
                grid[y][x] = snap[y][x]
            end
        end
    end

    local selectedColor = 2
    local isErasing = false
    local isPainting = false
    local currentTool = TOOL_PENCIL

    -- Shape preview (for rect, line, circle)
    local dragStartX, dragStartY = nil, nil
    local previewCells = {}

    local function GetColorToPaint()
        return isErasing and 0 or selectedColor
    end

    -- ─── Flood fill (pot de peinture) ───
    local function FloodFill(sx, sy, newC)
        if sx < 1 or sx > gridSize or sy < 1 or sy > gridSize then return end
        local oldC = grid[sy][sx]
        if oldC == newC then return end
        local stack = {{sx, sy}}
        while #stack > 0 do
            local cell = table.remove(stack)
            local cx, cy = cell[1], cell[2]
            if cx >= 1 and cx <= gridSize and cy >= 1 and cy <= gridSize and grid[cy][cx] == oldC then
                grid[cy][cx] = newC
                stack[#stack + 1] = {cx + 1, cy}
                stack[#stack + 1] = {cx - 1, cy}
                stack[#stack + 1] = {cx, cy + 1}
                stack[#stack + 1] = {cx, cy - 1}
            end
        end
    end

    -- ─── Shape helpers ───
    local function GetRectCells(x1, y1, x2, y2)
        local cells = {}
        local minX, maxX = math.min(x1, x2), math.max(x1, x2)
        local minY, maxY = math.min(y1, y2), math.max(y1, y2)
        for y = minY, maxY do
            for x = minX, maxX do
                if x >= 1 and x <= gridSize and y >= 1 and y <= gridSize then
                    cells[#cells + 1] = {x, y}
                end
            end
        end
        return cells
    end

    local function GetLineCells(x1, y1, x2, y2)
        local cells = {}
        local dx = math.abs(x2 - x1)
        local dy = math.abs(y2 - y1)
        local sx = x1 < x2 and 1 or -1
        local sy = y1 < y2 and 1 or -1
        local err = dx - dy
        local cx, cy = x1, y1
        while true do
            if cx >= 1 and cx <= gridSize and cy >= 1 and cy <= gridSize then
                cells[#cells + 1] = {cx, cy}
            end
            if cx == x2 and cy == y2 then break end
            local e2 = 2 * err
            if e2 > -dy then err = err - dy; cx = cx + sx end
            if e2 < dx then err = err + dx; cy = cy + sy end
        end
        return cells
    end

    local function GetCircleCells(cx, cy, x2, y2)
        local cells = {}
        local rx = math.abs(x2 - cx)
        local ry = math.abs(y2 - cy)
        local r = math.max(rx, ry)
        if r == 0 then
            cells[#cells + 1] = {cx, cy}
            return cells
        end
        local seen = {}
        local steps = math.max(r * 8, 36)
        for i = 0, steps do
            local a = (i / steps) * math.pi * 2
            local px = math.floor(cx + math.cos(a) * r + 0.5)
            local py = math.floor(cy + math.sin(a) * r + 0.5)
            local key = px .. "," .. py
            if not seen[key] and px >= 1 and px <= gridSize and py >= 1 and py <= gridSize then
                seen[key] = true
                cells[#cells + 1] = {px, py}
            end
        end
        return cells
    end

    -- ─── Palette (left side) ───
    local palettePanel = vgui.Create("DPanel", frame)
    palettePanel:SetPos(padding, ss(45) + padding)
    palettePanel:SetSize(paletteW, gridPx)
    palettePanel.Paint = function() end

    local paletteScroll = vgui.Create("DScrollPanel", palettePanel)
    paletteScroll:Dock(FILL)
    local psbar = paletteScroll:GetVBar()
    psbar:SetWide(0)

    for i = 0, #LOGO_PALETTE do
        local col = LOGO_PALETTE[i]
        local btn = vgui.Create("DButton", paletteScroll)
        btn:Dock(TOP)
        btn:DockMargin(0, 0, 0, ss(2))
        btn:SetTall(ss(26))
        btn:SetText("")
        btn.Paint = function(self, w, h)
            if i == 0 then
                local s = h / 2
                for cy = 0, 1 do
                    for cx = 0, math.floor(w / s) do
                        local c = ((cx + cy) % 2 == 0) and Color(180, 180, 180) or Color(120, 120, 120)
                        draw.RoundedBox(0, cx * s, cy * s, s, s, c)
                    end
                end
            else
                draw.RoundedBox(4, 0, 0, w, h, col)
            end
            if selectedColor == i and not isErasing then
                surface.SetDrawColor(255, 255, 255, 255)
                surface.DrawOutlinedRect(0, 0, w, h, 2)
            end
            if i == 0 and isErasing then
                surface.SetDrawColor(255, 255, 255, 255)
                surface.DrawOutlinedRect(0, 0, w, h, 2)
            end
        end
        btn.DoClick = function()
            if i == 0 then
                isErasing = true
            else
                isErasing = false
                selectedColor = i
            end
        end
    end

    -- ─── Grid canvas ───
    local gridPanel = vgui.Create("DPanel", frame)
    local gridX = padding * 2 + paletteW
    gridPanel:SetPos(gridX, ss(45) + padding)
    gridPanel:SetSize(gridPx, gridPx)

    gridPanel.Paint = function(self, w, h)
        -- Background checkerboard (shows transparency)
        local checkSize = cellSize * 2
        for cy = 0, math.ceil(h / checkSize) - 1 do
            for cx = 0, math.ceil(w / checkSize) - 1 do
                local c = ((cx + cy) % 2 == 0) and Color(40, 40, 44) or Color(32, 32, 36)
                surface.SetDrawColor(c)
                surface.DrawRect(cx * checkSize, cy * checkSize, checkSize, checkSize)
            end
        end

        -- Cells (no gap, flush)
        for y = 1, gridSize do
            for x = 1, gridSize do
                local ci = grid[y][x]
                if ci > 0 and LOGO_PALETTE[ci] then
                    surface.SetDrawColor(LOGO_PALETTE[ci])
                    surface.DrawRect((x - 1) * cellSize, (y - 1) * cellSize, cellSize, cellSize)
                end
            end
        end

        -- Preview overlay for shape tools
        if #previewCells > 0 then
            local pc = GetColorToPaint()
            local previewCol = (pc > 0 and LOGO_PALETTE[pc]) and ColorAlpha(LOGO_PALETTE[pc], 140) or Color(255, 255, 255, 60)
            for _, cell in ipairs(previewCells) do
                surface.SetDrawColor(previewCol)
                surface.DrawRect((cell[1] - 1) * cellSize, (cell[2] - 1) * cellSize, cellSize, cellSize)
            end
        end

        -- Subtle grid lines every 8 cells
        surface.SetDrawColor(255, 255, 255, 20)
        for i = 0, gridSize, 8 do
            local p = i * cellSize
            surface.DrawRect(p, 0, 1, h)
            surface.DrawRect(0, p, w, 1)
        end
    end

    local function CellFromMouse(mx, my)
        local x = math.floor(mx / cellSize) + 1
        local y = math.floor(my / cellSize) + 1
        return math.Clamp(x, 1, gridSize), math.Clamp(y, 1, gridSize)
    end

    gridPanel.OnMousePressed = function(self, mc)
        if mc ~= MOUSE_LEFT then return end
        local mx, my = self:CursorPos()
        local cx, cy = CellFromMouse(mx, my)

        if currentTool == TOOL_PENCIL then
            SaveSnapshot()
            isPainting = true
            grid[cy][cx] = GetColorToPaint()
        elseif currentTool == TOOL_FILL then
            SaveSnapshot()
            FloodFill(cx, cy, GetColorToPaint())
        elseif currentTool == TOOL_RECT or currentTool == TOOL_LINE or currentTool == TOOL_CIRCLE then
            SaveSnapshot()
            isPainting = true
            dragStartX, dragStartY = cx, cy
            previewCells = {{cx, cy}}
        end
    end

    gridPanel.OnMouseReleased = function(self, mc)
        if mc ~= MOUSE_LEFT then return end

        if isPainting and dragStartX then
            local c = GetColorToPaint()
            for _, cell in ipairs(previewCells) do
                grid[cell[2]][cell[1]] = c
            end
            previewCells = {}
            dragStartX, dragStartY = nil, nil
        end

        isPainting = false
    end

    gridPanel.OnCursorMoved = function(self, mx, my)
        if not isPainting then return end
        local cx, cy = CellFromMouse(mx, my)

        if currentTool == TOOL_PENCIL then
            grid[cy][cx] = GetColorToPaint()
        elseif dragStartX then
            if currentTool == TOOL_RECT then
                previewCells = GetRectCells(dragStartX, dragStartY, cx, cy)
            elseif currentTool == TOOL_LINE then
                previewCells = GetLineCells(dragStartX, dragStartY, cx, cy)
            elseif currentTool == TOOL_CIRCLE then
                previewCells = GetCircleCells(dragStartX, dragStartY, cx, cy)
            end
        end
    end

    -- ─── Tool selector bar ───
    local toolsBar = vgui.Create("DPanel", frame)
    toolsBar:SetPos(gridX, ss(45) + padding * 2 + gridPx)
    toolsBar:SetSize(gridPx, toolsH)
    toolsBar.Paint = function() end

    local toolBtnW = ss(42)
    for idx, tool in ipairs(TOOLS) do
        local btn = vgui.Create("DButton", toolsBar)
        btn:SetPos((idx - 1) * (toolBtnW + ss(4)), 0)
        btn:SetSize(toolBtnW, toolsH)
        btn:SetText("")
        btn:SetTooltip(tool.name)
        btn.Paint = function(self, w, h)
            local bg = currentTool == tool.id and Color(80, 50, 180) or Color(40, 40, 45)
            if self:IsHovered() and currentTool ~= tool.id then bg = Color(55, 55, 60) end
            draw.RoundedBox(4, 0, 0, w, h, bg)
            local iconS = ss(16)
            local ix, iy = w / 2 - iconS / 2, h / 2 - iconS / 2
            surface.SetDrawColor(255, 255, 255, currentTool == tool.id and 255 or 160)
            LYGLIB.DrawMaterial(tool.icon, ix, iy, iconS, iconS)
        end
        btn.DoClick = function()
            currentTool = tool.id
            previewCells = {}
            isPainting = false
            dragStartX, dragStartY = nil, nil
        end
    end

    -- Undo button (after tools)
    local undoX = #TOOLS * (toolBtnW + ss(4)) + ss(10)
    local undoBtn = vgui.Create("DButton", toolsBar)
    undoBtn:SetPos(undoX, 0)
    undoBtn:SetSize(toolBtnW, toolsH)
    undoBtn:SetText("")
    undoBtn:SetTooltip("Annuler (Ctrl+Z)")
    undoBtn.Paint = function(self, w, h)
        local bg = self:IsHovered() and Color(55, 55, 60) or Color(40, 40, 45)
        draw.RoundedBox(4, 0, 0, w, h, bg)
        local iconS = ss(16)
        local ix, iy = w / 2 - iconS / 2, h / 2 - iconS / 2
        surface.SetDrawColor(255, 255, 255, 160)
        LYGLIB.DrawMaterial("arrow-undo-sharp.png", ix, iy, iconS, iconS)
    end
    undoBtn.DoClick = function() Undo() end

    -- ─── Bottom toolbar ───
    local toolbar = vgui.Create("DPanel", frame)
    toolbar:SetPos(gridX, ss(45) + padding * 3 + gridPx + toolsH)
    toolbar:SetSize(gridPx, toolbarH)
    toolbar.Paint = function() end

    -- Clear button
    local clearBtn = vgui.Create("LYG:Button", toolbar)
    clearBtn:SetPos(0, 0)
    clearBtn:SetSize(ss(100), toolbarH)
    clearBtn:SetLabel("Effacer")
    clearBtn:SetButtonStyle("primary")
    clearBtn.DoClick = function()
        SaveSnapshot()
        for y = 1, gridSize do
            for x = 1, gridSize do
                grid[y][x] = 0
            end
        end
    end

    -- Fill button
    local fillBtn = vgui.Create("LYG:Button", toolbar)
    fillBtn:SetPos(ss(110), 0)
    fillBtn:SetSize(ss(100), toolbarH)
    fillBtn:SetLabel("Remplir")
    fillBtn:SetButtonStyle("primary")
    fillBtn.DoClick = function()
        SaveSnapshot()
        local c = isErasing and 0 or selectedColor
        for y = 1, gridSize do
            for x = 1, gridSize do
                grid[y][x] = c
            end
        end
    end

    -- Save button
    local saveBtn = vgui.Create("LYG:Button", toolbar)
    saveBtn:SetPos(gridPx - ss(140), 0)
    saveBtn:SetSize(ss(140), toolbarH)
    saveBtn:SetLabel("Sauvegarder")
    saveBtn:SetButtonStyle("primary")
    saveBtn.DoClick = function()
        local encoded = EncodeGrid(grid)
        net.Start("LYGComplexe:Complexe")
        net.WriteUInt(7, 6)
        net.WriteString(encoded)
        net.SendToServer()

        if LYGComplexe.pData and LYGComplexe.pData.data then
            LYGComplexe.pData.data.logo = encoded
        end
        local sid = LocalPlayer():SteamID64()
        LYGComplexe.LogoCache[sid] = {data = encoded, dirty = true}

        if IsValid(logoEditorFrame) then logoEditorFrame:Close() end
    end
end

function LYGComplexe:OpenCustomizeMenu()
    if not LYGComplexe.inComplexe then
        print("[LYGComplexe] OpenCustomizeMenu blocked: not in complexe")
        return
    end
    if not LYGComplexe.pData or not istable(LYGComplexe.pData) then
        print("[LYGComplexe] OpenCustomizeMenu blocked: no pData")
        return
    end
    if IsValid(customizeFrame) then customizeFrame:Remove() end

    local frame = vgui.Create("LYG:Panel")
    customizeFrame = frame
    frame:SetHeader("Gestion du Complexe")
    frame:SetFrameSize(750, 600)

    local content = vgui.Create("DPanel", frame)
    content:Dock(FILL)
    content:DockMargin(ss(15), ss(10), ss(15), ss(15))
    content.Paint = function() end

    -- ═══════════════════════════════════════════════════════════
    -- Progress header : count owned / total active upgrades
    -- ═══════════════════════════════════════════════════════════
    local activeUpgrades = {}
    local ownedCount = 0
    for id, data in pairs(LYGComplexe.Config.Upgrade) do
        if not data.disable then
            activeUpgrades[#activeUpgrades + 1] = {id = id, data = data}
            if LYGComplexe:HasUpgradeCl(id) then
                ownedCount = ownedCount + 1
            end
        end
    end
    table.sort(activeUpgrades, function(a, b) return a.data.cost < b.data.cost end)
    local totalCount = #activeUpgrades
    local progressFrac = totalCount > 0 and (ownedCount / totalCount) or 0

    local headerPanel = vgui.Create("DPanel", content)
    headerPanel:Dock(TOP)
    headerPanel:DockMargin(0, 0, 0, ss(12))
    headerPanel:SetTall(ss(60))
    headerPanel.Paint = function(self, w, h)
        draw.RoundedBox(8, 0, 0, w, h, Color(30, 30, 35))

        -- Title + count
        draw.SimpleText("Niveau du complexe", EPLIB.Fonts.Get(7, "Gotham Bold", true), ss(15), ss(12), Color(180, 180, 185), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        draw.SimpleText(ownedCount .. " / " .. totalCount, EPLIB.Fonts.Get(7, "Gotham Bold", true), w - ss(15), ss(12), Color(140, 0, 255), TEXT_ALIGN_RIGHT, TEXT_ALIGN_TOP)
    end

    local progressBar = vgui.Create("LYG:ProgressBar", headerPanel)
    progressBar:SetPos(ss(15), ss(36))
    progressBar:SetShowPercentage(false)
    progressBar:SetStriped(true)
    progressBar:SetBarColor(Color(140, 0, 255))
    progressBar:SetValue(progressFrac)

    headerPanel.PerformLayout = function(self, w, h)
        progressBar:SetSize(w - ss(30), ss(12))
    end

    -- ═══════════════════════════════════════════════════════════
    -- Quick actions row : Couleur, Logo
    -- ═══════════════════════════════════════════════════════════
    local actionsRow = vgui.Create("DPanel", content)
    actionsRow:Dock(TOP)
    actionsRow:DockMargin(0, 0, 0, ss(12))
    actionsRow:SetTall(ss(80))
    actionsRow.Paint = function() end

    -- Action: Edit Logo
    local logoCard = vgui.Create("DButton", actionsRow)
    logoCard:Dock(LEFT)
    logoCard:SetWide(ss(200))
    logoCard:SetText("")
    logoCard.Paint = function(self, w, h)
        local bg = self:IsHovered() and Color(42, 42, 48) or Color(30, 30, 35)
        draw.RoundedBox(8, 0, 0, w, h, bg)
        local iconS = ss(28)
        surface.SetDrawColor(255, 255, 255, 200)
        LYGLIB.DrawMaterial("image-outline.png", ss(15), h / 2 - iconS / 2, iconS, iconS)
        draw.SimpleText("Logo", EPLIB.Fonts.Get(7.5, "Gotham Bold", true), ss(55), h / 2 - ss(14), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        draw.SimpleText("Éditeur pixel art", EPLIB.Fonts.Get(5, "Gotham Bold", true), ss(55), h / 2 + ss(6), Color(130, 130, 135), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    end
    logoCard.DoClick = function()
        if IsValid(customizeFrame) then customizeFrame:Close() end
        LYGComplexe:OpenLogoEditor()
    end

    -- Action: Couleur (only if Apparence upgrade owned)
    if LYGComplexe:HasUpgradeCl(4) then
        local colorCard = vgui.Create("DPanel", actionsRow)
        colorCard:Dock(FILL)
        colorCard:DockMargin(ss(10), 0, 0, 0)
        colorCard.Paint = function(self, w, h)
            draw.RoundedBox(8, 0, 0, w, h, Color(30, 30, 35))
            local iconS = ss(28)
            surface.SetDrawColor(255, 255, 255, 200)
            LYGLIB.DrawMaterial("color-palette-outline.png", ss(15), h / 2 - iconS / 2, iconS, iconS)
            draw.SimpleText("Couleur du complexe", EPLIB.Fonts.Get(7, "Gotham Bold", true), ss(55), ss(12), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        end

        local colorLayout = vgui.Create("DIconLayout", colorCard)
        colorLayout:SetPos(ss(55), ss(38))
        colorLayout:SetSize(ss(600), ss(30))
        colorLayout:SetSpaceX(ss(4))
        colorLayout:SetSpaceY(0)
        colorLayout:SetLayoutDir(TOP)

        local currentColor = LYGComplexe.pData.color or 0

        for i, col in ipairs(LYGComplexe.Config.Custom.colors) do
            local colorBtn = colorLayout:Add("DButton")
            colorBtn:SetSize(ss(24), ss(24))
            colorBtn:SetText("")
            colorBtn.Paint = function(self, w, h)
                local c = col[2]
                if i == 10 then c = LYGComplexe:CustomColor(10) end
                draw.RoundedBox(4, 0, 0, w, h, c)
                if currentColor == i then
                    surface.SetDrawColor(255, 255, 255, 220)
                    surface.DrawOutlinedRect(0, 0, w, h, 2)
                end
            end
            colorBtn.DoClick = function()
                net.Start("LYGComplexe:Complexe")
                net.WriteUInt(6, 6)
                net.WriteUInt(i, 6)
                net.SendToServer()
                currentColor = i
                LYGComplexe.pData.color = i
            end
        end
    end

    -- ═══════════════════════════════════════════════════════════
    -- Section label : Options
    -- ═══════════════════════════════════════════════════════════
    local optLabel = vgui.Create("DLabel", content)
    optLabel:Dock(TOP)
    optLabel:DockMargin(0, 0, 0, ss(6))
    optLabel:SetTall(ss(18))
    optLabel:SetFont(EPLIB.Fonts.Get(7, "Gotham Bold", true))
    optLabel:SetTextColor(Color(140, 140, 145))
    optLabel:SetText("OPTIONS")

    -- ═══════════════════════════════════════════════════════════
    -- Scrollable upgrade grid
    -- ═══════════════════════════════════════════════════════════
    local scroll = vgui.Create("DScrollPanel", content)
    scroll:Dock(FILL)

    local sbar = scroll:GetVBar()
    sbar:SetWide(ss(3))
    sbar.Paint = function(self, w, h) draw.RoundedBox(2, 0, 0, w, h, Color(50, 50, 55, 100)) end
    sbar.btnGrip.Paint = function(self, w, h) draw.RoundedBox(2, 0, 0, w, h, Color(140, 0, 255, 180)) end
    sbar.btnUp.Paint = function() end
    sbar.btnDown.Paint = function() end

    for _, entry in ipairs(activeUpgrades) do
        local id = entry.id
        local upgrade = entry.data
        local owned = LYGComplexe:HasUpgradeCl(id)

        local card = vgui.Create("DButton", scroll)
        card:Dock(TOP)
        card:DockMargin(0, 0, 0, ss(6))
        card:SetTall(ss(65))
        card:SetText("")

        card.Paint = function(self, w, h)
            local bg = self:IsHovered() and Color(38, 38, 44) or Color(30, 30, 35)
            draw.RoundedBox(6, 0, 0, w, h, bg)

            -- Left accent bar
            local accentCol = owned and Color(72, 223, 147) or upgrade.color
            draw.RoundedBoxEx(6, 0, 0, ss(3), h, accentCol, true, false, true, false)

            -- Icon
            local iconS = ss(28)
            local iconX, iconY = ss(15), h / 2 - iconS / 2
            draw.RoundedBox(4, iconX - ss(3), iconY - ss(3), iconS + ss(6), iconS + ss(6), Color(45, 45, 52))
            surface.SetDrawColor(255, 255, 255, owned and 255 or 180)
            surface.SetMaterial(Material(upgrade.icon, "smooth"))
            surface.DrawTexturedRect(iconX, iconY, iconS, iconS)

            -- Texts
            local tx = ss(52)
            draw.SimpleText(upgrade.name, EPLIB.Fonts.Get(7.5, "Gotham Bold", true), tx, ss(13), color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
            draw.SimpleText(upgrade.description, EPLIB.Fonts.Get(5, "Gotham Bold", true), tx, ss(34), Color(130, 130, 135), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

            -- Right side: status or price
            if owned then
                draw.SimpleText("DÉBLOQUÉ", EPLIB.Fonts.Get(6, "Gotham Bold", true), w - ss(15), h / 2, Color(72, 223, 147), TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
            else
                draw.SimpleText(DarkRP.formatMoney(upgrade.cost), EPLIB.Fonts.Get(7, "Gotham Bold", true), w - ss(15), h / 2, Color(140, 0, 255), TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
            end
        end

        card.DoClick = function()
            if owned then return end
            net.Start("LYGComplexe:Complexe")
            net.WriteUInt(4, 6)
            net.WriteUInt(id, 16)
            net.SendToServer()
            timer.Simple(0.5, function()
                if IsValid(customizeFrame) then
                    customizeFrame:Remove()
                    LYGComplexe:OpenCustomizeMenu()
                end
            end)
        end
    end
end
