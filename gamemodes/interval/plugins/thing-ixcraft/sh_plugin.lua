
local PLUGIN = PLUGIN

PLUGIN.name = "Better Crafting"
PLUGIN.author = "wowm0d"
PLUGIN.description = "Adds a better crafting solution to helix."

ix.util.Include("cl_hooks.lua", "client")
ix.util.Include("sh_hooks.lua", "shared")
ix.util.Include("sv_hooks.lua", "server")

ix.util.Include("meta/sh_recipe.lua", "shared")
ix.util.Include("meta/sh_station.lua", "shared")

ix.util.Include("sh_recipes.lua")

local playerMeta = FindMetaTable("Player")

function playerMeta:RunAimTrace(distance)
    local data = {}
        data.start = self:GetShootPos()
        data.endpos = data.start + self:GetAimVector() * distance
        data.filter = self
    local trace = util.TraceLine(data)

    return trace
end

function PLUGIN:SetupAreaProperties()
	ix.area.AddType("crime", "Криминал")
end

properties.Add("ixCraft.SetStation", {
	MenuLabel = "Настроить",
	Order = 1,
	MenuIcon = "icon16/book_edit.png",

	Filter = function(self, entity, client)
		return client:IsAdmin() and entity:GetClass() == "ix_station"
	end,

	Action = function(self, entity)
		self:MsgStart()
			net.WriteEntity(entity)
		self:MsgEnd()
	end,

	Receive = function(self, length, client)
		local entity = net.ReadEntity()
		if not IsValid(entity) then return end
		if not self:Filter(entity, client) then return end
		if not client:IsAdmin() then return end

        client:RequestString("Применить настройки верстака", "Уникальный ID производственного предмета", function(text)
            entity:SetStationID(text)

			local item = ix.item.Get(text)
			if not item then return end
	
			entity:SetModel(item.entmodel or item.model)
			entity:SetSolid(SOLID_VPHYSICS)
			entity:PhysicsInit(SOLID_VPHYSICS)
			entity:SetCollisionGroup(COLLISION_GROUP_WEAPON)
			entity:SetUseType(SIMPLE_USE)

			local physObj = entity:GetPhysicsObject()

			if (IsValid(physObj)) then
				physObj:EnableMotion(false)
				physObj:Sleep()
			end

			-- PLUGIN:SaveData()
        end, entity:GetStationID())
	end
})