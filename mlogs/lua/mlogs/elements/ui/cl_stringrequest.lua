--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/elements/ui/cl_stringrequest.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:75: in main chunk
]]

function mLogs.query(strTitle, strText, ...)
	local Window = vgui.Create("DFrame")
	Window:SetTitle(strTitle or "Message Title (First Parameter)")
	Window:SetDraggable(false)
	Window:ShowCloseButton(false)
	Window:SetBackgroundBlur(true)
	Window:SetDrawOnTop(true)

	Window.Paint = function(self, w, h)
		Derma_DrawBackgroundBlur(self, self.startTime)
		draw.RoundedBox(0, 0, 0, w, h, mLogs.config.colors.border)
		draw.RoundedBox(0, 1, 1, w - 2, h - 2, mLogs.config.colors.bg)
	end

	local InnerPanel = vgui.Create("DPanel", Window)
	InnerPanel:SetPaintBackground(false)
	local Text = vgui.Create("DLabel", InnerPanel)
	Text:SetText(strText or "Message Text (Second Parameter)")
	Text:SizeToContents()
	Text:SetContentAlignment(5)
	Text:SetTextColor(color_white)
	local ButtonPanel = vgui.Create("DPanel", Window)
	ButtonPanel:SetTall(30)
	ButtonPanel:SetPaintBackground(false)
	local NumOptions = 0
	local x = 5

	for k = 1, 8, 2 do
		local Text = select(k, ...)
		if Text == nil then break end
		local Func = select(k + 1, ...) or function() end
		local Button = vgui.Create("mLogs_button", ButtonPanel)
		Button:SetOutline(true)
		Button:SetText(Text)
		Button:SizeToContents()
		Button:SetTall(20)
		Button:SetWide(Button:GetWide() + 20)

		Button.DoClick = function()
			Window:Close()
			Func()
		end

		Button:SetPos(x, 5)
		Button:SetFont("mLogs_modal")
		x = x + Button:GetWide() + 5
		ButtonPanel:SetWide(x)
		NumOptions = NumOptions + 1
	end

	local w, h = Text:GetSize()
	w = math.max(w, ButtonPanel:GetWide())
	Window:SetSize(w + 50, h + 25 + 45 + 10)
	Window:Center()
	InnerPanel:StretchToParent(5, 25, 5, 45)
	Text:StretchToParent(5, 5, 5, 5)
	ButtonPanel:CenterHorizontal()
	ButtonPanel:AlignBottom(8)
	Window:MakePopup()
	Window:DoModal()

	if (NumOptions == 0) then
		Window:Close()
		Error("Derma_Query: Created Query with no Options!?")

		return nil
	end

	return Window
end

function mLogs.alert(strTitle, strText)
	return mLogs.query(strTitle, strText, "Ok")
end

function mLogs.stringRequest(strTitle, strText, strDefaultText, fnEnter, fnCancel, strButtonText, strButtonCancelText, intOnly)
	local Window = vgui.Create("DFrame")
	Window:SetTitle(strTitle or "Message Title (First Parameter)")
	Window:SetDraggable(false)
	Window:ShowCloseButton(false)
	Window:SetBackgroundBlur(true)
	Window:SetDrawOnTop(true)
	Window.startTime = CurTime()

	Window.Paint = function(self, w, h)
		Derma_DrawBackgroundBlur(self, self.startTime)
		draw.RoundedBox(0, 0, 0, w, h, mLogs.config.colors.border)
		draw.RoundedBox(0, 1, 1, w - 2, h - 2, mLogs.config.colors.bg)
	end

	local InnerPanel = vgui.Create("DPanel", Window)
	InnerPanel:SetPaintBackground(false)
	local Text = vgui.Create("DLabel", InnerPanel)
	Text:SetText(strText or "Message Text (Second Parameter)")
	Text:SizeToContents()
	Text:SetContentAlignment(5)
	Text:SetTextColor(color_white)
	local TextEntry = vgui.Create((intOnly and "mLogs_numberEntry") or "DTextEntry", InnerPanel)
	TextEntry:SetText(strDefaultText or "")

	TextEntry.OnEnter = function()
		Window:Close()
		fnEnter(TextEntry:GetValue())
	end

	TextEntry:SetFont("mLogs_modal")
	local ButtonPanel = vgui.Create("DPanel", Window)
	ButtonPanel:SetTall(30)
	ButtonPanel:SetPaintBackground(false)
	local Button = vgui.Create("mLogs_button", ButtonPanel)
	Button:SetOutline(true)
	Button:SetText(strButtonText or "OK")
	Button:SizeToContents()
	Button:SetTall(20)
	Button:SetWide(Button:GetWide() + 20)
	Button:SetPos(5, 5)

	Button.DoClick = function()
		Window:Close()
		fnEnter(TextEntry:GetValue())
	end

	Button:SetFont("mLogs_modal")
	local ButtonCancel = vgui.Create("mLogs_button", ButtonPanel)
	ButtonCancel:SetOutline(true)
	ButtonCancel:SetText(strButtonCancelText or "Cancel")
	ButtonCancel:SizeToContents()
	ButtonCancel:SetTall(20)
	ButtonCancel:SetWide(Button:GetWide() + 20)
	ButtonCancel:SetPos(5, 5)

	ButtonCancel.DoClick = function()
		Window:Close()

		if (fnCancel) then
			fnCancel(TextEntry:GetValue())
		end
	end

	ButtonCancel:MoveRightOf(Button, 5)
	ButtonCancel:SetFont("mLogs_modal")
	ButtonPanel:SetWide(Button:GetWide() + 5 + ButtonCancel:GetWide() + 10)
	local w, h = Text:GetSize()
	w = math.max(w, 400)
	Window:SetSize(w + 50, h + 25 + 75 + 10)
	Window:Center()
	InnerPanel:StretchToParent(5, 25, 5, 45)
	Text:StretchToParent(5, 5, 5, 35)
	TextEntry:StretchToParent(5, nil, 5, nil)
	TextEntry:AlignBottom(5)
	TextEntry:RequestFocus()
	TextEntry:SelectAllText(true)
	ButtonPanel:CenterHorizontal()
	ButtonPanel:AlignBottom(8)
	Window:MakePopup()
	Window:DoModal()

	return Window
end