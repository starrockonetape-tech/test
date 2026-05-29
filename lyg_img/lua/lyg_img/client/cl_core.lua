--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_img/lua/lyg_img/client/cl_core.lua
	trace: addons/lyg_img/lua/autorun/loader_lyg_img.lua:9: in function 'ClientFile'
	addons/lyg_img/lua/autorun/loader_lyg_img.lua:31: in main chunk
]]

net.Receive("LYGIMG:OpenConfig", function()
    local ent = net.ReadEntity()
    if not IsValid(ent) then return end

    local frame = vgui.Create("LYG:Panel")
    frame:SetHeader("Config Image Display")
    frame:SetFrameSize(ss(540), ss(700))

    local margin = ss(30)
    local y = ss(70)

    -- Image name
    local txt = vgui.Create("DTextEntry", frame)
    txt:SetSize(frame:GetWide() - (margin*2), ss(35))
    txt:SetPos(margin, y)
    txt:SetText(ent:GetEPLibNWVar("ImageName", ""))

    txt:SetFont(EPLIB.Fonts.Get(8))
    txt:SetTextColor(color_white)
    txt:SetCursorColor(color_white)
    txt:SetHighlightColor(EPLIB.Colors.Get("orange") or Color(255,128,0))
    txt:SetDrawBorder(false)
    txt:SetDrawBackground(false)

    txt.Paint = function(self, w, h)
        local bg = Color(75, 75, 75, 128)
        if self:IsHovered() then
            bg = Color(70, 70, 70, 220)
        end

        draw.RoundedBox(6, 0, 0, w, h, bg)
        self:DrawTextEntryText(color_white, Color(255,255,255,200), color_white)
    end

    y = y + ss(60)

    local sliderW = vgui.Create("LYG:Slider", frame)
    sliderW:SetSize(frame:GetWide() - (margin*2), ss(60))
    sliderW:SetPos(margin, y)
    sliderW:SetLabel("Width")
    sliderW:SetSuffix("px")
    sliderW:SetMinMax(50, 5120)
    sliderW:SetDecimals(0)
    sliderW:SetValue(ent:GetEPLibNWVar("Width", 256))

    y = y + ss(70)

    local sliderH = vgui.Create("LYG:Slider", frame)
    sliderH:SetSize(frame:GetWide() - (margin*2), ss(60))
    sliderH:SetPos(margin, y)
    sliderH:SetLabel("Height")
    sliderH:SetSuffix("px")
    sliderH:SetMinMax(50, 5120)
    sliderH:SetDecimals(0)
    sliderH:SetValue(ent:GetEPLibNWVar("Height", 256))

    y = y + ss(100)

    -- Color picker
    local mixer = vgui.Create("DColorMixer", frame)
    mixer:SetSize(frame:GetWide() - (margin*2), ss(160))
    mixer:SetPos(margin, y)
    mixer:SetPalette(true)
    mixer:SetAlphaBar(true)
    mixer:SetWangs(false)

    local colStr = ent:GetEPLibNWVar("Color", nil)
    local col = {r=255,g=255,b=255,a=255}
    if colStr and isstring(colStr) then
        local parsed = util.JSONToTable(colStr)
        if parsed then
            col.r = tonumber(parsed.r) or 255
            col.g = tonumber(parsed.g) or 255
            col.b = tonumber(parsed.b) or 255
            col.a = tonumber(parsed.a) or 255
        end
    end
    mixer:SetColor(Color(col.r, col.g, col.b, col.a))

    -- Save button
    local saveBtn = vgui.Create("DButton", frame)
    saveBtn:SetSize(frame:GetWide() - (margin*2), ss(45))
    saveBtn:SetPos(margin, frame:GetTall() - margin - ss(45))
    saveBtn:SetText("")
    saveBtn.Paint = function(btn,w,h)
        draw.RoundedBox(6,0,0,w,h,EPLIB.Colors.Get("orange") or Color(255,128,0))
        draw.SimpleText("Save", EPLIB.Fonts.Get(8), w/2, h/2-ss(2), color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
    saveBtn.DoClick = function()
        local c = mixer:GetColor()
        net.Start("LYGIMG:SaveConfig")
        net.WriteEntity(ent)
        net.WriteString(txt:GetText())
        net.WriteUInt(math.Round(sliderW:GetValue()), 16)
        net.WriteUInt(math.Round(sliderH:GetValue()), 16)
        net.WriteUInt(c.r, 8)
        net.WriteUInt(c.g, 8)
        net.WriteUInt(c.b, 8)
        net.WriteUInt(c.a, 8)
        net.SendToServer()
        frame:Close()
    end
end)
