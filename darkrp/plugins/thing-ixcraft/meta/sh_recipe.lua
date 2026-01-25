
local PLUGIN = PLUGIN or ix.plugin.Get("thing-ixcraft")
PLUGIN.meta = PLUGIN.meta or {}
PLUGIN.craftEntities = {
	["ix_station"] = true,
	["ix_campfire"] = true,
	["ix_campfire_start"] = true,
	["ix_furniture"] = true,
	["ix_rustbench"] = true
}

local RECIPE = PLUGIN.meta.recipe or {}
RECIPE.__index = RECIPE
RECIPE.name = "undefined"
RECIPE.description = ""
RECIPE.uniqueID = "undefined"
RECIPE.category = "Crafting"

function RECIPE:GetName()
	return self.name
end

function RECIPE:GetDescription()
	local description = "Undefined description"

	if not self.description or self.description == "" then
		for k, v in pairs(self.results) do
			if ix.item.Get(k) then
				description = ix.item.Get(k):GetDescription()
				break
			end
		end
	else
		description = self.description
	end

	return description
end

function RECIPE:GetSkin()
	return self.skin
end

function RECIPE:GetModel()
	return self.model
end

function RECIPE:PreHook(name, func)
	if (!self.preHooks) then
		self.preHooks = {}
	end

	self.preHooks[name] = func
end

function RECIPE:PostHook(name, func)
	if (!self.postHooks) then
		self.postHooks = {}
	end

	self.postHooks[name] = func
end

function RECIPE:OnCanSee(client)
	local character = client:GetCharacter()

	if (!character) then
		return false
	end

	if (self.preHooks and self.preHooks["OnCanSee"]) then
		local a, b, c, d, e, f = self.preHooks["OnCanSee"](self, client)

		if (a != nil) then
			return a, b, c, d, e, f
		end
	end

	if (self.flag and !character:HasFlags(self.flag)) then
		return false
	end

	if (self.postHooks and self.postHooks["OnCanSee"]) then
		local a, b, c, d, e, f = self.postHooks["OnCanSee"](self, client)

		if (a != nil) then
			return a, b, c, d, e, f
		end
	end

	if (CLIENT and IsValid(ix.gui.crafting) and self.workbench) then
		local canSee, whyCant = PLUGIN.craft.IsWorkbenchValid(client, self)

		if not canSee then
			return false, whyCant
		end
	end

	return true
end

-- TODO:
-- 1. make workbench distance check on every queue action
-- 2. make rooms furniture checks as workbenches

function RECIPE:OnCanCraft(client)
	local character = client:GetCharacter()

	if (!character) then
		return false
	end

	if (self.preHooks and self.preHooks["OnCanCraft"]) then
		local a, b, c, d, e, f = self.preHooks["OnCanCraft"](self, client)

		if (a != nil) then
			return a, b, c, d, e, f
		end
	end

	local inventory = character:GetInventory()
	local bHasItems, bHasTools
	local missing = ""


	
	if self.blueprint then
		local RustBenchData = {}

		local workbenchEntity, whyCant = PLUGIN.craft.IsWorkbenchValid(client, self)
		if not workbenchEntity then return false, "Неизвестный верстак, предмет требует чертёж!" end

		if workbenchEntity and IsValid(workbenchEntity) then
			RustBenchData = workbenchEntity.data
		else
			return false, "Неизвестный верстак!"
		end

		for branchIndex, branchesData in pairs(ix.rustbench.branches) do
			for blueprintIndex, branchData in pairs(branchesData.child) do
				for index, itemData in pairs(branchData.child) do
					local currentLevel = RustBenchData[branchIndex] and RustBenchData[branchIndex][blueprintIndex] and RustBenchData[branchIndex][blueprintIndex].level or 0
					if self.uniqueID == "rbench_" .. itemData.uniqueID and index > currentLevel then
						return false, "Для создания этого предмета тебе нужно изучить " .. index .. " чертёж ветки " .. branchesData.name .. " в категории " .. branchData.branchName
					end
				end
			end
		end
	end

	if (self.flag and !character:HasFlags(self.flag)) then
		return false, "У тебя отсутствует флаг", self.flag
	end

	for uniqueID, amount in pairs(self.requirements or {}) do
		if (inventory:GetItemCount(uniqueID) < amount) then
			local itemTable = ix.item.Get(uniqueID)
			bHasItems = false

			missing = missing..(itemTable and itemTable.name or uniqueID)..", "
		end
	end

	if (missing != "") then
		missing = missing:sub(1, -3)
	end

	if (bHasItems == false) then
		return false, "У тебя не хватает следующих ингридиентов для крафта этого предмета", missing
	end

	for _, uniqueID in pairs(self.tools or {}) do
		if (!inventory:HasItem(uniqueID)) then
			local itemTable = ix.item.Get(uniqueID)
			bHasTools = false

			missing = itemTable and itemTable.name or uniqueID

			break
		end
	end

	if (bHasTools == false) then
		return false, "@CraftMissingTool", missing
	end

	if (self.workbench) then
		local canCraft, whyCant = PLUGIN.craft.IsWorkbenchValid(client, self)
	
		if not canCraft then
			return false, whyCant
		end
	end

	if (self.postHooks and self.postHooks["OnCanCraft"]) then
		local a, b, c, d, e, f = self.postHooks["OnCanCraft"](self, client)

		if (a != nil) then
			return a, b, c, d, e, f
		end
	end

	if self.skill then
		for k, v in pairs(self.skill) do
			if character:GetAttribute(k, 0) < v then
				local attribName = ix.attributes.list[k] and ix.attributes.list[k].name or k
				return false, "Недостаточно навыка '" .. attribName .. "' для крафта этого предмета (" .. character:GetAttribute(k, 0) .. " из " .. v .. ")"
			end
		end
	end

	return true
