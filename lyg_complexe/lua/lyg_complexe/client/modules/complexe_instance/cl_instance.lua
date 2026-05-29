--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/lyg_complexe/client/modules/complexe_instance/cl_instance.lua
	trace: addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:7: in function 'ClientFile'
	addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:60: in main chunk
]]

LYGComplexe.inComplexe = false 
LYGComplexe.pData = {}

net.Receive("LYGComplexe:SyncData", function()
    LYGComplexe.pData = EPLIB.Nets.ReadTable()
    PrintTable(LYGComplexe.pData)
end)



function LYGComplexe:EnterInstance()
    self.inComplexe = true
    self:EnterInstanceCam()

    local player = LocalPlayer()
    if IsValid(player) then
        local playerPos = player:GetPos()
        player:EmitSound("lyg_complexe/opendoor.mp3", 75, 100)
    end
end


function LYGComplexe:ExitInstance()
    LYGComplexe.inComplexe = false
end

-- Visibilité : voir uniquement les joueurs dans le même complexe
hook.Add("PrePlayerDraw", "LYGComplexe:CanSeePlayers", function(ply)
    if LYGComplexe.inComplexe == true then
        if ply == LocalPlayer() then return end
        local myOwner = LocalPlayer():GetNWString("LYGComplexe:Owner", "")
        local theirOwner = ply:GetNWString("LYGComplexe:Owner", "")
        if myOwner ~= "" and theirOwner ~= "" and myOwner == theirOwner then
            return -- Autoriser l'affichage (même complexe)
        end
        return true
    end
end)

------------------
-- Net
------------------
net.Receive("LYGComplexe:EnterInstance", function()
    LYGComplexe:EnterInstance()
end)


net.Receive("LYGComplexe:ExitInstance", function()
    LYGComplexe:ExitInstance()
end)

------------------
-- Menu porte
------------------

local doorMenuFrame = nil

net.Receive("LYGComplexe:DoorMenu", function()
    local isInside = net.ReadBool()
    local hasComplex = net.ReadBool()
    local isInvited = net.ReadBool()
    local doorEnt = net.ReadEntity()
    local nearbyCount = net.ReadUInt(8)
    local nearbyPlayers = {}
    for i = 1, nearbyCount do
        local p = net.ReadEntity()
        if IsValid(p) then
            table.insert(nearbyPlayers, p)
        end
    end

    LYGComplexe:ShowDoorMenu(isInside, hasComplex, isInvited, doorEnt, nearbyPlayers)
end)

net.Receive("LYGComplexe:InviteReceived", function()
    local ownerName = net.ReadString()
    notification.AddLegacy(ownerName .. " vous a invité dans son complexe ! Touchez la porte pour entrer.", NOTIFY_HINT, 6)
    surface.PlaySound("buttons/button15.wav")
end)

function LYGComplexe:ShowDoorMenu(isInside, hasComplex, isInvited, doorEnt, nearbyPlayers)
    if IsValid(doorMenuFrame) then doorMenuFrame:Remove() end

    local frame = vgui.Create("LYG:Panel")
    doorMenuFrame = frame
    frame:SetHeader("Complexe")
    frame:SetFrameSize(ss(420), ss(350))

    local content = vgui.Create("DPanel", frame)
    content:Dock(FILL)
    content:DockMargin(ss(15), ss(15), ss(15), ss(15))
    content.Paint = function() end

    local function AddMenuButton(text, style, callback, tall)
        local btn = vgui.Create("LYG:Button", content)
        btn:Dock(TOP)
        btn:DockMargin(0, 0, 0, ss(8))
        btn:SetTall(ss(tall or 40))
        btn:SetLabel(text)
        btn.DoClick = function()
            callback()
            if IsValid(doorMenuFrame) then doorMenuFrame:Close() end
        end
        return btn
    end

    if isInside then
        -- Joueur à l'intérieur : Sortir / Inviter
        AddMenuButton("Sortir du complexe", "primary", function()
            net.Start("LYGComplexe:DoorMenuAction")
            net.WriteUInt(2, 4)
            net.SendToServer()
        end)

        if hasComplex and #nearbyPlayers > 0 then
            local lbl = vgui.Create("DLabel", content)
            lbl:Dock(TOP)
            lbl:DockMargin(0, ss(5), 0, ss(5))
            lbl:SetTall(ss(25))
            lbl:SetText("Inviter un collègue proche de la porte")
            lbl:SetFont(EPLIB.Fonts.Get(5.5, "Gotham Bold", true))
            lbl:SetTextColor(color_white)

            for _, ply in ipairs(nearbyPlayers) do
                if IsValid(ply) then
                    AddMenuButton("Inviter " .. ply:Nick(), "outline", function()
                        net.Start("LYGComplexe:DoorMenuAction")
                        net.WriteUInt(3, 4)
                        net.WriteEntity(ply)
                        net.SendToServer()
                    end, 35)
                end
            end
        end
    else
        -- Joueur à l'extérieur
        if hasComplex then
            AddMenuButton("Entrer dans mon complexe", "primary", function()
                net.Start("LYGComplexe:DoorMenuAction")
                net.WriteUInt(1, 4)
                net.WriteEntity(doorEnt)
                net.SendToServer()
            end)
        end

        if isInvited then
            AddMenuButton("Entrer (invité)", "secondary", function()
                net.Start("LYGComplexe:DoorMenuAction")
                net.WriteUInt(4, 4)
                net.WriteEntity(doorEnt)
                net.SendToServer()
            end)
        end
    end

    -- Fermer auto après 10 secondes
    timer.Simple(10, function()
        if IsValid(doorMenuFrame) then doorMenuFrame:Close() end
    end)
end



