ITEM.base = "base_equippable"
ITEM.name = "Armor"
ITEM.description = "Armor base"
ITEM.category = "Armor"
ITEM.model = "models/props_junk/watermelon01.mdl"

ITEM.EQsound = "eftsounds/gear_armor_use.wav"
ITEM.DEQsound = "eftsounds/gear_helmet_drop.wav"
ITEM.Armor = nil
--ITEM.EQtime = 5
ITEM.Health = nil
ITEM.damage = {1, 1, 1, 1, 1, 1, 1, 1}
ITEM.Warm = 100
ITEM.WarmTable = {
    {.3, "Плохое утепление"},
    {.6, "Среднее утепление"}
}

ITEM.quality = "common"
ITEM.qualitycolor = {
	["common"] = Color(75, 119, 190),
	["uncommon"] = Color(75, 75, 255),
	["rare"] = Color(204, 75, 255),
	["legendary"] = Color(255, 0, 0),
	["ultralegendary"] = Color(255, 255, 0),
}

ITEM.equip_slot = "armor"

ITEM.DamageName = {
	[1] = "Пулестойкость",
	[2] = "Защита от порезов",
	[3] = "Электрозащита",
	[4] = "Термозащита",
	[5] = "Радиозащита",
	[6] = "Химзащита",
	[7] = "Взрывчатка",
	[8] = "Защита от падения"
}

ITEM.HitgroupName = {
	[HITGROUP_HEAD] = "Защищает голову",
	[HITGROUP_CHEST] = "Защищает грудь",
	[HITGROUP_STOMACH] = "Защищает живот",
	[HITGROUP_LEFTARM] = "Защищает левую руку",
	[HITGROUP_RIGHTARM] = "Защищает правую руку",
	[HITGROUP_LEFTLEG] = "Защищает левую ногу",
	[HITGROUP_RIGHTLEG] = "Защищает правую ногу",
}
ITEM.HitGroupScaleDmg = {
	[HITGROUP_HEAD] = false,
	[HITGROUP_CHEST] = false,
	[HITGROUP_STOMACH] = false,
	[HITGROUP_LEFTARM] = false,
	[HITGROUP_RIGHTARM] = false,
	[HITGROUP_LEFTLEG] = false,
	[HITGROUP_RIGHTLEG] = false,
}

ITEM.Strengthneed = 0

-- ITEM.SGarmor = 0
-- ITEM.SGarmband = 0
-- ITEM.SGhelmet = 0
ITEM.skingroupar = 0
ITEM.skingrouphelmet = 0
ITEM.skinarmband = 0


------BM------
ITEM.outfitCategory = "hat"
ITEM.IsBodyMergeble = false
--------------

ITEM.IsMask = false
ITEM.MaterialOverlay = false

local function GetPercentage(var)
	return (1-var)*100
end

local function CheckClothWarm(tbl, chk)
    for k, v in ipairs(tbl) do
        local value = v[1]
        local data = v[2]

        if (chk / 100) <= value then
            return data
        end
    end

    return "Хорошее утепление"
end

if (CLIENT) then
	function ITEM:PaintOver(item, w, h)
		if item.equip_slot_id ~= nil then
			surface.SetDrawColor(110, 255, 110, 100)
			surface.DrawRect(w - 14, h - 14, 8, 8)
		end

		local strength = item:GetData("wearcondition")

		if strength then
			local col = math.Round(strength * 1.75)

			surface.SetDrawColor(175 - col, col, 0)
			draw.NoTexture()
			draw.Circle(w - 10, h - 24, 4, 64)
		else
			surface.SetDrawColor(Color(255,0,255))
			draw.NoTexture()
			draw.Circle(w - 10, h - 24, 4, 64)
		end
	end

	function ITEM:PopulateTooltip(tooltip)
		for k,v in pairs(self.qualitycolor) do
			if k == self.quality then
				local name = tooltip:GetRow("name")
				name:SetBackgroundColor(v)

				if (self.entity) then return end

				local str = "Необходимо силы: "..self.Strengthneed.."\n"
				local filtertime = ""
				local strneed = ""
				local stats = {}
				for i, v in ipairs(self.damage) do
					if v ~= 1 then
						table.insert(stats, " ".. self.DamageName[i] ..": ".. GetPercentage(v) .."%")
					end
				end

				local protection = ""
				if #stats ~= 0 then
					protection = "\n \nЗащита: \n".. table.concat(stats, "\n")
				end

				local protection_hitgroup = ""
				if self.HitGroupScaleDmg then
					local stats = {}

					for hitgroup, scale in pairs(self.HitGroupScaleDmg) do
						if scale then
							table.insert(stats, "-".. self.HitgroupName[hitgroup]) --..": ".. GetPercentage(scale) .."%")
						end
					end

					if #stats ~= 0 then
						protection_hitgroup = "\n".. table.concat(stats, "\n")
					end
				end

				if self.IsMask then
					filtertime = "Фильтр: "..string.FormattedTime(self:GetData("FilterTime", 600), "%02i:%02i").."\n"
				end

				local protections = tooltip:AddRowAfter("description", "protections")
				protections:SetText("★ | Характеристики\n"..str..filtertime..CheckClothWarm(self.WarmTable, self.Warm).."\n"..protection_hitgroup..protection)
				protections:SetBackgroundColor(Color(255, 140, 0))
				protections:SizeToContents()
			end
		end
	end
end

function ITEM:OnInstanced()
	self:SetData("wearcondition", 100)
	self:SetData("SG_Outfit", self.skingroupar.."_"..self.skinarmband.."_"..self.skingrouphelmet)

	if self.IsMask then
		self:SetData("FilterTime", 60)
	end
