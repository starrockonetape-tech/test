--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/notify/cl_notify.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:16: in main chunk
]]

local function doPopup(duration, strTitle, strMessage)
	local w, h = ScrW(), ScrH()
	local popup = vgui.Create("mLogs_popup")
	popup:SetSize(w * 0.5, h * 0.3)
	popup:SetTitle(strTitle)
	popup:SetMessage(strMessage)
	popup:SetDuration(duration)
	popup:Center()
	popup:MakePopup()
	popup:DoModal()
	popup:easeInOutBack(popup:GetWide(), popup:GetTall(), 1, 0, -1)
end

function mLogs.notify(Type, duration, strTitle, strMessage)
	if (Type == 1) then
		mLogs.alert(strTitle, strMessage)
	elseif (Type == 2) then
		doPopup(duration, strTitle, strMessage)
	end
end

mLogs.AddInterface("notify", function()
	local info = net.ReadTable()
	mLogs.notify(info.type or 1, info.duration, info.title, info.message)
end)