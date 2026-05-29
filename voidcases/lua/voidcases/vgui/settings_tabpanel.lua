--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/voidcases/lua/voidcases/vgui/settings_tabpanel.lua
	trace: addons/voidcases/lua/autorun/voidcases_init.lua:75: in function 'AddCSDir'
	addons/voidcases/lua/autorun/voidcases_init.lua:126: in function 'LoadAll'
	addons/voidcases/lua/autorun/voidcases_init.lua:137: in function 'v'
	lua/includes/modules/hook.lua:102: in function 'Run'
	lua/autorun/voidlib_init.lua:82: in main chunk
]]

local L = VoidCases.Lang.GetPhrase

local PANEL = {}

function PANEL:Init()
    local tabs = self:Add("VoidUI.Tabs")
    tabs:SetAccentColor(VoidCases.AccentColor)

    local canCreateItems = CAMI.PlayerHasAccess(LocalPlayer(), "VoidCases_CreateItems")

    if (canCreateItems) then
        local editItems = tabs:Add("VoidCases.Items")
        tabs:AddTab(string.upper(L"edit_items"), editItems)

        self.items = editItems
    end

    if (CAMI.PlayerHasAccess(LocalPlayer(), "VoidCases_EditSettings")) then
        local options = tabs:Add("VoidCases.Options")
        tabs:AddTab(string.upper(L"options"), options)

        self.options = options
    end

    if (CAMI.PlayerHasAccess(LocalPlayer(), "VoidCases_EditInventories")) then
        local invs = tabs:Add("VoidCases.InventoryAdmin")
        tabs:AddTab(string.upper(L"inventories"), invs)

        self.invs = invs
    end

    if (canCreateItems) then
        local featuredItems = tabs:Add("VoidCases.Home")
        featuredItems:SetNonInteractive()
        tabs:AddTab(string.upper(L"featured_items"), featuredItems)

        self.featuredItems = featuredItems
    end
end

vgui.Register("VoidCases.Settings", PANEL, "Panel")