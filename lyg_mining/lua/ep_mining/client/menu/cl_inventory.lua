--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_mining/lua/ep_mining/client/menu/cl_inventory.lua
	trace: addons/lyg_mining/lua/autorun/loader_ep_lyg_mining.lua:8: in function 'ClientFile'
	addons/lyg_mining/lua/autorun/loader_ep_lyg_mining.lua:43: in main chunk
]]

-- Colors
local colorBackground = Color(36, 36, 36, 253)
local colorHeader = Color(255, 136, 0)
local colorLine = Color(63, 63, 63)
local colorWhite = Color(255, 255, 255)
local colorWhiteFaded = Color(255, 255, 255, 142)
local colorButtonBackground = Color(51, 51, 51)
local colorSlot = Color(60, 60, 60, 255)
local colorSlotLine = Color(133, 133, 133)
local colorgrey98 = Color(78, 78, 78, 98)

local function scaleSize(size)
    return size * (ScrH() / 1080)
end

local slotSize = scaleSize(120)
local padding = scaleSize(55)

local frameWidth = 6 * slotSize + padding
local precalFrameHeight = 4 * slotSize + padding * 2
local oreCount = #EPMining.Config.Mining.Ore
local itemsPerRow = 6
local bottomPadding = scaleSize(4)
local bottomRows = math.ceil(oreCount / itemsPerRow)
local bottomPanelHeight = bottomRows * (slotSize + bottomPadding)
local frameHeight = precalFrameHeight + bottomPanelHeight + scaleSize(10)

local function CalculateInventorySizes()
    slotSize = scaleSize(120)
    padding = scaleSize(55)

    frameWidth = 6 * slotSize + padding
    precalFrameHeight = 4 * slotSize + padding * 2
    oreCount = #EPMining.Config.Mining.Ore
    itemsPerRow = 6
    bottomPadding = scaleSize(4)
    bottomRows = math.ceil(oreCount / itemsPerRow)
    bottomPanelHeight = bottomRows * (slotSize + bottomPadding)
    frameHeight = precalFrameHeight + bottomPanelHeight + scaleSize(10)
end

CalculateInventorySizes()

