--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_lib/lua/lyg_lib/client/ui/cl_frame.lua
	trace: addons/lyg_lib/lua/autorun/___loader_lyg_lib.lua:9: in function 'ClientFile'
	addons/lyg_lib/lua/autorun/___loader_lyg_lib.lua:39: in main chunk
]]

local BG_COLOR = Color(41, 39, 39, 250)
local HEADER_COLOR = Color(61, 61, 61, 96)
local CLOSE_COLOR = EPLIB.Colors.Get("orange") or Color(255, 0, 0)
local lib_path_icons = "materials/evanpole/eplib/icons/"
EPLIB.Materials.Set("cross32", lib_path_icons .. "cross_32.png")

local PANEL = {}
function PANEL:Init()
    self:SetSize(ss(800), ss(500))
    self:Center()
    self:SetTitle("")
    self:MakePopup()
    self:ShowCloseButton(false)

    self.closeButton = vgui.Create("DButton", self)
    self.closeButton:SetSize(ss(30), ss(30))
    self.closeButton:SetPos(self:GetWide() - ss(35), ss(5))
    self.closeButton:SetText("")
    self.closeButton.Paint = function(btn, w, h)
		surface.SetDrawColor(color_white)
		if LYGLIB.GetMaterial("close.png") then
			LYGLIB.DrawMaterial("close.png", ss(10), h / 2 - ss(10), ss(20), ss(20))
		end
    end
    self.closeButton.DoClick = function() self:Close() end
end

function PANEL:SetHeader(text)
    self.headerText = text or "Template Title"
end

function PANEL:SetFrameSize(w, h)
    self.initWidth = w
    self.initHeight = h
    self:SetSize(ss(w), ss(h))
    self:Center()
    if IsValid(self.closeButton) then
        self.closeButton:SetPos(self:GetWide() - ss(35), ss(5))
    end
end

