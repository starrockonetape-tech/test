--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_infra/lua/infra/client/whitelist.lua
	trace: addons/lyg_infra/lua/infra_load/cl_infra_load.lua:33: in main chunk
	[C]: in function 'include'
	addons/lyg_infra/lua/autorun/__infra_load.lua:9: in main chunk
]]

CAMI.RegisterPrivilege({
	Name = "InfraWhitelist",
	MinAccess = "admin"
})

hook.Add("InitPostEntity", "InfraWhitelist::Teams", function()
	net.Start("InfraWhitelist::Teams")
	net.SendToServer()
end)

local busy = false

local wlPlayers = {}
net.Receive("InfraWhitelist::Player", function()
	busy = false

	local steamid = net.ReadString()
	if not steamid then return end

	local jobsmask = net.ReadUInt(16)
	if not jobsmask then return end

	wlPlayers[steamid] = jobsmask

	timer.Simple(30, function()
		wlPlayers[steamid] = nil
	end)
end)

local function getPlayerWL(steamid)
	busy = true
	net.Start("InfraWhitelist::Player")
	net.WriteString(steamid)
	net.SendToServer()
end

local function createProperties()
	local order = 100

	local function filterFunc(self, ent)
		if busy then return false end
		if not IsValid(ent) or not ent:IsPlayer() then return false end
		if not CAMI.PlayerHasAccess(LocalPlayer(), "InfraWhitelist") then return false end
		local steamid = ent:SteamID64()
		if not wlPlayers[steamid] then
			chat.AddText("[Whitelist] Chargement des whitelist de ", ent)
			getPlayerWL(steamid)
			return false
		end

		if self.unwl == (bit.band(wlPlayers[steamid], self.team) == 0) then
			return false
		end

		return true
	end

	local function actionFunc(self, ent)
		busy = true

		self:MsgStart()
			net.WriteString(ent:SteamID64())
			net.WriteBool(self.unwl)
			net.WriteUInt(self.team, 16)
		self:MsgEnd()
	end

	local nameTeams = {}
	for i = 1, #RPExtraTeams do
		nameTeams[RPExtraTeams[i].name] = i
	end

	local wlTeams = net.ReadTable()

	for k, v in SortedPairs(nameTeams) do
		if not wlTeams[v] then goto eof end
		local job = RPExtraTeams[v]

		properties.Add(("wl_%s"):format(job.command), {
			MenuLabel = k,
			Order = order,
			MenuIcon = "icon16/user_add.png",
			Filter = filterFunc,
			Action = actionFunc,
			unwl = false,
			team = wlTeams[v]
		})

		properties.Add(("unwl_%s"):format(job.command), {
			MenuLabel = k,
			Order = order + 1,
			MenuIcon = "icon16/user_delete.png",
			Filter = filterFunc,
			Action = actionFunc,
			unwl = true,
			team = wlTeams[v]
		})

		order = order + 2

		::eof::
	end
end
-- net.Receive("InfraWhitelist::Teams", createProperties)