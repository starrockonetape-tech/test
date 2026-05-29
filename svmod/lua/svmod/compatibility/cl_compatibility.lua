--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/svmod/lua/svmod/compatibility/cl_compatibility.lua
	trace: addons/svmod/lua/autorun/svmod_loader.lua:28: in function 'RecursiveLoad'
	addons/svmod/lua/autorun/svmod_loader.lua:34: in function 'RecursiveLoad'
	addons/svmod/lua/autorun/svmod_loader.lua:38: in main chunk
]]

hook.Add("InitPostEntity", "SV_VCModCommand", function()
	timer.Simple(10, function()
		if not VC then
			concommand.Add("vcmod", function()
				SVMOD:PrintConsole(SVMOD.LOG.Error, language.GetPhrase("svmod.vcmod"))
			end)
		end
	end)
end)