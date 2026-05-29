--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/sh_accessory/lua/accessory_list.lua
	trace: addons/sh_accessory/lua/autorun/autorun_accessory.lua:34: in main chunk
]]

-- This is the accessory list. It comes with accessories from a few add-ons (which can be enabled in accessory_addons.lua).
-- If you want to add a new accessory, you can use the SH_ACC:AddAccessory function.
-- To register an accessory, the id, model and slots are mandatory.
-- "id" is an unique identifier for the accessory.
-- "model" is the model of the accessory. Multi-model accessories are not supported.
-- "slots" are the slots that the accessory occupies. A slot may have only one accessory at a time (normally). An accessory can occupy multiple slots (a full face mask for example)
-- There are other settings such as:
-- "name", "price", "skin", "bodygroups", "material", "color", "scale", "canPurchase", "canSell",
-- "usergroups", "steamids", "jobs", "jobsexclude"
-- ...but these are optional.
-- After registering your entity, you need to set up an offset in accessory_offsets.lua


SH_SLOT_HEAD = 1
SH_SLOT_EYES = 2
SH_SLOT_MOUTH = 4
SH_SLOT_BACK = 8
SH_SLOT_NECK = 16

SH_ACC.List = {}

local precached = {}

function SH_ACC:AddAccessory(id, data)
	local mdl = data.mdl
	local slots = data.slot or data.slots

	assert(id and id ~= "", "empty accessory id")
	assert(mdl and id ~= "", "empty model name")
	assert(slots and slots > 0, "unassigned slot")

	local name = data.name or "Accessory"
	local price = data.price or 0

	local skin = data.skin or 0
	local bodygroups = data.bodygroups or {}
	local material = data.material or ""
	local color = data.color or Color(255, 255, 255)
	local scale = data.scale or 1
	local canPurchase = data.canPurchase or nil
	local canSell = data.canSell or nil
	local usergroups = data.usergroups or nil
	local steamids = data.steamids or nil

	assert(self.List[id] == nil, "accessory with id '" .. id .. "' already exists")

	self.List[id] = {
		id = id,
		mdl = mdl:lower(),
		slots = slots,

		name = name,
		price = price,

		skin = skin,
		bodygroups = bodygroups,
		material = material,
		color = color,
		scale = scale,

		canPurchase = canPurchase,
		canSell = canSell,
		usergroups = usergroups,
		steamids = steamids,
	}

	if (!precached[mdl]) then
		util.PrecacheModel(mdl)
		precached[mdl] = true
	end

	return self.List[id]
end

function SH_ACC:GetAccessory(id)
	return self.List[id]
end

function SH_ACC:CopyAccessory(id, acc, data)
	local newacc = table.Copy(acc)
	for k, v in pairs (data) do
		newacc[k] = v
	end

	return self:AddAccessory(id, newacc)
end

local New = function(...)
	return SH_ACC:AddAccessory(...)
end

local Copy = function(...)
	return SH_ACC:CopyAccessory(...)
end

--[[
	ADDON
	[GTA V] Giant Accessories Pack
]]

