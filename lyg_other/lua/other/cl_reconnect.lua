--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_other/lua/other/cl_reconnect.lua
	trace: addons/lyg_other/lua/autorun/lyg_other.lua:23: in function 'recursiveLoad'
	addons/lyg_other/lua/autorun/lyg_other.lua:34: in main chunk
]]

local RETRY_TIME = 220



local crashtimer = SysTime()
timer.Create('LYGINFRA:CrashNotice', 1, 0, function()
	crashtimer = SysTime()
end)

local reconnected = false

local starttime = SysTime()

retryfunclyg = function()
	if SysTime() - starttime < 60 * 7 then
		return
	end

	local delay = math.floor(SysTime() - crashtimer)
	if delay > 5 then
		local retryTime = RETRY_TIME + math.ceil(LocalPlayer():EntIndex() / 5)

			draw.SimpleText('Le serveur Restart', LYGUI.getFont(10), ScrW()/2, ScrH()/2 - 25, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			draw.SimpleText('Reconnexion dans : ' .. (retryTime - delay),  LYGUI.getFont(7), ScrW()/2, ScrH()/2 + 25, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
	
		if delay > retryTime - 1 and not reconnected then
			LocalPlayer():ConCommand('retry')
			reconnected = true
		end
	end
end

hook.Add('PostRenderVGUI', 'CrashNotice', retryfunclyg )