end

function RECIPE:GetCraftTime(client)
	local time = self.time

	return time
end

if (SERVER) then
	function RECIPE:OnCraft(client)
		local bCanCraft, failString, c, d, e, f = self:OnCanCraft(client)

		if (bCanCraft == false) then
			return false, failString, c, d, e, f
		end

		if (self.preHooks and self.preHooks["OnCraft"]) then
			local a, b, c, d, e, f = self.preHooks["OnCraft"](self, client)

			if (a != nil) then
				return a, b, c, d, e, f
			end
		end

		local character = client:GetCharacter()
		local inventory = character:GetInventory()

		if (self.requirements) then
			local removedItems = {}

			for _, itemTable in pairs(inventory:GetItems()) do
				local uniqueID = itemTable.uniqueID

				if (self.requirements[uniqueID]) then
					local amountRemoved = removedItems[uniqueID] or 0
					local amount = self.requirements[uniqueID]

					if (amountRemoved < amount) then
						itemTable:Remove()

						removedItems[uniqueID] = amountRemoved + 1
					end
				end
			end
		end

		client:EmitSound("weapons/ammo/ammo_" .. math.random(1, 5) .. ".mp3", 60, math.random(75, 200), 0.25)

		if self.blueprint then
			local workbench, whyCant = PLUGIN.craft.IsWorkbenchValid(client, self)
			if workbench and IsValid(workbench) and workbench:GetClass() == "ix_rustbench" then
				local RustBenchData = workbench.data or {}
				for branchIndex, branchesData in pairs(ix.rustbench.branches) do
					for blueprintIndex, branchData in pairs(branchesData.child) do
						for index, itemData in pairs(branchData.child) do
							RustBenchData[branchIndex] = RustBenchData[branchIndex] or {}
							RustBenchData[branchIndex][blueprintIndex] = RustBenchData[branchIndex][blueprintIndex] or {}
							local currentLevel = RustBenchData[branchIndex][blueprintIndex].level or 0
							if self.uniqueID == "rbench_" .. itemData.uniqueID then
								local nowComponents = RustBenchData[branchIndex][blueprintIndex].components or 1
								local level = RustBenchData[branchIndex][blueprintIndex].level
								local maxComponents = ix.rustbench.branches[branchIndex].child[blueprintIndex].child[level].components
								local componentsCraft = self.componentsCraft or 0
								RustBenchData[branchIndex][blueprintIndex].components = math.floor(nowComponents - componentsCraft)

								if RustBenchData[branchIndex][blueprintIndex].components <= 0 then
									RustBenchData[branchIndex][blueprintIndex].level = math.max(0, RustBenchData[branchIndex][blueprintIndex].level - 1)
									local level = RustBenchData[branchIndex][blueprintIndex].level
									local newLevel = ix.rustbench.branches[branchIndex].child[blueprintIndex].child[level]
									if newLevel and newLevel ~= 0 then
										local maxComponents = newLevel.components
										if maxComponents then
											RustBenchData[branchIndex][blueprintIndex].components = maxComponents
										end
									end
								end

								workbench.data = RustBenchData
							end
						end
					end
				end
			end
		end

		return true, "Крафт начался, ты сможешь забрать предмет после его завершения", self.GetName and self:GetName() or self.name
	end

	function RECIPE:OnReturnQueue(client)
		local character = client:GetCharacter()
		local inventory = character:GetInventory()

		if (self.requirements) then
			local removedItems = {}

			for uniqueID, count in pairs(self.requirements) do
				for i = 1, count do
					if (!inventory:Add(uniqueID)) then
						ix.item.Spawn(uniqueID, client)
					end
				end
			end
		end

		client:EmitSound("weapons/ammo/ammo_" .. math.random(1, 5) .. ".mp3", 60, math.random(75, 200), 0.25)

		-- if self.blueprint then
		-- 	local workbench, whyCant = PLUGIN.craft.IsWorkbenchValid(client, self)
		-- 	if workbench and IsValid(workbench) and workbench:GetClass() == "ix_rustbench" then
		-- 		local RustBenchData = workbench.data or {}
		-- 		for branchIndex, branchesData in pairs(ix.rustbench.branches) do
		-- 			for blueprintIndex, branchData in pairs(branchesData.child) do
		-- 				for index, itemData in pairs(branchData.child) do
		-- 					RustBenchData[branchIndex] = RustBenchData[branchIndex] or {}
		-- 					RustBenchData[branchIndex][blueprintIndex] = RustBenchData[branchIndex][blueprintIndex] or {}
		-- 					local currentLevel = RustBenchData[branchIndex][blueprintIndex].level or 0
		-- 					if self.uniqueID == "rbench_" .. itemData.uniqueID and RustBenchData[branchIndex][blueprintIndex] and RustBenchData[branchIndex][blueprintIndex].level and RustBenchData[branchIndex][blueprintIndex].level ~= 0 then
		-- 						local nowComponents = RustBenchData[branchIndex][blueprintIndex].components or 1
		-- 						local level = RustBenchData[branchIndex][blueprintIndex].level or 1
		-- 						local maxComponents = ix.rustbench.branches[branchIndex].child[blueprintIndex].child[level].components
		-- 						RustBenchData[branchIndex][blueprintIndex].components = maxComponents, nowComponents + (math.Round(maxComponents / 3 + 1))

		-- 						-- if RustBenchData[branchIndex][blueprintIndex].components >= maxComponents then
		-- 						-- 	RustBenchData[branchIndex][blueprintIndex].level = math.min(#ix.rustbench.branches[branchIndex].child[blueprintIndex].child, level + 1)
		-- 						-- 	local level = RustBenchData[branchIndex][blueprintIndex].level or 1
		-- 						-- 	local maxComponents = ix.rustbench.branches[branchIndex].child[blueprintIndex].child[level].components
		-- 						-- 	RustBenchData[branchIndex][blueprintIndex].components = maxComponents
		-- 						-- end

		-- 						if SERVER then
		-- 							workbench.data = RustBenchData
		-- 						end
		-- 					end
		-- 				end
		-- 			end
		-- 		end
		-- 	end
		-- end

		return true, "Ты завершил крафт досрочно, предметы возвращены в инвентарь", self.GetName and self:GetName() or self.name
	end

	function RECIPE:OnTakeQueue(client)
		local character = client:GetCharacter()
		local inventory = character:GetInventory()
		local returnString = ""
		local result = {}
		local boost = {}
		local amount = 1
		local itemData = {}

		for uniqueID, data in pairs(self.results or {}) do
			if (istable(data)) then
				amount = data.count

				for k2, v2 in pairs(data) do
					itemData[k2] = v2
				end
			else
				amount = data
			end

			for i = 1, amount do
				if not inventory:Add(uniqueID, 1, itemData) then
					ix.item.Spawn(uniqueID, client)
				end
			end

			result[ix.item.Get(uniqueID).name] = amount

			-- ix.log.Add(client, "itemCrafted", uniqueID, amount)
		end

		if self.boost then
			for k, v in pairs(self.boost) do
				character:UpdateAttrib(k, v)

				boost[ix.attributes.list[k].name] = v
			end
		end

		if (self.postHooks and self.postHooks["OnCraft"]) then
			local a, b, c, d, e, f = self.postHooks["OnCraft"](self, client)

			if (a != nil) then
				return a, b, c, d, e, f
			end
		end

		local resultStr = "Полученные предметы: "
		for k, v in pairs(result) do
			resultStr = resultStr .. k .. " +" .. v .. ", "
		end

		if (resultStr != "") then
			resultStr = resultStr:sub(1, -3)
		end

		local boostStr = "Прокачанные навыки: "
		for k, v in pairs(boost) do
			boostStr = boostStr .. k .. " +" .. v .. ", "
		end

		if (boostStr != "") then
			boostStr = boostStr:sub(1, -3)
		else
			boostStr = "Нет прокачанных навыков"
		end

		client:EmitSound("weapons/ammo/ammo_" .. math.random(1, 5) .. ".mp3", 60, math.random(75, 200), 0.25)

		return true, resultStr .. "\n" .. boostStr .. returnString, self.GetName and self:GetName() or self.name
	end

	function RECIPE:OnCraftHandmade(client)
		local bCanCraft, failString, c, d, e, f = self:OnCanCraft(client)
		local returnString = ""
		local result = {}
		local boost = {}

		if (bCanCraft == false) then
			return false, failString, c, d, e, f
		end

		if (self.preHooks and self.preHooks["OnCraft"]) then
			local a, b, c, d, e, f = self.preHooks["OnCraft"](self, client)

			if (a != nil) then
				return a, b, c, d, e, f
			end
		end

		local character = client:GetCharacter()
		local inventory = character:GetInventory()

		if (self.requirements) then
			local removedItems = {}

			for _, itemTable in pairs(inventory:GetItems()) do
				local uniqueID = itemTable.uniqueID

				if (self.requirements[uniqueID]) then
					local amountRemoved = removedItems[uniqueID] or 0
					local amount = self.requirements[uniqueID]

					if (amountRemoved < amount) then
						itemTable:Remove()

						removedItems[uniqueID] = amountRemoved + 1
					end
				end
			end
		end

		for uniqueID, amount in pairs(self.results or {}) do
			if (istable(amount)) then
				if (amount["min"] and amount["max"]) then
					amount = math.random(amount["min"], amount["max"])
				else
					amount = amount[math.random(1, #amount)]
				end
			end

			for i = 1, amount do
				if not inventory:Add(uniqueID) then
					ix.item.Spawn(uniqueID, client)
				end
			end

			result[ix.item.Get(uniqueID).name] = amount

			-- ix.log.Add(client, "itemCrafted", uniqueID, amount)
		end

		if self.boost then
			for k, v in pairs(self.boost) do
				character:UpdateAttrib(k, v)

				boost[ix.attributes.list[k].name] = v
			end
		end

		if (self.postHooks and self.postHooks["OnCraft"]) then
			local a, b, c, d, e, f = self.postHooks["OnCraft"](self, client)

			if (a != nil) then
				return a, b, c, d, e, f
			end
		end

		client:EmitSound("weapons/ammo/ammo_" .. math.random(1, 5) .. ".mp3", 60, math.random(75, 200), 0.25)

		local resultStr = "Полученные предметы: "
		for k, v in pairs(result) do
			resultStr = resultStr .. k .. " +" .. v .. ", "
		end

		if (resultStr != "") then
			resultStr = resultStr:sub(1, -3)
		end

		local boostStr = "Прокачанные навыки: "
		for k, v in pairs(boost) do
			boostStr = boostStr .. k .. " +" .. v .. ", "
		end

		if (boostStr != "") then
			boostStr = boostStr:sub(1, -3)
		else
			boostStr = "Нет прокачанных навыков"
		end

		return true, resultStr .. "\n" .. boostStr .. returnString, self.GetName and self:GetName() or self.name
	end
end

PLUGIN.meta.recipe = RECIPE