function EPMining.Inventory(inventoryData, inventoryOreData, mode)
    local frame = vgui.Create("DFrame")
    frame:SetSize(frameWidth, frameHeight)
    frame:Center()
    frame:SetTitle("")
    frame:SetDraggable(true)
    frame:ShowCloseButton(false)
    frame:MakePopup()
    frame.Paint = function(self, w, h)
        draw.RoundedBox(3, 0, 0, w, h, colorBackground)
        draw.RoundedBox(3, 0, 0, w, scaleSize(4), colorHeader)
        draw.RoundedBox(3, scaleSize(8), scaleSize(30), w - scaleSize(16), scaleSize(1), colorLine)

        draw.SimpleText(EPLIB.Lang.Get("EPmining.Inventory.Title"), EPLIB.Fonts.Get(7, "Gotham Bold", true), scaleSize(10), scaleSize(18), colorWhite, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

        draw.SimpleText(EPLIB.Lang.Get("EPmining.Inventory.ProcessedMinerals"), EPLIB.Fonts.Get(8, "Gotham Bold", true), scaleSize(10), precalFrameHeight - scaleSize(20), colorWhite, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.RoundedBox(3, scaleSize(8), precalFrameHeight - scaleSize(10), w - scaleSize(16), scaleSize(1), colorLine)
    end

    local closeButton = vgui.Create("DButton", frame)
    closeButton:SetText("")
    closeButton:SetSize(scaleSize(20), scaleSize(20))
    closeButton:SetPos(frameWidth - scaleSize(30), scaleSize(7))
    closeButton.DoClick = function()
        frame:Close()
    end

    closeButton.Paint = function(self, w, h)
        draw.RoundedBox(4, 0, 0, w, h, colorButtonBackground)
        draw.SimpleText("X", EPLIB.Fonts.Get(6, "Gotham Bold", true), w / 2, h / 2, colorWhite, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end

    local function UpdateSlots()
        local slotsPerRow = 6
        local rows = 4

        for _, slot in ipairs(frame.Slots or {}) do
            if IsValid(slot) then
                slot:Remove()
            end
        end

        frame.Slots = {}

        for row = 0, rows - 1 do
            for col = 0, slotsPerRow - 1 do
                local slotIndex = row * slotsPerRow + col + 1
                local slot = vgui.Create("DPanel", frame)
                slot:SetSize(slotSize, slotSize)
                slot:SetPos(padding / 2 + col * slotSize, padding + row * slotSize)

                local margin = scaleSize(4)

                slot.Paint = function(self, w, h)
                    draw.RoundedBox(4, scaleSize(2), scaleSize(2), w - scaleSize(4), h - scaleSize(4), colorSlot)

                    surface.SetDrawColor(colorSlotLine)
                    surface.DrawLine(margin + scaleSize(2), margin + scaleSize(2), margin + scaleSize(7), margin + scaleSize(2))
                    surface.DrawLine(margin + scaleSize(2), margin + scaleSize(2), margin + scaleSize(2), margin + scaleSize(7))

                    surface.DrawLine(w - margin - scaleSize(3), margin + scaleSize(2), w - margin - scaleSize(8), margin + scaleSize(2))
                    surface.DrawLine(w - margin - scaleSize(3), margin + scaleSize(2), w - margin - scaleSize(3), margin + scaleSize(7))

                    surface.DrawLine(margin + scaleSize(2), h - margin - scaleSize(3), margin + scaleSize(7), h - margin - scaleSize(3))
                    surface.DrawLine(margin + scaleSize(2), h - margin - scaleSize(3), margin + scaleSize(2), h - margin - scaleSize(8))

                    surface.DrawLine(w - margin - scaleSize(3), h - margin - scaleSize(3), w - margin - scaleSize(8), h - margin - scaleSize(3))
                    surface.DrawLine(w - margin - scaleSize(3), h - margin - scaleSize(3), w - margin - scaleSize(3), h - margin - scaleSize(8))

                    local item = inventoryData[slotIndex]
                    if item then
                        draw.SimpleText(item.amount .. "/5", EPLIB.Fonts.Get(4, "Gotham Bold", true), slotSize - scaleSize(10), h - margin - scaleSize(2), colorWhiteFaded, TEXT_ALIGN_RIGHT, TEXT_ALIGN_BOTTOM)
                    end
                end

                local item = inventoryData[slotIndex]
                if item then
                    local modelPanel = vgui.Create("DModelPanel", slot)
                    modelPanel:SetSize(slot:GetWide() - margin * 2, slot:GetTall() - margin * 2)
                    modelPanel:SetPos(margin, margin)
                    modelPanel:SetModel(EPMining.Config.Mining.Ore[item.id].mdl)

                    local mn, mx = modelPanel.Entity:GetRenderBounds()
                    local size = 0
                    size = math.max(size, math.abs(mn.x) + math.abs(mx.x))
                    size = math.max(size, math.abs(mn.y) + math.abs(mx.y))
                    size = math.max(size, math.abs(mn.z) + math.abs(mx.z))

                    modelPanel:SetFOV(45)
                    modelPanel:SetCamPos(Vector(size, size, size))
                    modelPanel:SetLookAt((mn + mx) * 0.5)

                    modelPanel:SetColor(EPMining.Config.Mining.Ore[item.id].color)

                    modelPanel.OnMousePressed = function(self, mousecode)
                        if mousecode == MOUSE_LEFT then
                            net.Start("EPMining.MainNet")
                            net.WriteUInt(2, 6)
                            net.WriteUInt(slotIndex, 6)
                            net.SendToServer()
                            frame:Remove()
                        elseif mousecode == MOUSE_RIGHT then
                            local menu = DermaMenu()
                            if mode == 1 then
                                menu:AddOption(EPLIB.Lang.Get("EPmining.Inventory.Context.Destroy"), function()
                                    net.Start("EPMining.MainNet")
                                    net.WriteUInt(1, 6)
                                    net.WriteUInt(slotIndex, 6)
                                    net.SendToServer()
                                    frame:Remove()
                                end):SetIcon("icon16/delete.png")
                            elseif mode == 2 then
                                menu:AddOption(EPLIB.Lang.Get("EPmining.Inventory.Context.Deposit"), function()
                                    net.Start("EPMining.MainNet")
                                    net.WriteUInt(2, 6)
                                    net.WriteUInt(slotIndex, 6)
                                    net.SendToServer()
                                    frame:Remove()
                                end):SetIcon("icon16/arrow_down.png")
                            end
                            menu:Open()
                        end
                    end
                end

                table.insert(frame.Slots, slot)
            end
        end
    end

    local bottomPanel = vgui.Create("DScrollPanel", frame)
    bottomPanel:SetSize(frameWidth - scaleSize(16), bottomPanelHeight)
    bottomPanel:SetPos(scaleSize(8), precalFrameHeight + scaleSize(5))
    bottomPanel.Paint = function(self, w, h) end

    local scrollBar = bottomPanel:GetVBar()
    scrollBar.Paint = function(self, w, h) end
    scrollBar.btnUp.Paint = function(self, w, h) end
    scrollBar.btnDown.Paint = function(self, w, h) end
    scrollBar.btnGrip.Paint = function(self, w, h) end
    scrollBar.PerformLayout = function(self)
        local wide = 0
        local tall = self:GetTall()
        local scroll = self:GetScroll() / self.CanvasSize
        local barSize = math.max(self:BarScale() * self:GetTall(), scaleSize(10))
        local track = tall - barSize + 1

        scroll = scroll * track

        self.btnGrip:SetPos(0, scroll)
        self.btnGrip:SetSize(wide, barSize)
        self.btnUp:SetSize(0, 0)
        self.btnDown:SetSize(0, 0)
    end

    local contentHeight = math.ceil(oreCount / itemsPerRow) * (slotSize + bottomPadding)
    local contentPanel = vgui.Create("DPanel", bottomPanel)
    contentPanel:SetSize(frameWidth - scaleSize(16), contentHeight)
    contentPanel.Paint = function(self, w, h) end

    local xOffset = scaleSize(3)
    local yOffset = 0

    local function SetMaterialColor2(entity, color)
        if not IsValid(entity) then return end
        local materials = entity:GetMaterials()
        if not materials or #materials == 0 then return end

        for subMaterialIndex, materialName in ipairs(materials) do
            local originalMaterial = Material(materialName)

            if originalMaterial then
                local customMaterialName = "custom_" .. entity:EntIndex() .. "_" .. subMaterialIndex .. "_" .. color.r .. "_" .. color.g .. "_" .. color.b
                local params = {
                    ["$basetexture"] = originalMaterial:GetTexture("$basetexture") and originalMaterial:GetTexture("$basetexture"):GetName() or "",
                    ["$bumpmap"] = originalMaterial:GetTexture("$bumpmap") and originalMaterial:GetTexture("$bumpmap"):GetName() or "",
                    ["$color2"] = Vector(color.r / 255, color.g / 255, color.b / 255),
                }

                local customMaterial = CreateMaterial(customMaterialName, originalMaterial:GetShader(), params)

                if customMaterial then
                    customMaterial:SetVector("$color2", Vector(color.r / 255, color.g / 255, color.b / 255))
                    entity:SetMaterial("!" .. customMaterialName)
                end
            end
        end
    end

    for oreId, ore in ipairs(EPMining.Config.Mining.Ore) do
        local container = vgui.Create("DPanel", contentPanel)
        container:SetSize(slotSize, slotSize)
        container:SetPos(xOffset, yOffset)

        container.Paint = function(self, w, h)
            draw.RoundedBox(6, 0, 0, w, h, colorgrey98)
            EPLIB.UI.drawRoundedMaterial(
                scaleSize(1), scaleSize(1), w - scaleSize(2), h - scaleSize(2), scaleSize(6),
                EPLIB.Materials.Get("line_patern"),
                Color(ore.color.r, ore.color.g, ore.color.b, 150),
                w, h
            )
            draw.RoundedBoxEx(6, 0, 0, w, scaleSize(16), ore.color, true, true, false, false)

            local amountInInventory = 0
            for _, slotData in ipairs(inventoryOreData or {}) do
                if slotData.id == oreId then
                    amountInInventory = slotData.amount
                    break
                end
            end

            draw.SimpleText(ore.name, EPLIB.Fonts.Get(6, "Gotham Bold", true), w / 2, 0, colorWhiteFaded, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
            draw.SimpleText(amountInInventory .. "/" .. EPMining.Config.Mining.Ore[oreId].max_ore_pure_in_inventory, EPLIB.Fonts.Get(6, "Gotham Bold", true), w / 2, h, colorWhiteFaded, TEXT_ALIGN_CENTER, TEXT_ALIGN_BOTTOM)
        end

        local oreSlot = vgui.Create("DModelPanel", container)
        oreSlot:SetPos(scaleSize(4), scaleSize(4))
        oreSlot:SetSize(slotSize - scaleSize(8), slotSize - scaleSize(8))
        oreSlot:SetModel(ore.mdl_ore)

        local mn, mx = oreSlot.Entity:GetRenderBounds()
        local size = math.max(
            math.abs(mn.x) + math.abs(mx.x),
            math.abs(mn.y) + math.abs(mx.y),
            math.abs(mn.z) + math.abs(mx.z)
        )
        oreSlot:SetFOV(60)
        oreSlot:SetCamPos(Vector(size, size, size))
        oreSlot:SetLookAt((mn + mx) * 0.5)

        if IsValid(oreSlot.Entity) then
            SetMaterialColor2(oreSlot.Entity, ore.color)
        end

        oreSlot.DoClick = function()
            return
        end

        xOffset = xOffset + slotSize + bottomPadding
        if oreId % itemsPerRow == 0 then
            xOffset = scaleSize(3)
            yOffset = yOffset + slotSize + bottomPadding
        end
    end

    bottomPanel:AddItem(contentPanel)
    UpdateSlots()
    return frame
end

local inventoryData = {}

net.Receive("EPMining.UpdateInventory", function()
    local lenInventory = net.ReadUInt(32)
    local compressedInventoryData = net.ReadData(lenInventory)
    local inventoryDataJSON = util.Decompress(compressedInventoryData)
    local inventoryData = util.JSONToTable(inventoryDataJSON) or {}

    local lenInventoryOre = net.ReadUInt(32)
    local compressedInventoryOreData = net.ReadData(lenInventoryOre)
    local inventoryOreDataJSON = util.Decompress(compressedInventoryOreData)
    local inventoryOreData = util.JSONToTable(inventoryOreDataJSON) or {}

    local mode = net.ReadUInt(2)
    local ent
    if mode == 2 then
        ent = net.ReadEntity()
    end

    EPMining.Inventory(inventoryData, inventoryOreData, mode)
end)

hook.Add("OnScreenSizeChanged", "EPMining_UpdateInventorySizes", function()
    CalculateInventorySizes()
end)
