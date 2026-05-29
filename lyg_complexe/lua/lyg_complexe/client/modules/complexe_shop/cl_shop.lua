--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/lyg_complexe/client/modules/complexe_shop/cl_shop.lua
	trace: addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:7: in function 'ClientFile'
	addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:65: in main chunk
]]

net.Receive("LYGComplexe:Shop", function()
    LYGComplexe:OpenShop()
end)

function LYGComplexe:WeaponModel(classname)
    local weaponTable = weapons.Get(classname)
    if not istable(weaponTable) then return end

    return weaponTable.WorldModel
end

function LYGComplexe:OpenShop()
    local frame = vgui.Create("DFrame")
    frame:SetSize(0, 0)
    frame:SetTitle("")
    frame:ShowCloseButton(false)
    frame:Center()
    frame:MakePopup()

    local targetWidth, targetHeight = 950, 600
    local duration = 0.5

    frame:SetAlpha(0)

    local closeButton = LYGUI.button(frame, targetWidth - 55, 15, 40, 40, "X", EPLIB.Fonts.Get(13), LYGUIColor(orange), Color(174, 99, 0), function()
        frame:Close()
    end)

    local logo = Material("inv/bullet.png", "smooth")

    frame.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, Color(50, 50, 50, 200))
        draw.RoundedBox(0, 6, 0, 195, h, Color(50, 50, 50, 150))
        draw.RoundedBoxEx(6, 0, 0, 8, h, LYGUIColor(orange), true, false, true, false)



        draw.DrawText("Shop", EPLIB.Fonts.Get(13), 100, 12, color_white, TEXT_ALIGN_CENTER)
    end

    local startTime = SysTime()
    frame.Think = function(self)
        local elapsed = SysTime() - startTime
        local progress = math.min(elapsed / duration, 1)

        local width = Lerp(progress, 0, targetWidth)
        local height = Lerp(progress, 0, targetHeight)
        self:SetSize(width, height)
        self:Center()

        self:SetAlpha(progress * 255)

        if progress >= 1 then
            self.Think = nil
        end
    end

    local weaponListPanel = vgui.Create("DScrollPanel", frame)
    weaponListPanel:SetSize(200, targetHeight - 60)
    weaponListPanel:SetPos(10, 50)
    local vBar = weaponListPanel:GetVBar()
    
    function vBar:PerformLayout()
        local Wide = self:GetWide()
        local Scroll = self:GetScroll() / self.CanvasSize
        local BarSize = math.max(self:BarScale() * (self:GetTall() - (Wide * 2)), 10)
        local Track = self:GetTall() - (Wide * 2) - BarSize
        Track = Track + 1
        Scroll = Scroll * Track
        self.btnGrip:SetPos(0, Wide + Scroll)
        self.btnGrip:SetSize(3, BarSize)
        self.btnUp:SetPos(0, 0)
        self.btnUp:SetSize(3, Wide)
        self.btnDown:SetPos(0, self:GetTall() - Wide)
        self.btnDown:SetSize(3, Wide)
    end

    function vBar:Paint(w, h)
        return true
    end

    function vBar.btnUp:Paint(w, h)
        return true
    end

    function vBar.btnDown:Paint(w, h)
        return true
    end

    function vBar.btnGrip:Paint(w, h)
        draw.RoundedBox(0, 0, 0, 2, h, Color(255, 153, 0))
    end
    
    local weapons = LYGComplexe.ConfigShop.Weapons 

    local weaponPreview = vgui.Create("DModelPanel", frame)
    weaponPreview:SetSize(targetWidth - 230, targetHeight - 250)
    weaponPreview:SetPos(220, 50)
    weaponPreview:SetModel("")

    local weaponInfoPanel = vgui.Create("DPanel", frame)
    weaponInfoPanel:SetSize(targetWidth - 230, 150)
    weaponInfoPanel:SetPos(220, targetHeight - 190)
    weaponInfoPanel.Paint = function(self, w, h)
        draw.RoundedBox(6, 0, 0, w, h, Color(100, 100, 100, 128))
    end

    local weaponNameLabel = vgui.Create("DLabel", weaponInfoPanel)
    weaponNameLabel:SetPos(10, 10)
    weaponNameLabel:SetText("")
    weaponNameLabel:SizeToContents()

    local weaponPriceLabel = vgui.Create("DLabel", weaponInfoPanel)
    weaponPriceLabel:SetPos(10, 40)
    weaponPriceLabel:SetText("")
    weaponPriceLabel:SizeToContents()

    local currentWeaponName = ""

    local buybutton = LYGUI.button(weaponInfoPanel, weaponInfoPanel:GetWide() - 110, weaponInfoPanel:GetTall() - 50, 100, 40, "Acheter", EPLIB.Fonts.Get(10), Color(64, 223, 135, 243), Color(136, 252, 106, 115), function()
        net.Start("LYGComplexe:Complexe")
        net.WriteUInt(5, 6)
        net.WriteString(currentWeaponName)
        net.SendToServer()
    end)

    weaponInfoPanel:SetVisible(false) 

    local function UpdateWeaponPreview(weapon)
        currentWeaponName = weapon.wep
        currentWeaponPrice = weapon.price
        weaponInfoPanel:SetVisible(true) 
        weaponPreview:SetModel(LYGComplexe:WeaponModel(weapon.wep))
        weaponPreview:SetLookAt(Vector(0, 0, 0))
        weaponPreview:SetCamPos(Vector(30, 30, 30))
        weaponPreview.Entity:SetPos(Vector(0, 0, 0))

        weaponNameLabel:SetText("Nom: " .. weapon.name)
        weaponNameLabel:SetFont(EPLIB.Fonts.Get(12))
        weaponNameLabel:SizeToContents()

        weaponPriceLabel:SetText("Argent nécessaire: " .. currentWeaponPrice .. "€")
        weaponPriceLabel:SetFont(EPLIB.Fonts.Get(9))
        weaponPriceLabel:SizeToContents()
    end


    for _, weapon in ipairs(weapons) do
        
        local weaponPanel = weaponListPanel:Add("DPanel")
        weaponPanel:SetTall(80)
        weaponPanel:Dock(TOP)
        weaponPanel:DockMargin(5, 5, 5, 0)
    
        weaponPanel.Paint = function(self, w, h)
            draw.RoundedBox(6, 0, 0, w, h, Color(100, 100, 100, 128))
            draw.RoundedBox(8, 5, 55, 50, 20, Color(0, 255, 106, 229))
            draw.RoundedBox(8, 6, 56, 48, 18, Color(27, 63, 42, 131))
            draw.SimpleText((weapon.price) .." R", EPLIB.Fonts.Get(5), 30, 65, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end 

        local weaponModel = vgui.Create("DModelPanel", weaponPanel)
        weaponModel:Dock(FILL)
        weaponModel:SetModel(LYGComplexe:WeaponModel(weapon.wep))
        weaponModel:SetLookAt(Vector(0, 0, 0))
        weaponModel:SetCamPos(Vector(0, 0, 50))
        if weapon.type == "m9k" then
            weaponModel.Entity:SetPos(Vector(0, -10, 0))
            weaponModel.Entity:SetAngles(Angle(0, 100, 90)) 
        else
            weaponModel.Entity:SetPos(Vector(3, 2, 0))
            weaponModel.Entity:SetAngles(Angle(90, 90, 90)) 
        end

        weaponModel.LayoutEntity = function(ent) end
        local weaponButton = vgui.Create("DButton", weaponPanel)
        weaponButton:SetText("")
        weaponButton:Dock(FILL)
        weaponButton.Paint = function(self, w, h)
        end 
        weaponButton.DoClick = function()
            UpdateWeaponPreview(weapon)
        end
    end
end
