--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/zeros_growop2/lua/weapons/gmod_tool/stools/zgo2_dropzone.lua
	trace: gamemodes/sandbox/entities/weapons/gmod_tool/stool.lua:159: in main chunk
	[C]: in function 'include'
	gamemodes/sandbox/entities/weapons/gmod_tool/shared.lua:389: in main chunk
	[C]: in function 'include'
	gamemodes/sandbox/entities/weapons/gmod_tool/cl_init.lua:11: in main chunk
]]

/*
    Addon id: 64edeaec-8955-454a-aac4-1d19d72ee4af
    Version: v1.6.4 (stable)
*/

AddCSLuaFile()
TOOL.Category = "Zeros GrowOP 2"
TOOL.Name = "#DropZone"
TOOL.Command = nil

if (CLIENT) then
	language.Add("tool.zgo2_dropzone.name", "Zeros GrowOP 2 - DropZone")
	language.Add("tool.zgo2_dropzone.desc", "LeftClick: Creates a new DropZone. \nRightClick: Cancels / Removes a DropZone.")
	language.Add("tool.zgo2_dropzone.0", "LeftClick: Creates a new DropZone.")
	language.Add("tool.zgo2_dropzone.1", "RightClick: Removes the DropZone.")
end

function TOOL:LeftClick(trace)
	local trEnt = trace.Entity

	if trEnt:IsPlayer() then return false end
	if IsFirstTimePredicted() == false then return end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- a16625da4881422ce6e73af668b92cf7ce2c302565d145913781c8d4735dcaa7

	if trEnt:IsWorld() then
		zclib.Zone.ToolLeftClick("zgo2_drop_zone", self, self:GetOwner(), trace, {})

		return true
	else
		return false
	end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 76561198108260455
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- a16625da4881422ce6e73af668b92cf7ce2c302565d145913781c8d4735dcaa7

function TOOL:RightClick(trace)
	if trace.Hit and trace.HitPos then
		zclib.Zone.ToolRightClick("zgo2_drop_zone", self, self:GetOwner(), trace)

		return true
	else
		return false
	end
end
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- a16625da4881422ce6e73af668b92cf7ce2c302565d145913781c8d4735dcaa7
                                                                                                                                                                                                                                                                                                                                                                                                                                                       -- 559dd47062391625cd768f1400c65fc8acd7fb726ae373ad1e57d3270400b5e7

function TOOL:Deploy()
	zclib.Zone.ToolDeploy("zgo2_drop_zone", self)
end

function TOOL:Holster()
	zclib.Zone.ToolHolster("zgo2_drop_zone", self)
end

function TOOL:Think()
	zclib.Zone.ToolThink("zgo2_drop_zone", self)
end
