local playerMeta = FindMetaTable("Player")

function playerMeta:RunAimTrace(distance)
    local data = {}
        data.start = self:GetShootPos()
        data.endpos = data.start + self:GetAimVector() * distance
        data.filter = self
    local trace = util.TraceLine(data)

    return trace
end

local PLUGIN = PLUGIN or ix.plugin.Get("thing-ixcraft")

function PLUGIN:BuildCraftingMenu()
	if (table.IsEmpty(self.craft.GetCategories(LocalPlayer()))) then
		return false
	end
end

function PLUGIN:PopulateRecipeTooltip(tooltip, recipe)
	local canCraft, failString, c, d, e, f = recipe:OnCanCraft(LocalPlayer())

	local name = tooltip:AddRow("name")
	name:SetImportant()
	name:SetText((recipe.GetName and recipe:GetName() or L(recipe.name)))
	name:SetMaxWidth(math.max(name:GetMaxWidth(), ScrW() * 0.5))
	name:SizeToContents()

	if (!canCraft) then
		if (failString:sub(1, 1) == "@") then
			failString = L(failString:sub(2), c, d, e, f)
		end

		if c then
			failString = failString .. ": " .. c
		end

		local errorRow = tooltip:AddRow("errorRow")
		errorRow:SetText(L(failString))
		errorRow:SetBackgroundColor(Color(255,24,0))
		errorRow:SizeToContents()
	end

	local descriptionText = recipe.GetDescription and recipe:GetDescription() or L(recipe.description)
	descriptionText = descriptionText .. "Время крафта: " .. tostring(recipe:GetCraftTime(LocalPlayer())) .. " сек."

	local description = tooltip:AddRow("description")
	description:SetText(recipe.GetDescription and recipe:GetDescription() or L(recipe.description))
	description:SizeToContents()

	if (recipe.tools) then
		local tools = tooltip:AddRow("tools")
		tools:SetText(L("CraftTools"))
		tools:SetBackgroundColor(Color(150,150,25))
		tools:SizeToContents()

		local toolString = ""

		for _, v in pairs(recipe.tools) do
			local itemTable = ix.item.Get(v)
			local itemName = v

			if (itemTable) then
			    itemName = itemTable.name
			end

			toolString = toolString..itemName..", "
		end

		if (toolString != "") then
			local tools = tooltip:AddRow("toolList")
			tools:SetText("- "..string.sub(toolString, 0, #toolString-2))
			tools:SizeToContents()
		end
	end

	local requirements = tooltip:AddRow("requirements")
	requirements:SetText(L("CraftRequirements"))
	requirements:SetBackgroundColor(Color(25,150,150))
	requirements:SizeToContents()

	local requirementString = ""

	for k, v in pairs(recipe.requirements) do
		local itemTable = ix.item.Get(k)
		local itemName = k

		if (itemTable) then
		    itemName = itemTable.name
		end

		requirementString = requirementString..v.."x "..itemName..", "
	end

	if (requirementString != "") then
		local requirement = tooltip:AddRow("ingredientList")
		requirement:SetText("- "..string.sub(requirementString, 0, #requirementString-2))
		requirement:SizeToContents()
	end

	if recipe.boost then
		local boost = tooltip:AddRow("boost")
		boost:SetText("УЛУЧШЕНИЕ НАВЫКОВ")
		boost:SetBackgroundColor(Color(81,150,25))
		boost:SizeToContents()

		local boostString = ""

		for k, v in pairs(recipe.boost) do
			local attributeTable = ix.attributes.list[k]

			if (attributeTable) then
				attributeName = attributeTable.name or "Unknown Attribute"
			end

			boostString = boostString .. (attributeName or "Unknown Attribute")  .. " +" .. v .. " " .." \n"
		end

		if (boostString != "") then
			local boost = tooltip:AddRow("boostList")
			boost:SetText(string.sub(boostString, 0, #boostString-2))
			boost:SizeToContents()
		end
	end

	if recipe.skill then
		local skill = tooltip:AddRow("skill")
		skill:SetText("НЕОБХОДИМЫЕ НАВЫКИ")
		skill:SetBackgroundColor(Color(25,100,150))
		skill:SizeToContents()

		local skillString = ""

		for k, v in pairs(recipe.skill) do
			local attributeTable = ix.attributes.list[k]

			if (attributeTable) then
				attributeName = attributeTable.name or "Unknown Attribute"
			end

			skillString = skillString .. (attributeName or "Unknown Attribute")  .. ": " .. v .. " " .." \n"
		end

		if (skillString != "") then
			local skill = tooltip:AddRow("skillList")
			skill:SetText(string.sub(skillString, 0, #skillString-2))
			skill:SizeToContents()
		end
	end

	local result = tooltip:AddRow("result")
	result:SetText(L("CraftResults"))
	result:SetBackgroundColor(derma.GetColor("Warning", tooltip))
	result:SizeToContents()

	local resultString = ""

	for k, v in pairs(recipe.results) do
		local itemTable = table.Copy(ix.item.Get(k))
		local itemName = k
		local amount = v

		if (istable(v)) then
			amount = v.count

			for k2, v2 in pairs(v) do
				itemTable[k2] = v2
			end
		end

		if (itemTable) then
		    itemName = itemTable.name
		end
		
		resultString = resultString..amount.."x "..itemName..", "
	end

	if (resultString != "") then
		local result = tooltip:AddRow("resultList")
		result:SetText("- "..string.sub(resultString, 0, #resultString-2))
		result:SizeToContents()
	end

	if (recipe.PopulateTooltip) then
		recipe:PopulateTooltip(tooltip)
	end
end

function PLUGIN:PopulateStationTooltip(tooltip, station)
	local name = tooltip:AddRow("name")
	name:SetImportant()
	name:SetText(station.GetName and station:GetName() or L(station.name))
	name:SetMaxWidth(math.max(name:GetMaxWidth(), ScrW() * 0.5))
	name:SizeToContents()

	local description = tooltip:AddRow("description")
	description:SetText(station.GetDescription and station:GetDescription() or L(station.description))
	description:SizeToContents()

	if (station.PopulateTooltip) then
		station:PopulateTooltip(tooltip)
	end
end

netstream.Hook("ixCraft.OnCraftError", function(index, message, success)
	local craftPanel = ix.gui.crafting

	if (IsValid(craftPanel)) then
		if not success then
			craftPanel:ShowNotice(3, message)
		else
			craftPanel:ShowNotice(1, message)
		end

		if index then
			local workbench = craftPanel.entity
			local timerName = "ixCrafting" .. workbench:EntIndex() .. index
			local curCount = workbench.queue[index] and workbench.queue[index].count or 0
			local recipeTable = PLUGIN.craft.recipes[index]

			if not success then
				if timer.Exists(timerName) then
					if curCount == 1 then
						if workbench.queue[index] then
							workbench.queue[index] = nil
						end
						
						timer.Remove(timerName)
					else
						workbench.queue[index] = {
							count = curCount - 1,
							complete = false
						}

						timer.Adjust(timerName, craftPanel.lastTimerExistsTime or (recipeTable.time * (curCount - 1)), 1, function()
							if workbench.queue and not table.IsEmpty(workbench.queue) and workbench.queue[index] and workbench.queue[index].count then
								workbench.queue[index].completed = true
							end
						end)
					end
				end
			end
		end
	end
end)

netstream.Hook("ixCraft.OpenMenu", function(rustBenchData, workbench, queue, timers)
	if not IsValid(workbench) then return end -- valid checks add

	workbench.data = rustBenchData or {}

	local frame = vgui.Create("DFrame")
	frame:SetSize(ScrW() * 0.9, ScrH() * 0.9)
	frame:SetTitle("Меню крафта")
	frame:MakePopup()
	frame:Center()

	local craft = frame:Add("ixCrafting")
	craft.entity = workbench
	craft:Refresh()

	workbench.queue = queue or {}

	if timers and istable(timers) and not table.IsEmpty(timers) then
		for k, v in pairs(timers) do
			timer.Create(k, v, 1, function()
			end)
		end
	end

	for k, recipe in pairs(workbench.queue) do
		local recipeTable = PLUGIN.craft.recipes[k]
		if recipeTable and IsValid(workbench) and not table.IsEmpty(workbench.queue) and workbench.queue[k] then
			local addedRecipe = craft:AddRecipeToQueue(recipeTable)
			
			if addedRecipe then
				addedRecipe.index = k
			end
		end
	end
end)