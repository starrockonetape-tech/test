--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_staff/lua/epstaff/modules/adminchat/cl_chat.lua
	trace: addons/lyg_staff/lua/autorun/load_ep_staff.lua:7: in function 'ClientFile'
	addons/lyg_staff/lua/autorun/load_ep_staff.lua:64: in main chunk
]]

local staffChatFrame
local chatBox
local messageHistory = {}
local BG_COLOR = Color(41, 39, 39, 250)
local HEADER_COLOR = Color(61, 61, 61, 96)
local CLOSE_COLOR = EPLIB.Colors.Get("orange") or Color(255, 0, 0)

local function CreateStaffChatFrame()
	staffChatFrame = vgui.Create("DFrame")
	staffChatFrame:SetSize(ss(400), ss(200))
	staffChatFrame:SetPos(ScrW() - ss(420), ss(50))
	staffChatFrame:SetTitle("")
	staffChatFrame:ShowCloseButton(false)
	staffChatFrame.Paint = function(self, w, h)
		draw.RoundedBox(6, 0, 0, w, h, BG_COLOR)
		draw.RoundedBoxEx(6, 0, 0, w, ss(40), HEADER_COLOR, true, true, false, false)
		draw.SimpleText("Chat Staff", EPLIB and EPLIB.Fonts.Get and EPLIB.Fonts.Get(8, "Gotham Bold", true) or "DermaDefault", w / 2, ss(20), color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	end
	staffChatFrame.closeButton = vgui.Create("DButton", staffChatFrame)
	staffChatFrame.closeButton:SetSize(ss(30), ss(30))
	staffChatFrame.closeButton:SetPos(staffChatFrame:GetWide() - ss(35), ss(5))
	staffChatFrame.closeButton:SetText("")
	staffChatFrame.closeButton.Paint = function(btn, w, h)
		surface.SetDrawColor(color_white)
		if LYGLIB.GetMaterial("close.png") then
			LYGLIB.DrawMaterial("close.png", ss(10), h / 2 - ss(10), ss(20), ss(20))
		end
	end
	staffChatFrame.closeButton.DoClick = function() staffChatFrame:Close() end


	chatBox = vgui.Create("DTextEntry", staffChatFrame)
	chatBox:SetMultiline(true)
	chatBox:SetSize(staffChatFrame:GetWide() - ss(20), staffChatFrame:GetTall() - ss(55))
	chatBox:SetPos(ss(10), ss(45))
	chatBox:SetEditable(false)
	chatBox:SetFont(EPLIB and EPLIB.Fonts.Get and EPLIB.Fonts.Get(5, "Gotham Bold", true) or "DermaDefault")
	chatBox.Paint = function(textEntry, w, h)
		draw.RoundedBox(8, 0, 0, w, h, Color(50, 50, 50, 131))
		textEntry:DrawTextEntryText(Color(255, 255, 255, 255), textEntry:GetHighlightColor(), textEntry:GetCursorColor())
	end

	function staffChatFrame:AddMessage(message)
		if IsValid(chatBox) then
			local currentText = chatBox:GetText()
			if currentText == "" then
				chatBox:SetText(message)
			else
				chatBox:SetText(currentText .. "\n" .. message)
			end
			chatBox:SetCaretPos(#chatBox:GetText())
		end
	end

	chatBox:SetText(table.concat(messageHistory, "\n"))
	chatBox:SetCaretPos(#chatBox:GetText())
end

net.Receive("LYGStaff:StaffChatMessage", function()
	local msg = net.ReadString()
	table.insert(messageHistory, msg)

	local wasOpen = staffChatFrame and staffChatFrame:IsVisible()

	if not wasOpen then
		CreateStaffChatFrame()
	end

	if wasOpen and staffChatFrame then
		staffChatFrame:AddMessage(msg)
	end
end)