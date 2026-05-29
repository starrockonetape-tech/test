--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/glorifiedbanking/lua/glorifiedbanking/modules/ui/cl_glorifiedbanking_adminmenu.lua
	trace: addons/glorifiedbanking/lua/autorun/sh_glorifiedbanking_autoincluder.lua:62: in function 'IncludeFile'
	addons/glorifiedbanking/lua/autorun/sh_glorifiedbanking_autoincluder.lua:75: in function 'IncludeFolder'
	addons/glorifiedbanking/lua/autorun/sh_glorifiedbanking_autoincluder.lua:81: in function 'IncludeFolder'
	addons/glorifiedbanking/lua/autorun/sh_glorifiedbanking_autoincluder.lua:95: in function 'gbIncludeFolder'
	addons/glorifiedbanking/lua/autorun/sh_glorifiedbanking_autoincluder.lua:106: in function 'v'
	lua/includes/modules/hook.lua:102: in function 'Call'
	gamemodes/darkrp/gamemode/cl_init.lua:57: in main chunk
]]


local PANEL = {}

function PANEL:Init()
    self:SetSize(ScrH() * .746, ScrH() * .8)
    self:Center()
    self:MakePopup()

    self.Theme = GlorifiedBanking.Themes.GetCurrent()

    self.Navbar = vgui.Create("GlorifiedBanking.AdminNavbar", self)

    local function changePage(page)
        if not IsValid(self.Page) then
            self.Page = vgui.Create(page, self)
            self.Page:Dock(FILL)
            self.Page.CanEditPlayers = self.CanEditPlayers

            return
        end

        self.Page:AlphaTo(0, 0.15, 0, function(anim, panel)
            self.Page:Remove()

            self.Page = vgui.Create(page, self)
            self.Page:Dock(FILL)
            self.Page:SetAlpha(0)
            self.Page:AlphaTo(255, 0.15)
            self.Page.CanEditPlayers = self.CanEditPlayers
        end)
    end

    self.Navbar:AddItem(GlorifiedBanking.i18n.GetPhrase("gbAdminMenuPlayers"), LEFT, function(s) changePage("GlorifiedBanking.Players") end)
    self.Navbar:AddItem(GlorifiedBanking.i18n.GetPhrase("gbAdminMenuLogs"), LEFT, function(s) changePage("GlorifiedBanking.Logs") end)

    self.Navbar:AddItem("LOCK", LEFT, function(s)
        self.LockdownMode = not self.LockdownMode

        net.Start("GlorifiedBanking.AdminPanel.SetLockdownStatus")
         net.WriteBool(self.LockdownMode)
        net.SendToServer()
    end)

    self.Navbar:AddItem("X", RIGHT, function(s)
        self:AlphaTo(0, 0.3, 0, function(anim, panel)
            panel:Remove()
        end)
    end)

    self.Navbar:SelectTab(1)
    timer.Simple(0, function()
        changePage("GlorifiedBanking.Players")
    end)

    self:SetAlpha(0)
    self:AlphaTo(255, 0.3)
end

function PANEL:PerformLayout(w, h)
    self.Navbar:Dock(TOP)
    self.Navbar:SetSize(w, h * .06)

    if IsValid(self.Page) then
        self.Page:Dock(FILL)
    end
end

function PANEL:Paint(w, h)
    draw.RoundedBox(6, 0, 0, w, h, self.Theme.Data.Colors.adminMenuBackgroundCol)
end

vgui.Register("GlorifiedBanking.AdminMenu", PANEL, "EditablePanel")

function GlorifiedBanking.UI.OpenAdminMenu(lockdownEnabled, canEditPlayers)
    if not IsValid(LocalPlayer()) then return end

    if IsValid(GlorifiedBanking.UI.AdminMenu) then
        GlorifiedBanking.UI.AdminMenu:Remove()
        GlorifiedBanking.UI.AdminMenu = nil
    end

    GlorifiedBanking.UI.AdminMenu = vgui.Create("GlorifiedBanking.AdminMenu")
    GlorifiedBanking.UI.AdminMenu.LockdownMode = lockdownEnabled
    GlorifiedBanking.UI.AdminMenu.CanEditPlayers = canEditPlayers
end

net.Receive("GlorifiedBanking.AdminPanel.OpenAdminPanel", function()
    GlorifiedBanking.UI.OpenAdminMenu(net.ReadBool(), net.ReadBool())
end)
