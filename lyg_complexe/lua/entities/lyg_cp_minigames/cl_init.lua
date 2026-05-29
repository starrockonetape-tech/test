--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/entities/lyg_cp_minigames/cl_init.lua
	trace: [C]
]]

include("shared.lua")

-- ═══════════════════════════════════════════════════════════
-- MINIGAMES TABLE — CLIENT
-- ═══════════════════════════════════════════════════════════

local GAME_NONE = 0
local GAME_MORPION = 1
local GAME_COINFLIP = 2
local GAME_BATTLESHIP = 3
local GAME_CHESS = 4

local GAMES = {
    [GAME_MORPION]    = {name = "Morpion",          icon = "grid-outline.png",    color = Color(72, 223, 147)},
    [GAME_COINFLIP]   = {name = "Pile ou Face",     icon = "cash-outline.png",    color = Color(255, 200, 0)},
    [GAME_BATTLESHIP] = {name = "Bataille Navale",  icon = "boat-outline.png",    color = Color(40, 140, 220)},
    [GAME_CHESS]      = {name = "Échecs",           icon = "trophy-outline.png",  color = Color(140, 0, 255)},
}

-- Colors
local COL_BG      = Color(18, 18, 22)
local COL_PANEL   = Color(28, 28, 34)
local COL_CARD    = Color(35, 35, 42)
local COL_CARD_HV = Color(45, 45, 55)
local COL_ACCENT  = Color(140, 0, 255)
local COL_WHITE   = Color(255, 255, 255)
local COL_DIM     = Color(160, 160, 170)
local COL_GREEN   = Color(72, 223, 147)
local COL_RED     = Color(220, 40, 40)
local COL_BLUE    = Color(40, 140, 220)
local COL_YELLOW  = Color(255, 200, 0)
local COL_ORANGE  = Color(255, 152, 0)

-- Cached game states per entity
local gameStates = {}

net.Receive("LYGComplexe:MG_Sync", function()
    local entIdx = net.ReadUInt(16)
    local data = EPLIB.Nets.ReadTable()
    gameStates[entIdx] = data
end)

local function SendAction(ent, action, writeFunc)
    net.Start("LYGComplexe:MG_Action")
    net.WriteUInt(ent:EntIndex(), 16)
    net.WriteUInt(action, 4)
    if writeFunc then writeFunc() end
    net.SendToServer()
end

-- ═══════════════════════════════════════════════════════════
-- Chess piece image mapping: pieceID → image letter
-- ═══════════════════════════════════════════════════════════
local CHESS_IMAGES = {
    [1] = "P", -- Pawn
    [2] = "N", -- Knight (Cavalier)
    [3] = "B", -- Bishop (Fou)
    [4] = "R", -- Rook (Tour)
    [5] = "Q", -- Queen (Dame)
    [6] = "K", -- King (Roi)
}

-- ═══════════════════════════════════════════════════════════
-- Entity rendering
-- ═══════════════════════════════════════════════════════════
function ENT:Initialize()
    self.ScreenWidth  = 598
    self.ScreenHeight = 325
    self.ScreenOffset = Vector(1, -0.2, 33)
    self.ScreenAngle  = Angle(270, 0, 90)
    self.ScreenScale  = 0.02

    self.cursorX = nil
    self.cursorY = nil
    self.lastClickTime = 0
    self.clickConsumed = false

    -- Per-game client state
    self.selectedCell = nil
    self.chessSelected = nil
    self.bsPlacing = {} -- battleship placing state
    self.bsShipIdx = 1
    self.bsHorizontal = true
    self.bsPreview = {}

    -- Coin flip animation
    self.coinAngle = 0
    self.coinFlipping = false
    self.coinFlipStart = 0
end

