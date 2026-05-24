ITEM.name = "Armor"
ITEM.description = "An Armor Base."
ITEM.category = "Pacoutfit"
ITEM.model = "models/Gibs/HGIBS.mdl"
ITEM.width = 1
ITEM.height = 1
ITEM.outfitCategory = "armor"
ITEM.gasmask = false
ITEM.resistance = false
ITEM.pacData = {}
ITEM.damage = {1, 1, 1, 1, 1}
ITEM.saveOnDeath = true
ITEM.saveOnRestart = false
ITEM.isArmor = true
ITEM.equip_slot = "armor"
ITEM.cooldowns = {
	["Equip"] = {
		text = "Надеваю костюм...",
		freeze = true,
		time = 10
	},
	["EquipUn"] = {
		text = "Снимаю костюм...",
		freeze = true,
		time = 5
	},
}

-- ITEM.bodyGroups = {
-- 	["GasMask"] = 0,
-- }

--[[
-- This will change a player's skin after changing the model. Keep in mind it starts at 0.
ITEM.newSkin = 1
-- This will change a certain part of the model.
ITEM.replacements = {"group01", "group02"}
-- This will change the player's model completely.
ITEM.replacements = "models/manhack.mdl"
-- This will have multiple replacements.
ITEM.replacements = {
	{"male", "female"},
	{"group01", "group02"}
}

-- This will apply body groups.
ITEM.bodyGroups = {
	["blade"] = 1,
	["bladeblur"] = 1
}
]]--

function ITEM:RemoveOutfit(client)
	local character = client:GetCharacter()
			
	client:SetNetVar("gasmask", false)
	client:SetNetVar("resistance", false)

	self:SetData("equip", false)
	if (character:GetData("oldModel" .. self.outfitCategory)) then
		character:SetModel(character:GetData("oldModel" .. self.outfitCategory))
		character:SetData("oldModel" .. self.outfitCategory, nil)
	end

	if (self.newSkin) then
		if (character:GetData("oldSkin" .. self.outfitCategory)) then
			client:SetSkin(character:GetData("oldSkin" .. self.outfitCategory))
			character:SetData("oldSkin" .. self.outfitCategory, nil)
		else
			client:SetSkin(0)
		end
	end

	for k, _ in pairs(self.bodyGroups or {}) do
		local index = client:FindBodygroupByName(k)

		if (index > -1) then
			client:SetBodygroup(index, 0)

			local groups = character:GetData("groups" .. self.outfitCategory, {})

			if (groups[index]) then
				groups[index] = nil
				character:SetData("groups" .. self.outfitCategory, groups)
			end
		end
	end

	if (self.attribBoosts) then
		for k, _ in pairs(self.attribBoosts) do
			character:RemoveBoost(self.uniqueID, k)
		end
	end

	for k, _ in pairs(self:GetData("outfitAttachments", {})) do
		self:RemoveAttachment(k, client)
	end

	self:OnUnequipped()
end

-- makes another outfit depend on this outfit in terms of requiring this item to be equipped in order to equip the attachment
-- also unequips the attachment if this item is dropped
function ITEM:AddAttachment(id)
	local attachments = self:GetData("outfitAttachments", {})
	attachments[id] = true

	self:SetData("outfitAttachments", attachments)
end

function ITEM:RemoveAttachment(id, client)
	local item = ix.item.instances[id]
	local attachments = self:GetData("outfitAttachments", {})

	if (item and attachments[id]) then
		item:OnDetached(client)
	end

	attachments[id] = nil
	self:SetData("outfitAttachments", attachments)
end

function ITEM:OnInstanced()
	self:SetData("Durability", 100)
end