if (SH_ACC.Addons["572310302"]) then
	-- Head
	local a = New("symbolcap1", {name = "Cap [Gray F]", price = 5000, mdl = "models/modified/hat07.mdl", slot = SH_SLOT_HEAD})
	Copy("symbolcap2", a, {name = "Cap [Black F]", skin = 1})
	Copy("symbolcap3", a, {name = "Cap [Light Gray C]", skin = 2})
	Copy("symbolcap4", a, {name = "Cap [White LS]", skin = 3})
	Copy("symbolcap5", a, {name = "Cap [Green Feud]", skin = 4})
	Copy("symbolcap6", a, {name = "Cap [Kaki Magnetics]", skin = 5})
	Copy("symbolcap7", a, {name = "Cap [Brown OG]", skin = 6})
	Copy("symbolcap8", a, {name = "Cap [Blue Stank]", skin = 7})
	Copy("symbolcap9", a, {name = "Cap [Olive Knight]", skin = 8})
	Copy("symbolcap10", a, {name = "Cap [Dark Blue Monkey]", skin = 9})
	Copy("symbolcap11", a, {name = "Cap [Dark Green Football]", skin = 10})

	local a = New("symbolcap12", {name = "Cap [Orange LH]", price = 5000, mdl = "models/modified/hat08.mdl", slot = SH_SLOT_HEAD})
	Copy("symbolcap13", a, {name = "Cap [Censored]", skin = 1})
	Copy("symbolcap14", a, {name = "Cap [The Nut House]", skin = 2})
	Copy("symbolcap15", a, {name = "Cap [Rusty Browns]", skin = 3})
	Copy("symbolcap16", a, {name = "Cap [Bishop's]", skin = 4})
	Copy("symbolcap17", a, {name = "Cap [247]", skin = 5})
	Copy("symbolcap18", a, {name = "Cap [Fruit Basket]", skin = 6})
	Copy("symbolcap19", a, {name = "Cap [Ron]", skin = 7})
	Copy("symbolcap20", a, {name = "Cap [Meteorite]", skin = 8})
	Copy("symbolcap21", a, {name = "Cap [Dusche Gold]", skin = 9})
	Copy("symbolcap22", a, {name = "Cap [Vespucci Beach]", skin = 10})
	Copy("symbolcap23", a, {name = "Cap [Orang-O-Tang]", skin = 11})


	New("chefhat", {name = "Chef's Hat", price = 2500, mdl = "models/sal/acc/fix/cheafhat.mdl", slot = SH_SLOT_HEAD})

	local a = New("fedora1", {name = "Fedora [Gray]", price = 2500, mdl = "models/modified/hat01_fix.mdl", slot = SH_SLOT_HEAD})
	Copy("fedora2", a, {name = "Fedora [Black]", skin = 1})
	Copy("fedora3", a, {name = "Fedora [White]", skin = 2})
	Copy("fedora4", a, {name = "Fedora [Yellow]", skin = 3})
	Copy("fedora5", a, {name = "Fedora [Red]", skin = 4})
	Copy("fedora6", a, {name = "Fedora [Black/Red]", skin = 5})
	Copy("fedora7", a, {name = "Fedora [Brown/White]", skin = 6})
	Copy("fedora8", a, {name = "Fedora [Blue/Black]", skin = 7})

	local a = New("beanie1", {name = "Beanie [Red Stripes]", price = 2500, mdl = "models/modified/hat03.mdl", slot = SH_SLOT_HEAD})
	Copy("beanie2", a, {name = "Beanie [Blue]", skin = 1})
	Copy("beanie3", a, {name = "Beanie [Red]", skin = 2})
	Copy("beanie4", a, {name = "Beanie [White]", skin = 3})
	Copy("beanie5", a, {name = "Beanie [Black Stripes]", skin = 4})

	local a = New("woolhat1", {name = "Wool Hat [Black]", price = 2500, mdl = "models/modified/hat04.mdl", slot = SH_SLOT_HEAD})
	Copy("woolhat2", a, {name = "Wool Hat [Gray]", skin = 1})
	Copy("woolhat3", a, {name = "Wool Hat [Gray Stripes]", skin = 2})
	Copy("woolhat4", a, {name = "Wool Hat [Jamaica]", skin = 3})
	Copy("woolhat5", a, {name = "Wool Hat [Dark Blue]", skin = 4})

	New("flatcap", {name = "Flat Cap", price = 2500, mdl = "models/modified/hat06.mdl", slot = SH_SLOT_HEAD})

	-- Eyes
	local a = New("glasses1", {name = "Glasses [Gray]", price = 1250, mdl = "models/modified/glasses01.mdl", slot = SH_SLOT_EYES})
	Copy("glasses2", a, {name = "Glasses [White]", skin = 1})
	Copy("glasses3", a, {name = "Glasses [Green]", skin = 2})
	Copy("glasses4", a, {name = "Glasses [Brown]", skin = 3})
	Copy("glasses5", a, {name = "Glasses [Orange]", skin = 4})
	Copy("glasses6", a, {name = "Glasses [Light Gray]", skin = 5})

	-- Mouth
	New("bandana", {name = "Black Bandana", price = 2500, slot = SH_SLOT_MOUTH, mdl = "models/modified/bandana.mdl"})

	-- Neck
	local a = New("scarf1", {name = "Scarf [White]", price = 2500, mdl = "models/sal/acc/fix/scarf01.mdl", slot = SH_SLOT_NECK})
	Copy("scarf2", a, {name = "Scarf [Gray]", skin = 1})
	Copy("scarf3", a, {name = "Scarf [Black]", skin = 2})
	Copy("scarf4", a, {name = "Scarf [Dark Blue]", skin = 3})
	Copy("scarf5", a, {name = "Scarf [Red]", skin = 4})
	Copy("scarf6", a, {name = "Scarf [Green]", skin = 5})
	Copy("scarf7", a, {name = "Scarf [Pink]", skin = 6})