function ENT:Draw()
    self:DrawModel()

    local lp = LocalPlayer()
    if not IsValid(lp) then return end

    local distSqr = lp:GetPos():DistToSqr(self:GetPos())
    if distSqr > 800 * 800 then return end

    local pos = self:GetPos()
        + self:GetForward() * self.ScreenOffset.x
        + self:GetRight()   * self.ScreenOffset.y
        + self:GetUp()      * self.ScreenOffset.z

    local ang = self:GetAngles()
    ang:RotateAroundAxis(self:GetUp(),      self.ScreenAngle.y)
    ang:RotateAroundAxis(self:GetRight(),    self.ScreenAngle.p)
    ang:RotateAroundAxis(self:GetForward(),  self.ScreenAngle.r)

    -- Cursor
    self.cursorX, self.cursorY = nil, nil
    local shootPos = lp:GetShootPos()
    local aimVector = lp:GetAimVector()
    local planeNormal = ang:Up()
    local intersectPos = util.IntersectRayWithPlane(shootPos, aimVector, pos, planeNormal)

    if intersectPos and distSqr < 300 * 300 then
        local localHitPos = WorldToLocal(intersectPos, Angle(0, 0, 0), pos, ang)
        self.cursorX = localHitPos.x / self.ScreenScale
        self.cursorY = -localHitPos.y / self.ScreenScale
    end

    -- Click detection
    local clicking = false
    if self.cursorX and lp:KeyDown(IN_USE) then
        if not self.clickConsumed then
            clicking = true
            self.clickConsumed = true
        end
    else
        self.clickConsumed = false
    end

    cam.Start3D2D(pos, ang, self.ScreenScale)
        self:DrawScreen(clicking)
    cam.End3D2D()
end

-- ═══════════════════════════════════════════════════════════
-- Main screen dispatcher
-- ═══════════════════════════════════════════════════════════
function ENT:DrawScreen(clicking)
    local scale = 10
    local w = self.ScreenWidth * scale
    local h = self.ScreenHeight * scale
    local x0 = -w / 2
    local y0 = -h / 2

    -- Background
    draw.RoundedBox(0, x0, y0, w, h, COL_BG)

    local gs = gameStates[self:EntIndex()]

    if not gs or gs.phase == "menu" then
        self:DrawMenu(x0, y0, w, h, clicking)
    elseif gs.phase == "invite" then
        self:DrawInvite(x0, y0, w, h, clicking, gs)
    elseif gs.phase == "playing" then
        self:DrawPlaying(x0, y0, w, h, clicking, gs)
    elseif gs.phase == "finished" then
        self:DrawFinished(x0, y0, w, h, clicking, gs)
    end

    -- Cursor dot
    if self.cursorX and self.cursorY then
        draw.RoundedBox(8, self.cursorX - 8, self.cursorY - 8, 16, 16, Color(255, 255, 255, 120))
    end
end

