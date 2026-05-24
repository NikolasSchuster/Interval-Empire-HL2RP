ITEM.name = "Противогаз Патрульного"
ITEM.description = "Стандартный противогаз сотрудника Гражданской обороны"
ITEM.category = "[Униформа] Гражданская оборона"
ITEM.model = "models/wn7new/metropolice/n7_cp_gasmask1.mdl"
ITEM.width = 1
ITEM.height = 1
ITEM.weight = 1
ITEM.damage = {
    1, -- Пулестойкость
    1, -- Защита от порезов
    1, -- Электрозащита
    1, -- Термозащита
    1, -- Радиозащита
    1, -- Химзащита
    1, -- Взрывчатка
    1 -- Защита от падения
}
ITEM.HitGroupScaleDmg = {
	[HITGROUP_HEAD] = true,
}

ITEM.quality = "ultralegendary"
ITEM.equip_slot = "head_gasmask"

ITEM.IsMask = true -- это противогаз.
ITEM.bodyGroups = {
    ["Head"] = 1,
}
ITEM.exRender = false  


if SERVER then
    util.AddNetworkString("SyncBodygroup")

    function SyncBodygroup(client, group, value)
        net.Start("SyncBodygroup")
        net.WriteUInt(group, 8)
        net.WriteUInt(value, 8)
        net.Send(client)
    end
end

if CLIENT then
    net.Receive("SyncBodygroup", function()
        local group = net.ReadUInt(8)
        local value = net.ReadUInt(8)
        LocalPlayer():SetBodygroup(group, value)
    end)
end

function ITEM:OnLoadout(client)
	if self.equip_slot_id ~= nil then
		self:Equip(client)
	end
end

-- Надевание предмета
function ITEM:Equip(client)
    if CLIENT then return end

    local character = client:GetCharacter()

    -- Устанавливаем переменную для визора
    character:SetData("CombineOverlay", true)

    -- Добавляем задержку для изменения бодигруппы
    timer.Simple(0.1, function()
        if IsValid(client) then
            client:SetBodygroup(1, 1) -- Замените "1" на реальный индекс бодигруппы
            SyncBodygroup(client, 1, 1) -- Синхронизируем с клиентом
        end
    end)
end

-- Снятие предмета
function ITEM:Unequip(client)
    if CLIENT then return end

    local character = client:GetCharacter()

    -- Отключаем переменную для визора
    character:SetData("CombineOverlay", false)

    -- Сбрасываем бодигруппу (например, на 0)
    timer.Simple(0.1, function()
        if IsValid(client) then
            client:SetBodygroup(1, 0) -- Замените "1" на реальный индекс бодигруппы
            SyncBodygroup(client, 1, 0) -- Синхронизируем с клиентом
        end
    end)
end

-- Хук, срабатывающий при удалении персонажа
function PLUGIN:OnCharacterRemoved(client, character)
    if IsValid(client) then
        character:SetData("CombineOverlay", false)
    end
end

-- Рендеринг оверлея
if CLIENT then
    hook.Add("RenderScreenspaceEffects", "CombineOverlayEffect", function()
        local client = LocalPlayer()
        if client:GetCharacter() and client:GetCharacter():GetData("CombineOverlay", false) then
            DrawMaterialOverlay("effects/combine_binocoverlay", 0.1)
        end
    end)
end
--------------------Visuals--------------------
