--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_mining/lua/weapons/gmod_tool/stools/ep_mining_config_tool.lua
	trace: gamemodes/sandbox/entities/weapons/gmod_tool/stool.lua:159: in main chunk
	[C]: in function 'include'
	gamemodes/sandbox/entities/weapons/gmod_tool/shared.lua:389: in main chunk
	[C]: in function 'include'
	gamemodes/sandbox/entities/weapons/gmod_tool/cl_init.lua:11: in main chunk
]]

TOOL.Category = "[EP] Mining"
TOOL.Name = "Config"
TOOL.Command = nil
TOOL.ConfigName = ""

local savedEntities = {}
local lastSend = {}
local sendDelay = 1

local colorBackground = Color(40, 40, 40, 255)
local colorHighlight = Color(255, 165, 0, 255)
local colorButton = Color(70, 70, 70, 255)
local colorText = Color(255, 255, 255)
local colorDescText = Color(200, 200, 200)

if CLIENT then
	language.Add("tool.ep_mining_config_tool.name", "EP Mining Config")
	language.Add("tool.ep_mining_config_tool.desc", "EP Mining Config")
	language.Add("tool.ep_mining_config_tool.0", "EP Mining Config " .. EPMining.Version)

	function TOOL.BuildCPanel(panel)
		panel:Clear()
		panel:SetName("")
		panel.Paint = function(self, w, h)
			draw.RoundedBox(0, 0, 0, w, h, colorBackground)
			draw.RoundedBox(0, 0, 0, w, 5, colorHighlight)
		end

		local title = vgui.Create("DLabel", panel)
		title:SetText(EPLIB.Lang.Get("EPmining.config.title"))
		title:SetFont(EPLIB.Fonts.Get(8))
		title:SetContentAlignment(5)
		title:SetTextColor(colorText)
		panel:AddItem(title)

		local desc = vgui.Create("DLabel", panel)
		desc:SetText(EPLIB.Lang.Get("EPmining.config.desc"))
		desc:SetFont(EPLIB.Fonts.Get(5))
		desc:SetWrap(true)
		desc:SetAutoStretchVertical(true)
		desc:SetContentAlignment(5)
		desc:SetTextColor(colorDescText)
		panel:AddItem(desc)

		panel:AddControl("Label", {Text = " "})

		local saveBtn = vgui.Create("DButton", panel)
		saveBtn:SetText("")
		saveBtn:SetTall(35)
		saveBtn:SetFont("DermaLarge")
		saveBtn.DoClick = function()
			if lastSend[30] and CurTime() < lastSend[30] then return end
			lastSend[30] = CurTime() + sendDelay
			net.Start("EPMining.MainNet")
			net.WriteUInt(30, 6)
			net.SendToServer()
		end
		saveBtn.Paint = function(self, w, h)
			local col = self:IsHovered() and colorHighlight or colorButton
			draw.RoundedBox(6, 0, 0, w, h, col)
			draw.SimpleText(EPLIB.Lang.Get("EPmining.config.save"), EPLIB.Fonts.Get(6), w / 2, h / 2, colorText, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end
		panel:AddItem(saveBtn)

		panel:AddControl("Label", {Text = " "})

		local reloadBtn = vgui.Create("DButton", panel)
		reloadBtn:SetText("")
		reloadBtn:SetTall(35)
		reloadBtn.DoClick = function()
			if lastSend[31] and CurTime() < lastSend[31] then return end
			lastSend[31] = CurTime() + sendDelay
			net.Start("EPMining.MainNet")
			net.WriteUInt(31, 6)
			net.SendToServer()
		end
		reloadBtn.Paint = function(self, w, h)
			local col = self:IsHovered() and colorHighlight or colorButton
			draw.RoundedBox(6, 0, 0, w, h, col)
			draw.SimpleText(EPLIB.Lang.Get("EPmining.config.reload"), EPLIB.Fonts.Get(6), w / 2, h / 2, colorText, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end
		panel:AddItem(reloadBtn)

		panel:AddControl("Label", {Text = " "})

		local resetBtn = vgui.Create("DButton", panel)
		resetBtn:SetText("")
		resetBtn:SetTall(35)
		resetBtn.DoClick = function()
			if lastSend[32] and CurTime() < lastSend[32] then return end
			lastSend[32] = CurTime() + sendDelay
			net.Start("EPMining.MainNet")
			net.WriteUInt(32, 6)
			net.SendToServer()
		end
		resetBtn.Paint = function(self, w, h)
			local col = self:IsHovered() and colorHighlight or colorButton
			draw.RoundedBox(6, 0, 0, w, h, col)
			draw.SimpleText(EPLIB.Lang.Get("EPmining.config.reset"), EPLIB.Fonts.Get(6), w / 2, h / 2, colorText, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		end
		panel:AddItem(resetBtn)

		panel:AddControl("Label", {Text = " "})

		panel:InvalidateLayout(true)
	end
end