-- ═══════════════════════════════════════════════════════════
-- MENU: Game selection
-- ═══════════════════════════════════════════════════════════
function ENT:DrawMenu(x0, y0, w, h, clicking)
    -- Header
    draw.SimpleText("MINI-JEUX", EPLIB.Fonts.Get(56, "Gotham Bold", true), x0 + w / 2, y0 + 100, COL_ACCENT, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    draw.SimpleText("Choisissez un jeu", EPLIB.Fonts.Get(32, "Gotham Bold", true), x0 + w / 2, y0 + 180, COL_DIM, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

    -- Game cards in a row
    local cardW = 1200
    local cardH = 800
    local gap = 100
    local totalW = 4 * cardW + 3 * gap
    local startX = x0 + (w - totalW) / 2
    local startY = y0 + 350

    local gameOrder = {GAME_MORPION, GAME_COINFLIP, GAME_BATTLESHIP, GAME_CHESS}

    for idx, gid in ipairs(gameOrder) do
        local gdata = GAMES[gid]
        local cx = startX + (idx - 1) * (cardW + gap)
        local cy = startY

        local hover = self:IsInRect(cx, cy, cardW, cardH)
        local bg = hover and COL_CARD_HV or COL_CARD
        draw.RoundedBox(16, cx, cy, cardW, cardH, bg)

        -- Top accent line
        draw.RoundedBoxEx(8, cx, cy, cardW, 6, gdata.color, true, true, false, false)

        -- Icon
        local iconS = 240
        surface.SetDrawColor(gdata.color.r, gdata.color.g, gdata.color.b, 200)
        LYGLIB.DrawMaterial(gdata.icon, cx + cardW / 2 - iconS / 2, cy + 180, iconS, iconS)

        -- Name
        draw.SimpleText(gdata.name, EPLIB.Fonts.Get(36, "Gotham Bold", true), cx + cardW / 2, cy + 560, COL_WHITE, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        -- Players text
        local pText = gid == GAME_COINFLIP and "2 joueurs" or "2 joueurs · Tour par tour"
        draw.SimpleText(pText, EPLIB.Fonts.Get(24, "Gotham Bold", true), cx + cardW / 2, cy + 670, COL_DIM, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        if hover and clicking then
            SendAction(self, 1, function()
                net.WriteUInt(gid, 4)
            end)
        end
    end
end

-- ═══════════════════════════════════════════════════════════
-- INVITE: Waiting for opponent
-- ═══════════════════════════════════════════════════════════
function ENT:DrawInvite(x0, y0, w, h, clicking, gs)
    local gdata = GAMES[gs.game] or GAMES[GAME_MORPION]

    draw.SimpleText(gdata.name, EPLIB.Fonts.Get(56, "Gotham Bold", true), x0 + w / 2, y0 + 150, gdata.color, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

    local lp = LocalPlayer()
    local sid = lp:SteamID64()

    if sid == gs.player1 then
        -- Host is waiting
        local pulse = math.abs(math.sin(CurTime() * 2)) * 80 + 175
        draw.SimpleText("En attente d'un adversaire...", EPLIB.Fonts.Get(40, "Gotham Bold", true), x0 + w / 2, y0 + h / 2 - 100, Color(255, 255, 255, pulse), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        draw.SimpleText("Un joueur présent doit appuyer sur [E] pour rejoindre", EPLIB.Fonts.Get(28, "Gotham Bold", true), x0 + w / 2, y0 + h / 2 + 20, COL_DIM, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        -- Cancel button
        local btnW = 600
        local btnH = 160
        local btnX = x0 + w / 2 - btnW / 2
        local btnY = y0 + h - 400
        local hover = self:IsInRect(btnX, btnY, btnW, btnH)
        draw.RoundedBox(12, btnX, btnY, btnW, btnH, hover and Color(180, 40, 40) or COL_RED)
        draw.SimpleText("Annuler", EPLIB.Fonts.Get(36, "Gotham Bold", true), btnX + btnW / 2, btnY + btnH / 2, COL_WHITE, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        if hover and clicking then
            SendAction(self, 3)
        end
    else
        -- Other player can join
        draw.SimpleText("Une partie est en préparation", EPLIB.Fonts.Get(36, "Gotham Bold", true), x0 + w / 2, y0 + h / 2 - 150, COL_WHITE, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        local hostName = "???"
        for _, ply in ipairs(player.GetAll()) do
            if ply:SteamID64() == gs.player1 then hostName = ply:Nick() break end
        end
        draw.SimpleText("Hôte : " .. hostName, EPLIB.Fonts.Get(32, "Gotham Bold", true), x0 + w / 2, y0 + h / 2 - 30, COL_DIM, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        local btnW = 800
        local btnH = 180
        local btnX = x0 + w / 2 - btnW / 2
        local btnY = y0 + h / 2 + 100
        local hover = self:IsInRect(btnX, btnY, btnW, btnH)
        draw.RoundedBox(12, btnX, btnY, btnW, btnH, hover and Color(90, 240, 160) or COL_GREEN)
        draw.SimpleText("Rejoindre", EPLIB.Fonts.Get(44, "Gotham Bold", true), btnX + btnW / 2, btnY + btnH / 2, COL_WHITE, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        if hover and clicking then
            SendAction(self, 2)
        end
    end
end

-- ═══════════════════════════════════════════════════════════
-- PLAYING: dispatch to game-specific renderer
-- ═══════════════════════════════════════════════════════════
function ENT:DrawPlaying(x0, y0, w, h, clicking, gs)
    if gs.game == GAME_MORPION then
        self:DrawMorpion(x0, y0, w, h, clicking, gs)
    elseif gs.game == GAME_COINFLIP then
        self:DrawCoinFlip(x0, y0, w, h, clicking, gs)
    elseif gs.game == GAME_BATTLESHIP then
        self:DrawBattleship(x0, y0, w, h, clicking, gs)
    elseif gs.game == GAME_CHESS then
        self:DrawChess(x0, y0, w, h, clicking, gs)
    end
end

-- ═══════════════════════════════════════════════════════════
-- FINISHED
-- ═══════════════════════════════════════════════════════════
function ENT:DrawFinished(x0, y0, w, h, clicking, gs)
    local gdata = GAMES[gs.game] or GAMES[GAME_MORPION]
    local sid = LocalPlayer():SteamID64()
    local playerNum = (sid == gs.player1) and 1 or (sid == gs.player2) and 2 or 0

    draw.SimpleText(gdata.name, EPLIB.Fonts.Get(44, "Gotham Bold", true), x0 + w / 2, y0 + 120, gdata.color, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

    local resultText, resultCol
    if gs.winner == 3 then
        resultText = "ÉGALITÉ"
        resultCol = COL_YELLOW
    elseif gs.winner == playerNum then
        resultText = "VICTOIRE !"
        resultCol = COL_GREEN
    elseif playerNum > 0 then
        resultText = "DÉFAITE"
        resultCol = COL_RED
    else
        -- Spectator
        local winnerName = "???"
        local winSid = gs.winner == 1 and gs.player1 or gs.player2
        for _, ply in ipairs(player.GetAll()) do
            if ply:SteamID64() == winSid then winnerName = ply:Nick() break end
        end
        resultText = winnerName .. " gagne !"
        resultCol = COL_ACCENT
    end

    local pulse = math.sin(CurTime() * 3) * 20 + 60
    draw.SimpleText(resultText, EPLIB.Fonts.Get(96, "Gotham Bold", true), x0 + w / 2, y0 + h / 2 - 100, resultCol, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

    if gs.extra and gs.extra.endReason then
        draw.SimpleText(gs.extra.endReason, EPLIB.Fonts.Get(32, "Gotham Bold", true), x0 + w / 2, y0 + h / 2 + 80, COL_DIM, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end

    draw.SimpleText("Retour au menu dans quelques secondes...", EPLIB.Fonts.Get(28, "Gotham Bold", true), x0 + w / 2, y0 + h - 200, COL_DIM, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
end

-- ═══════════════════════════════════════════════════════════
-- MORPION (Tic-Tac-Toe)
-- ═══════════════════════════════════════════════════════════
function ENT:DrawMorpion(x0, y0, w, h, clicking, gs)
    local sid = LocalPlayer():SteamID64()
    local playerNum = (sid == gs.player1) and 1 or (sid == gs.player2) and 2 or 0
    local isMyTurn = gs.turn == playerNum

    -- Header
    self:DrawGameHeader(x0, y0, w, gs, GAMES[GAME_MORPION].color, isMyTurn)

    -- 3x3 grid centered
    local cellSize = 400
    local gridSize = cellSize * 3
    local gridX = x0 + w / 2 - gridSize / 2
    local gridY = y0 + 400

    for row = 0, 2 do
        for col = 0, 2 do
            local idx = row * 3 + col + 1
            local cx = gridX + col * cellSize
            local cy = gridY + row * cellSize

            local val = gs.board[idx] or 0
            local hover = self:IsInRect(cx, cy, cellSize, cellSize) and val == 0 and isMyTurn

            draw.RoundedBox(4, cx + 4, cy + 4, cellSize - 8, cellSize - 8, hover and COL_CARD_HV or COL_CARD)

            if val == 1 then
                -- X
                draw.SimpleText("✕", EPLIB.Fonts.Get(112, "Gotham Bold", true), cx + cellSize / 2, cy + cellSize / 2, COL_GREEN, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            elseif val == 2 then
                -- O
                draw.SimpleText("◯", EPLIB.Fonts.Get(112, "Gotham Bold", true), cx + cellSize / 2, cy + cellSize / 2, COL_RED, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            elseif hover then
                local symbol = playerNum == 1 and "✕" or "◯"
                local sCol = playerNum == 1 and COL_GREEN or COL_RED
                draw.SimpleText(symbol, EPLIB.Fonts.Get(112, "Gotham Bold", true), cx + cellSize / 2, cy + cellSize / 2, ColorAlpha(sCol, 60), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            end

            if hover and clicking then
                SendAction(self, 4, function()
                    EPLIB.Nets.WriteTable({cell = idx})
                end)
            end
        end
    end

    -- Player indicators
    self:DrawPlayerIndicators(x0, y0, w, h, gs, playerNum)
end

-- ═══════════════════════════════════════════════════════════
-- COIN FLIP
-- ═══════════════════════════════════════════════════════════
function ENT:DrawCoinFlip(x0, y0, w, h, clicking, gs)
    local sid = LocalPlayer():SteamID64()
    local playerNum = (sid == gs.player1) and 1 or (sid == gs.player2) and 2 or 0

    draw.SimpleText("PILE OU FACE", EPLIB.Fonts.Get(56, "Gotham Bold", true), x0 + w / 2, y0 + 120, COL_YELLOW, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

    if gs.extra and gs.extra.result then
        -- Result already decided — show spinning coin then result
        local elapsed = CurTime() - (gs.extra.flipTime or CurTime())
        local coinAngle = elapsed * 720
        local showResult = elapsed > 2.5

        -- Coin visual
        local coinX = x0 + w / 2
        local coinY = y0 + h / 2 - 100
        local coinR = 350
        local squeeze = showResult and 1 or math.abs(math.cos(math.rad(coinAngle)))

        draw.RoundedBox(coinR * squeeze, coinX - coinR * squeeze, coinY - coinR, coinR * 2 * squeeze, coinR * 2, showResult and (gs.extra.result == "pile" and COL_YELLOW or COL_ORANGE) or COL_YELLOW)

        if showResult then
            local resultText = gs.extra.result == "pile" and "PILE" or "FACE"
            draw.SimpleText(resultText, EPLIB.Fonts.Get(72, "Gotham Bold", true), coinX, coinY, COL_BG, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end

        -- Show choice
        local choiceText = "Choix : " .. (gs.extra.choice == "pile" and "Pile" or "Face")
        draw.SimpleText(choiceText, EPLIB.Fonts.Get(32, "Gotham Bold", true), x0 + w / 2, y0 + h - 300, COL_DIM, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    else
        -- Player 1 must choose
        if playerNum == 1 then
            draw.SimpleText("Choisissez votre côté", EPLIB.Fonts.Get(40, "Gotham Bold", true), x0 + w / 2, y0 + 350, COL_WHITE, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

            local btnW = 800
            local btnH = 500
            local gap = 200
            local totalBtnW = 2 * btnW + gap
            local bx = x0 + (w - totalBtnW) / 2

            -- Pile button
            local hoverPile = self:IsInRect(bx, y0 + 600, btnW, btnH)
            draw.RoundedBox(16, bx, y0 + 600, btnW, btnH, hoverPile and Color(255, 215, 40) or COL_YELLOW)
            draw.SimpleText("PILE", EPLIB.Fonts.Get(64, "Gotham Bold", true), bx + btnW / 2, y0 + 600 + btnH / 2, COL_BG, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

            -- Face button
            local bx2 = bx + btnW + gap
            local hoverFace = self:IsInRect(bx2, y0 + 600, btnW, btnH)
            draw.RoundedBox(16, bx2, y0 + 600, btnW, btnH, hoverFace and Color(255, 170, 40) or COL_ORANGE)
            draw.SimpleText("FACE", EPLIB.Fonts.Get(64, "Gotham Bold", true), bx2 + btnW / 2, y0 + 600 + btnH / 2, COL_BG, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

            if hoverPile and clicking then
                SendAction(self, 4, function() EPLIB.Nets.WriteTable({choice = "pile"}) end)
            elseif hoverFace and clicking then
                SendAction(self, 4, function() EPLIB.Nets.WriteTable({choice = "face"}) end)
            end
        else
            local pulse = math.abs(math.sin(CurTime() * 2)) * 80 + 175
            draw.SimpleText("L'adversaire choisit...", EPLIB.Fonts.Get(44, "Gotham Bold", true), x0 + w / 2, y0 + h / 2, Color(255, 255, 255, pulse), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
    end
end

-- ═══════════════════════════════════════════════════════════
-- BATTLESHIP
-- ═══════════════════════════════════════════════════════════
function ENT:DrawBattleship(x0, y0, w, h, clicking, gs)
    local sid = LocalPlayer():SteamID64()
    local playerNum = (sid == gs.player1) and 1 or (sid == gs.player2) and 2 or 0

    if gs.extra.subPhase == "placing" then
        self:DrawBSPlacing(x0, y0, w, h, clicking, gs, playerNum)
    else
        self:DrawBSShooting(x0, y0, w, h, clicking, gs, playerNum)
    end
end

function ENT:DrawBSPlacing(x0, y0, w, h, clicking, gs, playerNum)
    draw.SimpleText("BATAILLE NAVALE — Placement", EPLIB.Fonts.Get(44, "Gotham Bold", true), x0 + w / 2, y0 + 80, COL_BLUE, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

    if playerNum == 0 then
        draw.SimpleText("Les joueurs placent leurs navires...", EPLIB.Fonts.Get(32, "Gotham Bold", true), x0 + w / 2, y0 + h / 2, COL_DIM, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        return
    end

    local gridKey = playerNum == 1 and "grid1" or "grid2"
    local placedKey = playerNum == 1 and "placed1" or "placed2"
    local readyKey = playerNum == 1 and "ready1" or "ready2"
    local myGrid = gs.extra[gridKey] or {}

    if gs.extra[readyKey] then
        local pulse = math.abs(math.sin(CurTime() * 2)) * 80 + 175
        draw.SimpleText("En attente de l'adversaire...", EPLIB.Fonts.Get(36, "Gotham Bold", true), x0 + w / 2, y0 + h / 2, Color(255, 255, 255, pulse), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        return
    end

    local cellSize = 300
    local gridPx = cellSize * 7
    local gridX = x0 + w / 2 - gridPx / 2
    local gridY = y0 + 250

    -- Current ship to place
    local ships = gs.extra.ships or {3, 2, 2}
    local currentShip = nil
    local currentShipIdx = nil
    for idx, len in ipairs(ships) do
        if not (gs.extra[placedKey] or {})[idx] then
            currentShip = len
            currentShipIdx = idx
            break
        end
    end

    if currentShip then
        draw.SimpleText("Placez votre navire (" .. currentShip .. " cases) · [E] pour tourner", EPLIB.Fonts.Get(28, "Gotham Bold", true), x0 + w / 2, y0 + 180, COL_DIM, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end

    -- Rotation toggle
    if clicking and not self.cursorX then
        self.bsHorizontal = not self.bsHorizontal
    end

    local hoveredCell = nil
    for row = 0, 6 do
        for col = 0, 6 do
            local idx = row * 7 + col + 1
            local cx = gridX + col * cellSize
            local cy = gridY + row * cellSize

            local val = myGrid[idx] or 0
            local hover = self:IsInRect(cx, cy, cellSize, cellSize)
            if hover then hoveredCell = idx end

            local bg = COL_CARD
            if val > 0 then bg = Color(40, 140, 220, 180) end
            draw.RoundedBox(2, cx + 3, cy + 3, cellSize - 6, cellSize - 6, bg)
        end
    end

    -- Preview ship placement
    if hoveredCell and currentShip then
        local row = math.floor((hoveredCell - 1) / 7)
        local col = (hoveredCell - 1) % 7
        local previewCells = {}
        local valid = true

        for i = 0, currentShip - 1 do
            local r, c
            if self.bsHorizontal then
                r, c = row, col + i
            else
                r, c = row + i, col
            end
            if r > 6 or c > 6 then valid = false break end
            local cellIdx = r * 7 + c + 1
            if myGrid[cellIdx] and myGrid[cellIdx] > 0 then valid = false end
            previewCells[#previewCells + 1] = {row = r, col = c, idx = cellIdx}
        end

        if valid then
            for _, pc in ipairs(previewCells) do
                local cx = gridX + pc.col * cellSize
                local cy = gridY + pc.row * cellSize
                draw.RoundedBox(2, cx + 3, cy + 3, cellSize - 6, cellSize - 6, Color(40, 220, 140, 100))
            end

            if clicking and currentShipIdx then
                local cellIdxs = {}
                for _, pc in ipairs(previewCells) do cellIdxs[#cellIdxs + 1] = pc.idx end
                SendAction(self, 4, function()
                    EPLIB.Nets.WriteTable({shipIdx = currentShipIdx, cells = cellIdxs})
                end)
            end
        end
    end

    -- Rotate button
    local rbW, rbH = 500, 120
    local rbX = x0 + w / 2 - rbW / 2
    local rbY = y0 + h - 250
    local rbHover = self:IsInRect(rbX, rbY, rbW, rbH)
    draw.RoundedBox(8, rbX, rbY, rbW, rbH, rbHover and COL_CARD_HV or COL_CARD)
    draw.SimpleText("Tourner (" .. (self.bsHorizontal and "Horizontal" or "Vertical") .. ")", EPLIB.Fonts.Get(28, "Gotham Bold", true), rbX + rbW / 2, rbY + rbH / 2, COL_WHITE, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    if rbHover and clicking then
        self.bsHorizontal = not self.bsHorizontal
    end
end

function ENT:DrawBSShooting(x0, y0, w, h, clicking, gs, playerNum)
    local isMyTurn = gs.turn == playerNum
    self:DrawGameHeader(x0, y0, w, gs, COL_BLUE, isMyTurn)

    -- Two grids side by side: my grid (left), enemy shots (right)
    local cellSize = 200
    local gridPx = cellSize * 7
    local gap = 300
    local totalW = gridPx * 2 + gap
    local startX = x0 + (w - totalW) / 2
    local gridY = y0 + 350

    local myGridKey = playerNum == 1 and "grid1" or "grid2"
    local myShotsKey = playerNum == 1 and "shots1" or "shots2"
    local enemyShotsKey = playerNum == 1 and "shots2" or "shots1"

    -- Left: My ships + enemy shots on me
    draw.SimpleText("Vos navires", EPLIB.Fonts.Get(24, "Gotham Bold", true), startX + gridPx / 2, gridY - 40, COL_DIM, TEXT_ALIGN_CENTER, TEXT_ALIGN_BOTTOM)

    for row = 0, 6 do
        for col = 0, 6 do
            local idx = row * 7 + col + 1
            local cx = startX + col * cellSize
            local cy = gridY + row * cellSize

            local ship = (gs.extra[myGridKey] or {})[idx] or 0
            local shot = (gs.extra[enemyShotsKey] or {})[idx] or 0

            local bg = COL_CARD
            if ship > 0 then bg = Color(40, 140, 220, 160) end
            if shot == 1 then bg = Color(100, 100, 110) end -- miss
            if shot == 2 then bg = COL_RED end -- hit
            draw.RoundedBox(2, cx + 2, cy + 2, cellSize - 4, cellSize - 4, bg)
        end
    end

    -- Right: Shooting grid (enemy)
    local rightX = startX + gridPx + gap
    draw.SimpleText("Grille adverse", EPLIB.Fonts.Get(24, "Gotham Bold", true), rightX + gridPx / 2, gridY - 40, COL_DIM, TEXT_ALIGN_CENTER, TEXT_ALIGN_BOTTOM)

    for row = 0, 6 do
        for col = 0, 6 do
            local idx = row * 7 + col + 1
            local cx = rightX + col * cellSize
            local cy = gridY + row * cellSize

            local shot = (gs.extra[myShotsKey] or {})[idx] or 0
            local hover = self:IsInRect(cx, cy, cellSize, cellSize) and shot == 0 and isMyTurn

            local bg = COL_CARD
            if shot == 1 then bg = Color(100, 100, 110) end
            if shot == 2 then bg = COL_RED end
            if hover then bg = COL_CARD_HV end
            draw.RoundedBox(2, cx + 2, cy + 2, cellSize - 4, cellSize - 4, bg)

            if shot == 1 then
                draw.SimpleText("·", EPLIB.Fonts.Get(48, "Gotham Bold", true), cx + cellSize / 2, cy + cellSize / 2, COL_DIM, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            elseif shot == 2 then
                draw.SimpleText("✕", EPLIB.Fonts.Get(36, "Gotham Bold", true), cx + cellSize / 2, cy + cellSize / 2, COL_WHITE, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            end

            if hover and clicking then
                SendAction(self, 4, function()
                    EPLIB.Nets.WriteTable({cell = idx})
                end)
            end
        end
    end
end

-- ═══════════════════════════════════════════════════════════
-- CHESS (Échecs)
-- ═══════════════════════════════════════════════════════════
function ENT:DrawChess(x0, y0, w, h, clicking, gs)
    local sid = LocalPlayer():SteamID64()
    local playerNum = (sid == gs.player1) and 1 or (sid == gs.player2) and 2 or 0
    local isMyTurn = gs.turn == playerNum

    self:DrawGameHeader(x0, y0, w, gs, COL_ACCENT, isMyTurn)

    local cellSize = 300
    local gridPx = cellSize * 8
    local gridX = x0 + w / 2 - gridPx / 2
    local gridY = y0 + 350

    -- Flip board for player 2
    local function BoardIdx(row, col)
        if playerNum == 2 then
            row = 7 - row
            col = 7 - col
        end
        return row * 8 + col + 1
    end

    local clickedCell = nil

    for row = 0, 7 do
        for col = 0, 7 do
            local idx = BoardIdx(row, col)
            local cx = gridX + col * cellSize
            local cy = gridY + row * cellSize

            -- Checkered background
            local isLight = (row + col) % 2 == 0
            local bg = isLight and Color(60, 60, 68) or Color(40, 40, 46)

            -- Highlight selected
            if self.chessSelected == idx then
                bg = Color(140, 0, 255, 120)
            end

            local hover = self:IsInRect(cx, cy, cellSize, cellSize)
            if hover then bg = Color(bg.r + 15, bg.g + 15, bg.b + 15) end

            draw.RoundedBox(0, cx, cy, cellSize, cellSize, bg)

            -- Draw piece
            local piece = gs.board[idx] or 0
            if piece ~= 0 then
                local absPiece = math.abs(piece)
                local imgLetter = CHESS_IMAGES[absPiece] or "P"
                local colorName = piece > 0 and "Blue" or "Black"
                local imgName = "Tile " .. colorName .. " " .. imgLetter .. ".png"

                local pad = cellSize * 0.1
                local imgS = cellSize - pad * 2
                surface.SetDrawColor(255, 255, 255, 255)
                LYGLIB.DrawMaterial(imgName, cx + pad, cy + pad, imgS, imgS)
            end

            if hover and clicking then
                clickedCell = idx
            end
        end
    end

    -- Handle click logic
    if clickedCell and isMyTurn then
        local piece = gs.board[clickedCell] or 0
        if self.chessSelected then
            -- Try to move
            if clickedCell ~= self.chessSelected then
                local from = self.chessSelected
                local to = clickedCell
                SendAction(self, 4, function()
                    EPLIB.Nets.WriteTable({from = from, to = to})
                end)
            end
            self.chessSelected = nil
        else
            -- Select piece
            if piece ~= 0 then
                local isMyPiece = (playerNum == 1 and piece > 0) or (playerNum == 2 and piece < 0)
                if isMyPiece then
                    self.chessSelected = clickedCell
                end
            end
        end
    end

    -- Player indicators
    self:DrawPlayerIndicators(x0, y0, w, h, gs, playerNum)
end

-- ═══════════════════════════════════════════════════════════
-- Shared drawing helpers
-- ═══════════════════════════════════════════════════════════
function ENT:IsInRect(rx, ry, rw, rh)
    if not self.cursorX or not self.cursorY then return false end
    return self.cursorX >= rx and self.cursorX <= rx + rw
       and self.cursorY >= ry and self.cursorY <= ry + rh
end

function ENT:DrawGameHeader(x0, y0, w, gs, accentCol, isMyTurn)
    local gdata = GAMES[gs.game]
    if not gdata then return end

    draw.RoundedBox(0, x0, y0, w, 120, Color(15, 15, 18))
    draw.RoundedBox(0, x0, y0 + 116, w, 4, accentCol)
    draw.SimpleText(gdata.name, EPLIB.Fonts.Get(44, "Gotham Bold", true), x0 + 60, y0 + 60, accentCol, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

    local turnText = isMyTurn and "VOTRE TOUR" or "TOUR ADVERSE"
    local turnCol = isMyTurn and COL_GREEN or COL_RED
    draw.SimpleText(turnText, EPLIB.Fonts.Get(32, "Gotham Bold", true), x0 + w - 60, y0 + 60, turnCol, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
end

function ENT:DrawPlayerIndicators(x0, y0, w, h, gs, playerNum)
    local p1Name, p2Name = "Joueur 1", "Joueur 2"
    for _, ply in ipairs(player.GetAll()) do
        if ply:SteamID64() == gs.player1 then p1Name = ply:Nick() end
        if ply:SteamID64() == gs.player2 then p2Name = ply:Nick() end
    end

    local indY = y0 + h - 120
    local indH = 80

    -- Player 1
    local p1Col = gs.turn == 1 and COL_GREEN or COL_DIM
    draw.RoundedBox(6, x0 + 40, indY, 10, indH, p1Col)
    draw.SimpleText(p1Name, EPLIB.Fonts.Get(28, "Gotham Bold", true), x0 + 70, indY + indH / 2, p1Col, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

    -- Player 2
    local p2Col = gs.turn == 2 and COL_RED or COL_DIM
    draw.SimpleText(p2Name, EPLIB.Fonts.Get(28, "Gotham Bold", true), x0 + w - 70, indY + indH / 2, p2Col, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
    draw.RoundedBox(6, x0 + w - 50, indY, 10, indH, p2Col)
end
