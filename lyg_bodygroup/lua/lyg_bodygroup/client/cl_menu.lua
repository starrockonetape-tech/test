--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_bodygroup/lua/lyg_bodygroup/client/cl_menu.lua
	trace: addons/lyg_bodygroup/lua/autorun/loader_ep_lyg_bodygroup.lua:33: in function 'loadFiles'
	addons/lyg_bodygroup/lua/autorun/loader_ep_lyg_bodygroup.lua:45: in main chunk
]]

LYGBodyGroup = LYGBodyGroup or {}

local COLORS = {
    orange         = Color(255, 153, 0),
    orange_hover   = Color(255, 180, 50),
    orange_dark    = Color(174, 99, 0),
    bg_dark        = Color(13, 13, 13, 157),
    bg_dark_solid  = Color(30, 30, 30, 200),
    bg_panel       = Color(50, 50, 50, 200),
    bg_row_odd     = Color(50, 50, 50, 100),
    bg_row_hover   = Color(60, 60, 60, 180),
    bg_header      = Color(70, 70, 70, 80),
    bg_slider      = Color(40, 40, 40, 200),
    bg_slider_track = Color(60, 60, 60, 255),
    white          = Color(255, 255, 255),
    white_alpha    = Color(255, 255, 255, 197),
    text_hint      = Color(214, 214, 214, 159),
    text_gray      = Color(150, 150, 150),
    overlay_white  = Color(255, 255, 255, 4),
    btn_save       = Color(25, 211, 118, 150),
    btn_save_hover = Color(59, 247, 153, 200),
    btn_cancel     = Color(255, 87, 87, 231),
    btn_cancel_hover = Color(253, 68, 68, 200),
    btn_preset     = Color(88, 101, 242, 200),
    btn_preset_hover = Color(108, 121, 255, 230),
    selected       = Color(0, 200, 100),
}

local ADDON_NAME = "lyg_bodygroup"

LYGBodyGroup.Presets = LYGBodyGroup.Presets or {}

function LYGBodyGroup.Presets:Load()
    return EPLIB.Datas.Get(ADDON_NAME, "presets") or {}
end

function LYGBodyGroup.Presets:Save(presets)
    EPLIB.Datas.Set(ADDON_NAME, "presets", presets)
end

function LYGBodyGroup.Presets:GetForModel(model)
    local presets = self:Load()
    return presets[model] or {}
end

function LYGBodyGroup.Presets:SaveForModel(model, presetName, data)
    local presets = self:Load()
    if not presets[model] then
        presets[model] = {}
    end
    presets[model][presetName] = {
        bodygroups = data.bodygroups or {},
        skin = data.skin or 0,
        created = os.time()
    }
    self:Save(presets)
end

function LYGBodyGroup.Presets:DeleteForModel(model, presetName)
    local presets = self:Load()
    if presets[model] and presets[model][presetName] then
        presets[model][presetName] = nil
        self:Save(presets)
        return true
    end
    return false
end

