--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_methlab2/lua/itemstore/items/zmlab2_item_crate.lua
	trace: addons/itemstore/lua/itemstore/items.lua:256: in function 'Load'
	addons/itemstore/lua/itemstore/items.lua:300: in function <addons/itemstore/lua/itemstore/items.lua:299>
]]

/*
    Addon id: a36a6eee-6041-4541-9849-360baff995a2
    Version: v1.4.1 (stable)
*/

ITEM.Name = "Crate"
ITEM.Description = "Some meth info."
ITEM.Model = "models/zerochain/props_methlab/zmlab2_crate.mdl"
ITEM.Base = "base_darkrp"
ITEM.Stackable = false
ITEM.DropStack = false
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- cefe21caade65f1c45fc908ed5197b9ddd05639f38d53489f61b7da0be6c911a

function ITEM:GetName()
	local name = "Unkown"
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- ba7e3f5f309a94d6b94dbb069546a997f29393d5f6efcfc1acd3010dbcb7008b

	local m_type = self:GetData("MethType")
	local m_qual = self:GetData("MethQuality")
	local m_amount = self:GetData("MethAmount")
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 49e923253f59ad9641c34e820018c5fd8209f9b599ea5db1ac07d5683b99009e

	local MethData = zmlab2.config.MethTypes[m_type]
	if MethData then
		name = MethData.name .. " " .. (m_amount or 0) .. zmlab2.config.UoM .. " " .. (m_qual or 0) .. "%"
	end
	return self:GetData("Name", name)
end

function ITEM:GetDescription()

	local desc = "Unkown"
	local MethType = self:GetData("MethType")
	if zmlab2.config.MethTypes[MethType] then desc = zmlab2.config.MethTypes[MethType].desc end
	return self:GetData("Description", desc)
end

function ITEM:GetColor()

	local col = Color(255,255,255,255)
	local MethType = self:GetData("MethType")
	local MethData = zmlab2.config.MethTypes[MethType]
	if MethData then

		local m_qual = self:GetData("MethQuality")
		local qual_fract = (1 / 100) * m_qual

		col = MethData.color

		local h,s,v = ColorToHSV(col)
		s = s * qual_fract

		col = HSVToColor(h,s,v)
	end
	return self:GetData("Color", col)
end


// We save the uniqueid to be save should the ingredients config order or item count change
function ITEM:SaveData(ent)
	self:SetData("MethType", ent:GetMethType())
	self:SetData("MethQuality", ent:GetMethQuality())
	self:SetData("MethAmount", ent:GetMethAmount())
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 49e923253f59ad9641c34e820018c5fd8209f9b599ea5db1ac07d5683b99009e
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- de36fe693d6bc1cf2a6247f3b2c2da54a609f38a9d0a323873e3358c371907ee

// Get the list id using the uniqueid and set it in the entity
function ITEM:LoadData(ent)
	local m_type = self:GetData("MethType")
	local m_qual = self:GetData("MethQuality")
	local m_amount = self:GetData("MethAmount")
	if m_type and m_qual and m_amount then
		ent:SetMethType(m_type)
		ent:SetMethQuality(m_qual)
		ent:SetMethAmount(m_amount)
	else
		SafeRemoveEntity(ent)
	end
end

function ITEM:Drop(ply,con,slot,ent)
	if not IsValid(ent) then return end
	zclib.Player.SetOwner(ent, ply)
end
