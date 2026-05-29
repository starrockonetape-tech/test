--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_fruitslicer/lua/zfruitslicer/shop/sh_shop.lua
	trace: addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:33: in function 'LoadFiles'
	addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:82: in function 'Initialize'
	addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:133: in function <addons/zeros_fruitslicer/lua/autorun/zfs_load.lua:102>
]]

/*
    Addon id: ed875db8-901f-4a77-9a9e-38679a156e38
    Version: 3.1.0 (stable)
*/

zfs = zfs or {}
zfs.Shop = zfs.Shop or {}
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 87ec6a1a43fc7b35ae3d8fa59d7b8de741ddee7dbbd229803ee724069df147d0

// Performs a bunch of check to see if the player is even allowed to interact with the shop
function zfs.Shop.CanInteract(Shop, ply,notify)

	// Player valid check
	if ply:IsPlayer() == false then return false end
	if ply:Alive() == false then return false end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

	if table.Count(zfs.config.Jobs) > 0 and zfs.config.Jobs[zclib.Player.GetJob(ply)] == nil then
		zclib.Notify(ply, zfs.language.Shop.WrongJob, 1)
		return false
	end

	// Shop entity check
	if not IsValid(Shop) then return false end
	if Shop:GetClass() ~= "zfs_shop" then return false end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

	// Busy check
	if Shop:GetIsBusy() then return false end

	// Distance check
	if zclib.util.InDistance(ply:GetPos(), Shop:GetPos(), zfs.dist_interaction) == false then return false end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 6525853e5c47462f4957a4607ff2f12e4d9303c8162af0bc9f81aea2a40a9df3

	// Owner check
	if Shop:GetPublicEntity() == false and not zclib.Player.IsOwner(ply, Shop) then
		zclib.Notify(ply, zfs.language.Shop.NotOwner, 1)
		return false
	end

	// Interaction check
	local occ_ply = Shop:GetOccupiedPlayer()
	if IsValid(occ_ply) and ply ~= occ_ply then return false end

	return true
end

// Returns all the fruits which are curretnly stored in the shop
function zfs.Shop.GetFruitStorage(Shop)
	return Shop.StoredFruits or {}
end

// Checks if the shop has enough fruits in storage
function zfs.Shop.MissingFruits(Shop, ply,id)
	local SmoothieData = zfs.Smoothie.GetData(id)
	if SmoothieData == nil then
		zclib.Debug("zfs.Shop.MissingFruits [Invalid Smoothie]")
		return true
	end

	local FruitStorage = zfs.Shop.GetFruitStorage(Shop)
	if table.Count(FruitStorage) <= 0 then
		zclib.Debug("zfs.Shop.MissingFruits [Storage Empty]")
		return true
	end

	local MissingFruits = false
	for k,v in pairs(SmoothieData.recipe) do
		if FruitStorage[k] == nil then
			MissingFruits = true
			break
		end

		if FruitStorage[k] < v then
			MissingFruits = true
			break
		end
	end

	return MissingFruits
end

function zfs.Shop.OnCup(Shop,ply)
	local tr = ply:GetEyeTrace()
	local lTrace = Shop:WorldToLocal(tr.HitPos)
	if lTrace.x < -26 and lTrace.x > -42 and lTrace.y < 25 and lTrace.y > 13 and lTrace.z < 51 and lTrace.z > 35 then
		return true
	else
		return false
	end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 6525853e5c47462f4957a4607ff2f12e4d9303c8162af0bc9f81aea2a40a9df3

function zfs.Shop.OnPush(Shop,ply)
	local tr = ply:GetEyeTrace()
	local lTrace = Shop:WorldToLocal(tr.HitPos)
	if lTrace.x < -50 and lTrace.x > -60 and lTrace.y < 15 and lTrace.y > -15 and lTrace.z < 37 and lTrace.z > 31 then
		return true
	else
		return false
	end
end
