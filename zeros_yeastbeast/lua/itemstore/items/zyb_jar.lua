--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_yeastbeast/lua/itemstore/items/zyb_jar.lua
	trace: addons/itemstore/lua/itemstore/items.lua:256: in function 'Load'
	addons/itemstore/lua/itemstore/items.lua:300: in function <addons/itemstore/lua/itemstore/items.lua:299>
]]

/*
    Addon id: 8bd4ed2c-510f-4d53-987d-80e5314f63a3
    Version: 1.1.8 (stable)
*/

ITEM.Name = "Moonshine"
ITEM.Description = "A Jar of Moonshine."
ITEM.Model = "models/zerochain/props_yeastbeast/yb_jar.mdl"
ITEM.Base = "base_darkrp"


                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 2c549b4e0a8f1dbb5464ae023e438e41c4e3ac47b3a518b13542efae2cbae50f

function ITEM:CanPickup(pl, ent)
	if ent:GetMoonShine() >= zyb.config.Jar.MoonshineAmount then return true end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- e1ff5a3a8996b87361e1bd771139b6e4f8358d0fb8ab8f8d0a702b65ea02060b

	return false
end

function ITEM:SaveData(ent)
	self:SetData("MoonShine", ent:GetMoonShine())
end

function ITEM:LoadData(ent)
	timer.Simple(0.1, function()
		if IsValid(ent) then
			ent:SetMoonShine(self:GetData("MoonShine"))
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478

			local jarMoonshine = ent:GetMoonShine()
			local jarMax = zyb.config.Jar.MoonshineAmount
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455

			if jarMoonshine >= jarMax then
				ent:SetBodygroup(2, 5)
			elseif jarMoonshine >= jarMax * 0.75 then
				ent:SetBodygroup(2, 4)
			elseif jarMoonshine >= jarMax * 0.5 then
				ent:SetBodygroup(2, 3)
			elseif jarMoonshine >= jarMax * 0.25 then
				ent:SetBodygroup(2, 2)
			elseif jarMoonshine >= jarMax * 0.1 then
				ent:SetBodygroup(2, 1)
			else
				ent:SetBodygroup(2, 0)
			end

			ent:SetBodygroup(1,1)
		end
	end)
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260478
