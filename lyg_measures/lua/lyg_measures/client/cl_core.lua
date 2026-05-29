--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_measures/lua/lyg_measures/client/cl_core.lua
	trace: addons/lyg_measures/lua/autorun/loader_ep_lyg_measures.lua:8: in function 'ClientFile'
	addons/lyg_measures/lua/autorun/loader_ep_lyg_measures.lua:26: in main chunk
]]

function LYGMeasures.OpenFrame(questionId, question)
    local frame = LYGLIB.OpenTemplateFrame("Satisfaction Joueur")
    frame:SetFrameSize(600, 550)
    
    local questionLabel = vgui.Create("DLabel", frame)
    questionLabel:SetPos(ss(20), ss(60))
    questionLabel:SetSize(frame:GetWide() - ss(40), ss(60))
    questionLabel:SetText(question or "Comment évalueriez-vous notre service ?")
    questionLabel:SetFont(EPLIB.Fonts.Get(7, "Gotham Bold", true) or "DermaDefault")
    questionLabel:SetTextColor(Color(235, 240, 245))
    questionLabel:SetContentAlignment(5)
    questionLabel:SetWrap(true)
    questionLabel:SetAutoStretchVertical(true)
    
    local slider = vgui.Create("LYG:Slider", frame)
    slider:SetPos(ss(20), ss(150))
    slider:SetSize(frame:GetWide() - ss(40), ss(64))
    slider:SetLabel("Note")
    slider:SetMinMax(0, 5)
    slider:SetDecimals(1)
    slider:SetSuffix(" / 5")
    slider:SetValue(2.5)
    
    local rating = 2.5
    slider.OnValueChanged = function(self, value)
        rating = value
    end
    
    local commentLabel = vgui.Create("DLabel", frame)
    commentLabel:SetPos(ss(20), ss(240))
    commentLabel:SetSize(frame:GetWide() - ss(40), ss(20))
    commentLabel:SetText("Votre avis :")
    commentLabel:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true) or "DermaDefault")
    commentLabel:SetTextColor(Color(235, 240, 245))
    
    local textEntry = vgui.Create("DTextEntry", frame)
    textEntry:SetPos(ss(20), ss(270))
    textEntry:SetSize(frame:GetWide() - ss(40), ss(150))
    textEntry:SetMultiline(true)
    textEntry:SetPlaceholderText("Partagez votre expérience avec nous...")
    textEntry:SetFont(EPLIB.Fonts.Get(5, "Gotham", true) or "DermaDefault")
    textEntry:SetTextColor(Color(235, 240, 245))
    textEntry:SetCursorColor(Color(235, 240, 245))
    textEntry:SetFont(EPLIB.Fonts.Get("5", "Gotham Bold", true) or "DermaDefault")
    textEntry.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, Color(55, 55, 60, 255))
        self:DrawTextEntryText(Color(235, 240, 245), Color(100, 150, 255), Color(235, 240, 245))
    end
    
    local submitBtn = vgui.Create("DButton", frame)
    submitBtn:SetPos(ss(20), ss(440))
    submitBtn:SetSize(frame:GetWide() - ss(40), ss(40))
    submitBtn:SetText("Envoyer")
    submitBtn:SetFont(EPLIB.Fonts.Get(6, "Gotham Bold", true) or "DermaDefault")
    submitBtn:SetTextColor(color_white)
    submitBtn.Paint = function(btn, w, h)
        local col = EPLIB.Colors.Get("orange") or Color(255, 100, 0)
        if btn:IsHovered() then
            col = Color(col.r + 20, col.g + 20, col.b + 20)
        end
        draw.RoundedBox(6, 0, 0, w, h, col)
    end
    submitBtn.DoClick = function()
        local comment = textEntry:GetValue()
        
        net.Start("LYG:Measures")
        net.WriteUInt(2, 3)
        net.WriteUInt(questionId, 16)
        net.WriteFloat(rating)
        net.WriteString(comment)
        net.SendToServer()
        
        frame:Close()
    end
    
    return frame
end

net.Receive("LYG:Measures", function()
    local questionId = net.ReadUInt(16)
    local question = net.ReadString()
    LYGMeasures.OpenFrame(questionId, question)
end)