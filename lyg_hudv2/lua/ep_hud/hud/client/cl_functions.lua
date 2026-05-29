--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_hudv2/lua/ep_hud/hud/client/cl_functions.lua
	trace: addons/lyg_hudv2/lua/autorun/loader_ep_hud.lua:8: in function 'ClientFile'
	addons/lyg_hudv2/lua/autorun/loader_ep_hud.lua:34: in main chunk
]]

EPHUD.Components = EPHUD.Components or {}
EPHUD.LastFileModTime = EPHUD.LastFileModTime or 0

if not file.Exists("EPHUD_data.txt", "DATA") then
    file.Write("EPHUD_data.txt", "[]")
end

EPLIB.Colors.Set("hud:red", Color(235, 83, 45))
EPLIB.Colors.Set("hud:blue", Color(71, 138, 214))
EPLIB.Colors.Set("hud:brown", Color(161, 117, 66))

-- resp functions
local function RX(x) return EPHUD.w / 1920 * x end
local function RY(y) return EPHUD.h / 1080 * y end

local function RRX(x) return 1920 / EPHUD.w * x end
local function RRY(y) return 1080 / EPHUD.h * y end

function EPHUD:Edit()
    if IsValid(self.editPanel) then self.editPanel:Remove() end
    gui.EnableScreenClicker(true)

    -- global panel 
    local gPanel = vgui.Create("DPanel")
    self.editPanel = gPanel
    gPanel:SetSize(ScrW(), ScrH())
    gPanel:SetMouseInputEnabled(false)

    gPanel.Paint = nil

    function gPanel.OnRemove()
        for _, comp in pairs(self.Components) do 
            comp:SetDraggable(false)
        end

        gui.EnableScreenClicker(false)
    end

    for _, comp in pairs(self.Components) do 
        comp:SetDraggable(true)
    end

    -- reset/save buttons
    local buttonsPanel = gPanel:Add("DPanel")
    buttonsPanel:SetSize(RX(175), RY(110))

    local bPnlW, bPnlH = buttonsPanel:GetSize()

    buttonsPanel:SetPos(ScrW() - bPnlW - RX(10), ScrH() - bPnlH  - RY(50))
    buttonsPanel:MakePopup()

    function buttonsPanel.Paint(s, w, h)
        draw.RoundedBox(6, RX(5), 0, w - RX(5), h, self:GetColor("alphagray"))
    end
    
    local resetButton = buttonsPanel:Add("DButton")
    resetButton:SetSize(bPnlW - RX(15), (bPnlH - RY(10))*0.4)
    resetButton:SetPos(RX(10), RY(10))
    resetButton:SetText("Réinitialiser")
    resetButton:SetTextColor(color_white)
    resetButton:SetFont(self:Font(8))
    
    function resetButton.Paint(s, w, h)
        draw.RoundedBox(6, 0, 0, w, h, self:GetColor("red"))
        EPLIB.UI.drawRoundedMaterial(1, 1, w-2, h-2, 8, EPLIB.Materials.Get("line_patern"), Color(235,68,26,82), w, 100)

    end 

    function resetButton.DoClick()
        self:Reset()
        gPanel:Remove()
    end

    local saveButton = buttonsPanel:Add("DButton")
    saveButton:SetSize(bPnlW - RX(15), (bPnlH - RY(10))*0.4)
    saveButton:SetPos(RX(10), bPnlH - saveButton:GetTall() - RY(10))
    saveButton:SetText("Sauvegarder")
    saveButton:SetTextColor(color_white)
    saveButton:SetFont(self:Font(8))

    function saveButton.Paint(s, w, h)
        draw.RoundedBox(6, 0, 0, w, h, self:GetColor("green"))
        EPLIB.UI.drawRoundedMaterial(1, 1, w-2, h-2, 8, EPLIB.Materials.Get("line_patern"), Color(26,235,120,82), w, 100)

    end

    function saveButton.DoClick()
        self:SaveModifications()

        gPanel:Remove()
    end 

    local optionsPanel = gPanel:Add("DPanel")
    optionsPanel:SetSize(RX(200), RY(250))

    function optionsPanel.Paint(s, w, h)
        draw.RoundedBox(0, RX(5), 0, w - RX(5), h, self:GetColor("alphagray"))
    end
    

    local optPanelW, optPanelH = optionsPanel:GetSize()

    optionsPanel:SetPos(buttonsPanel:GetX() - optPanelW - RX(10), ScrH() - optPanelH - RY(50))
    optionsPanel:MakePopup()

    local optionsScroll = optionsPanel:Add("DScrollPanel")
    optionsScroll:Dock(FILL)
    optionsScroll:DockMargin(RX(15), RY(10), RX(10), RY(10))
    optionsScroll:GetVBar():SetWide(0)

    local function addOption(name, value, callback)
        local optPanel = optionsScroll:Add("DPanel")
        optPanel:SetTall(RY(30))
        optPanel:Dock(TOP)
        optPanel:DockMargin(0, 0, 0, RY(10))

        optPanel.Paint = nil 

        local optPanelH = optPanel:GetTall()

        local checkBox = optPanel:Add("DCheckBox")
        checkBox:Dock(LEFT)
        checkBox:SetWide(optPanelH)
        checkBox:SetValue(value)
        
        function checkBox:Paint(w, h)
            draw.RoundedBox(4, 0, 0, w, h, self:IsHovered() and Color(75, 75, 75, 164) or Color(112, 112, 112, 196))
        
            if self:GetChecked() then
                draw.RoundedBox(4, 2, 2, w - 4, h - 4, self:IsHovered() and Color(100, 200, 100) or Color(95, 197, 95))
        
                draw.SimpleText("✔", EPLIB.Fonts.Get(6), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            end
        end
        
        function checkBox:OnChange(value)
            callback(value)
        end

        local label = optPanel:Add("DLabel")
        label:SetWide(RX(200))
        label:Dock(LEFT)
        label:DockMargin(RX(5), 0, 0, 0)
        label:SetText(name)
        label:SetTextColor(color_white)
        label:SetFont(self:Font(8))
    end

    if ConVarExists("simple_thirdperson_enable_custom_crosshair") then
        addOption("Crosshair", GetConVar("simple_thirdperson_enable_custom_crosshair"):GetInt() == 1, function(value)
            RunConsoleCommand("simple_thirdperson_enable_custom_crosshair", value and 1 or 0) 
        end)
    end

    for name, comp in pairs(self.Components) do 
        if not comp.deactivatable then continue end

        addOption(name, comp:IsVisible(), function(value)
            comp:SetVisible(value)
        end)
    end

    addOption("HUD Normal", self:GetComponent("infos"):IsVisible(), function(value)
        local infos = self:GetComponent("infos")
        if IsValid(infos) then
            infos:SetVisible(value)
        end
    end)

    addOption("HUD Séparé", self:GetComponent("infoHealth"):IsVisible(), function(value)
        local infoHealth = self:GetComponent("infoHealth")
        if IsValid(infoHealth) then
            infoHealth:SetVisible(value)
        end

        local infoArmor = self:GetComponent("infoArmor")
        if IsValid(infoArmor) then
            infoArmor:SetVisible(value)
        end

        local infoEnergy = self:GetComponent("infoEnergy")
        if IsValid(infoEnergy) then
            infoEnergy:SetVisible(value)
        end
    end)

    addOption("HUD Barres", self:GetComponent("Vie"):IsVisible(), function(value)
        local health = self:GetComponent("Vie")
        if IsValid(health) then
            health:SetVisible(value)
        end

        local armor = self:GetComponent("Armure")
        if IsValid(armor) then
            armor:SetVisible(value)
        end

        local energy = self:GetComponent("Nouriture")
        if IsValid(energy) then
            energy:SetVisible(value)
        end
    end)

    local hudSign = gPanel:Add("DPanel")
    hudSign:SetSize(optPanelW, RY(45))
    hudSign:SetPos(optionsPanel:GetX(), optionsPanel:GetY() - hudSign:GetTall() - RY(10))

    function hudSign.Paint(s, w, h)

        draw.RoundedBox(6, RX(5), 0, w - RX(5), h, self:GetColor("alphagray"))
        EPLIB.UI.drawRoundedMaterial(1, 1, w-2, h-2, 6, EPLIB.Materials.Get("line_patern"), Color(114,114,114,82), w, 100)
        draw.SimpleText("HUD", self:Font(), w / 2, h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    
    end
    
end

function EPHUD:AddComponent(name, x, y, w, h, text, isVisible, deactivatable, customPaint)
    if IsValid(self.Components[name]) then self.Components[name]:Remove() end

    local comp = vgui.Create("DFrame")
    comp:SetSize(RX(w), RY(h))
    comp:SetPos(RX(x), RY(y))
    comp:SetTitle("")
    comp:ShowCloseButton(false)
    comp:SetDraggable(false)
    if isbool(isVisible) then
        comp:SetVisible(isVisible)
    end
    comp.deactivatable = deactivatable

    comp.Paint = customPaint or function(s, w, h)
        draw.RoundedBoxEx2(4, 0, 0, w, h, self:GetColor("alphagray"), RX(5), self:GetColor("orange"), true, true, true, true)
        
        draw.SimpleText(isfunction(text) and text() or text, self:Font(6), RX(5) + (w-RX(5))/2, h/2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end
     
    self:ApplyModifications(name, comp)
    self.Components[name] = comp

    return comp
end

function EPHUD:ApplyModifications(compName, comp)
    local mods = self:GetModifications()[compName]

    if not istable(mods) then return end

    if mods.x then
        comp:SetX(RX(mods.x))
    end
    if mods.y then 
        comp:SetY(RY(mods.y))
    end
    if isbool(mods.isVisible) then 
        comp:SetVisible(mods.isVisible)
    end
end

function EPHUD:SaveModifications()
    local mods = {}

    for name, comp in pairs(self.Components) do 
        mods[name] = {
            x = RRX(comp:GetX()),
            y = RRY(comp:GetY()),
            isVisible = comp:IsVisible(),
        }
    end

    file.Write("EPHUD_data.txt", util.TableToJSON(mods, false))
end 

function EPHUD:GetComponent(name)
    return self.Components[name]
end

function EPHUD:GetModifications()
    return util.JSONToTable(file.Read("EPHUD_data.txt", "DATA"))
end

function EPHUD:Reset()
    file.Write("EPHUD_data.txt", "[]")

    self:SpawnComponents()
end


function EPHUD:SpawnComponents()
    EPHUD:AddComponent("name", 10, 1040, 160, 32, function() return LocalPlayer():Name() end)
    EPHUD:AddComponent("money", 175, 1040, 140, 32, function() return DarkRP.formatMoney(LocalPlayer():getDarkRPVar("money")) end)

    EPHUD:AddComponent("infos", 10, 998, 305, 32, nil, true, false, function(s, w, h)
        draw.RoundedBoxEx2(3, 0, 0, w, h, self:GetColor("alphagray"), RX(5), self:GetColor("orange"), true, true, true, true)

        local font = EPHUD:Font(6)
        surface.SetFont(font)

        local health = ("%i/100"):format(LocalPlayer():Health())
        local armor = ("%i/250"):format(LocalPlayer():Armor())
        local energy = ("%i/100"):format(math.Round(LocalPlayer():getDarkRPVar("Energy") or 100))

        local aW = select(1, surface.GetTextSize(armor))
        local eW = select(1, surface.GetTextSize(energy))

        local iconSize = h * 0.65

        surface.SetDrawColor(EPLIB.Colors.Get("hud:red"))
        LYGLIB.DrawMaterial("heart.png", RX(15), h/2 - iconSize/2 + RY(1), iconSize, iconSize)
        draw.SimpleText(health, font, RX(20) + iconSize, h/2, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

        local mid = RX(15) + (w - RX(25))/2
        surface.SetDrawColor(EPLIB.Colors.Get("hud:blue"))

        LYGLIB.DrawMaterial("shield.png", mid - aW/2 - RX(2) - iconSize/2, h/2 - iconSize/2 + RY(0.5), iconSize, iconSize) --- IGNORE ---
        draw.SimpleText(armor, font, mid + iconSize/2, h/2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        surface.SetDrawColor(EPLIB.Colors.Get("hud:brown"))

        LYGLIB.DrawMaterial("food.png", w - eW - iconSize - RX(15), h/2 - iconSize/2, iconSize, iconSize)
        draw.SimpleText(energy, font, w - RX(10), h/2, color_white, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
    end)

    EPHUD:AddComponent("infoHealth", 10, 998, 120, 30, nil, false, false, function(s, w, h)
        draw.RoundedBoxEx2(4, 0, 0, w, h, self:GetColor("alphagray"), RX(5), self:GetColor("orange"), true, true, true, true)

        local iconSize = h * 0.6
        surface.SetDrawColor(EPLIB.Colors.Get("hud:red"))
        LYGLIB.DrawMaterial("heart.png", RX(15), h/2 - iconSize/2, iconSize, iconSize)

        draw.SimpleText(("%s/100"):format(LocalPlayer():Health()), EPHUD:Font(6), RX(20) + iconSize, h/2, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end)
    EPHUD:AddComponent("infoArmor", 140, 998, 120, 30, nil, false, false, function(s, w, h)
        draw.RoundedBoxEx2(4, 0, 0, w, h, self:GetColor("alphagray"), RX(5), self:GetColor("orange"), true, true, true, true)

        local iconSize = h * 0.6
        surface.SetDrawColor(EPLIB.Colors.Get("hud:blue"))
        LYGLIB.DrawMaterial("shield.png", RX(15), h/2 - iconSize/2, iconSize, iconSize)
        draw.SimpleText(("%s/250"):format(LocalPlayer():Armor()), EPHUD:Font(6), RX(20) + iconSize, h/2, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end)
    EPHUD:AddComponent("infoEnergy", 270, 998, 120, 30, nil, false, false, function(s, w, h)
        draw.RoundedBoxEx2(4, 0, 0, w, h, self:GetColor("alphagray"), RX(5), self:GetColor("orange"), true, true, true, true)

        local iconSize = h * 0.6
        surface.SetDrawColor(EPLIB.Colors.Get("hud:brown"))
        LYGLIB.DrawMaterial("food.png", RX(15), h/2 - iconSize/2, iconSize, iconSize)
        draw.SimpleText(("%s/100"):format(math.Round(LocalPlayer():getDarkRPVar("Energy") or 100)), EPHUD:Font(6), RX(20) + iconSize, h/2, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end)

    EPHUD:AddComponent("Ping", 1810, 10, 100, 30, function() return ("%s ms"):format(LocalPlayer():Ping()) end, false, true)
    EPHUD:AddComponent("Fps", 1700, 10, 100, 30, function() return ("%s FPS"):format(self:GetFPS()) end, false, true)
    EPHUD:AddComponent("Balles", 1810, 1040, 100, 30, nil, true, false, function(s, w, h)
        local wep = LocalPlayer():GetActiveWeapon()
        if not isfunction(wep.GetPrimaryAmmoType) then return end

        local ammoType = wep:GetPrimaryAmmoType()
        if ammoType == -1 then return end

        draw.RoundedBoxEx2(4, 0, 0, w, h, self:GetColor("alphagray"), RX(5), self:GetColor("orange"), true, true, true, true)

        draw.SimpleText(("%s/%s"):format(wep:Clip1(), LocalPlayer():GetAmmoCount(ammoType)), EPHUD:Font(6), RX(5) + (w - RX(5))/2, h/2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end)

    EPHUD:AddComponent("Vie", 10, 860, 305, 32, nil, false, true, function(s, w, h)
        draw.RoundedBoxEx2(4, 0, 0, w, h, self:GetColor("alphagray"), RX(5), self:GetColor("orange"), true, true, true, true)

        local iconSize = h * 0.6

        surface.SetDrawColor(EPLIB.Colors.Get("hud:red"))
        LYGLIB.DrawMaterial("heart.png", RX(15), h/2 - iconSize/2, iconSize, iconSize)
        local health = math.min(math.Remap(LocalPlayer():Health(), 0, 100, 0, w - RX(25) - iconSize), w - RX(25) - iconSize)
        draw.RoundedBox(5, RX(20) + iconSize, RY(5), health, h - RY(10), EPLIB.Colors.Get("hud:red"))
    end)
    EPHUD:AddComponent("Armure", 10, 902, 305, 32, nil, false, true, function(s, w, h)
        draw.RoundedBoxEx2(4, 0, 0, w, h, self:GetColor("alphagray"), RX(5), self:GetColor("orange"), true, true, true, true)

        local iconSize = h * 0.6

        surface.SetDrawColor(EPLIB.Colors.Get("hud:blue"))
        LYGLIB.DrawMaterial("shield.png", RX(15), h/2 - iconSize/2, iconSize, iconSize)
        local armor = math.min(math.Remap(LocalPlayer():Armor(), 0, 100, 0, w - RX(25) - iconSize), w - RX(25) - iconSize)
        draw.RoundedBox(5, RX(20) + iconSize, RY(5), armor, h - RY(10), EPLIB.Colors.Get("hud:blue"))
    end)
    EPHUD:AddComponent("Nouriture", 10, 944, 305, 32, nil, false, true, function(s, w, h)
        draw.RoundedBoxEx2(4, 0, 0, w, h, self:GetColor("alphagray"), RX(5), self:GetColor("orange"), true, true, true, true)

        local iconSize = h * 0.6

        surface.SetDrawColor(EPLIB.Colors.Get("hud:brown"))
        LYGLIB.DrawMaterial("food.png", RX(15), h/2 - iconSize/2, iconSize, iconSize)
        local energy = math.min(math.Remap(LocalPlayer():getDarkRPVar("Energy") or 100, 0, 100, 0, w - RX(25) - iconSize), w - RX(25) - iconSize)
        draw.RoundedBox(5, RX(20) + iconSize, RY(5), energy, h - RY(10), EPLIB.Colors.Get("hud:brown"))
    end)
end

function EPHUD:GetFPS()
    return self.FPS
end

-- helpers
function EPHUD:GetColor(colorName)
    return self.Constants["colors"][colorName]
end

function EPHUD:GetMaterial(materialName)
    return self.Constants["materials"][materialName]
end

EPHUD.Fonts = EPHUD.Fonts or {}
function EPHUD:Font(size, font, weight)
    size = size or 10
    font = font or "Gotham Bold"
    weight = weight or 500

    local fontName = ("%s:%s:%s"):format(size, font, weight)
    if not self.Fonts[fontName] then 
        surface.CreateFont(fontName, {
            size = ScreenScale(size),
            font = font,
            weight = weight,
        })

        self.Fonts[fontName] = true
    end

    return fontName 
end

local tex_corner8	= surface.GetTextureID( "gui/corner8" )
local tex_corner16	= surface.GetTextureID( "gui/corner16" )
local tex_corner32	= surface.GetTextureID( "gui/corner32" )
local tex_corner64	= surface.GetTextureID( "gui/corner64" )
local tex_corner512	= surface.GetTextureID( "gui/corner512" )
local tex_white		= surface.GetTextureID( "vgui/white" )

function draw.RoundedBoxEx2( bordersize, x, y, w, h, color, w2, color2, tl, tr, bl, br )

	surface.SetDrawColor( color )

	-- Do not waste performance if they don't want rounded corners
	if ( bordersize <= 0 ) then
		surface.DrawRect( w2, y, w - w2 * 2, h )

        surface.SetDrawColor( color2 )
        surface.DrawRect( x, y, w2, h )
		return
	end


	x = math.Round( x )
	y = math.Round( y )
	w = math.Round( w )
    w2 = math.Round( math.max( bordersize, w2 ) )
	h = math.Round( h )
	bordersize = math.min( math.Round( bordersize ), math.floor( w / 2 ), math.floor( h / 2 ) )

	-- Draw as much of the rect as we can without textures
    surface.DrawRect( x + w2, y, w - w2 - bordersize, h )
    surface.DrawRect( x + w - bordersize, y + bordersize, bordersize, h - bordersize * 2 )

    surface.SetDrawColor( color2 )

	surface.DrawRect( x + bordersize, y, w2 - bordersize, h )
	surface.DrawRect( x, y + bordersize, w2, h - bordersize * 2 )


	local tex = tex_corner8
	if ( bordersize > 8 ) then tex = tex_corner16 end
	if ( bordersize > 16 ) then tex = tex_corner32 end
	if ( bordersize > 32 ) then tex = tex_corner64 end
	if ( bordersize > 64 ) then tex = tex_corner512 end

	surface.SetTexture( tex )

	if ( tl ) then
		surface.DrawTexturedRectUV( x, y, math.min(bordersize, w2), bordersize, 0, 0, 1, 1 )
	else
		surface.DrawRect( x, y, bordersize, bordersize )
	end

    if ( bl ) then
        surface.DrawTexturedRectUV( x, y + h -bordersize, math.min(bordersize, w2), bordersize, 0, 1, 1, 0 )
    else
        surface.DrawRect( x, y + h - bordersize, bordersize, bordersize )
    end

    surface.SetDrawColor( color )
    
	if ( tr ) then
		surface.DrawTexturedRectUV( x + w - bordersize, y, bordersize, bordersize, 1, 0, 0, 1 )
	else
		surface.DrawRect( x + w - bordersize, y, bordersize, bordersize )
	end

	if ( br ) then
		surface.DrawTexturedRectUV( x + w - bordersize, y + h - bordersize, bordersize, bordersize, 1, 1, 0, 0 )
	else
		surface.DrawRect( x + w - bordersize, y + h - bordersize, bordersize, bordersize )
	end

end


// animation 

local lastKeyPressTime = {}

local cooldown = 2

hook.Add("PlayerButtonDown", "EPHUD:KeyDown", function(ply, key)
    local currentTime = CurTime()
    if not lastKeyPressTime[ply] then
        lastKeyPressTime[ply] = 0
    end

    if input.GetKeyName(key) == EP.config["handup"] then
        if currentTime - lastKeyPressTime[ply] >= cooldown then
            net.Start("EPHUD:ToggleAnim")
            net.WriteUInt(1, 4)
            net.SendToServer()
            lastKeyPressTime[ply] = currentTime
        end
    elseif input.GetKeyName(key) == EP.config["fingerpoint"] then
        if currentTime - lastKeyPressTime[ply] >= cooldown then
            net.Start("EPHUD:ToggleAnim")
            net.WriteUInt(2, 4)
            net.SendToServer()
            lastKeyPressTime[ply] = currentTime
        end
    elseif input.GetKeyName(key) == EP.config["handback"] then
        if currentTime - lastKeyPressTime[ply] >= cooldown then
            net.Start("EPHUD:ToggleAnim")
            net.WriteUInt(3, 4)
            net.SendToServer()
            lastKeyPressTime[ply] = currentTime
        end
    elseif input.GetKeyName(key) == EP.config["salut"] then
        if currentTime - lastKeyPressTime[ply] >= cooldown then
            net.Start("EPHUD:ToggleAnim")
            net.WriteUInt(4, 4)
            net.SendToServer()
            lastKeyPressTime[ply] = currentTime
        end
    end
end)


local playerArmStates = {}

local function ResetPlayerBones(ply)
    local defaultAngles = {}

    local boneCount = ply:GetBoneCount()

    if boneCount and boneCount > 0 then
        for i = 0, boneCount - 1 do
            local boneName = ply:GetBoneName(i)
            if boneName then
                defaultAngles[boneName] = Angle(0, 0, 0)
            end
        end
    end

    for boneName, angle in pairs(defaultAngles) do
        local boneIndex = ply:LookupBone(boneName)
        if boneIndex then
            ply:ManipulateBoneAngles(boneIndex, angle)
        end
    end
end


local function HandlePlayerAnimation(ply, animIndex)
    if not IsValid(ply) or not ply:Alive() then return end
    if playerArmStates[ply] then
        ResetPlayerBones(ply)
        playerArmStates[ply] = nil
        return
    end
    if playerArmStates[ply] == nil then
        local annim = {
            [1] = {
                ["ValveBiped.Bip01_L_Forearm"] = Angle(25, -65, 25),
                ["ValveBiped.Bip01_R_Forearm"] = Angle(-25, -65, -25),
                ["ValveBiped.Bip01_L_UpperArm"] = Angle(-70, -180, 70),
                ["ValveBiped.Bip01_R_UpperArm"] = Angle(70, -180, -70),
            },
            [2] = {
                ["ValveBiped.Bip01_R_Finger2"] = Angle(4.151602268219, -52.963024139404, 0.42117667198181),
                ["ValveBiped.Bip01_R_Finger21"] = Angle(0.00057629722869024, -58.618747711182, 0.001297949347645),
                ["ValveBiped.Bip01_R_Finger3"] = Angle(4.151602268219, -52.963024139404, 0.42117667198181),
                ["ValveBiped.Bip01_R_Finger31"] = Angle(0.00057629722869024, -58.618747711182, 0.001297949347645),
                ["ValveBiped.Bip01_R_Finger4"] = Angle(4.151602268219, -52.963024139404, 0.42117667198181),
                ["ValveBiped.Bip01_R_Finger41"] = Angle(0.00057629722869024, -58.618747711182, 0.001297949347645),
                ["ValveBiped.Bip01_R_UpperArm"] = Angle(25.019514083862, -87.288040161133, -0.0012286090059206),
            },
            [3] = {
                ["ValveBiped.Bip01_R_UpperArm"] = Angle(3.809, 15.382, 2.654),
                ["ValveBiped.Bip01_R_Forearm"] = Angle(-63.658, 1.8 , -84.928),
                ["ValveBiped.Bip01_L_UpperArm"] = Angle(3.809, 15.382, 2.654),
                ["ValveBiped.Bip01_L_Forearm"] = Angle(53.658, -29.718, 31.455),
                ["ValveBiped.Bip01_R_Thigh"] = Angle(4.829, 0, 0),
                ["ValveBiped.Bip01_L_Thigh"] = Angle(-8.89, 0, 0),
            },
            [4] = {
                ["ValveBiped.Bip01_R_UpperArm"] = Angle(80, -95, -77.5),
                ["ValveBiped.Bip01_R_Forearm"] = Angle(35, -125, -5),
            }
        }

        for boneName, angle in pairs(annim[animIndex]) do
            local boneIndex = ply:LookupBone(boneName)
            if boneIndex then
                ply:ManipulateBoneAngles(boneIndex, angle)
            end
        end
        playerArmStates[ply] = animIndex
    else
        ResetPlayerBones(ply)
        playerArmStates[ply] = nil
    end
end

local annimation = false
net.Receive("EPHUD:ToggleAnim", function()
    local ply = net.ReadEntity()
    local animIndex = net.ReadInt(4)

    if not IsValid(ply) then return end

    HandlePlayerAnimation(ply, animIndex)
    if ply == LocalPlayer() then
        annimation = not annimation
    end
end)

hook.Add("PlayerSwitchWeapon", "EPHUD:PreventWeaponSwitchDuringAnim", function(ply, oldWeapon, newWeapon)
    if annimation == true then
        return true 
    end
end)





-- concommand.Add("get_ragdoll_bones", function(ply)
--     local trace = ply:GetEyeTrace()

--     if IsValid(trace.Entity) and trace.Entity:GetClass() == "prop_ragdoll" then
--         local ragdoll = trace.Entity
--         local boneCount = ragdoll:GetBoneCount()

--         if boneCount and boneCount > 0 then
--             local output = "return {\n"
            
--             for i = 0, boneCount - 1 do
--                 local boneName = ragdoll:GetBoneName(i)
--                 local _, boneAng = ragdoll:GetBonePosition(i)
                
--                 if boneName and boneAng then
--                     output = output .. string.format('    ["%s"] = Angle(%d,%d,%d),\n', boneName, math.Round(boneAng.p), math.Round(boneAng.y), math.Round(boneAng.r))
--                 end
--             end
            
--             output = output .. "}"
--             print(output)
--         else
--             print("No bones found in this ragdoll.")
--         end
--     else
--         print("You're not looking at a valid ragdoll.")
--     end
-- end)