-- ITEM.functions.repair = {
-- 	name = "Починить",
-- 	icon = "icon16/bullet_wrench.png",
-- 	OnRun = function(item)
-- 		local client = item.player
-- 		local character = client:GetCharacter()
-- 		local inventory = character:GetInventory()
-- 		local items = inventory:GetItems()
-- 		local number = 0
-- 		if (character:GetAttribute("eng") and character:GetAttribute("eng") >= 5) then
-- 		for k, v in pairs(items) do
-- 			if (v:GetName() == "Scrap Metal" and number < 2) then
-- 				number = number + 1
-- 				v:Remove()
-- 			end
-- 		end
-- 		if (number == 2) then
-- 			item:SetData("Durability", 100)
-- 			number = 0
-- 		else
-- 			client:Notify("Тебе нужны две арматуры, чтобы починить это")
-- 		end
-- 		else
-- 			client:Notify("Тебе нужно больше инженерных навыков, чтобы починить этот предмет")
-- 		end
-- 		return false
-- 	end
-- }

ITEM:Hook("drop", function(item)
	local client = item.player
	if (item:GetData("equip")) then
		item:RemoveOutfit(item:GetOwner())
	end
end)

ITEM.functions.EquipUn = {
	name = "Снять",
	tip = "equipTip",
	icon = CLIENT and "icon16/cross.png",

	OnRun = SERVER and function(item)
		ix.equipment.UnEquipItem(item, item.player)
		return false
	end,

	OnCanRun = function(item)
		if IsValid(item.entity) then return false end
		return item.equip_slot_id ~= nil
	end
}

ITEM.functions.Equip = {
	name = "Экипировать",
	tip = "equipTip",
	icon = CLIENT and "icon16/tick.png",

	OnRun = SERVER and function(item)
		ix.equipment.EquipItem(item, item.player)
		return false
	end,

	OnCanRun = function(item)
		if IsValid(item.entity) then return false end
		return item.equip_slot_id == nil
	end
}

