--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_pizzamaker/lua/zpiz/util/player/sh_player.lua
	trace: addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:30: in function 'LoadFiles'
	addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:68: in function 'Initialize'
	addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:115: in function <addons/zeros_pizzamaker/lua/autorun/zpiz_load.lua:83>
]]

/*
    Addon id: e226f4ba-3ec8-468a-b615-dd31f974c7f7
    Version: v2.5.5 (stable)
*/

zpiz = zpiz or {}
zpiz.Player = zpiz.Player or {}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- e48b1083496b9fae0c07c01af15e05960544746fa993fa98ea7255ce16f57372

// Does the player have the correctjob
function zpiz.Player.IsPizzaChef(ply)
	if zpiz.config.Jobs and table.Count(zpiz.config.Jobs) > 0 then
		if zpiz.config.Jobs[zclib.Player.GetJob(ply)] then
			return true
		else
			return false
		end
	else
		return true
	end
end

function zpiz.Player.CanInteract(ply,ent)
	if zpiz.Player.IsPizzaChef(ply) == false then return false end
	if zpiz.config.EquipmentSharing then return true end
	if ent.IsPublicEntity then return true end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 96e9ef4bcea81d1ff7a5114798bb9657e6fd6c327dfb2506618fce4d2c44336e
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

	if zclib.Player.IsOwner(ply, ent) then
		return true
	else
		return false
	end
end

function zpiz.Player.GetNearPizzaChef(ent)
	local cook = false
	// 222987847
	for k, v in pairs(zclib.Player.List) do
		if not IsValid(v) then continue end
		if not v:IsPlayer() then continue end
		if not v:Alive() then continue end
		if zclib.util.InDistance(v:GetPos(), ent:GetPos(), 300) == false then continue end
		if zpiz.Player.CanInteract(v,ent) then
			cook = v
			break
		end
	end
	return cook
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- adb1516ac6da120a6d69e476d1574ea1d5a170c1810e1b4ce6284a7220bb91fe

// Returns how many valid ingredients the player has currently spawned
function zpiz.Player.ReachedIngredientLimit(ply)
	ply.zpiz_SpawnedIngredients = ply.zpiz_SpawnedIngredients or {}

	local count = 0
	for k,v in pairs(ply.zpiz_SpawnedIngredients) do
		if IsValid(v) then
			count = count + 1
		end
	end
	return count >= zpiz.config.Ingredient.Limit
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478
