--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/mlogs/lua/mlogs/language/cl_language.lua
	trace: addons/mlogs/lua/autorun/client/cl_mlogs_init.lua:7: in main chunk
]]

local selectedLanguage = GetConVar("gmod_language"):GetString()

timer.Simple(4, function()
	if not IsValid(LocalPlayer()) then return end
	if (mLogs.languages[selectedLanguage]) then return end
	net.Start("mLogs_language")
	net.WriteString(selectedLanguage)
	net.SendToServer()
end)

net.Receive("mLogs_language", function()
	local lang = net.ReadString()
	local langString = net.ReadString()
	if not (lang and langString) then return end
	local langTable = mLogs.decompress(langString)
	if not langTable then return end
	mLogs.addLanguage(lang, langTable.lang, langTable.log)
end)