--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_infra/lua/infra/client/discord.lua
	trace: addons/lyg_infra/lua/infra_load/cl_infra_load.lua:32: in main chunk
	[C]: in function 'include'
	addons/lyg_infra/lua/autorun/__infra_load.lua:9: in main chunk
]]

local sW, sH = ScrW(), ScrH()
local function ss(val) return math.floor(val * (sH / 1080)) end

local white, black = color_white, Color(0,0,0)
local border, blue, red = Color(227,230,240), Color(78,115,223), Color(231,74,59)
local gray100, gray200, gray600 = Color(248,249,252), Color(234,236,244), Color(133,135,150)

local function createDiscordLink(code)
	if IsValid(_G.InfraDiscordFrame) then _G.InfraDiscordFrame:Remove() end

	local frame = vgui.Create("LYG:Panel")
	_G.InfraDiscordFrame = frame
	frame:SetHeader("Relie ton compte à Discord et gagne 200 000 €")
	frame:SetFrameSize(900, 400)
	frame:SetDraggable(false)
	frame:Center()
	frame:ShowCloseButton(false)
	frame:MakePopup()

	local headerH = ss(52)
	local marginX = ss(20)
	local spacingY = ss(15)

	local content = vgui.Create("DPanel", frame)
	content:SetPos(0, headerH)
	content:SetSize(ss(900), ss(400) - headerH)
	content.Paint = nil

	local usableWidth = ss(900) - (marginX * 2)

	local lblDiscord = vgui.Create("DLabel", content)
	lblDiscord:SetFont(EPLIB.Fonts.Get(10))
	lblDiscord:SetTextColor(gray600)
	lblDiscord:SetText("Notre discord :")
	lblDiscord:SetSize(usableWidth, headerH)
	lblDiscord:SetPos(marginX, 0)

	local entryDiscord = vgui.Create("DTextEntry", content)
	entryDiscord:SetFont(EPLIB.Fonts.Get(10))
	entryDiscord:SetTextColor(black)
	entryDiscord:SetText("https://discord.gg/pYD6hKR")
	entryDiscord:SetSize(usableWidth, headerH)
	entryDiscord:SetPos(marginX, headerH + spacingY)
	entryDiscord.OnValueChange = function(self) self:SetText("https://discord.gg/pYD6hKR") end
	entryDiscord.Paint = function(self, w, h)
		surface.SetDrawColor(gray200) surface.DrawRect(0, 0, w, h)
		self:DrawTextEntryText(self:GetTextColor(), self:GetHighlightColor(), self:GetCursorColor())
	end

	local lblCode = vgui.Create("DLabel", content)
	lblCode:SetFont(EPLIB.Fonts.Get(10))
	lblCode:SetTextColor(gray600)
	lblCode:SetText("Choisis tes serveurs et entre ça dans le canal bot :")
	lblCode:SetSize(usableWidth, headerH)
	lblCode:SetPos(marginX, (headerH + spacingY) * 2)

	local codeText = ("/link code:%s"):format(code)
	SetClipboardText(code)
	local entryCode = vgui.Create("DTextEntry", content)
	entryCode:SetFont(EPLIB.Fonts.Get(10))
	entryCode:SetTextColor(black)
	entryCode:SetText(codeText)
	entryCode:SetSize(usableWidth, headerH)
	entryCode:SetPos(marginX, (headerH + spacingY) * 3)
	entryCode.OnValueChange = function(self) self:SetText(codeText) end
	entryCode.Paint = function(self, w, h)
		surface.SetDrawColor(gray200) surface.DrawRect(0, 0, w, h)
		self:DrawTextEntryText(self:GetTextColor(), self:GetHighlightColor(), self:GetCursorColor())
	end

	-- Bouton Valider
	local btn = vgui.Create("DButton", content)
	btn:SetFont(EPLIB.Fonts.Get(10))
	btn:SetTextColor(white)
	btn:SetText("Valider")
	btn:SetSize(usableWidth, headerH)
	btn:SetPos(marginX, (headerH + spacingY) * 4)
	btn.Paint = function(_, w, h)
		draw.RoundedBox(5, 0, 0, w, h, EPLIB.Colors.Get("orange"))
	end
	btn.DoClick = function()
		if IsValid(frame) then frame:Remove() end
	end
end

net.Receive("InfraDiscordLink", function()
    createDiscordLink(net.ReadString())
end)
