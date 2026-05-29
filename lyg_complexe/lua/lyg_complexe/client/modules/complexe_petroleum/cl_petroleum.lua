--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/lyg_complexe/client/modules/complexe_petroleum/cl_petroleum.lua
	trace: addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:7: in function 'ClientFile'
	addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:72: in main chunk
]]

-- ═══════════════════════════════════════════════════════════
-- PETROLEUM MODULE — Client
-- Réception données, placement extracteur, HUD barils
-- ═══════════════════════════════════════════════════════════

LYGComplexe.PetroleumStock = 0
LYGComplexe.PetroleumExtractorCount = 0
LYGComplexe.PetroleumCarrying = 0
LYGComplexe.PetroleumPrice = 0
LYGComplexe.PetroleumPriceTrend = 0
LYGComplexe.PetroleumPriceHistory = {}
LYGComplexe.PetroleumZonesData = {}

-- Placement state
local placingExtractor = false
local placementPos = Vector(0, 0, 0)
local placementAng = Angle(0, 0, 0)
local placementValid = false
local placementModel = nil

-- ═══════════════════════════════════════════════════════════
-- NET: Receive data sync
-- ═══════════════════════════════════════════════════════════
net.Receive("LYGComplexe:PetroleumSync", function()
    LYGComplexe.PetroleumStock = net.ReadUInt(16)
    LYGComplexe.PetroleumExtractorCount = net.ReadUInt(8)
    LYGComplexe.PetroleumCarrying = net.ReadUInt(8)
end)

net.Receive("LYGComplexe:PetroleumZonesSync", function()
    local count = net.ReadUInt(8)
    LYGComplexe.PetroleumZonesData = {}
    for i = 1, count do
        LYGComplexe.PetroleumZonesData[i] = {
            currentOil = net.ReadUInt(16),
        }
    end
end)

net.Receive("LYGComplexe:PetroleumMarketSync", function()
    LYGComplexe.PetroleumPrice = net.ReadUInt(32)
    LYGComplexe.PetroleumPriceTrend = net.ReadFloat()

    local historyCount = net.ReadUInt(8)
    LYGComplexe.PetroleumPriceHistory = {}
    for i = 1, historyCount do
        LYGComplexe.PetroleumPriceHistory[i] = net.ReadUInt(32)
    end
end)

-- ═══════════════════════════════════════════════════════════
-- PLACEMENT: 3D Extracteur ghost
-- ═══════════════════════════════════════════════════════════
function LYGComplexe:StartPlacingExtractor()
    if LYGComplexe.PetroleumExtractorCount <= 0 then
        LYGUI.sendNotification("Vous n'avez aucun extracteur disponible !", LYGUIorange)
        return
    end

    placingExtractor = true
    placementModel = ClientsideModel(LYGComplexe.Config.Petroleum.Extractor.Model)
    if IsValid(placementModel) then
        placementModel:SetNoDraw(true)
        placementModel:SetRenderMode(RENDERMODE_TRANSALPHA)
    end
end

function LYGComplexe:StopPlacingExtractor()
    placingExtractor = false
    if IsValid(placementModel) then
        placementModel:Remove()
        placementModel = nil
    end
end

function LYGComplexe:IsPlacingExtractor()
    return placingExtractor
end

local function IsPlacementValid(pos)
    local inZone = false
    for _, zone in ipairs(LYGComplexe.Config.Petroleum.Zones) do
        if pos:DistToSqr(zone.pos) <= zone.radius * zone.radius then
            inZone = true
            break
        end
    end
    if not inZone then return false end

    local cfg = LYGComplexe.Config.Petroleum.Extractor
    for _, ent in ipairs(ents.FindByClass("lyg_cp_extractor")) do
        if ent:GetPos():DistToSqr(pos) < cfg.PlacementRange * cfg.PlacementRange then
            return false
        end
    end

    return true
end