end



--[[
	ADDON
	Alienware mask from PAYDAY 2
]]

if (SH_ACC.Addons["283483231"]) then
	-- Face (Eyes + Mouth)
	New("alienwaremask", {name = "Alienware Mask", price = 7500, slot = SH_SLOT_EYES + SH_SLOT_MOUTH, mdl = "models/snowzgmod/payday2/masks/maskalienware.mdl"})
end


--[[
	ADDON
	Freddy Mask SWEP
]]

if (SH_ACC.Addons["383109137"]) then
	-- Whole head (Head + Eyes + Mouth)
	local a = New("freddymask", {name = "Freddy Mask", price = 10000, slot = SH_SLOT_HEAD + SH_SLOT_EYES + SH_SLOT_MOUTH, mdl = "models/errolliamp/five_nights_at_freddys/freddy_mask.mdl"})
	a.scale = 1.1
end

--[[
	ADDON
	MGS V TPP Venom's Respirator
]]

if (SH_ACC.Addons["879182781"]) then
	-- Mouth
	New("respirator", {name = "Respirator", price = 2500, slot = SH_SLOT_MOUTH, mdl = "models/mgsv/gear/venom_respirator.mdl"})
end

--[[
	ADDON
	Pirate Hat Model
]]

if (SH_ACC.Addons["351194925"]) then
	-- Hat
	New("piratehat", {name = "Pirate Hat", price = 2500, slot = SH_SLOT_HEAD, mdl = "models/piratehat/piratehat.mdl"})
end

--[[
	ADDON
	Detective Hat Model
]]

if (SH_ACC.Addons["158276951"]) then
	-- Hat
	local a = New("detectivehat", {name = "Detective Hat", price = 5000, slot = SH_SLOT_HEAD, mdl = "models/ttt/deerstalker.mdl"})
	a.scale = 0.97
end

--[[
	ADDON
	MGS V TPP Chicken Hat
]]

if (SH_ACC.Addons["879200645"]) then
	-- Hat
	New("chickenhat", {name = "Chicken Hat", price = 7500, slot = SH_SLOT_HEAD, mdl = "models/chicken_hat/chicken_hat.mdl"})
end

--[[
	ADDON
	Polished Military Beret- FO3 HAT
]]

if (SH_ACC.Addons["158532239"]) then
	-- Hat
	local a = New("beret1", {name = "Beret [Red]", price = 7500, slot = SH_SLOT_HEAD, mdl = "models/fallout 3/polish_beret.mdl"})
	Copy("beret2", a, {name = "Beret [Black]", skin = 1})
	Copy("beret3", a, {name = "Beret [Green]", skin = 2})
end

--[[
	ADDON
	Animal masks from PAYDAY 2
]]

if (SH_ACC.Addons["282958377"]) then
	-- Face (Eyes + Mouth)
	local a = New("pd2mask_arnold", {name = "Arnold Mask", price = 7500, slot = SH_SLOT_EYES + SH_SLOT_MOUTH, mdl = "models/snowzgmod/payday2/masks/maskarnold.mdl"})
	a.scale = 0.95
	local a = New("pd2mask_babyrhino", {name = "Baby Rhino Mask", price = 7500, slot = SH_SLOT_EYES + SH_SLOT_MOUTH, mdl = "models/snowzgmod/payday2/masks/maskbabyrhino.mdl"})
	a.scale = 0.95
	local a = New("pd2mask_chuck", {name = "Chuck Mask", price = 7500, slot = SH_SLOT_EYES + SH_SLOT_MOUTH, mdl = "models/snowzgmod/payday2/masks/maskchuck.mdl"})
	a.scale = 0.95
	local a = New("pd2mask_dolph", {name = "Dolph Mask", price = 7500, slot = SH_SLOT_EYES + SH_SLOT_MOUTH, mdl = "models/snowzgmod/payday2/masks/maskdolph.mdl"})
	a.scale = 0.95
	local a = New("pd2mask_jeanclaude", {name = "Jean-Claude Mask", price = 7500, slot = SH_SLOT_EYES + SH_SLOT_MOUTH, mdl = "models/snowzgmod/payday2/masks/maskjeanclaude.mdl"})
	a.scale = 0.95
	local a = New("pd2mask_mark", {name = "Mark Mask", price = 7500, slot = SH_SLOT_EYES + SH_SLOT_MOUTH, mdl = "models/snowzgmod/payday2/masks/maskmark.mdl"})
	a.scale = 0.95
	local a = New("pd2mask_monkeybusiness", {name = "Monkey Business Mask", price = 7500, slot = SH_SLOT_EYES + SH_SLOT_MOUTH, mdl = "models/snowzgmod/payday2/masks/maskmonkeybusiness.mdl"})
	a.scale = 0.95
	local a = New("pd2mask_thehog", {name = "The Hog Mask", price = 7500, slot = SH_SLOT_EYES + SH_SLOT_MOUTH, mdl = "models/snowzgmod/payday2/masks/maskthehog.mdl"})
	a.scale = 0.95
