--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_other/lua/other/cl_mandat.lua
	trace: addons/lyg_other/lua/autorun/lyg_other.lua:23: in function 'recursiveLoad'
	addons/lyg_other/lua/autorun/lyg_other.lua:34: in main chunk
]]

concommand.Add("mandat", function()
    local frame = vgui.Create("DFrame")
    frame:SetSize(408, 300)
    frame:Center()
    frame:SetTitle("")
    frame.Paint = function(self, w, h)
        draw.RoundedBox(4, 2, 0, w, h, Color(255, 255, 255, 39))
        draw.RoundedBox(0, -2, 0, 8, h, Color(255, 145, 0))
    end
    frame:MakePopup()

    local playerList = vgui.Create("DListView", frame)
    playerList:Dock(FILL)
    playerList:SetMultiSelect(false)
    playerList:AddColumn("Joueurs")
    
    for _, ply in pairs(player.GetAll()) do
        playerList:AddLine(ply:Nick())
    end

    local reasonText = vgui.Create("DTextEntry", frame)
    reasonText:Dock(TOP)
    reasonText:SetTall(50)
    reasonText:SetPlaceholderText("Raison du wanted...")

    local wantedButton = vgui.Create("DButton", frame)
    wantedButton:Dock(BOTTOM)
    wantedButton:SetText("Envoyer")
    wantedButton.DoClick = function()
        local selectedLine = playerList:GetSelectedLine()
        if not selectedLine then
            chat.AddText(Color(255, 0, 0), "Sélectionnez un joueur!")
            return
        end

        local playerName = playerList:GetLine(selectedLine):GetValue(1)
        local wantedReason = reasonText:GetValue()

        RunConsoleCommand("say", "/wanted " .. playerName .. " " .. wantedReason)
        frame:Close()
    end
end)
