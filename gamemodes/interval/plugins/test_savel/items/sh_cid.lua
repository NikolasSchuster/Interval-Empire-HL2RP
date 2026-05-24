ITEM.name = "CID карта"
ITEM.model = Model("models/sky/cid.mdl")
ITEM.description = "Пластиковая карточка, что выполняет роль документа. На ней имеется символ Альянса, а так-же данные гражданина."
ITEM.category = "Технологии Альянса"
ITEM.NoRemove = true
ITEM.bDropOnDeath = false

function ITEM:GetDescription()
    return self.description
end

function ITEM:IsCWU()
    return self:GetData("cwu", false)
end

function ITEM:IsCombine()
    return self:GetData("cca", false)
end

-- Динамические модели
function ITEM:GetModel()
    if self:IsCWU() then
        return "models/sky/cwuid.mdl"
    elseif self:IsCombine() then
        return "models/dorado/tarjetazero.mdl"
    else
        return self.model
    end
end

function ITEM:PopulateTooltip(tooltip)
    -- Основная информация для гражданских 
    if not self:IsCWU() and not self:IsCombine() then
        local data = tooltip:AddRow("data")
        data:SetBackgroundColor(derma.GetColor("Info", tooltip))
        data:SetText("Гражданская идентификационная карта")
        data:SetFont("BudgetLabel")
        data:SetExpensiveShadow(0.5)
        data:SizeToContents()

        local status, color = hook.Run("GetCitizenStatus", self:GetData("loyalty", 0), self:GetData("violations", 0))
        
        local info = tooltip:AddRow("info")
        info:SetBackgroundColor(derma.GetColor("Success", tooltip))
        info:SetText(
            "ФИО: " .. self:GetData("citizen_name", "НЕ ЗАРЕГИСТРИРОВАНО") .. "\n" ..
            "CID номер: " .. self:GetData("cid", "00000") .. "\n" ..
            "Дата регистрации: " .. self:GetData("issue_date", "НЕИЗВЕСТНО") .. "\n" ..
            "Статус: " .. status
        )
        info:SetFont("BudgetLabel")
        info:SetExpensiveShadow(0.5)
        info:SizeToContents()
    end

    -- Для работников 
    if self:IsCWU() then
        local data = tooltip:AddRow("data")
        data:SetBackgroundColor(derma.GetColor("Success", tooltip))
        data:SetText(
            "ФИО: " .. self:GetData("citizen_name", "ERROR. Code-198 (B)") .. "\n" ..
            "Номер: " .. self:GetData("cid", "00000") .. "\n" ..
            "Дата выпуска: " .. self:GetData("issue_date", "ERROR. Code-198 (B)") .. "\n" ..
            "Номер работника: " .. self:GetData("worker_id", "ERROR. Code-198 (B)") .. "\n")
        data:SetFont("BudgetLabel")
        data:SetExpensiveShadow(0.5)
        data:SizeToContents()
    end

    -- Для комбайнов
    if self:IsCombine() then
        local data = tooltip:AddRow("data")
        data:SetBackgroundColor(derma.GetColor("Success", tooltip))
        data:SetText(
            "Unit Identifier: " .. string.match(self:GetData("citizen_name", "ERROR. Code-198 (C)"), "%d%d%d") .. "\n" ..
            "Unit Rank: " .. self:GetCPRank() .. "\n" ..
            "Issue Date: " .. self:GetData("issue_date", "ERROR. Code-198 (C)") .. "\n" ..
            "Full Identifier: " .. self:GetCPName() .. "\n" ..
            "Service Number: " .. self:GetData("service_number", "ERROR. Code-198 (C)") .. "\n" ..
            "Arrival Time: " .. self:GetData("arrival_time", "N/A")
        )
        data:SetFont("BudgetLabel")
        data:SetExpensiveShadow(0.5)
        data:SizeToContents()
    end

    -- Предупреждения
    local warning = tooltip:AddRow("warning")
    warning:SetBackgroundColor(derma.GetColor("Warning", tooltip))
    warning:SetText("Внимание! Карта является собственностью Альянса. Потеря или порча карается штрафом.")
    warning:SetFont("DermaDefault")
    warning:SetExpensiveShadow(0.5)
    warning:SizeToContents()

    if self:IsCombine() then
        local warning2 = tooltip:AddRow("warning2")
        warning2:SetBackgroundColor(derma.GetColor("Error", tooltip))
        warning2:SetText("Внимание! Потеря данной карты карается трибуналом.")
        warning2:SetFont("DermaDefault")
        warning2:SetExpensiveShadow(0.5)
        warning2:SizeToContents()
    end
end

function ITEM:GetAssociatedCharacter()
    return self:GetData("associated_character", false)
end

function ITEM:GetCPName()
    if ix.char.loaded[self:GetAssociatedCharacter()] then
        return ix.char.loaded[self:GetAssociatedCharacter()]:GetName()
    else
        return self:GetData("citizen_name", false)
    end
end

function ITEM:GetCPRank()
    local name = self:GetCPName()
    return string.match(name, "%p%a%a%p") or string.match(name, "%p%d%d%p")
end

-- Обновление CID при изменении имени персонажа
hook.Add("CharacterVarChanged", "ixCPIDUpdate", function(char, key, oldValue, value)
    if key == "name" then
        local inv = char:GetInventory():GetItems()
        for k, v in pairs(inv) do
            if v.uniqueID == "cid" then
                if v:GetAssociatedCharacter() and v:GetAssociatedCharacter() == char:GetID() then
                    v:SetData("citizen_name", value)
                    char:GetPlayer():Notify("Ваше имя было обновлено на CID карте.")
                end
            end
        end
    end
end)