function ITEM:Equip(client)
	local char = client:GetCharacter()
	local items = char:GetInventory():GetItems()
	local durability = self:GetData("Durability", 100)
	client:EmitSound("actor/dress/wear_2.mp3", 35)

	for _, v in pairs(items) do
		if (v.id != self.id) then
			local itemTable = ix.item.instances[v.id]

			if (itemTable.pacData and v.outfitCategory == self.outfitCategory and itemTable:GetData("equip")) then
				client:NotifyLocalized(self.equippedNotify or "outfitAlreadyEquipped")
				return false
			end
		end
	end

	self:SetData("equip", true)

	if (self.gasmask == true) then
		client:SetNetVar("gasmask", true)
	else
		if not client:GetNetVar("gasmask") then
			client:SetNetVar("gasmask", false)
		end
	end

	if (self.resistance == true) then
		client:SetNetVar("resistance", true)
	else
		if not client:GetNetVar("resistance") then
			client:SetNetVar("resistance", false)
		end
	end

	client.dmg_bullet = durability > 0 and self.damage[1] or 1
	client.dmg_radiation = durability > 0 and self.damage[2] or 1
	client.dmg_burn = durability > 0 and self.damage[3] or 1
	client.dmg_slash = durability > 0 and self.damage[4] or 1
	client.dmg_explosive = durability > 0 and self.damage[5] or 1
	client.armorRadProtect = durability > 0 and self.damage[2] or 1

	if (type(self.OnGetReplacement) == "function") then
		char:SetData("oldModel" .. self.outfitCategory, char:GetData("oldModel" .. self.outfitCategory, client:GetModel()))
		char:SetModel(self:OnGetReplacement())
	elseif (self.replacement or self.replacements) then
		char:SetData("oldModel" .. self.outfitCategory, char:GetData("oldModel" .. self.outfitCategory, client:GetModel()))

		if (type(self.replacements) == "table") then
			-- Проверяем, является ли это таблицей замен моделей {mdl1 = mdl2}
			local isModelReplacementTable = false
			for k, v in pairs(self.replacements) do
				if type(k) == "string" and type(v) == "string" then
					isModelReplacementTable = true
					break
				end
			end
			
			if isModelReplacementTable then
				-- Таблица замен моделей {mdl1 = mdl2}
				local currentModel = client:GetModel()
				for oldModel, newModel in pairs(self.replacements) do
					if currentModel == oldModel then
						char:SetModel(newModel)
						break
					end
				end
			elseif (#self.replacements == 2 and type(self.replacements[1]) == "string") then
				-- Старый формат: {"old", "new"}
				char:SetModel(client:GetModel():gsub(self.replacements[1], self.replacements[2]))
			else
				-- Формат массива: {{"old1", "new1"}, {"old2", "new2"}}
				for _, v in ipairs(self.replacements) do
					char:SetModel(client:GetModel():gsub(v[1], v[2]))
				end
			end
		else
			char:SetModel(self.replacement or self.replacements)
		end
	end

	if (self.newSkin) then
		char:SetData("oldSkin" .. self.outfitCategory, client:GetSkin())
		client:SetSkin(self.newSkin)
	end

	if (self.bodyGroups) then
		local groups = {}

		for k, value in pairs(self.bodyGroups) do
			local index = client:FindBodygroupByName(k)

			if (index > -1) then
				groups[index] = value
			end
		end

		local newGroups = char:GetData("groups", {})

		for index, value in pairs(groups) do
			newGroups[index] = value
			client:SetBodygroup(index, value)
		end

		if (table.Count(newGroups) > 0) then
			char:SetData("groups", newGroups)
		end
	end

	if (self.attribBoosts) then
		for k, v in pairs(self.attribBoosts) do
			char:AddBoost(self.uniqueID, k, v)
		end
	end

	self:OnEquipped()
end

function ITEM:Unequip(client)
	local character = client:GetCharacter()

	client:SetNetVar("gasmask", false)
	client:SetNetVar("resistance", false)

	self:SetData("equip", false)
	if (character:GetData("oldModel" .. self.outfitCategory)) then
		character:SetModel(character:GetData("oldModel" .. self.outfitCategory))
		character:SetData("oldModel" .. self.outfitCategory, nil)
	end

	if (self.newSkin) then
		if (character:GetData("oldSkin" .. self.outfitCategory)) then
			client:SetSkin(character:GetData("oldSkin" .. self.outfitCategory))
			character:SetData("oldSkin" .. self.outfitCategory, nil)
		else
			client:SetSkin(0)
		end
	end

	for k, _ in pairs(self.bodyGroups or {}) do
		local index = client:FindBodygroupByName(k)

		if (index > -1) then
			client:SetBodygroup(index, 0)

			local groups = character:GetData("groups" .. self.outfitCategory, {})

			if (groups[index]) then
				groups[index] = nil
				character:SetData("groups" .. self.outfitCategory, groups)
			end
		end
	end

	if (self.attribBoosts) then
		for k, _ in pairs(self.attribBoosts) do
			character:RemoveBoost(self.uniqueID, k)
		end
	end

	for k, _ in pairs(self:GetData("outfitAttachments", {})) do
		self:RemoveAttachment(k, client)
	end

	self:OnUnequipped()
end

function ITEM:CanTransfer(oldInventory, newInventory)
	if (newInventory and self:GetData("equip")) then
		return false
	end

	return true
end

function ITEM:OnRemoved()
	if (self.invID != 0 and self:GetData("equip")) then
		self.player = self:GetOwner()
			self:RemoveOutfit(self.player)
		self.player = nil
	end
end

function ITEM:OnEquipped()
end

function ITEM:OnUnequipped()
end

function ITEM:OnRegistered()
	self.functions.drop = {
		icon = CLIENT and "icon16/world.png",

		OnRun = SERVER and function(item)
			local client = item.player
			local bSuccess = false
			local error_string

			if item.equip_slot_id ~= nil then
				bSuccess = ix.equipment.DropItem( item, client )
			else
				bSuccess, error_string = item:Transfer(nil, nil, nil, client)

				if (!bSuccess and isstring(error_string)) then
					client:NotifyLocalized(error_string)
					return false
				end
			end

			if bSuccess then
				client:EmitSound("npc/zombie/foot_slide" .. math.random(1, 3) .. ".wav", 75, math.random(90, 120), 1)
			end

			return false
		end,

		OnCanRun = function(item)
			return !IsValid(item.entity) and !item.noDrop
		end
	}
end

function ITEM:CanEquipOutfit()
	if (self:GetData("Durability", 100) < 0) then
		return false
	else
		return true
	end
end
