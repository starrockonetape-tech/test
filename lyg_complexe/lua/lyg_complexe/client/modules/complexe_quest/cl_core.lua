--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/lyg_complexe/client/modules/complexe_quest/cl_core.lua
	trace: addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:7: in function 'ClientFile'
	addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:68: in main chunk
]]

LYGComplexe = LYGComplexe or {}
LYGComplexe.Players = LYGComplexe.Players or {}
LYGComplexe.Players.receivedMissions = LYGComplexe.Players.receivedMissions or {}

net.Receive("LYGComplexe:DailyMissions", function()
    LYGComplexe.Players.receivedMissions = {}
    local count = net.ReadUInt(8)
    for i = 1, count do
        local id = net.ReadString()
        table.insert(LYGComplexe.Players.receivedMissions, id)
    end
end)

net.Receive("LYGComplexe:MissionProgress", function()
    LYGComplexe.Players.missionProgress = {}
    local count = net.ReadUInt(8)
    for i = 1, count do
        local id = net.ReadString()
        local completed = net.ReadBool()
        local progress = net.ReadUInt(32)
        local name = net.ReadString()
        LYGComplexe.Players.missionProgress[id] = {
            completed = completed,
            progress = progress,
            name = name
        }
    end
    PrintTable(LYGComplexe.Players.missionProgress)
end)
