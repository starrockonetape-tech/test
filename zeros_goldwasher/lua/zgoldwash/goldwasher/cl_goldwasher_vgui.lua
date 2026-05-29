--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_goldwasher/lua/zgoldwash/goldwasher/cl_goldwasher_vgui.lua
	trace: addons/zeros_goldwasher/lua/autorun/zgw_load.lua:48: in function 'LoadFiles'
	addons/zeros_goldwasher/lua/autorun/zgw_load.lua:81: in function 'Initialize'
	addons/zeros_goldwasher/lua/autorun/zgw_load.lua:125: in function <addons/zeros_goldwasher/lua/autorun/zgw_load.lua:95>
]]

/*
    Addon id: fc93877c-2829-457a-90c5-e9b83cb3a3e8
    Version: v1.1.5 (stable)
*/

if SERVER then return end
zgw = zgw or {}
zgw.vgui = zgw.vgui or {}
zgw.vgui.Goldwasher = zgw.vgui.Goldwasher or {}

local zgw_Goldwasher_Interface = {}
local zgw_Goldwasher_Actions = {}

local GoldwasherEntity

net.Receive("zgw_Goldwasher_Open", function(len)
	GoldwasherEntity = net.ReadEntity()
	LocalPlayer().zgw_GoldwasherUpgrades = {}
	for i = 1, 4 do
		LocalPlayer().zgw_GoldwasherUpgrades[i] = net.ReadBool()
	end
	if IsValid(GoldwasherEntity) then
		zgw_Goldwasher_Actions.OpenUI()
	end
end)

function zgw_Goldwasher_Interface:Init()
	self:SetSize(ScrW(), ScrH())
	self:MakePopup()
	self:Center()
	local main_pnl = vgui.Create("Panel", self)
	main_pnl:SetSize(1135 * zclib.wM, 500 * zclib.hM)
	main_pnl:Center()
	main_pnl.Paint = function(s, w, h) end
	local TitlePanel = vgui.Create("Panel", main_pnl)
	TitlePanel:SetSize(main_pnl:GetWide() - 100 * zclib.wM, 50 * zclib.hM)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 5fe487fb9242d8a4bfe4f2ad5f94c9c56743e3fe3d6b5657e9bee3dfa78c803e

	TitlePanel.Paint = function(s, w, h)
		draw.RoundedBox(0, 0, 0, w, h, zgw.default_colors["blue01"])
		draw.SimpleText(zgw.config.Language["Upgrades"], zclib.GetFont("zclib_font_big"), 20 * zclib.wM, h / 2, zgw.default_colors["white01"], TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
	end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- b7ef7eb9f43b248071d1526b297611893613fab832ee148f25ac2c954adb953a

	zgw.vgui.Goldwasher.Title = TitlePanel
	main_pnl:DockPadding(0 * zclib.wM, 45 * zclib.hM, 0 * zclib.wM, 0 * zclib.hM)
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- d5a7cae7b897b1e9d0f3b6278267dcf9f15fb8cba7ce26619ff3d9508fdf84f3

	zgw.vgui.Goldwasher.CloseButton = zgw.vgui.CreateButton(1085, 0, 50, 50, main_pnl, {
		Text01 = "X",
		state = true,
		color = zgw.default_colors["blue01"],
		txt_color = zgw.default_colors["white01"]
	}, function()
		zgw_Goldwasher_Actions.CloseUI()
	end)

	zgw_Goldwasher_Actions.CreateMainUI(main_pnl)
end

function zgw_Goldwasher_Interface:Paint(w, h)
	zclib.util.DrawBlur(self, 3, 6)
	draw.RoundedBox(0, 0, 0, w, h, zgw.default_colors["black02"])
end

function zgw_Goldwasher_Actions.OpenUI()
	if IsValid(zgw_Interface_panel) then
		zgw_Interface_panel:Remove()
	end

	zgw_Interface_panel = vgui.Create("zgw_vgui_GoldwasherInterface")
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

function zgw_Goldwasher_Actions.CloseUI()
	if IsValid(zgw_Interface_panel) then
		zgw_Interface_panel:Remove()
	end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- b7ef7eb9f43b248071d1526b297611893613fab832ee148f25ac2c954adb953a

function zgw_Goldwasher_Actions.CreateMainUI(parent)
	for k, v in ipairs(zgw.config.GoldWasher.Upgrades) do
		local pnl = zgw.vgui.Elements.Upgrade(parent, k, function()
			zgw_Goldwasher_Actions.BuyUpgrade(k)
			zgw_Goldwasher_Actions.CloseUI()
		end)

		pnl:Dock(LEFT)
		pnl:DockMargin(0 * zclib.wM, 20 * zclib.hM, 33 * zclib.wM, 20 * zclib.hM)
	end
end

function zgw_Goldwasher_Actions.BuyUpgrade(id)
	if not IsValid(GoldwasherEntity) then return end
	net.Start("zgw_Goldwasher_BuyUpgrade")
	net.WriteEntity(GoldwasherEntity)
	net.WriteInt(id, 8)
	net.SendToServer()
end

vgui.Register("zgw_vgui_GoldwasherInterface", zgw_Goldwasher_Interface, "DPanel")