function LYGBodyGroup:Menu()
    if IsValid(LYGBodyGroup.Frame) then LYGBodyGroup.Frame:Remove() end

    local frame = vgui.Create("LYG:Panel")
    frame:SetFrameSize(950, 650)
    frame:SetHeader("Body-Group - Personnalisation")
    LYGBodyGroup.Frame = frame

    local currentModel = LocalPlayer():GetModel()
    local BodyGroups = LocalPlayer():GetBodyGroups()
    local changes = {}
    local sliderRefs = {}

    local modelSection = vgui.Create("DPanel", frame)
    modelSection:SetSize(ss(280), ss(520))
    modelSection:SetPos(ss(15), ss(55))
    modelSection.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, COLORS.bg_dark_solid)
        draw.SimpleText("PRÉVISUALISATION", EPLIB.Fonts.Get(5.5, "Gotham Bold", true), ss(10), ss(15), COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end

    local PlayerModel = vgui.Create("DModelPanel", modelSection)
    PlayerModel:SetSize(ss(260), ss(360))
    PlayerModel:SetPos(ss(10), ss(35))
    PlayerModel:SetModel(currentModel)
    PlayerModel:SetFOV(45)
    PlayerModel:SetCamPos(Vector(70, 0, 60))
    PlayerModel:SetLookAt(Vector(0, 0, 40))
    
    local drag = false
    local lastMouseX, lastMouseY

    PlayerModel.OnMousePressed = function(self, mousecode)
        if mousecode == MOUSE_LEFT then
            drag = true
            lastMouseX, lastMouseY = gui.MousePos()
        end
    end
    
    PlayerModel.OnMouseReleased = function(self, mousecode)
        if mousecode == MOUSE_LEFT then
            drag = false
        end
    end
    
    PlayerModel.LayoutEntity = function(self, entity)
        if drag then
            local mouseX, mouseY = gui.MousePos()
            local dx = mouseX - lastMouseX
            lastMouseX, lastMouseY = mouseX, mouseY
            entity:SetAngles(entity:GetAngles() + Angle(0, dx * 0.5, 0))
        end
    end

    local skinLabel = vgui.Create("DLabel", modelSection)
    skinLabel:SetPos(ss(10), ss(395))
    skinLabel:SetSize(ss(100), ss(20))
    skinLabel:SetFont(EPLIB.Fonts.Get(5, "Gotham Bold", true))
    skinLabel:SetText("SKIN")
    skinLabel:SetTextColor(COLORS.text_hint)

    local skinDropdown = vgui.Create("DComboBox", modelSection)
    skinDropdown:SetPos(ss(10), ss(415))
    skinDropdown:SetSize(ss(260), ss(30))
    skinDropdown:SetValue("Skin actuel: " .. LocalPlayer():GetSkin())
    skinDropdown:SetTextColor(COLORS.white)
    skinDropdown:SetFont(EPLIB.Fonts.Get(5.5, "Gotham Bold", true))

    skinDropdown.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, COLORS.bg_slider)
        surface.SetDrawColor(COLORS.orange)
        draw.NoTexture()
        local arrowX = w - ss(15)
        local arrowY = h / 2
        surface.DrawPoly({
            {x = arrowX - ss(4), y = arrowY - ss(2)},
            {x = arrowX + ss(4), y = arrowY - ss(2)},
            {x = arrowX, y = arrowY + ss(3)},
        })
    end

    for i = 0, LocalPlayer():SkinCount() - 1 do
        skinDropdown:AddChoice("Skin " .. i, i)
    end

    skinDropdown.OnSelect = function(panel, index, value, data)
        PlayerModel.Entity:SetSkin(data)
        changes.skin = tonumber(data)
    end

    local clothBtn = vgui.Create("DButton", modelSection)
    clothBtn:SetSize(ss(260), ss(35))
    clothBtn:SetPos(ss(10), ss(455))
    clothBtn:SetText("")
    clothBtn:SetCursor("hand")
    local clothHovered = false
    clothBtn.Paint = function(self, w, h)
        local bgColor = clothHovered and COLORS.orange_hover or COLORS.orange
        draw.RoundedBox(6, 0, 0, w, h, bgColor)
        draw.SimpleText("Changer de Modèle", EPLIB.Fonts.Get(5.5, "Gotham Bold", true), w / 2, h / 2, COLORS.white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    clothBtn.OnCursorEntered = function() clothHovered = true end
    clothBtn.OnCursorExited = function() clothHovered = false end
    clothBtn.DoClick = function()
        frame:Close()
        LYGBodyGroup:MenuPm()
    end

    local bodySection = vgui.Create("DPanel", frame)
    bodySection:SetSize(ss(400), ss(520))
    bodySection:SetPos(ss(305), ss(55))
    bodySection.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, COLORS.bg_dark_solid)
        draw.SimpleText("OPTIONS DE BODY-GROUP", EPLIB.Fonts.Get(5.5, "Gotham Bold", true), ss(10), ss(15), COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end

    local ScrollList = vgui.Create("DScrollPanel", bodySection)
    ScrollList:SetSize(ss(380), ss(490))
    ScrollList:SetPos(ss(10), ss(25))

    local sbar = ScrollList:GetVBar()
    sbar:SetHideButtons(true)
    sbar:SetWide(ss(5))
    sbar.Paint = function(self, w, h)
        draw.RoundedBox(4, 0, 0, w, h, COLORS.bg_slider)
    end
    sbar.btnGrip.Paint = function(self, w, h)
        draw.RoundedBox(4, 0, 0, w, h, COLORS.orange)
    end

    local function ApplyPresetToSliders(preset)
        if not preset then return end
        
        if preset.bodygroups then
            for bgId, value in pairs(preset.bodygroups) do
                local bgIdNum = tonumber(bgId)
                if sliderRefs[bgIdNum] then
                    sliderRefs[bgIdNum]:SetValue(value)
                    changes[bgIdNum] = value
                    PlayerModel.Entity:SetBodygroup(bgIdNum, value)
                end
            end
        end
        
        if preset.skin then
            PlayerModel.Entity:SetSkin(preset.skin)
            changes.skin = preset.skin
            skinDropdown:SetValue("Skin " .. preset.skin)
        end
    end

    for k, v in pairs(BodyGroups) do
        PlayerModel.Entity:SetBodygroup(k, LocalPlayer():GetBodygroup(k))
        if v.id > 0 and v.num > 0 then
            local bgId = k - 1
            
            local slider = vgui.Create("LYG:Slider", ScrollList)
            slider:SetLabel(string.upper(v.name))
            slider:SetMinMax(0, v.num - 1)
            slider:SetDecimals(0)
            slider:SetValue(LocalPlayer():GetBodygroup(k))
            slider:Dock(TOP)
            slider:DockMargin(0, ss(5), ss(10), 0)
            slider:SetTall(ss(55))

            sliderRefs[bgId] = slider

            slider.OnValueChanged = function(self, value)
                changes[bgId] = tonumber(value)
                PlayerModel.Entity:SetBodygroup(bgId, value)
            end
        end
    end

    local presetSection = vgui.Create("DPanel", frame)
    presetSection:SetSize(ss(210), ss(520))
    presetSection:SetPos(ss(720), ss(55))
    presetSection.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, COLORS.bg_dark_solid)
        draw.SimpleText("MES PRESETS", EPLIB.Fonts.Get(5.5, "Gotham Bold", true), ss(10), ss(15), COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end

    local presetInput = vgui.Create("DTextEntry", presetSection)
    presetInput:SetPos(ss(10), ss(30))
    presetInput:SetSize(ss(190), ss(30))
    presetInput:SetPlaceholderText("Nom du preset...")
    presetInput:SetFont(EPLIB.Fonts.Get(5.5, "Gotham Bold", true))
    presetInput:SetTextColor(COLORS.white)
    presetInput.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, COLORS.bg_slider)
        self:DrawTextEntryText(COLORS.white, COLORS.orange, COLORS.white)
        if self:GetText() == "" then
            draw.SimpleText(self:GetPlaceholderText(), EPLIB.Fonts.Get(5, "Gotham Bold", true), ss(8), h / 2, COLORS.text_gray, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        end
    end

    local savePresetBtn = vgui.Create("DButton", presetSection)
    savePresetBtn:SetPos(ss(10), ss(65))
    savePresetBtn:SetSize(ss(190), ss(30))
    savePresetBtn:SetText("")
    savePresetBtn:SetCursor("hand")
    local savePresetHovered = false
    savePresetBtn.Paint = function(self, w, h)
        local bgColor = savePresetHovered and COLORS.btn_preset_hover or COLORS.btn_preset
        draw.RoundedBox(6, 0, 0, w, h, bgColor)
        draw.SimpleText("+ Sauvegarder Preset", EPLIB.Fonts.Get(5, "Gotham Bold", true), w / 2, h / 2, COLORS.white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    savePresetBtn.OnCursorEntered = function() savePresetHovered = true end
    savePresetBtn.OnCursorExited = function() savePresetHovered = false end

    local presetScroll = vgui.Create("DScrollPanel", presetSection)
    presetScroll:SetPos(ss(10), ss(105))
    presetScroll:SetSize(ss(190), ss(360))

    local psbar = presetScroll:GetVBar()
    psbar:SetHideButtons(true)
    psbar:SetWide(ss(4))
    psbar.Paint = function(self, w, h)
        draw.RoundedBox(4, 0, 0, w, h, COLORS.bg_slider)
    end
    psbar.btnGrip.Paint = function(self, w, h)
        draw.RoundedBox(4, 0, 0, w, h, COLORS.orange)
    end

    local function RefreshPresetsList()
        presetScroll:Clear()
        local modelPresets = LYGBodyGroup.Presets:GetForModel(currentModel)
        
        if table.Count(modelPresets) == 0 then
            local noPresets = vgui.Create("DPanel", presetScroll)
            noPresets:SetSize(ss(180), ss(60))
            noPresets:Dock(TOP)
            noPresets:DockMargin(0, ss(20), 0, 0)
            noPresets.Paint = function(self, w, h)
                draw.SimpleText("Aucun preset", EPLIB.Fonts.Get(5.5, "Gotham Bold", true), w / 2, h / 2 - ss(8), COLORS.text_gray, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
                draw.SimpleText("sauvegardé", EPLIB.Fonts.Get(5, "Gotham Bold", true), w / 2, h / 2 + ss(8), COLORS.text_hint, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            end
            return
        end

        for presetName, presetData in pairs(modelPresets) do
            local presetRow = vgui.Create("DPanel", presetScroll)
            presetRow:SetSize(ss(180), ss(50))
            presetRow:Dock(TOP)
            presetRow:DockMargin(0, 0, ss(5), ss(5))
            
            local rowHovered = false
            presetRow.Paint = function(self, w, h)
                local bgColor = rowHovered and COLORS.bg_row_hover or COLORS.bg_row_odd
                draw.RoundedBox(6, 0, 0, w, h, bgColor)
                draw.SimpleText(presetName, EPLIB.Fonts.Get(5.5, "Gotham Bold", true), ss(10), ss(15), COLORS.white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
                
                local date = presetData.created and os.date("%d/%m", presetData.created) or ""
                draw.SimpleText(date, EPLIB.Fonts.Get(4.5, "Gotham Bold", true), ss(10), ss(35), COLORS.text_hint, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            end
            presetRow.OnCursorEntered = function() rowHovered = true end
            presetRow.OnCursorExited = function() rowHovered = false end

            local applyBtn = vgui.Create("DButton", presetRow)
            applyBtn:SetSize(ss(35), ss(35))
            applyBtn:SetPos(ss(100), ss(7))
            applyBtn:SetText("")
            applyBtn:SetCursor("hand")
            local applyHovered = false
            applyBtn.Paint = function(self, w, h)
                local bgColor = applyHovered and COLORS.btn_save_hover or COLORS.btn_save
                draw.RoundedBox(4, 0, 0, w, h, bgColor)
                draw.SimpleText("✓", EPLIB.Fonts.Get(7, "Gotham Bold", true), w / 2, h / 2, COLORS.white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            end
            applyBtn.OnCursorEntered = function() applyHovered = true end
            applyBtn.OnCursorExited = function() applyHovered = false end
            applyBtn.DoClick = function()
                ApplyPresetToSliders(presetData)
                if LYGUI and LYGUI.sendNotification then
                    LYGUI.sendNotification("Preset '" .. presetName .. "' appliqué !", COLORS.btn_save)
                end
            end

            local deleteBtn = vgui.Create("DButton", presetRow)
            deleteBtn:SetSize(ss(35), ss(35))
            deleteBtn:SetPos(ss(140), ss(7))
            deleteBtn:SetText("")
            deleteBtn:SetCursor("hand")
            local deleteHovered = false
            deleteBtn.Paint = function(self, w, h)
                local bgColor = deleteHovered and COLORS.btn_cancel_hover or COLORS.btn_cancel
                draw.RoundedBox(4, 0, 0, w, h, bgColor)
                draw.SimpleText("✕", EPLIB.Fonts.Get(7, "Gotham Bold", true), w / 2, h / 2, COLORS.white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            end
            deleteBtn.OnCursorEntered = function() deleteHovered = true end
            deleteBtn.OnCursorExited = function() deleteHovered = false end
            deleteBtn.DoClick = function()
                LYGBodyGroup.Presets:DeleteForModel(currentModel, presetName)
                RefreshPresetsList()
                if LYGUI and LYGUI.sendNotification then
                    LYGUI.sendNotification("Preset supprimé", COLORS.btn_cancel)
                end
            end
        end
    end

    RefreshPresetsList()

    savePresetBtn.DoClick = function()
        local name = presetInput:GetText()
        if name == "" or #name < 2 then
            if LYGUI and LYGUI.sendNotification then
                LYGUI.sendNotification("Entrez un nom de preset valide", COLORS.orange)
            end
            return
        end

        local presetData = {
            bodygroups = {},
            skin = changes.skin or LocalPlayer():GetSkin()
        }
        
        for bgId, slider in pairs(sliderRefs) do
            presetData.bodygroups[bgId] = slider:GetValue()
        end

        LYGBodyGroup.Presets:SaveForModel(currentModel, name, presetData)
        presetInput:SetText("")
        RefreshPresetsList()
        
        if LYGUI and LYGUI.sendNotification then
            LYGUI.sendNotification("Preset '" .. name .. "' sauvegardé !", COLORS.btn_save)
        end
    end

    local resetBtn = vgui.Create("DButton", presetSection)
    resetBtn:SetPos(ss(10), ss(475))
    resetBtn:SetSize(ss(190), ss(30))
    resetBtn:SetText("")
    resetBtn:SetCursor("hand")
    local resetHovered = false
    resetBtn.Paint = function(self, w, h)
        local bgColor = resetHovered and COLORS.btn_cancel_hover or COLORS.btn_cancel
        draw.RoundedBox(6, 0, 0, w, h, bgColor)
        draw.SimpleText("Réinitialiser", EPLIB.Fonts.Get(5, "Gotham Bold", true), w / 2, h / 2, COLORS.white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    resetBtn.OnCursorEntered = function() resetHovered = true end
    resetBtn.OnCursorExited = function() resetHovered = false end
    resetBtn.DoClick = function()
        for bgId, slider in pairs(sliderRefs) do
            slider:SetValue(0)
            changes[bgId] = 0
            PlayerModel.Entity:SetBodygroup(bgId, 0)
        end
        PlayerModel.Entity:SetSkin(0)
        changes.skin = 0
        skinDropdown:SetValue("Skin 0")
    end

    local saveBtn = vgui.Create("DButton", frame)
    saveBtn:SetSize(ss(200), ss(40))
    saveBtn:SetPos(ss(735), ss(585))
    saveBtn:SetText("")
    saveBtn:SetCursor("hand")
    local saveHovered = false
    saveBtn.Paint = function(self, w, h)
        local bgColor = saveHovered and COLORS.btn_save_hover or COLORS.btn_save
        draw.RoundedBox(6, 0, 0, w, h, bgColor)
        draw.SimpleText("Appliquer au Personnage", EPLIB.Fonts.Get(5.5, "Gotham Bold", true), w / 2, h / 2, COLORS.white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    saveBtn.OnCursorEntered = function() saveHovered = true end
    saveBtn.OnCursorExited = function() saveHovered = false end
    saveBtn.DoClick = function()
        net.Start("LYG:ChangeBodygroup")
        local bodysLen = 0
        for k, v in pairs(changes) do
            if type(k) == "number" then
                bodysLen = bodysLen + 1
            end
        end
        net.WriteUInt(bodysLen, 6)
        
        for k, v in pairs(changes) do
            if type(k) == "number" then
                net.WriteUInt(k, 7)
                net.WriteUInt(v, 7)
            end
        end

        if changes.skin then
            net.WriteBool(true)
            net.WriteUInt(changes.skin, 7)
        else
            net.WriteBool(false)
        end

        net.SendToServer()
        frame:Close()
        
        if LYGUI and LYGUI.sendNotification then
            LYGUI.sendNotification("Body-Group appliqué !", COLORS.btn_save)
        end
    end
end

function LYGBodyGroup:SaveCaracter()
    if IsValid(LocalPlayer()) then
        local data = {}
            
        local bodyGroupsData = {}
        local bodyGroups = LocalPlayer():GetBodyGroups()
        for _, bodyGroup in ipairs(bodyGroups) do
            local bodyGroupId = bodyGroup.id
            local bodyGroupValue = LocalPlayer():GetBodygroup(bodyGroupId)
            bodyGroupsData[bodyGroupId] = bodyGroupValue
        end

        data.bodyGroups = bodyGroupsData
        data.skin = LocalPlayer():GetSkin()

        local existingData = {}
        if file.Exists("LYG_bodygroup.txt", "DATA") then
            local existingJson = file.Read("LYG_bodygroup.txt", "DATA")
            existingData = util.JSONToTable(existingJson)
        end

        local playerModel = LocalPlayer():GetModel()
        existingData[playerModel] = data

        local updatedJsonData = util.TableToJSON(existingData)

        file.Write("LYG_bodygroup.txt", updatedJsonData)
    end
end

function LYGBodyGroup:MenuPm()
    if IsValid(LYGBodyGroup.Frame) then LYGBodyGroup.Frame:Remove() end

    local frame = vgui.Create("LYG:Panel")
    frame:SetFrameSize(900, 600)
    frame:SetHeader("Sélection de Modèle")
    LYGBodyGroup.Frame = frame

    local playerJob = LocalPlayer():Team()
    local jobInfo = RPExtraTeams[playerJob]

    if not jobInfo or not jobInfo.model then
        local errorPanel = vgui.Create("DPanel", frame)
        errorPanel:SetSize(ss(400), ss(100))
        errorPanel:SetPos(ss(250), ss(240))
        errorPanel.Paint = function(self, w, h)
            draw.RoundedBox(6, 0, 0, w, h, COLORS.bg_dark_solid)
            draw.SimpleText("Aucun modèle disponible", EPLIB.Fonts.Get(8, "Gotham Bold", true), w / 2, h / 2 - ss(10), COLORS.btn_cancel, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            draw.SimpleText("pour votre métier actuel", EPLIB.Fonts.Get(6, "Gotham Bold", true), w / 2, h / 2 + ss(15), COLORS.text_gray, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
        return
    end

    local models = istable(jobInfo.model) and jobInfo.model or {jobInfo.model}

    local modelScroll = vgui.Create("DScrollPanel", frame)
    modelScroll:SetSize(ss(870), ss(420))
    modelScroll:SetPos(ss(15), ss(55))

    local sbar = modelScroll:GetVBar()
    sbar:SetHideButtons(true)
    sbar:SetWide(ss(5))
    sbar.Paint = function(self, w, h)
        draw.RoundedBox(4, 0, 0, w, h, COLORS.bg_slider)
    end
    sbar.btnGrip.Paint = function(self, w, h)
        draw.RoundedBox(4, 0, 0, w, h, COLORS.orange)
    end

    local modelGrid = vgui.Create("DIconLayout", modelScroll)
    modelGrid:Dock(FILL)
    modelGrid:SetSpaceX(ss(10))
    modelGrid:SetSpaceY(ss(10))

    local modelWidth = ss(130)
    local modelHeight = ss(180)
    local selectedContainer = nil

    for i, modelName in ipairs(models) do
        local modelContainer = vgui.Create("DPanel", modelGrid)
        modelContainer:SetSize(modelWidth, modelHeight)
        
        local isHovered = false
        
        modelContainer.Paint = function(self, w, h)
            local borderColor = COLORS.bg_row_odd
            if selectedContainer == self then
                borderColor = COLORS.selected
            elseif isHovered then
                borderColor = COLORS.orange
            end
            
            draw.RoundedBox(6, 0, 0, w, h, borderColor)
            draw.RoundedBox(6, ss(2), ss(2), w - ss(4), h - ss(4), COLORS.bg_dark_solid)
            
            local shortName = string.match(modelName, "([^/]+)%.mdl$") or "Model"
            shortName = #shortName > 15 and string.sub(shortName, 1, 12) .. "..." or shortName
            draw.SimpleText(shortName, EPLIB.Fonts.Get(4.5, "Gotham Bold", true), w / 2, h - ss(12), COLORS.text_gray, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
        
        modelContainer.OnCursorEntered = function() isHovered = true end
        modelContainer.OnCursorExited = function() isHovered = false end

        local modelPanel = vgui.Create("DModelPanel", modelContainer)
        modelPanel:SetSize(modelWidth - ss(10), modelHeight - ss(30))
        modelPanel:SetPos(ss(5), ss(5))
        modelPanel:SetModel(modelName)
        modelPanel:SetCamPos(Vector(50, 30, 50))
        modelPanel:SetLookAt(Vector(0, 0, 35))
        modelPanel:SetFOV(35)
        
        modelPanel.LayoutEntity = function(self, ent)
            ent:SetAngles(Angle(0, RealTime() * 20 % 360, 0))
        end
        
        modelPanel.OnMousePressed = function()
            selectedContainer = modelContainer
        end
    end

    local backBtn = vgui.Create("DButton", frame)
    backBtn:SetSize(ss(150), ss(40))
    backBtn:SetPos(ss(15), ss(490))
    backBtn:SetText("")
    backBtn:SetCursor("hand")
    local backHovered = false
    backBtn.Paint = function(self, w, h)
        local bgColor = backHovered and COLORS.orange_hover or COLORS.orange
        draw.RoundedBox(6, 0, 0, w, h, bgColor)
        draw.SimpleText("Retour", EPLIB.Fonts.Get(6, "Gotham Bold", true), w / 2, h / 2, COLORS.white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    backBtn.OnCursorEntered = function() backHovered = true end
    backBtn.OnCursorExited = function() backHovered = false end
    backBtn.DoClick = function()
        frame:Close()
        LYGBodyGroup:Menu()
    end

    local saveBtn = vgui.Create("DButton", frame)
    saveBtn:SetSize(ss(180), ss(40))
    saveBtn:SetPos(ss(705), ss(490))
    saveBtn:SetText("")
    saveBtn:SetCursor("hand")
    local saveHovered = false
    saveBtn.Paint = function(self, w, h)
        local bgColor = saveHovered and COLORS.btn_save_hover or COLORS.btn_save
        draw.RoundedBox(6, 0, 0, w, h, bgColor)
        draw.SimpleText("Appliquer", EPLIB.Fonts.Get(7, "Gotham Bold", true), w / 2, h / 2, COLORS.white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    saveBtn.OnCursorEntered = function() saveHovered = true end
    saveBtn.OnCursorExited = function() saveHovered = false end
    saveBtn.DoClick = function()
        if selectedContainer then
            local selectedModel = selectedContainer:GetChildren()[1]
            if IsValid(selectedModel) and selectedModel:GetEntity() then
                net.Start("LYG:ChangeSkins")
                net.WriteString(selectedModel:GetEntity():GetModel())
                net.SendToServer()
                frame:Close()
                
                if LYGUI and LYGUI.sendNotification then
                    LYGUI.sendNotification("Modèle appliqué !", COLORS.btn_save)
                end
            end
        else
            if LYGUI and LYGUI.sendNotification then
                LYGUI.sendNotification("Sélectionnez un modèle", COLORS.orange)
            end
        end
    end
end
