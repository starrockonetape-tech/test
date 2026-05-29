--[[
	secretservice.club - LDu
	Hippity Hoppity Your Files Are My Property
	name: @addons/lyg_businessman/lua/ep_business/client/cl_function.lua
	trace: addons/lyg_businessman/lua/autorun/ep_businessman_loader.lua:8: in function 'ClientFile'
	addons/lyg_businessman/lua/autorun/ep_businessman_loader.lua:35: in main chunk
]]


-----------------------------------
-- Desc : Function to get the workstation data // For compatibility with other addons
-- Arg : 
--      workstation : Type (Entity) 
-----------------------------------
function EPBusiness:GetWorkstationData(workstation)
    local workstationType = workstation:GetEPLibNWVar("Type", "legal")
    local workstationJob = workstation:GetEPLibNWVar("Job", 1)
    local workstationData = EPBusiness.Config.JobWorker[workstationType][workstationJob]

    if not workstationData then return end

    return workstationData
end