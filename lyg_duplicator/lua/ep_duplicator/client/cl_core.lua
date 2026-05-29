--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_duplicator/lua/ep_duplicator/client/cl_core.lua
	trace: addons/lyg_duplicator/lua/autorun/load_ep_duplicator.lua:15: in function 'ClientFile'
	addons/lyg_duplicator/lua/autorun/load_ep_duplicator.lua:36: in main chunk
]]

EPDup.SavedConstructions = EPDup.SavedConstructions or {}
EPDup.TempPropsData = {}
EPDup.PendingReceive = nil
EPDup.ChunkSize = 60000
EPDup.SendingConstruction = false
EPDup.SavePopupOpen = false

local ACTIONS = {
    [2] = function()
        local totalSize = net.ReadUInt(32)
        local totalChunks = net.ReadUInt(16)
        local propsCount = net.ReadUInt(16)
        
        if propsCount == 0 then
            notification.AddLegacy("Aucun props trouvé dans la zone!", NOTIFY_ERROR, 3)
            surface.PlaySound("buttons/button10.wav")
            return
        end
        
        EPDup.PendingReceive = {
            totalSize = totalSize,
            totalChunks = totalChunks,
            propsCount = propsCount,
            receivedChunks = 0,
            data = {}
        }
        
        notification.AddLegacy("Réception des données... (" .. propsCount .. " props)", NOTIFY_GENERIC, 3)
    end,

    [3] = function()
        if not EPDup.PendingReceive then return end
        
        local pending = EPDup.PendingReceive
        local chunkIndex = net.ReadUInt(16)
        local chunkSize = net.ReadUInt(16)
        local chunkData = net.ReadData(chunkSize)
        
        pending.data[chunkIndex] = chunkData
        pending.receivedChunks = pending.receivedChunks + 1
        
        if pending.receivedChunks >= pending.totalChunks then
            local fullData = table.concat(pending.data)
            local decompressedData = util.Decompress(fullData)
            
            if not decompressedData then
                notification.AddLegacy("Erreur de décompression!", NOTIFY_ERROR, 3)
                EPDup.PendingReceive = nil
                return
            end
            
            local propsData = util.JSONToTable(decompressedData)
            
            if not propsData then
                notification.AddLegacy("Erreur de parsing!", NOTIFY_ERROR, 3)
                EPDup.PendingReceive = nil
                return
            end
            
            EPDup.TempPropsData = propsData
            EPDup.PendingReceive = nil
            EPDup.openSavePopup()
        end
    end
}

net.Receive("EPDup:Net", function()
    local action = net.ReadUInt(4)
    if ACTIONS[action] then
        ACTIONS[action]()
    end
end)

function EPDup.loadLocalData()
    local data = file.Read("epdup_constructions.json", "DATA")
    if data then
        EPDup.SavedConstructions = util.JSONToTable(data) or {}
    end
end

function EPDup.saveLocalData()
    file.Write("epdup_constructions.json", util.TableToJSON(EPDup.SavedConstructions))
end

