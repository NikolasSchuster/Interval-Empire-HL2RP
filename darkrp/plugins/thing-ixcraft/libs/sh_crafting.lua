
local PLUGIN = PLUGIN or ix.plugin.Get("thing-ixcraft")

PLUGIN.craft = PLUGIN.craft or {}
PLUGIN.craft.recipes = PLUGIN.craft.recipes or {}
PLUGIN.craft.stations = PLUGIN.craft.stations or {}

function PLUGIN.craft.LoadFromDir(directory, pathType)
	for _, v in ipairs(file.Find(directory.."/sh_*.lua", "LUA")) do
		local niceName = v:sub(4, -5)

		if (pathType == "recipe") then
			RECIPE = setmetatable({
				uniqueID = niceName
			}, PLUGIN.meta.recipe)
				ix.util.Include(directory.."/"..v, "shared")

				PLUGIN.craft.recipes[niceName] = RECIPE
			RECIPE = nil
		end
	end
end

function PLUGIN.craft.Register(recipe, customName, force)
	local niceName = customName or "recipe_" .. table.Count(PLUGIN.craft.recipes) + 1
	if not force and PLUGIN.craft.recipes[niceName] then return end

	if force then
		PLUGIN.craft.recipes[niceName] = nil
	end

	local RECIPE = setmetatable({
		uniqueID = niceName
	}, PLUGIN.meta.recipe)

	for k, v in pairs(recipe) do
		RECIPE[k] = v
	end

	PLUGIN.craft.recipes[niceName] = RECIPE

	RECIPE = nil
end

function PLUGIN.craft.GetCategories(client)
	local categories = {}

	for k, v in pairs(PLUGIN.craft.recipes) do
		local category = v.category or "Crafting"

		if (v:OnCanSee(client)) then
			if (!categories[category]) then
				categories[category] = {}
			end

			table.insert(categories[category], k)
		end
	end

	return categories
end

function PLUGIN.craft.FindByName(recipe)
	recipe = recipe:lower()
	local uniqueID

	for k, v in pairs(PLUGIN.craft.recipes) do
		if (recipe:find(v.name:lower())) then
			uniqueID = k

			break
		end
	end

	return uniqueID
end

function PLUGIN.craft.IsWorkbenchValid(client, recipe)
	local trace = client:RunAimTrace(256)
	local workbench = trace.Entity

	if not recipe then
		return false, "Неизвестный рецепт!" -- if not valid recipe
	end

	if not recipe.workbench then
		return true -- if not have any workbnech in conf
	end

	-- if recipe.uniqueID:find("rbench") then
	-- 	return true -- ok. and?
	-- end

	if recipe and isstring(recipe) then
		if PLUGIN.craft.recipes[recipe] then
			recipe = PLUGIN.craft.recipes[recipe]
		else
			return false, "Неизвестный рецепт!" -- if not valid recipe
		end
	end
	
	if not IsValid(workbench) then
		return false, "Ты не смотришь на верстак" -- if not valid workbench entity
	end
	
	if not PLUGIN.craftEntities[workbench:GetClass()] then return end

	local item = workbench:GetNetVar("item", nil)

	if workbench.GetStationID and workbench:GetStationID() then
		item = workbench:GetStationID()
	end

	if item then
		local itemTable = ix.item.Get(item)
		if itemTable then
			if not recipe.workbench[itemTable.uniqueID] then
				return false, "Данный предмет нельзя скрафтить в этом верстаке" -- not allowed item UID
			end
		else
			return false, "Данный предмет нельзя скрафтить в этом верстаке" -- if not itemTable
		end
	else
		if not recipe.workbench[workbench:GetClass()] then
			return false, "Данный предмет нельзя скрафтить в этом верстаке" -- not allowed ent class
		end
	end

	return workbench
end

if (SERVER) then
	util.AddNetworkString("ixCraftRecipe")
	util.AddNetworkString("ixCraftRefresh")

	function PLUGIN.craft.CraftRecipe(client, uniqueID)
		local recipeTable = PLUGIN.craft.recipes[uniqueID]

		if (recipeTable) then
			local bCanCraft, failString, c, d, e, f = recipeTable:OnCanCraft(client)

			if (!bCanCraft) then
				if (failString) then
					if (failString:sub(1, 1) == "@") then
						failString = L(failString:sub(2), client, c, d, e, f)
					end
				end

				return false, failString
			end

			local success, craftString, c, d, e, f = recipeTable:OnCraft(client)

			if (craftString) then
				if (craftString:sub(1, 1) == "@") then
					craftString = L(craftString:sub(2), client, c, d, e, f)
				end
			end

			return success, craftString
		end
	end

	net.Receive("ixCraftRecipe", function(length, client)
		PLUGIN.craft.CraftRecipe(client, net.ReadString())

		timer.Simple(0.2, function()
			net.Start("ixCraftRefresh")
			net.Send(client)
		end)
	end)
end

do
	local COMMAND = {}
	COMMAND.arguments = ix.type.string
	COMMAND.description = "@cmdCraftRecipe"

	function COMMAND:OnRun(client, recipe)
		PLUGIN.craft.CraftRecipe(client, PLUGIN.craft.FindByName(recipe))
	end

	ix.command.Add("CraftRecipe", COMMAND)
end

hook.Add("DoPluginIncludes", "ixCrafting", function(path, pluginTable)
	if (!PLUGIN.paths) then
		PLUGIN.paths = {}
	end

	table.insert(PLUGIN.paths, path)
end)
