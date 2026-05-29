--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_load/lua/lyg_load/client/cl_load.lua
	trace: addons/lyg_load/lua/autorun/loader_ep_lyg_load.lua:9: in function 'ClientFile'
	addons/lyg_load/lua/autorun/loader_ep_lyg_load.lua:33: in main chunk
]]

LYGLoad.currentModel = "Initialisation..."
LYGLoad.progress = 0
LYGLoad.precacheend = true
LYGLoad.currentStep = ""
LYGLoad.currentDetail = ""

local bg = Material("materials/queue/background.jpg")
local logo = Material("materials/icons/lygico.png")

local BG_COLOR     = Color(41, 39, 39, 250)
local HEADER_COLOR = Color(61, 61, 61, 96)
local TEXT_DIM     = Color(180, 185, 195)
local STEP_DONE    = Color(62, 171, 68)
local STEP_ACTIVE  = Color(235, 145, 50)
local STEP_PENDING = Color(100, 100, 110)
local DARK_OVERLAY = Color(0, 0, 0, 150)

-- Loading steps definition
LYGLoad.Steps = {
    { id = "sync",    label = "Synchronisation de vos données",  done = false, active = false },
    { id = "player",  label = "Chargement du joueur",            done = false, active = false },
    { id = "map",     label = "Précache de la map",              done = false, active = false },
    { id = "precache", label = "Précache des modèles",           done = false, active = false },
    { id = "images",  label = "Récupération des images",         done = false, active = false },
}

function LYGLoad.SetStep(stepId, active, done)
    for _, step in ipairs(LYGLoad.Steps) do
        if step.id == stepId then
            step.active = active
            step.done = done
        end
    end
end

function LYGLoad.GetImagesToPrecache()
    local images = {}

    -- Images from lyg_img entities
    for _, ent in ipairs(ents.FindByClass("lyg_img")) do
        if IsValid(ent) then
            local img = ent:GetEPLibNWVar("ImageName", nil)
            if img and img ~= "" then
                images[img] = true
            end
        end
    end

    -- LYGLIB UI images (close button, etc.)
    images["close.png"] = true

    return table.GetKeys(images)
end