end

ITEM.functions.Filter = {
	name = "Надеть Фильтр",
	icon = "icon16/wrench.png",

	OnRun = function(item)
		local client = item.player 
		local char = client:GetCharacter()
		local inv = char:GetInventory()
		local filter = inv:HasItem("gasmaskfilter")
		client:EmitSound("gasmask/change_filter.wav", 40)

		if (filter) then
			item:SetData("FilterTime", 600)
			filter:Remove()
		else
			client:Notify("У вас нет фильтра!")
		end

		return false
	end,
	OnCanRun = function(item)
		local client = item.player
		local inv = client:GetCharacter():GetInventory():HasItem("gasmaskfilter")
		return (!IsValid(item.entity) and inv != false and item.IsMask)
	end
}

if (SERVER) then
	function ITEM:CanEquip(client, character)
		local str = character:GetAttribute("str", 0)

		if str >= self.Strengthneed then
			return true 
		end

		client:Notify("Вам не хватает '"..(self.Strengthneed - str).."' очков силы чтобы это надеть!")
		return false
	end

	function ITEM:Equip(client)
		local character = client:GetCharacter()
		local models = self.replacements

		if models then
			local oldModel = client:GetModel()

			if not character:GetData("oldModel") then
				character:SetData("oldModel", oldModel)
			end

			if isstring(models) then
				character:SetModel(models)
			elseif istable(models) then
				-- Проверяем, является ли это таблицей замен моделей {mdl1 = mdl2}
				local isModelReplacementTable = false
				for k, v in pairs(models) do
					if type(k) == "string" and type(v) == "string" then
						isModelReplacementTable = true
						break
					end
				end
				
				if isModelReplacementTable then
					-- Таблица замен моделей {mdl1 = mdl2}
					local currentModel = client:GetModel()
					for oldModel, newModel in pairs(models) do
						if currentModel == oldModel then
							character:SetModel(newModel)
							break
						end
					end
				elseif #models == 2 and isstring(models[1]) then
					local newModel = oldModel:gsub(models[1], models[2])
					character:SetModel(newModel)
				else
					for _, v in ipairs(models) do
						local newModel = oldModel:gsub(v[1], v[2])
						character:SetModel(newModel)
						break
					end
				end
			end

			if (self.newSkin) then
				character:SetData("oldSkin" .. self.outfitCategory, client:GetSkin())
				client:SetSkin(self.newSkin)
			end
		end

		if self.bodyGroups then
			local groups = character:GetData("modifiedBodyGroups")
			if not groups then groups = {} end

			for k, value in pairs(self.bodyGroups) do
				local index = client:FindBodygroupByName(k)

				if index > -1 then
					if not groups[index] then
						groups[index] = client:GetBodygroup(index)
					end

					client:SetBodygroup(index, value)
				end
			end

			character:SetData("modifiedBodyGroups", groups)
		end

		if self.EQsound then client:EmitSound(self.EQsound) end

		if not character:GetData("savedHealth") then character:SetData("savedHealth", client:Health()) end
		if not character:GetData("savedArmor") then character:SetData("savedArmor", client:Armor()) end

		if self.Health then client:SetMaxHealth(self.Health) end
		if self.Armor then client:SetMaxArmor(self.Armor) end

		if not character:GetData("armorGiven") then
			if self.Health then client:SetHealth(self.Health) end
			if self.Armor then client:SetArmor(self.Armor) end
			character:SetData("armorGiven", true) 
		end
	end

	function ITEM:Unequip(client)
		local character = client:GetCharacter()

		if self.bodyGroups then
			local groups = character:GetData("modifiedBodyGroups")

			if groups then
				for k, _ in pairs(self.bodyGroups) do
					local index = client:FindBodygroupByName(k)
					if index > -1 and groups[index] then
						client:SetBodygroup(index, groups[index])
						groups[index] = nil
					end
				end

				character:SetData("modifiedBodyGroups", groups)
			end
		end

		local oldModel = character:GetData("oldModel")
		if oldModel then
			character:SetModel(oldModel)
			character:SetData("oldModel", nil)
		end
	
		if self.DEQsound then client:EmitSound(self.DEQsound) end

		client:SetMaxHealth(100)
		client:SetMaxArmor(100)

		if client:Health() > 100 then client:SetHealth(100) end
		client:SetArmor(0)
	end

	function ITEM:OnLoadout()
		if not self.equip_slot_id then return end

		local client = self.player
		if not IsValid(client) then return end
		
		local character = client:GetCharacter()
		if not character then return end

		if self.replacements then
			if istable(self.replacements) then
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
							character:SetModel(newModel)
							break
						end
					end
				elseif #self.replacements == 2 and isstring(self.replacements[1]) then
					local newModel = client:GetModel():gsub(self.replacements[1], self.replacements[2])
					character:SetModel(newModel)
				else
					for _, v in ipairs(self.replacements) do
						local newModel = client:GetModel():gsub(v[1], v[2])
						character:SetModel(newModel)
					end
				end
			elseif isstring(self.replacements) then
				character:SetModel(self.replacements)
			end
		end

		if self.bodyGroups then
			for k, value in pairs(self.bodyGroups) do
				local index = client:FindBodygroupByName(k)
				if index > -1 then
					client:SetBodygroup(index, value)
				end
			end
		end
	end

	hook.Add("PlayerSpawn", "ResetArmorData", function(client)
		local character = client:GetCharacter()
		if character then
			character:SetData("armorGiven", false)
			character:SetData("savedHealth", nil)
			character:SetData("savedArmor", nil)
		end
	end)
end