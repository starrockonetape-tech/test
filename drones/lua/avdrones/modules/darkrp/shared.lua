--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/drones/lua/avdrones/modules/darkrp/shared.lua
	trace: addons/drones/lua/avdrones/loader.lua:55: in function 'LoadModule'
	addons/drones/lua/avdrones/loader.lua:75: in function 'LoadModules'
	addons/drones/lua/avdrones/loader.lua:92: in main chunk
	[C]: in function 'include'
	addons/drones/lua/autorun/avdrones_startload.lua:8: in main chunk
]]

-- Author: Vyn
-- Created: 2020-02-10 01:03
-- Modified: 2020-04-26 02:03

hook.Add("PostGamemodeLoaded", "AVDrones.DARKRP_PostGamemodeLoaded", function(ply)

	if DarkRP == nil then return end

	DarkRP.createCategory{
		name = "Drone", -- The name of the category.
		categorises = "entities", -- What it categorises. MUST be one of "jobs", "entities", "shipments", "weapons", "vehicles", "ammo".
		startExpanded = true, -- Whether the category is expanded when you open the F4 menu.
		color = Color(0, 128, 128, 255), -- The color of the category header.
		canSee = function(ply) return true end, -- OPTIONAL: whether the player can see this category AND EVERYTHING IN IT.
		sortOrder = 100, -- OPTIONAL: With this you can decide where your category is. Low numbers to put it on top, high numbers to put it on the bottom. It's 100 by default.
	}

	for k, v in pairs(AVDrones.Config.DarkRP.Drones) do
		local newEntity = {
			ent = "entity_drone_"..v.type,
			model = "models/anthon/drone_body.mdl",
			category = "Drone",
			price = v.price,
			max = v.max,
			cmd = "buy"..v.name,
			sortOrder = v.sortOrder,
			allowed = v.allowed,
			customCheck = v.customCheck,
			CustomCheckFailMsg = v.CustomCheckFailMsg,
			getPrice = v.getPrice,
			getMax = v.getMax,
			spawn = function(ply, tr)
				local ent = AVDrones.CreateDrone(v)
				ent:SetPos(tr.HitPos)
				ent:Spawn()
				return ent
			end
		}
		DarkRP.createEntity(v.name, newEntity)
	end

	for k, v in pairs(AVDrones.Config.DarkRP.Pad) do
		DarkRP.createEntity(v.name, {
			ent = "entity_dronepad",
			model = "models/anthon/drone_pad.mdl",
			category = "Drone",
			price = v.price,
			max = v.max,
			cmd = "buydronepad_"..v.name,
			sortOrder = 50,
			allowed = v.allowed,
			spawn = function(ply, tr)
				local ent = AVDrones.CreatePad(v)
				ent:SetPos(tr.HitPos)
				ent:Spawn()
				return ent
			end
		})
	end

	for k, v in pairs(AVDrones.Config.DarkRP.Jammer) do
		DarkRP.createEntity(v.name, {
			ent = "entity_dronejammer",
			model = "models/anthon/drone_jammer.mdl",
			category = "Drone",
			price = v.price,
			max = v.max,
			cmd = "buydronejammer_"..v.name,
			sortOrder = 51,
			allowed = v.allowed,
			spawn = function(ply, tr)
				local ent = AVDrones.CreateJammer(v)
				ent:SetPos(tr.HitPos)
				ent:Spawn()
				return ent
			end
		})
	end


end)