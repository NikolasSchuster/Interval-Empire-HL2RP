local PLUGIN = PLUGIN

-- Функция для определения класса защиты на основе отдельного значения защиты
local function GetSingleArmorClass(value)
	if value == 1 then
		return "Нет защиты"
	elseif value >= 0.90 and value < 0.99 then
		return "Кустарная защита"
	elseif value >= 0.80 and value < 0.90 then
		return "Изношенная защита"
	elseif value >= 0.70 and value < 0.80 then
		return "Облегченная защита"
	elseif value >= 0.60 and value < 0.70 then
		return "Базовая защита"
	elseif value >= 0.50 and value < 0.60 then
		return "Усиленная защита"
	elseif value >= 0.40 and value < 0.50 then
		return "Стальная защита"
	elseif value >= 0.30 and value < 0.40 then
		return "Титановая защита"
	elseif value >= 0.20 and value < 0.30 then
		return "Непробиваемая защита"
	elseif value >= 0.10 and value < 0.20 then
		return "Неуязвимая защита"
	elseif value >= 0.00 and value < 0.10 then
		return "Сам боженька защитит"
	else
		return "Неизвестный класс"
	end
end

-- Функция для определения класса защиты на основе среднего значения защиты
local function GetArmorClass(damageValues)
	if not damageValues or #damageValues < 5 then
		return "Неизвестный класс"
	end
	
	-- Вычисляем среднее значение защиты (чем меньше значение, тем лучше защита)
	local totalProtection = 0
	for i = 1, 5 do
		totalProtection = totalProtection + damageValues[i]
	end
	local avgProtection = totalProtection / 5
	
	-- Определяем класс защиты на основе среднего значения
	if avgProtection >= 0.90 and avgProtection <= 0.99 then
		return "I-Класс Защиты"
	elseif avgProtection >= 0.80 and avgProtection < 0.90 then
		return "II-Класс Защиты"
	elseif avgProtection >= 0.70 and avgProtection < 0.80 then
		return "III-Класс Защиты"
	elseif avgProtection >= 0.60 and avgProtection < 0.70 then
		return "IV-Класс Защиты"
	elseif avgProtection >= 0.50 and avgProtection < 0.60 then
		return "V-Класс Защиты"
	elseif avgProtection >= 0.40 and avgProtection < 0.50 then
		return "VI-Класс Защиты"
	elseif avgProtection >= 0.30 and avgProtection < 0.40 then
		return "VII-Класс Защиты"
	elseif avgProtection >= 0.20 and avgProtection < 0.30 then
		return "VIII-Класс Защиты"
	elseif avgProtection >= 0.10 and avgProtection < 0.20 then
		return "IX-Класс Защиты"
	elseif avgProtection >= 0.00 and avgProtection < 0.09 then
		return "X-Класс Защиты"
	else
		return "Неизвестный класс"
	end
end

