
ITEM.name = "PAC Outfit"
ITEM.description = "A PAC Outfit Base."
ITEM.category = "Косметические предметы"
ITEM.model = "models/Gibs/HGIBS.mdl"
ITEM.width = 1
ITEM.height = 1
ITEM.outfitCategory = "helmet"
ITEM.pacData = {}
ITEM.closeable = false
ITEM.saveOnDeath = true
ITEM.saveOnRestart = false
ITEM.cooldowns = {
	["Equip"] = {
		text = "Надеваю шлем...",
		time = 4
	},
	["EquipUn"] = {
		text = "Снимаю шлем...",
		time = 2
	},
}

-- Inventory drawing
if (CLIENT) then
	-- Draw camo if it is available.
	function ITEM:PaintOver(item, w, h)
		if (item:GetData("equip")) then
			surface.SetDrawColor(110, 255, 110, 100)
			surface.DrawRect(w - 14, h - 14, 8, 8)

			surface.SetDrawColor(100, 255, 120, 5)
			surface.SetTexture(surface.GetTextureID("vgui/gradient-u"))
			surface.DrawTexturedRect(0, 0, w, h)

			surface.SetDrawColor(100, 255, 120, 5)
			surface.SetTexture(surface.GetTextureID("vgui/gradient-d"))
			surface.DrawTexturedRect(0, 0, w, h)
		end
	end
end

function ITEM:RemovePart(client)
	local char = client:GetCharacter()

	self:SetData("equip", false)
	client:RemovePart(self.uniqueID)

	if (self.attribBoosts) then
		for k, _ in pairs(self.attribBoosts) do
			char:RemoveBoost(self.uniqueID, k)
		end
	end

	self:OnUnequipped()
end

-- On item is dropped, Remove a weapon from the player and keep the ammo in the item.
ITEM:Hook("drop", function(item)
	if (item:GetData("equip")) then
		item:RemovePart(item.player)
	end
end)

function ITEM:WearHelmet(client, bool)
	bool = tobool(bool)

	local closed = nil

	if bool == true then
		closed = nil
	else
		closed = CurTime()
	end

	client:SetLocalVar("visor_closed", closed)
end

-- On player uneqipped the item, Removes a weapon from the player and keep the ammo in the item.
ITEM.functions.EquipUn = { -- sorry, for name order.
	name = "Снять",
	tip = "equipTip",
	icon = "icon16/cross.png",
	OnRun = function(item)
		item:RemovePart(item.player)

		if item.closeable then
			item:WearHelmet(item.player, true)
			item.player:RemovePart(item.uniqueID)
		end

		return false
	end,
	OnCanRun = function(item)
		local client = item.player

		return !IsValid(item.entity) and IsValid(client) and item:GetData("equip") == true and
			hook.Run("CanPlayerUnequipItem", client, item) != false and item.invID == client:GetCharacter():GetInventory():GetID()
	end
}

-- On player eqipped the item, Gives a weapon to player and load the ammo data from the item.
ITEM.functions.Equip = {
	name = "Экипировать",
	tip = "equipTip",
	icon = "icon16/tick.png",
	OnRun = function(item)
		local client = item.player
		local char = client:GetCharacter()
		local items = char:GetInventory():GetItems()

		for _, v in pairs(items) do
			if (v.id != item.id) then
				local itemTable = ix.item.instances[v.id]

				if (itemTable.pacData and v.outfitCategory == item.outfitCategory and itemTable:GetData("equip")) then
					client:Notify("На тебе уже надет какой-то элемент экипировки!")

					return false
				end

				if client:GetNetVar("hazmat", false) then
					client:Notify("Ты не можешь надеть это в костюме химзащиты!")

					return false 
				end
			end
		end

		item:SetData("equip", true)
		item.player:AddPart(item.uniqueID, item)

		if (item.attribBoosts) then
			for k, v in pairs(item.attribBoosts) do
				char:AddBoost(item.uniqueID, k, v)
			end
		end

        if (item.isHelmet) then
            item.player:SetNetVar("headprotect", true)
        end

		item:OnEquipped()

		if item.closeable then
			if item:GetData("closed", false) == true then
				item:WearHelmet(client, false)

				client:RemovePart(item.uniqueID)
				client:AddPart(item.uniqueID, item)
			else
				item:WearHelmet(client, true)

				client:RemovePart(item.uniqueID)
				client:AddPart(item.uniqueID, item)
			end
		end

		return false
	end,
	OnCanRun = function(item)
		local client = item.player

		return !IsValid(item.entity) and IsValid(client) and item:GetData("equip") != true and
			hook.Run("CanPlayerEquipItem", client, item) != false and item.invID == client:GetCharacter():GetInventory():GetID()
	end
}

ITEM.functions.Open = {
	name = "Использовать забрало",
	icon = "icon16/camera_add.png",
	OnRun = function(item)
		local client = item.player

		item:OnVisorToggled(client)

		return false
	end,
	OnCanRun = function(item)
		if not item.closeable then return false end
		return item:GetData("equip", false)
	end
}

function ITEM:OnVisorToggled(client)
	if client:GetNetVar("gasmask", false) and not self:GetData("closed", false) then
		client:Notify("Ты не можешь опустить забрало с одетым противогазом!")
		return false
	end
	
	local isClosed = self:GetData("closed", false)

	if isClosed then
		self:WearHelmet(client, true)
		self:SetData("closed", false)
		client:EmitSound("weapons/melee/sledge/sledge_holster.wav")

		client:RemovePart(self.uniqueID)
		client:AddPart(self.uniqueID, self)
	else
		self:WearHelmet(client, false)
		self:SetData("closed", true)
		client:EmitSound("weapons/melee/sledge/sledge_shove.wav")

		client:RemovePart(self.uniqueID)
		client:AddPart(self.uniqueID, self)
	end
end

ITEM:PostHook("drop", function(item)
	local client = item.player
	if item.closeable then
		item:WearHelmet(client, true)
		client:RemovePart(item.uniqueID)
	end
end)

function ITEM:CanTransfer(oldInventory, newInventory)
	if (newInventory and self:GetData("equip")) then
		return false
	end

	return true
end

function ITEM:OnRemoved()
	local inventory = ix.item.inventories[self.invID]
	local owner = inventory.GetOwner and inventory:GetOwner()

	if (IsValid(owner) and owner:IsPlayer()) then
		if (self:GetData("equip")) then
			self:RemovePart(owner)
		end
	end
end

function ITEM:OnEquipped()
end

function ITEM:OnUnequipped()
end
