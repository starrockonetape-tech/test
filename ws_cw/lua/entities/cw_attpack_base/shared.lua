--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/ws_cw/lua/entities/cw_attpack_base/shared.lua
	trace: addons/ws_cw/lua/entities/cw_attpack_base/cl_init.lua:1: in main chunk
]]

ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.PrintName = "Attachment package base"
ENT.Author = "Spy"
ENT.Spawnable = false
ENT.AdminSpawnable = false 

function ENT:getAttachments()
	return self.attachments
end