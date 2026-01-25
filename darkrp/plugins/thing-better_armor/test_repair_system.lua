-- Тестовый файл для проверки системы ремнаборов
-- Этот файл можно удалить после тестирования

if SERVER then
    -- Команда для тестирования ремнаборов
    concommand.Add("test_repair_system", function(ply, cmd, args)
        if not IsValid(ply) or not ply:IsPlayer() then return end
        
        local char = ply:GetCharacter()
        if not char then
            ply:Notify("Нет персонажа!")
            return
        end
        
        local inv = char:GetInventory()
        if not inv then
            ply:Notify("Нет инвентаря!")
            return
        end
        
        -- Проверяем наличие брони и ремнаборов
        local items = inv:GetItems()
        local armors = {}
        local repairKits = {}
        
        for k, v in pairs(items) do
            if v.damage and v.resistance then
                table.insert(armors, v)
            elseif v.isArmorKit then
                table.insert(repairKits, v)
            end
        end
        
        ply:Notify("Найдено брони: " .. #armors)
        ply:Notify("Найдено ремнаборов: " .. #repairKits)
        
        -- Показываем информацию о каждой броне
        for i, armor in ipairs(armors) do
            local durability = armor:GetData("Durability", 100)
            ply:Notify(string.format("Броня %d: %s (Прочность: %.1f%%)", i, armor.name, durability))
        end
        
        -- Показываем информацию о каждом ремнаборе
        for i, kit in ipairs(repairKits) do
            local targetClass = kit.targetClass or kit.class or "Неизвестно"
            ply:Notify(string.format("Ремнабор %d: %s (Класс: %s)", i, kit.name, targetClass))
        end
    end)
    
    -- Команда для создания тестовых предметов
    concommand.Add("create_test_items", function(ply, cmd, args)
        if not IsValid(ply) or not ply:IsPlayer() then return end
        
        local char = ply:GetCharacter()
        if not char then
            ply:Notify("Нет персонажа!")
            return
        end
        
        local inv = char:GetInventory()
        if not inv then
            ply:Notify("Нет инвентаря!")
            return
        end
        
        -- Создаем тестовую броню
        local testArmor = ix.item.Create("sh_class3_armor")
        if testArmor then
            testArmor:SetData("Durability", 50) -- Поврежденная броня
            inv:Add(testArmor)
            ply:Notify("Создана тестовая броня III-Класса с прочностью 50%")
        end
        
        -- Создаем ремнабор для III-Класса
        local testRepairKit = ix.item.Create("sh_repair_class3")
        if testRepairKit then
            testRepairKit:SetData("repair", 60)
            inv:Add(testRepairKit)
            ply:Notify("Создан ремнабор для III-Класса Защиты")
        end
    end)
end

if CLIENT then
    -- Добавляем подсказки в чат
    chat.AddText(Color(255, 255, 0), "[Система Ремнаборов] ", Color(255, 255, 255), "Используйте команды:")
    chat.AddText(Color(255, 255, 0), "  test_repair_system", Color(255, 255, 255), " - проверить систему ремнаборов")
    chat.AddText(Color(255, 255, 0), "  create_test_items", Color(255, 255, 255), " - создать тестовые предметы")
end 