function PLUGIN:PopulateItemTooltip( tooltip, item )
	if (item.resp) then
		local row = tooltip:AddRowAfter( "description", "filter" )
		local filter = item:GetData("filter") and math.floor(item:GetData("filter")) or 0
		local filterMinutes = item:GetData("filter") and math.floor(item:GetData("filter") / 60) or 0
		
		if (item:GetData("filter") and item:GetData("filter") > 0) then
			row:SetText(("Таймер фильтра: %s:%s"):format(filterMinutes < 10 and 0 .. filterMinutes or filterMinutes, filter % 60 < 10 and 0 .. filter % 60 or filter % 60))
			row:SetBackgroundColor( derma.GetColor( "Success", tooltip ) )
			row:SizeToContents()
		else
			row:SetText("Фильтр не установлен")
			row:SetBackgroundColor( derma.GetColor( "Error", tooltip ) )
			row:SizeToContents()
		end

		if (item.resistance and item.damage) then
			local information = tooltip:AddRowAfter( "description", "information" )
			local dur = math.floor(item:GetData("Durability", 100)) or 0
			information:SetText(dur > 0 and ("Прочность: %s из 100"):format(math.Round(dur)) or "Защита отсутствует, нужна починка")
			information:SetBackgroundColor(derma.GetColor(dur > 0 and "Success" or "Error", tooltip ))
			information:SizeToContents()

			local durability = tooltip:AddRowAfter( "durability", "information" )
			local tbl = {}
			tbl["Bullet"] = item.damage[1]
			tbl["Radiation"] = item.damage[2]
			tbl["Fire"] = item.damage[3]
			tbl["Monster"] = item.damage[4]
			tbl["Explosive"] = item.damage[5]

			for k, v in pairs(tbl) do
				tbl[k] = GetSingleArmorClass(v)
			end

			durability:SetText(("Пулестойкость: %s\nРадиация: %s\nОгонь: %s\nРазрыв: %s\nВзрыв: %s"):format(tbl["Bullet"], tbl["Radiation"], tbl["Fire"], tbl["Monster"], tbl["Explosive"]))
			durability:SetBackgroundColor( derma.GetColor( "Info", tooltip ) )
			durability:SizeToContents()

			local armorClassRow = tooltip:AddRowAfter("armorclass", "information")
			local armorClass = GetArmorClass(item.damage)
			armorClassRow:SetBackgroundColor(derma.GetColor("Info", tooltip))
			armorClassRow:SetText(("Класс защиты: %s"):format(armorClass))
			armorClassRow:SizeToContents()
		end
	elseif (item.resistance and item.damage) then
		local information = tooltip:AddRowAfter( "description", "information" )
		local dur = math.floor(item:GetData("Durability", 100)) or 0
		information:SetText(dur > 0 and ("Прочность: %s из 100"):format(math.Round(dur)) or "Защита отсутствует, нужна починка")
		information:SetBackgroundColor(derma.GetColor(dur > 0 and "Success" or "Error", tooltip ))
		information:SizeToContents()

		local durability = tooltip:AddRowAfter( "durability", "information" )
		local tbl = {}
		tbl["Bullet"] = item.damage[1]
		tbl["Radiation"] = item.damage[2]
		tbl["Fire"] = item.damage[3]
		tbl["Monster"] = item.damage[4]
		tbl["Explosive"] = item.damage[5]

		for k, v in pairs(tbl) do
			tbl[k] = GetSingleArmorClass(v)
		end

		durability:SetText(("Пулестойкость: %s\nРадиация: %s\nОгонь: %s\nРазрыв: %s\nВзрыв: %s"):format(tbl["Bullet"], tbl["Radiation"], tbl["Fire"], tbl["Monster"], tbl["Explosive"]))
		durability:SetBackgroundColor( derma.GetColor( "Info", tooltip ) )
		durability:SizeToContents()

		local armorClassRow = tooltip:AddRowAfter("armorclass", "information")
		local armorClass = GetArmorClass(item.damage)
		armorClassRow:SetBackgroundColor(derma.GetColor("Info", tooltip))
		armorClassRow:SetText(("Класс защиты: %s"):format(armorClass))
		armorClassRow:SizeToContents()
	end

	if not item.replacements then return end
	if istable(item.replacements) then return end
	if item.invID then return end
	if item.entity then return end

	local modelRow = tooltip:AddRowAfter("information", "modelitem")
	modelRow:SetTall(275)
	modelRow:SetText("")
	modelRow:SetBackgroundColor(derma.GetColor("Info", tooltip))
	local model = modelRow:Add("ixModelPanel")
	model:Dock(FILL)
	model:SetModel(item.replacements)
	model:SetFOV(20)
	model:SetLookAt(item.isFemale and Vector(0, 0, 59) or Vector(0, 0, 64))
	model.Entity:SetSkin(item.newSkin or 0)
	model.PaintModel = model.Paint
	model.Think = function()
		if tooltip.bClosing then
			modelRow:SetAlpha(tooltip:GetAlpha())
			model:Remove()
			return
		end

		modelRow:SetAlpha(tooltip:GetAlpha())
	end
end

local lastTexture = nil
local mat_Overlay = nil

local fraction = 0
local fractionMax = 1

hook.Add("RenderScreenspaceEffects", "ladslfldsafl", function()
    local frametime = RealFrameTime()
    local visor = LocalPlayer():GetLocalVar("visor_closed", nil)
    if not visor and fraction >= 0.99 then return end

    if not visor then
        fraction = Lerp(frametime * 9, fraction, fractionMax)
    else
        fraction = Lerp(frametime * 9, fraction, 0)
    end

    local w, h = ScrW(), ScrH()
    local texture = "OIIJIOT/protectivedmxmd"
    local refractamount = -0.5

	local client = LocalPlayer()
    
	if ( texture ~= lastTexture or mat_Overlay == nil ) then
		mat_Overlay = Material( texture )
		lastTexture = texture
	end

	if ( mat_Overlay == nil || mat_Overlay:IsError() ) then return end

	render.UpdateScreenEffectTexture()

	mat_Overlay:SetFloat( "$envmap", 0 )
	mat_Overlay:SetFloat( "$envmaptint", 0 )
	mat_Overlay:SetFloat( "$refractamount", refractamount )
	mat_Overlay:SetInt( "$ignorez", 1 )
	mat_Overlay:SetInt( "$alpha",  1 )

	render.SetMaterial( mat_Overlay )
	render.DrawScreenQuadEx(0, -(h * fraction), w, h)
end)