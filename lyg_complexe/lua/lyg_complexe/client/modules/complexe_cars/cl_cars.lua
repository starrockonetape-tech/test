--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_complexe/lua/lyg_complexe/client/modules/complexe_cars/cl_cars.lua
	trace: addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:7: in function 'ClientFile'
	addons/lyg_complexe/lua/autorun/loader_ep_complexe.lua:58: in main chunk
]]


-- LYGComplexe.Cars = {}

-- local origin = LYGComplexe.Config.InitComplexe.pos

-- function LYGComplexe:ShowCars()
--     local carPositions = {
--         {pos = origin + Vector(-1519.050537, 424.008789, -117.397949), ang = Angle(-0.000000, -89.973984, 0.000000), mdl = "models/crsk_autos/audi/rs6_avant_2016.mdl"},
--     }


--     for _, carData in ipairs(carPositions) do
--         local car = ents.CreateClientProp(carData.mdl)
--         if IsValid(car) then
--             car:SetModel(carData.mdl)
--             car:SetKeyValue("vehiclescript", "scripts/vehicles/crsk_audi_rs6_avant_2016.txt")
--             car:SetPos(carData.pos)
--             car:SetAngles(carData.ang)
--             car:Spawn()
--             car:SetMoveType(MOVETYPE_NONE)
--             car:Activate()
--             table.insert(LYGComplexe.Cars, car)
--         end
--     end
-- end

-- function LYGComplexe:ClearCars()
--     for _, car in ipairs(LYGComplexe.Cars) do
--         if IsValid(car) then
--             car:Remove()
--         end
--     end
--     LYGComplexe.Cars = {}
-- end

-- LYGComplexe:ShowCars()


-- timer.Simple(10, function()
--     LYGComplexe:ClearCars()
-- end)