function LYGLoad.OpenMenu()
    if IsValid(LYGLoad.precacheFrame) then LYGLoad.precacheFrame:Remove() end

    local ACCENT = EPLIB.Colors.Get("orange") or Color(235, 145, 50)
    local GREEN  = EPLIB.Colors.Get("green") or Color(62, 171, 68)

    LYGLoad.precacheFrame = vgui.Create("DFrame")
    LYGLoad.precacheFrame:SetSize(ScrW(), ScrH())
    LYGLoad.precacheFrame:Center()
    LYGLoad.precacheFrame:ShowCloseButton(false)
    LYGLoad.precacheFrame:SetDraggable(false)
    LYGLoad.precacheFrame:SetTitle("")
    LYGLoad.precacheFrame:MakePopup()

    -- Card central
    local cardW, cardH = ss(700), ss(660)
    local card = vgui.Create("DPanel", LYGLoad.precacheFrame)
    card:SetSize(cardW, cardH)
    card:Center()
    card.Paint = function(self, w, h)
        draw.RoundedBox(ss(8), 0, 0, w, h, BG_COLOR)

        -- Header bar
        draw.RoundedBoxEx(ss(8), 0, 0, w, ss(50), HEADER_COLOR, true, true, false, false)
        draw.SimpleText(
            "Optimisation de votre jeu",
            EPLIB.Fonts.Get(10, "Gotham Bold", true),
            w / 2, ss(25),
            color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER
        )

        -- Accent line under header
        draw.RoundedBox(0, ss(2), ss(50), w - ss(4), ss(2), ACCENT)
    end

    -- Logo
    local logoSize = ss(160)
    local logoPanel = vgui.Create("DPanel", card)
    logoPanel:SetSize(logoSize, logoSize * 0.6)
    logoPanel:SetPos(cardW / 2 - logoSize / 2, ss(62))
    logoPanel.Paint = function(self, w, h)
        surface.SetDrawColor(color_white)
        surface.SetMaterial(logo)
        surface.DrawTexturedRect(0, 0, w, h)
    end

    -- Steps list panel
    local stepsY = ss(165)
    local stepH = ss(36)
    local stepsPanel = vgui.Create("DPanel", card)
    stepsPanel:SetPos(ss(60), stepsY)
    stepsPanel:SetSize(cardW - ss(120), stepH * #LYGLoad.Steps + ss(10))
    stepsPanel.Paint = function(self, w, h)
        for i, step in ipairs(LYGLoad.Steps) do
            local y = (i - 1) * stepH

            -- Step icon (dot)
            local dotX, dotY = ss(6), y + stepH / 2
            local dotR = ss(5)
            local col = STEP_PENDING

            if step.done then
                col = STEP_DONE
            elseif step.active then
                col = STEP_ACTIVE
            end

            draw.RoundedBox(dotR, dotX - dotR, dotY - dotR, dotR * 2, dotR * 2, col)

            -- Connecting line
            if i < #LYGLoad.Steps then
                local lineCol = step.done and STEP_DONE or Color(60, 60, 65)
                draw.RoundedBox(0, dotX - ss(1), dotY + dotR, ss(2), stepH - dotR * 2, lineCol)
            end

            -- Step label
            local textCol = color_white
            if step.done then
                textCol = STEP_DONE
            elseif step.active then
                textCol = STEP_ACTIVE
            else
                textCol = STEP_PENDING
            end

            local font = (step.active and not step.done) and EPLIB.Fonts.Get(7, "Gotham Bold", true) or EPLIB.Fonts.Get(7, "Gotham Bold", true)
            draw.SimpleText(step.label, font, ss(24), y + stepH / 2, textCol, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

            -- Checkmark for done
            if step.done then
                draw.SimpleText("✓", EPLIB.Fonts.Get(7, "Gotham Bold", true), w - ss(5), y + stepH / 2, STEP_DONE, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
            end

            -- Spinner for active
            if step.active and not step.done then
                local spinAngle = CurTime() * 200 % 360
                local spinX, spinY = w - ss(12), y + stepH / 2
                local spinR = ss(7)
                surface.SetDrawColor(STEP_ACTIVE)
                draw.NoTexture()
                surface.DrawArc(spinX, spinY, spinR - ss(2), spinR, spinAngle, spinAngle + 270, 8)
            end
        end
    end

    -- Detail label (current item being processed)
    local detailY = stepsY + stepH * #LYGLoad.Steps + ss(20)
    local detailLabel = vgui.Create("DPanel", card)
    detailLabel:SetPos(ss(30), detailY)
    detailLabel:SetSize(cardW - ss(60), ss(28))
    detailLabel.Paint = function(self, w, h)
        local text = LYGLoad.currentDetail or ""
        if #text > 60 then
            text = "..." .. string.sub(text, -57)
        end
        draw.SimpleText(
            text,
            EPLIB.Fonts.Get(5, "Gotham Bold", true),
            w / 2, h / 2,
            TEXT_DIM, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER
        )
    end

    -- Model preview
    if IsValid(LYGLoad.modelPanel) then LYGLoad.modelPanel:Remove() end

    local modelSize = ss(150)
    local modelY = detailY + ss(32)
    LYGLoad.modelPanel = vgui.Create("DModelPanel", card)
    LYGLoad.modelPanel:SetSize(modelSize, modelSize)
    LYGLoad.modelPanel:SetPos(cardW / 2 - modelSize / 2, modelY)
    LYGLoad.modelPanel:SetModel("models/props_borealis/bluebarrel001.mdl")
    LYGLoad.modelPanel:SetCamPos(Vector(150, 150, 150))
    LYGLoad.modelPanel:SetVisible(false)
    function LYGLoad.modelPanel:LayoutEntity(ent)
        ent:SetAngles(Angle(0, RealTime() * 50 % 360, 0))
    end

    -- Image preview panel (for LYGLIB images)
    if IsValid(LYGLoad.imagePreview) then LYGLoad.imagePreview:Remove() end

    local imgPreviewSize = ss(150)
    LYGLoad.imagePreview = vgui.Create("DPanel", card)
    LYGLoad.imagePreview:SetSize(imgPreviewSize, imgPreviewSize)
    LYGLoad.imagePreview:SetPos(cardW / 2 - imgPreviewSize / 2, modelY)
    LYGLoad.imagePreview:SetVisible(false)
    LYGLoad.currentPreviewImage = nil
    LYGLoad.imagePreview.Paint = function(self, w, h)
        local imgName = LYGLoad.currentPreviewImage
        if not imgName then return end
        LYGLIB.DrawMaterial(imgName, 0, 0, w, h)
    end

    -- Progress bar (LYG:ProgressBar)
    local barW = cardW - ss(80)
    local barY = cardH - ss(90)
    local progressBar = vgui.Create("LYG:ProgressBar", card)
    progressBar:SetPos(ss(40), barY)
    progressBar:SetSize(barW, ss(44))
    progressBar:SetLabel("Progression")
    progressBar:SetSuffix("%")
    progressBar:SetBarColor(GREEN)
    progressBar:SetStriped(true)
    progressBar:SetAnimated(true)
    progressBar:SetShowGlow(true)
    progressBar:SetShowPercentage(true)
    progressBar:SetValue(0)
    LYGLoad.progressBar = progressBar

    -- Counter label
    local counterLabel = vgui.Create("DPanel", card)
    counterLabel:SetPos(ss(40), barY + ss(48))
    counterLabel:SetSize(barW, ss(24))
    counterLabel.Paint = function(self, w, h)
        local text = LYGLoad.counterText or ""
        draw.SimpleText(
            text,
            EPLIB.Fonts.Get(5, "Gotham", true),
            w / 2, h / 2,
            TEXT_DIM, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER
        )
    end

    -- Background paint (fullscreen bg image + overlay)
    LYGLoad.precacheFrame.Paint = function(self, w, h)
        surface.SetDrawColor(color_white)
        surface.SetMaterial(bg)
        surface.DrawTexturedRect(0, 0, w, h)

        draw.RoundedBox(0, 0, 0, w, h, DARK_OVERLAY)
    end
end


function LYGLoad.StartPrecaching()
    net.Start("LYGLoad:StartPreCache")
    net.SendToServer()

    -- Phase 1: Synchronisation des données
    LYGLoad.SetStep("sync", true, false)
    LYGLoad.currentDetail = "Connexion au serveur..."
    LYGLoad.counterText = ""
    if IsValid(LYGLoad.progressBar) then LYGLoad.progressBar:SetValue(0) end

    timer.Simple(2, function()
        LYGLoad.currentDetail = "Récupération de vos informations..."
        if IsValid(LYGLoad.progressBar) then LYGLoad.progressBar:SetValue(0.04) end

        timer.Simple(2, function()
            LYGLoad.SetStep("sync", false, true)
            if IsValid(LYGLoad.progressBar) then LYGLoad.progressBar:SetValue(0.08) end

            -- Phase 2: Chargement du joueur
            LYGLoad.SetStep("player", true, false)
            LYGLoad.currentDetail = "Préparation de votre personnage..."

            timer.Simple(2, function()
                LYGLoad.currentDetail = "Chargement de l'inventaire..."
                if IsValid(LYGLoad.progressBar) then LYGLoad.progressBar:SetValue(0.12) end

                timer.Simple(2, function()
                    LYGLoad.SetStep("player", false, true)
                    if IsValid(LYGLoad.progressBar) then LYGLoad.progressBar:SetValue(0.15) end

                    -- Phase 3: Précache de la map
                    LYGLoad.PrecacheMap()
                end)
            end)
        end)
    end)
end


function LYGLoad.PrecacheImages()
    LYGLoad.SetStep("images", true, false)
    LYGLoad.currentDetail = "Détection des images..."

    -- Show image preview, hide model panel
    if IsValid(LYGLoad.imagePreview) then LYGLoad.imagePreview:SetVisible(true) end
    if IsValid(LYGLoad.modelPanel) then LYGLoad.modelPanel:SetVisible(false) end

    local imageList = LYGLoad.GetImagesToPrecache()
    local totalImages = #imageList
    local imgIndex = 1

    if totalImages == 0 then
        LYGLoad.currentDetail = "Aucune image à charger"
        LYGLoad.SetStep("images", false, true)
        if IsValid(LYGLoad.progressBar) then LYGLoad.progressBar:SetValue(1) end
        if IsValid(LYGLoad.imagePreview) then LYGLoad.imagePreview:SetVisible(false) end

        timer.Simple(0.5, function()
            LYGLoad.FinishLoading()
        end)
        return
    end

    local function precacheNextImage()
        if imgIndex > totalImages then
            LYGLoad.SetStep("images", false, true)
            LYGLoad.currentDetail = totalImages .. " images chargées"
            if IsValid(LYGLoad.progressBar) then LYGLoad.progressBar:SetValue(1) end
            if IsValid(LYGLoad.imagePreview) then LYGLoad.imagePreview:SetVisible(false) end

            timer.Simple(0.5, function()
                LYGLoad.FinishLoading()
            end)
            return
        end

        local imgName = imageList[imgIndex]
        LYGLoad.currentDetail = imgName
        LYGLoad.counterText = imgIndex .. " / " .. totalImages .. " images"
        LYGLoad.currentPreviewImage = imgName

        local imgProgress = 0.90 + (imgIndex / totalImages) * 0.10
        if IsValid(LYGLoad.progressBar) then LYGLoad.progressBar:SetValue(imgProgress) end

        -- Trigger LYGLIB download/cache
        LYGLIB.GetMaterial(imgName)

        imgIndex = imgIndex + 1
        timer.Simple(0.5, precacheNextImage)
    end

    precacheNextImage()
end

function LYGLoad.PrecacheMap()
    LYGLoad.SetStep("map", true, false)
    LYGLoad.currentDetail = "Téléportation vers les zones de la map..."
    LYGLoad.counterText = ""
    if IsValid(LYGLoad.progressBar) then LYGLoad.progressBar:SetValue(0.15) end

    -- Request first teleport
    net.Start("LYGLoad:MapTP")
    net.SendToServer()
end

net.Receive("LYGLoad:MapTPDone", function()
    local currentIndex = net.ReadUInt(8)
    local totalPositions = net.ReadUInt(8)

    if currentIndex == 0 then
        -- All positions visited
        LYGLoad.SetStep("map", false, true)
        LYGLoad.currentDetail = totalPositions .. " zones chargées"
        LYGLoad.counterText = totalPositions .. " / " .. totalPositions .. " zones"
        if IsValid(LYGLoad.progressBar) then LYGLoad.progressBar:SetValue(0.30) end

        timer.Simple(1, function()
            LYGLoad.PrecacheModels()
        end)
        return
    end

    local mapProgress = 0.15 + (currentIndex / totalPositions) * 0.15
    if IsValid(LYGLoad.progressBar) then LYGLoad.progressBar:SetValue(mapProgress) end
    LYGLoad.currentDetail = "Rendu de la zone " .. currentIndex .. " / " .. totalPositions
    LYGLoad.counterText = currentIndex .. " / " .. totalPositions .. " zones"

    -- Wait 3 seconds for the client to render the area, then request next position
    timer.Simple(3, function()
        net.Start("LYGLoad:MapTP")
        net.SendToServer()
    end)
end)


function LYGLoad.PrecacheModels()
    LYGLoad.SetStep("precache", true, false)

    -- Show model panel, hide image preview
    if IsValid(LYGLoad.imagePreview) then LYGLoad.imagePreview:SetVisible(false) end
    if IsValid(LYGLoad.modelPanel) then
        LYGLoad.modelPanel:SetVisible(true)
    end

    local mdlList = table.GetKeys(LYGLoad.Config.mdl)
    local total = #mdlList
    if total == 0 then
        LYGLoad.SetStep("precache", false, true)
        LYGLoad.FinishLoading()
        return
    end

    local index = 1
    local FALLBACK = "models/props_c17/oildrum001.mdl"

    local function precacheNext()
        if index > total then
            LYGLoad.SetStep("precache", false, true)
            LYGLoad.currentDetail = "Tous les modèles sont chargés"
            LYGLoad.counterText = total .. " / " .. total .. " modèles"
            if IsValid(LYGLoad.progressBar) then LYGLoad.progressBar:SetValue(0.90) end

            timer.Simple(1, function()
                LYGLoad.PrecacheImages()
            end)
            return
        end

        local mdl = mdlList[index]
        local cfg = LYGLoad.Config.mdl[mdl]

        LYGLoad.currentDetail = mdl
        LYGLoad.counterText = index .. " / " .. total .. " modèles"

        if IsValid(LYGLoad.modelPanel) then
            if isstring(mdl) and util.IsValidModel(mdl) then
                LYGLoad.modelPanel:SetModel(mdl)
            else
                LYGLoad.modelPanel:SetModel(FALLBACK)
            end
        end

        local mdlProgress = 0.30 + (index / total) * 0.60
        LYGLoad.progress = mdlProgress
        if IsValid(LYGLoad.progressBar) then LYGLoad.progressBar:SetValue(mdlProgress) end

        if isstring(mdl) and util.IsValidModel(mdl) then
            util.PrecacheModel(mdl)
        end

        index = index + 1

        timer.Simple(cfg.time or 5, function()
            precacheNext()
        end)
    end

    precacheNext()
end


function LYGLoad.FinishLoading()
    LYGLoad.currentDetail = "Finalisation..."
    net.Start("LYGLoad:EndPreCache")
    net.SendToServer()
end

net.Receive("LYGLoad:EndPreCacheResult", function()
    local success = net.ReadBool()
    if success then
        if IsValid(LYGLoad.precacheFrame) then
            LYGLoad.precacheFrame:Remove()
        end
        LYGLoad.precacheend = true
        hook.Run("LYGLoad:EndLoad")
    end
end)


hook.Add("PreDrawOpaqueRenderables", "LYGLoad:BlockEnts", function()
    if LYGLoad.precacheend == false then
        return true
    else
        return false
    end
end)


hook.Add("InitPostEntity", "LYGLoad:Cache", function()
    hook.Add("HUDPaint", "LYGLoad:SafeLoad", function()
        surface.SetDrawColor(color_white)
        surface.SetMaterial(bg)
        surface.DrawTexturedRect(0, 0, ScrW(), ScrH())

        if IsValid(LocalPlayer()) and LocalPlayer():GetActiveWeapon() then
            hook.Remove("HUDPaint", "LYGLoad:SafeLoad")
            timer.Simple(12, function()
                LYGLoad.OpenMenu()
                LYGLoad.StartPrecaching()
            end)
        end
    end)
end)