function EPDup.saveConstruction(name, props)
    EPDup.SavedConstructions[name] = {
        props = props,
        propsCount = #props,
        timestamp = os.time()
    }
    EPDup.saveLocalData()
    notification.AddLegacy("Construction '" .. name .. "' sauvegardée! (" .. #props .. " props)", NOTIFY_GENERIC, 4)
    surface.PlaySound("buttons/button9.wav")
end

function EPDup.deleteConstruction(name)
    EPDup.SavedConstructions[name] = nil
    EPDup.saveLocalData()
end

local antispam = 0
function EPDup.requestPropsInZone(min, max)
    if CurTime() - antispam < 2 then return end
    antispam = CurTime() + 1
    
    net.Start("EPDup:Net")
    net.WriteUInt(1, 4)
    net.WriteVector(min)
    net.WriteVector(max)
    net.SendToServer()
end

function EPDup.openSavePopup()
    if EPDup.SavePopupOpen then return end
    EPDup.SavePopupOpen = true
    
    local frame = vgui.Create("LYG:Panel")
    frame:SetHeader("Sauvegarder Construction")
    frame:SetFrameSize(400, 180)
    
    frame.OnRemove = function()
        EPDup.SavePopupOpen = false
    end
    
    local infoLabel = vgui.Create("DLabel", frame)
    infoLabel:SetPos(ss(20), ss(60))
    infoLabel:SetSize(ss(360), ss(20))
    infoLabel:SetFont(EPLIB.Fonts.Get(6,"Gotham Bold", true))
    infoLabel:SetTextColor(Color(150, 150, 150))
    infoLabel:SetText(#EPDup.TempPropsData .. " props détectés dans la zone")
    infoLabel:SetContentAlignment(5)
    
    local textEntry = vgui.Create("DTextEntry", frame)
    textEntry:SetPos(ss(40), ss(90))
    textEntry:SetSize(ss(320), ss(35))
    textEntry:SetPlaceholderText("Nom de la construction...")
    textEntry:SetFont(EPLIB.Fonts.Get(6,"Gotham Bold", true))
    textEntry.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, Color(50, 50, 55))
        self:DrawTextEntryText(Color(255, 255, 255), Color(100, 180, 255), Color(255, 255, 255))
    end
    textEntry:RequestFocus()
    
    local btnCancel = vgui.Create("DButton", frame)
    btnCancel:SetPos(ss(40), ss(135))
    btnCancel:SetSize(ss(150), ss(35))
    btnCancel:SetText("")
    btnCancel.Paint = function(self, w, h)
        local col = self:IsHovered() and Color(70, 70, 75) or Color(60, 60, 65)
        draw.RoundedBox(6, 0, 0, w, h, col)
        draw.SimpleText("Annuler", EPLIB.Fonts.Get(7,"Gotham Bold", true), w / 2, h / 2, Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    btnCancel.DoClick = function() 
        frame:Close()
        LocalPlayer().EPDup_Point1 = nil
        LocalPlayer().EPDup_Point2 = nil
    end
    
    local btnSave = vgui.Create("DButton", frame)
    btnSave:SetPos(ss(210), ss(135))
    btnSave:SetSize(ss(150), ss(35))
    btnSave:SetText("")
    btnSave.Paint = function(self, w, h)
        local col = self:IsHovered() and Color(255, 160, 20) or Color(255, 140, 0)
        draw.RoundedBox(6, 0, 0, w, h, col)
        draw.SimpleText("Sauvegarder", EPLIB.Fonts.Get(7,"Gotham Bold", true), w / 2, h / 2, Color(255, 255, 255), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    btnSave.DoClick = function()
        local name = textEntry:GetValue()
        if name and name ~= "" then
            EPDup.saveConstruction(name, EPDup.TempPropsData)
            frame:Close()
            LocalPlayer().EPDup_Point1 = nil
            LocalPlayer().EPDup_Point2 = nil
        else
            surface.PlaySound("buttons/button10.wav")
            notification.AddLegacy("Entrez un nom valide!", NOTIFY_ERROR, 3)
        end
    end
    
    textEntry.OnEnter = function() btnSave:DoClick() end
end

function EPDup.loadConstruction(name)
    local construction = EPDup.SavedConstructions[name]
    if not construction then 
        notification.AddLegacy("Construction introuvable!", NOTIFY_ERROR, 3)
        return 
    end
    
    if EPDup.SendingConstruction then
        notification.AddLegacy("Envoi en cours, veuillez patienter...", NOTIFY_ERROR, 3)
        return
    end
    
    local props = construction.props
    local jsonData = util.TableToJSON(props)
    local compressedData = util.Compress(jsonData)
    
    if not compressedData then
        notification.AddLegacy("Erreur de compression!", NOTIFY_ERROR, 3)
        return
    end
    
    local totalSize = #compressedData
    local totalChunks = math.ceil(totalSize / EPDup.ChunkSize)
    
    notification.AddLegacy("Envoi de la construction... (" .. #props .. " props)", NOTIFY_GENERIC, 3)
    EPDup.SendingConstruction = true
    
    net.Start("EPDup:Net")
    net.WriteUInt(4, 4)
    net.WriteUInt(totalSize, 32)
    net.WriteUInt(totalChunks, 16)
    net.WriteUInt(#props, 16)
    net.SendToServer()
    
    local chunkIndex = 0
    timer.Create("EPDup_SendChunks", 0.1, totalChunks, function()
        chunkIndex = chunkIndex + 1
        local startPos = (chunkIndex - 1) * EPDup.ChunkSize + 1
        local endPos = math.min(chunkIndex * EPDup.ChunkSize, totalSize)
        local chunkData = string.sub(compressedData, startPos, endPos)
        
        net.Start("EPDup:Net")
        net.WriteUInt(5, 4)
        net.WriteUInt(chunkIndex, 16)
        net.WriteUInt(#chunkData, 16)
        net.WriteData(chunkData, #chunkData)
        net.SendToServer()
        
        if chunkIndex >= totalChunks then
            EPDup.SendingConstruction = false
            notification.AddLegacy("Données envoyées! Spawn en cours...", NOTIFY_GENERIC, 3)
        end
    end)
end

function EPDup.removeAllSpawnedProps()
    net.Start("EPDup:Net")
    net.WriteUInt(6, 4)
    net.SendToServer()
end

hook.Add("Initialize", "EPDup:LoadData", EPDup.loadLocalData)
