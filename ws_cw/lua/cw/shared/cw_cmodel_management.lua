--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ws_cw/lua/cw/shared/cw_cmodel_management.lua
	trace: addons/ws_cw/lua/autorun/cw_init.lua:37: in main chunk
]]

AddCSLuaFile()

if CLIENT then
	-- clientsidemodel manager
	-- removes clientside models that have lost references to their weapon objects since they're not garbage collected anymore (wtf)

	CustomizableWeaponry.cmodels = {}
	CustomizableWeaponry.cmodels.curModels = {}

	function CustomizableWeaponry.cmodels:add(model, wep)
		model.wepParent = wep
		self.curModels[#self.curModels + 1] = model
	end

	function CustomizableWeaponry.cmodels:validate()
		local removalIndex = 1 -- increment the removalIndex value every time we don't remove an index, since table.remove reorganizes the table
		
		for i = 1, #self.curModels do
			local cmodel = self.curModels[removalIndex]
			
			if not IsValid(cmodel.wepParent) then
				SafeRemoveEntity(cmodel)
				table.remove(self.curModels, removalIndex)
			else
				removalIndex = removalIndex + 1
			end
		end
	end

	timer.Create("Customizable Weaponry 2.0 CModel Manager", 5, 0, function()
		CustomizableWeaponry.cmodels:validate()
	end)
end