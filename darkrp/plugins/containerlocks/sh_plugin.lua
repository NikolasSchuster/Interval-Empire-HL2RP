
local PLUGIN = PLUGIN

PLUGIN.name = "Container Locks"
PLUGIN.author = "Fruity"
PLUGIN.description = "Adds in a locking mechanism."

ix.container.Register("models/willardnetworks/safe.mdl", {
	name = "Сейф",
	description = "Нерушимый сейф, в котором безопасно хранить вещи.",
	width = 4,
	height = 4,
})

ix.util.Include("sv_plugin.lua")

if (CLIENT) then
	netstream.Hook("LockSetContainerPassword", function(entity, bShouldHaveLock)
		Derma_StringRequest(L("containerPasswordWrite"), "", "", function(text)
			netstream.Start("LockSetContainerPassword", entity, text)
		end, function()
			if bShouldHaveLock then
				netstream.Start("LockOnCancel", entity)
			end
		end)
	end)
end

properties.Add("container_changepassword", {
	MenuLabel = "Сменить пароль",
	Order = 400,
	MenuIcon = "icon16/lock_edit.png",

	Filter = function(self, entity, client)
		if (entity:GetClass() != "ix_container") then return false end
		if (entity:GetModel() != "models/willardnetworks/safe.mdl") then return false end
		if (!gamemode.Call("CanProperty", client, "container_changepassword", entity)) then return false end

		return true
	end,

	Action = function(self, entity)
		if entity:GetLocked() then
			Derma_StringRequest("Этот контейнер уже закрыт, введите пароль чтобы изменить это", "", "", function(text)
				if text == entity:GetPassword() then
					Derma_StringRequest("Введите пароль если вы хотите изменить его", "", "", function(newPass)
						self:MsgStart()
							net.WriteEntity(entity)
							net.WriteString(newPass)
						self:MsgEnd()
					end)
				else
					LocalPlayer():NotifyLocalized("Неверный пароль")
				end
			end)
		else
			Derma_StringRequest("Введите новый пароль", "", "", function(text)
				self:MsgStart()
					net.WriteEntity(entity)
					net.WriteString(text)
				self:MsgEnd()
			end)
		end
	end,

	Receive = function(self, length, client)
		local entity = net.ReadEntity()

		if (!IsValid(entity)) then return end
		if (!self:Filter(entity, client)) then return end

		local password = net.ReadString()

		entity.Sessions = {}

		if (password:utf8len() != 0) then
			entity:SetLocked(true)
			entity:SetPassword(password)
			entity.password = password

			client:NotifyLocalized("containerPassword", password)
		else
			entity:SetLocked(false)
			entity:SetPassword(nil)
			entity.password = nil

			client:NotifyLocalized("containerPasswordRemove")
		end
		
		local name = entity:GetDisplayName()
		local inventory = entity:GetInventory()
		
		
		local definition = ix.container.stored[entity:GetModel():lower()]

		if (definition) then
			entity:SetDisplayName(definition.name)
		end

		ix.log.Add(client, "containerPassword", name, inventory:GetID(), password:utf8len() != 0)
	end
})