hook.Add("PostDrawOpaqueRenderables", "LYGComplexe:PetroleumPlacement", function()
    local lp = LocalPlayer()
    if not IsValid(lp) then return end

    -- Only show zones if player has extractors in inventory
    local hasExtractors = (LYGComplexe.PetroleumExtractorCount or 0) > 0
    if hasExtractors then
        local zones = LYGComplexe.Config.Petroleum.Zones
        if zones then
            for _, zone in ipairs(zones) do
                local dist = lp:GetPos():DistToSqr(zone.pos)
                if dist < 5000 * 5000 then
                    local alpha = math.Clamp(1 - (math.sqrt(dist) / 5000), 0.1, 0.6)
                    render.SetColorModulation(0, 1, 0)
                    render.SetBlend(alpha * 0.3)

                    local sphereMat = Material("models/wireframe")
                    render.SetMaterial(sphereMat)
                    render.DrawSphere(zone.pos, zone.radius, 30, 30, Color(0, 255, 0, 60))

                    render.SetBlend(alpha * 0.15)
                    render.DrawSphere(zone.pos, zone.radius, 30, 30, Color(0, 255, 0, 30))
                    render.DrawSphere(zone.pos, -zone.radius, 30, 30, Color(0, 255, 0, 30))

                    render.SetColorModulation(1, 1, 1)
                    render.SetBlend(1)

                    -- Zone name label above
                    local labelPos = zone.pos + Vector(0, 0, zone.radius + 50)
                    local labelAng = (lp:EyePos() - labelPos):Angle()
                    labelAng:RotateAroundAxis(labelAng:Right(), 90)
                    labelAng:RotateAroundAxis(labelAng:Up(), -90)

                    cam.Start3D2D(labelPos, Angle(0, labelAng.y, 90), 1)
                        draw.SimpleText(zone.name, EPLIB.Fonts.Get(14, "Gotham Bold", true), 0, 0, Color(0, 255, 0, 200), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
                        draw.SimpleText("Zone Pétrole", EPLIB.Fonts.Get(8, "Gotham Bold", true), 0, 40, Color(0, 255, 0, 120), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
                    cam.End3D2D()
                end
            end
        end
    end

    if not placingExtractor then return end
    if not IsValid(placementModel) then return end

    local lp = LocalPlayer()
    if not IsValid(lp) then return end

    -- Trace from eye
    local tr = util.TraceLine({
        start = lp:GetShootPos(),
        endpos = lp:GetShootPos() + lp:GetAimVector() * 500,
        filter = lp,
        mask = MASK_SOLID_BRUSHONLY,
    })

    if tr.Hit then
        placementPos = tr.HitPos
        placementAng = Angle(0, lp:EyeAngles().y, 0)
        placementValid = IsPlacementValid(placementPos)
    else
        placementValid = false
    end

    -- Draw ghost model
    placementModel:SetPos(placementPos)
    placementModel:SetAngles(placementAng)

    local color = placementValid and Color(0, 255, 0, 100) or Color(255, 0, 0, 100)
    render.SetColorModulation(color.r / 255, color.g / 255, color.b / 255)
    render.SetBlend(0.5)
    placementModel:DrawModel()
    render.SetColorModulation(1, 1, 1)
    render.SetBlend(1)

    -- Draw label
    local labelPos = placementPos + Vector(0, 0, 60)
    local labelAng = (lp:EyePos() - labelPos):Angle()
    labelAng:RotateAroundAxis(labelAng:Right(), 90)
    labelAng:RotateAroundAxis(labelAng:Up(), -90)

    cam.Start3D2D(labelPos, Angle(0, labelAng.y, 90), 0.08)
        if placementValid then
            draw.SimpleText("CLIC GAUCHE POUR PLACER", EPLIB.Fonts.Get(10, "Gotham Bold", true), 0, 0, Color(0, 255, 0), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        else
            draw.SimpleText("POSITION INVALIDE", EPLIB.Fonts.Get(10, "Gotham Bold", true), 0, 0, Color(255, 0, 0), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            draw.SimpleText("(Zone de pétrole requise)", EPLIB.Fonts.Get(7, "Gotham Bold", true), 0, 30, Color(255, 100, 100), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
    cam.End3D2D()
end)

hook.Add("Think", "LYGComplexe:PetroleumPlacementInput", function()
    if not placingExtractor then return end

    local lp = LocalPlayer()
    if not IsValid(lp) then return end

    if input.IsMouseDown(MOUSE_LEFT) and placementValid then
        net.Start("LYGComplexe:PlaceExtractor")
        net.WriteVector(placementPos)
        net.WriteAngle(placementAng)
        net.SendToServer()
        LYGComplexe:StopPlacingExtractor()
        return
    end

    if input.IsMouseDown(MOUSE_RIGHT) or input.IsKeyDown(KEY_R) then
        LYGComplexe:StopPlacingExtractor()
        return
    end
end)

local nextPlacementToggle = 0
hook.Add("Think", "LYGComplexe:PetroleumPlacementToggle", function()
    if not IsValid(LocalPlayer()) then return end
    if not input.IsKeyDown(KEY_G) then return end
    if CurTime() < nextPlacementToggle then return end
    if vgui.CursorVisible() then return end
    nextPlacementToggle = CurTime() + 0.3

    if LYGComplexe.PetroleumExtractorCount > 0 then
        if placingExtractor then
            LYGComplexe:StopPlacingExtractor()
        else
            LYGComplexe:StartPlacingExtractor()
        end
    end
end)

-- ═══════════════════════════════════════════════════════════
-- HUD: Barils transportés + Extracteurs en inventaire
-- ═══════════════════════════════════════════════════════════
hook.Add("HUDPaint", "LYGComplexe:PetroleumHUD", function()
    local lp = LocalPlayer()
    if not IsValid(lp) then return end

    local carrying = LYGComplexe.PetroleumCarrying or 0
    local extractors = LYGComplexe.PetroleumExtractorCount or 0

    if carrying <= 0 and extractors <= 0 then return end

    local x = ScrW() / 2
    local baseY = ScrH() - ss(120)

    if extractors > 0 then
        local extW = ss(220)
        local extH = ss(45)
        local extY = baseY - (carrying > 0 and ss(55) or 0)

        draw.RoundedBox(0, x - extW / 2, extY, extW, extH, Color(20, 20, 25, 200))
        draw.RoundedBoxEx(ss(4), x - extW / 2, extY, extW, ss(3), EPLIB.Colors.Get("orange"), true, true, false, false)

        local maxOwned = LYGComplexe.Config.Petroleum.Extractor.MaxOwned
        draw.SimpleText("Extracteurs : " .. extractors .. " / " .. maxOwned, EPLIB.Fonts.Get(7, "Gotham Bold", true), x, extY + extH / 2 - ss(4), color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        local pulse = math.abs(math.sin(CurTime() * 2)) * 100 + 155
        draw.SimpleText("[G] Placer", EPLIB.Fonts.Get(5, "Gotham Bold", true), x, extY + extH - ss(6), EPLIB.Colors.Get("orange"), TEXT_ALIGN_CENTER, TEXT_ALIGN_BOTTOM)
    end

    -- HUD Barils transportés
    if carrying > 0 then
        local bgW = ss(200)
        local bgH = ss(50)

        draw.RoundedBox(0, x - bgW / 2, baseY, bgW, bgH, Color(20, 20, 25, 200))
        draw.RoundedBoxEx(ss(4), x - bgW / 2, baseY, bgW, ss(3), EPLIB.Colors.Get("orange"), true, true, false, false)
        local maxCarry = LYGComplexe.Config.Petroleum.Barrel.CarryMax
        draw.SimpleText("Barils : " .. carrying .. " / " .. maxCarry, EPLIB.Fonts.Get(8, "Gotham Bold", true), x, baseY + bgH / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        if carrying >= maxCarry then
            local pulse = math.abs(math.sin(CurTime() * 2)) * 150 + 100
            draw.SimpleText("Retournez à la cuve !", EPLIB.Fonts.Get(6, "Gotham Bold", true), x, baseY + bgH + ss(8), EPLIB.Colors.Get("orange", pulse), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
        end
    end
end)

-- ═══════════════════════════════════════════════════════════
-- HUD: Placement mode indicator
-- ═══════════════════════════════════════════════════════════
hook.Add("HUDPaint", "LYGComplexe:PetroleumPlacementHUD", function()
    if not placingExtractor then return end

    local x = ScrW() / 2
    local y = ss(80)

    draw.RoundedBox(0, x - ss(180), y, ss(360), ss(40), Color(20, 20, 25, 220))
    draw.RoundedBoxEx(ss(4), x - ss(180), y, ss(360), ss(3), EPLIB.Colors.Get("orange"), true, true, false, false)

    draw.SimpleText("MODE PLACEMENT EXTRACTEUR", EPLIB.Fonts.Get(8, "Gotham Bold", true), x, y + ss(20), EPLIB.Colors.Get("orange"), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    draw.SimpleText("Clic gauche = Placer  ·  Clic droit = Annuler", EPLIB.Fonts.Get(5, "Gotham Bold", true), x, y + ss(42), Color(180, 180, 180), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
end)
