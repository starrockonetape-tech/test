--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_infra/lua/infra_load/cl_infra_load.lua
	trace: addons/lyg_infra/lua/autorun/__infra_load.lua:9: in main chunk
]]

--[[
 _  __     _______ INFRA
| | \ \   / / ____|
| |  \ \_/ / |  __ 
| |   \   /| | |_ |
| |____| | | |__| |
|______|_|  \_____|

Copyright © GaspDev, 2025
]]

local blue = Color(78, 115, 223)

MsgC(blue, "  _ __   _____ INFRA\n | |\\ \\ / / __|\n | |_\\ V / (_ |\n |____|_| \\___|\n")

LYGInfra = LYGInfra or {}

function LYGInfra.console(module, text)
	MsgC(blue, "[LYGInfra][", module, "] ", text, "\n")
end

LYGInfra.console("load", "Starting Lua...")

include("infra/config.lua")

include("infra/client/user/ban.lua")
include("infra/client/user/group.lua")
include("infra/client/chat.lua")
include("infra/client/fps.lua")
include("infra/client/logo.lua")
include("infra/client/namechanger.lua")
include("infra/client/discord.lua")
include("infra/client/whitelist.lua")
include("infra/client/ui/board/info.lua")

LYGInfra.console("load", "Loaded Lua !")