function PANEL:Paint(w, h)
    draw.RoundedBox(6, 0, 0, w, h, BG_COLOR)
    draw.RoundedBoxEx(6, 0, 0, w, ss(40), HEADER_COLOR, true, true, false, false)
    draw.SimpleText(self.headerText or "Template Title", EPLIB and EPLIB.Fonts.Get and EPLIB.Fonts.Get(8, "Gotham Bold", true) or "DermaDefault", w / 2, ss(20), color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
end

vgui.Register("LYG:Panel", PANEL, "DFrame")

function LYGLIB.OpenTemplateFrame(header)
    local frame = vgui.Create("LYG:Panel")
    frame:SetHeader(header or "LYG Image Display")
    frame:SetFrameSize(1500, 900)

    return frame
end

concommand.Add("lyg_open_template_frame", function()
    local frame = LYGLIB.OpenTemplateFrame("Showcase - All Components")
    frame:MakePopup()

    local colX1, colX2 = ss(30), ss(350)
    local y = ss(60)

    --[[ ─────────────── Column 1 ─────────────── ]]

    -- Section: Buttons
    local btnLabel = vgui.Create("DPanel", frame)
    btnLabel:SetPos(colX1, y)
    btnLabel:SetSize(ss(280), ss(22))
    btnLabel.Paint = function(_, w, h)
        draw.SimpleText("LYG:Button", EPLIB.Fonts.Get(7, "Gotham Bold", true), 0, h / 2, Color(235, 145, 50), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end
    y = y + ss(28)

    local btnPrimary = vgui.Create("LYG:Button", frame)
    btnPrimary:SetPos(colX1, y)
    btnPrimary:SetSize(ss(140), ss(38))
    btnPrimary:SetLabel("Primary")
    btnPrimary:SetButtonStyle("primary")
    btnPrimary.DoClick = function() print("[Demo] Primary clicked") end

    local btnSecondary = vgui.Create("LYG:Button", frame)
    btnSecondary:SetPos(colX1 + ss(150), y)
    btnSecondary:SetSize(ss(140), ss(38))
    btnSecondary:SetLabel("Secondary")
    btnSecondary:SetButtonStyle("secondary")
    y = y + ss(48)

    local btnOutline = vgui.Create("LYG:Button", frame)
    btnOutline:SetPos(colX1, y)
    btnOutline:SetSize(ss(140), ss(38))
    btnOutline:SetLabel("Outline")
    btnOutline:SetButtonStyle("outline")

    local btnGhost = vgui.Create("LYG:Button", frame)
    btnGhost:SetPos(colX1 + ss(150), y)
    btnGhost:SetSize(ss(140), ss(38))
    btnGhost:SetLabel("Ghost")
    btnGhost:SetButtonStyle("ghost")
    y = y + ss(48)

    local btnDisabled = vgui.Create("LYG:Button", frame)
    btnDisabled:SetPos(colX1, y)
    btnDisabled:SetSize(ss(140), ss(38))
    btnDisabled:SetLabel("Disabled")
    btnDisabled:SetButtonStyle("primary")
    btnDisabled:SetEnabled(false)

    local btnIcon = vgui.Create("LYG:Button", frame)
    btnIcon:SetPos(colX1 + ss(150), y)
    btnIcon:SetSize(ss(140), ss(38))
    btnIcon:SetLabel("With Icon")
    btnIcon:SetButtonStyle("primary")
    btnIcon:SetIcon("icon16/star.png")
    y = y + ss(60)

    -- Section: Dropdown
    local ddLabel = vgui.Create("DPanel", frame)
    ddLabel:SetPos(colX1, y)
    ddLabel:SetSize(ss(280), ss(22))
    ddLabel.Paint = function(_, w, h)
        draw.SimpleText("LYG:Dropdown", EPLIB.Fonts.Get(7, "Gotham Bold", true), 0, h / 2, Color(235, 145, 50), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end
    y = y + ss(28)

    local dd = vgui.Create("LYG:Dropdown", frame)
    dd:SetSize(ss(280), ss(40))
    dd:SetPos(colX1, y)
    dd:SetPlaceholder("Choisir une pizza...")
    dd:SetOptions({
        { text = "Margherita",  value = "margherita" },
        { text = "4 Fromages",  value = "4cheeses"  },
        { text = "Calzone",     value = "calzone"   },
        { text = "Pepperoni",   value = "pepperoni" },
        { text = "Hawaienne",   value = "hawaiian"  },
    })
    function dd:OnSelect(val, txt) print("[Demo] Dropdown:", val, txt) end
    y = y + ss(60)

    -- Section: Slider
    local slLabel = vgui.Create("DPanel", frame)
    slLabel:SetPos(colX1, y)
    slLabel:SetSize(ss(280), ss(22))
    slLabel.Paint = function(_, w, h)
        draw.SimpleText("LYG:Slider", EPLIB.Fonts.Get(7, "Gotham Bold", true), 0, h / 2, Color(235, 145, 50), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end
    y = y + ss(28)

    local slider1 = vgui.Create("LYG:Slider", frame)
    slider1:SetSize(ss(280), ss(55))
    slider1:SetPos(colX1, y)
    slider1:SetLabel("Volume")
    slider1:SetSuffix("%")
    slider1:SetMinMax(0, 100)
    slider1:SetDecimals(0)
    slider1:SetValue(75)
    function slider1:OnValueChanged(v) print("[Demo] Volume:", v) end
    y = y + ss(65)

    local slider2 = vgui.Create("LYG:Slider", frame)
    slider2:SetSize(ss(280), ss(55))
    slider2:SetPos(colX1, y)
    slider2:SetLabel("Scale")
    slider2:SetSuffix("x")
    slider2:SetMinMax(0.1, 5)
    slider2:SetDecimals(2)
    slider2:SetValue(1.0)
    y = y + ss(70)

    -- Section: ProgressBar
    local pbLabel = vgui.Create("DPanel", frame)
    pbLabel:SetPos(colX1, y)
    pbLabel:SetSize(ss(280), ss(22))
    pbLabel.Paint = function(_, w, h)
        draw.SimpleText("LYG:ProgressBar", EPLIB.Fonts.Get(7, "Gotham Bold", true), 0, h / 2, Color(235, 145, 50), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end
    y = y + ss(28)

    local pb1 = vgui.Create("LYG:ProgressBar", frame)
    pb1:SetPos(colX1, y)
    pb1:SetSize(ss(280), ss(38))
    pb1:SetLabel("Santé")
    pb1:SetSuffix("%")
    pb1:SetValue(0.72)
    y = y + ss(50)

    local pb2 = vgui.Create("LYG:ProgressBar", frame)
    pb2:SetPos(colX1, y)
    pb2:SetSize(ss(280), ss(22))
    pb2:SetShowPercentage(false)
    pb2:SetStriped(true)
    pb2:SetBarColor(Color(80, 200, 120))
    pb2:SetValue(0.45)
    y = y + ss(34)

    local pb3 = vgui.Create("LYG:ProgressBar", frame)
    pb3:SetPos(colX1, y)
    pb3:SetSize(ss(280), ss(28))
    pb3:SetLabel("XP")
    pb3:SetMinMax(0, 5000)
    pb3:SetSuffix(" XP")
    pb3:SetBarColor(Color(100, 160, 255))
    pb3:SetRealValue(3200)

    --[[ ─────────────── Column 2 ─────────────── ]]

    local y2 = ss(60)

    -- Section: TextEntry
    local teLabel = vgui.Create("DPanel", frame)
    teLabel:SetPos(colX2, y2)
    teLabel:SetSize(ss(320), ss(22))
    teLabel.Paint = function(_, w, h)
        draw.SimpleText("LYG:TextEntry", EPLIB.Fonts.Get(7, "Gotham Bold", true), 0, h / 2, Color(235, 145, 50), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end
    y2 = y2 + ss(28)

    local te1 = vgui.Create("LYG:TextEntry", frame)
    te1:SetPos(colX2, y2)
    te1:SetSize(ss(320), ss(45))
    te1:SetLabel("Pseudo")
    te1:SetPlaceholder("Entrez un nom...")
    te1:SetMaxLength(32)
    te1:SetShowClear(true)
    y2 = y2 + ss(58)

    local te2 = vgui.Create("LYG:TextEntry", frame)
    te2:SetPos(colX2, y2)
    te2:SetSize(ss(320), ss(45))
    te2:SetLabel("Mot de passe")
    te2:SetPlaceholder("••••••••")
    te2:SetPassword(true)
    te2:SetIcon("icon16/lock.png")
    y2 = y2 + ss(58)

    local te3 = vgui.Create("LYG:TextEntry", frame)
    te3:SetPos(colX2, y2)
    te3:SetSize(ss(320), ss(45))
    te3:SetLabel("Avec erreur")
    te3:SetPlaceholder("Champ requis")
    te3:SetError("Ce champ ne peut pas être vide")
    y2 = y2 + ss(58)

    local te4 = vgui.Create("LYG:TextEntry", frame)
    te4:SetPos(colX2, y2)
    te4:SetSize(ss(320), ss(45))
    te4:SetLabel("Numérique")
    te4:SetPlaceholder("0-9 uniquement")
    te4:SetNumeric(true)
    te4:SetIcon("icon16/calculator.png")
    y2 = y2 + ss(58)

    local te5 = vgui.Create("LYG:TextEntry", frame)
    te5:SetPos(colX2, y2)
    te5:SetSize(ss(320), ss(80))
    te5:SetLabel("Description")
    te5:SetPlaceholder("Texte multi-lignes...")
    te5:SetMultiline(true)
    te5:SetMaxLength(200)
    y2 = y2 + ss(100)

    -- Section: ColorPicker
    local cpLabel = vgui.Create("DPanel", frame)
    cpLabel:SetPos(colX2, y2)
    cpLabel:SetSize(ss(320), ss(22))
    cpLabel.Paint = function(_, w, h)
        draw.SimpleText("LYG:ColorPicker", EPLIB.Fonts.Get(7, "Gotham Bold", true), 0, h / 2, Color(235, 145, 50), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end
    y2 = y2 + ss(28)

    local cp = vgui.Create("LYG:ColorPicker", frame)
    cp:SetPos(colX2, y2)
    cp:SetSize(ss(320), ss(200))
    cp:SetColor(Color(235, 145, 50, 255))
    cp:SetShowAlpha(true)
    function cp:OnColorChanged(col)
        print("[Demo] Color:", col.r, col.g, col.b, col.a)
    end
end)
