
local PLUGIN = PLUGIN or ix.plugin.Get("thing-ixcraft")

ENT.Type = "anim"
ENT.PrintName = "Station"
ENT.Category = "Helix"
ENT.Spawnable = true
ENT.AdminOnly = false
ENT.PhysgunDisable = true
ENT.bNoPersist = false
ENT.maxQueue = 5
ENT.queue = {}

function ENT:SetupDataTables()
	self:NetworkVar("String", 0, "StationID")

	if (SERVER) then
		self:NetworkVarNotify("StationID", self.OnVarChanged)
	end
end

if (SERVER) then
	function ENT:SpawnFunction(client, trace)
		local entity = ents.Create("ix_station")
		entity:SetPos(trace.HitPos)
		entity:Spawn()
		entity:Activate()

		-- PLUGIN:SaveData()

		return entity
	end

	function ENT:OnRemove()
		-- PLUGIN:SaveData()
	end

	function ENT:Initialize()
		self:SetModel("models/props_c17/FurnitureBoiler001a.mdl")
		-- self:SetStationID(self.uniqueID)
		self:SetSolid(SOLID_VPHYSICS)
		self:PhysicsInit(SOLID_VPHYSICS)
		self:SetCollisionGroup(COLLISION_GROUP_WEAPON)
		self:SetUseType(SIMPLE_USE)

		local physObj = self:GetPhysicsObject()

		if (IsValid(physObj)) then
			physObj:EnableMotion(false)
			physObj:Sleep()
		end
	end

	function ENT:OnVarChanged(name, oldID, newID)
		local item = ix.item.Get(newID)
		if not item then return end

		self:SetModel(item.entmodel or item.model)
	end

	function ENT:UpdateTransmitState()
		return TRANSMIT_PVS
	end

	function ENT:Use(client)
		ix.util.OpenCraftMenu(client, self)
	end
else
	-- ENT.PopulateEntityInfo = true

	-- function ENT:OnPopulateEntityInfo(tooltip)
	-- 	local stationTable = self:GetStationTable()

	-- 	if (stationTable) then
	-- 		PLUGIN:PopulateStationTooltip(tooltip, stationTable)
	-- 	end
	-- end

	function ENT:Draw()
		self:DrawModel()
	end
end

-- function ENT:GetStationTable()
-- 	return PLUGIN.craft.stations[self:GetStationID()]
-- end