end

--[[
	ADDON
	Wrench Mask
]]

if (SH_ACC.Addons["827404607"]) then
	-- Face (Eyes + Mouth)
	local a = New("wrenchmask", {name = "Wrench Mask", price = 7500, slot = SH_SLOT_EYES + SH_SLOT_MOUTH, mdl = "models/models/wrenchmask.mdl"})
	a.scale = 0.47
end

--[[
	ADDON
	Russian hat/Ushanka prop
]]

if (SH_ACC.Addons["354739227"]) then
	-- Hat
	New("ushanka", {name = "Ushanka", price = 5000, slot = SH_SLOT_HEAD, mdl = "models/russianhat1.mdl"})
end

--[[
	ADDON
	GTA IV Bike Helmets
]]

if (SH_ACC.Addons["551144079"]) then
	-- Hat
	local a = New("bikehelmet1", {name = "Bike Helmet [Black]", price = 5000, slot = SH_SLOT_HEAD, mdl = "models/dean/gtaiv/helmet.mdl"})
	Copy("bikehelmet2", a, {name = "Bike Helmet [Gray]", skin = 1})
	Copy("bikehelmet3", a, {name = "Bike Helmet [White]", skin = 2})
	Copy("bikehelmet4", a, {name = "Bike Helmet [Red]", skin = 3})
	Copy("bikehelmet5", a, {name = "Bike Helmet [Orange]", skin = 4})
	Copy("bikehelmet6", a, {name = "Bike Helmet [Yellow]", skin = 5})
	Copy("bikehelmet7", a, {name = "Bike Helmet [Green]", skin = 6})
	Copy("bikehelmet8", a, {name = "Bike Helmet [Blue]", skin = 7})
	Copy("bikehelmet9", a, {name = "Bike Helmet [Pink]", skin = 8})
	Copy("bikehelmet10", a, {name = "Bike Helmet [Rainbow]", skin = 9, price = 10000})
	Copy("bikehelmet11", a, {name = "Bike Helmet [Stars]", skin = 10, price = 10000})
	Copy("bikehelmet12", a, {name = "Bike Helmet [Gradient]", skin = 11, price = 10000})
	Copy("bikehelmet13", a, {name = "Bike Helmet [America]", skin = 12, price = 10000})
	Copy("bikehelmet14", a, {name = "Bike Helmet [Black Stripe]", skin = 13, price = 10000})
	Copy("bikehelmet15", a, {name = "Bike Helmet [White Stripe]", skin = 14, price = 10000})
end

--[[
	ADDON
	Halloween_Pumpkin
]]

if (SH_ACC.Addons["826536617"]) then
	local a = New("pumpkinhat", {name = "Pumpkin Hat", price = 5000, slot = SH_SLOT_HEAD, mdl = "models/props/pumpkin_z.mdl"})
	a.scale = 0.5
end

--[[
	CUSTOM ACCESSORIES
	Place your custom accessories under this!
]]
local a = New("lunette_de_soleil", {name = "lunette de soleil", price = 5000, slot = SH_SLOT_EYES, mdl = "models/captainbigbutt/skeyler/accessories/glasses04.mdl"}) 
a.scale = 0.86
-- Only admins may buy this hat, and this hat will only render when their team name is "Admin On Duty"
local a = New("accessory", {name = "LYG", price = 1000000000, slot = SH_SLOT_HEAD, mdl = "models/monkeydu13/liveyourgame.mdl"})
a.scale = 0.06
a.usergroups = {
	["users"] = true,
	["superadmin"] = true,
}
