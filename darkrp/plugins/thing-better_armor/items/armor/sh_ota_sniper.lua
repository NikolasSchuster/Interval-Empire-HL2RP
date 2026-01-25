ITEM.name = 'Снаряжение SPECTOR-SOW'
ITEM.description = "Броня снайперского юнита СЧОПА, сделанная из специального материала - полимер. Для данного костюма имеется маскировочное ядро. Броня хорошо защищает от всех видов урона, что расширяет выбор мест для засады."
ITEM.category = "[Униформа] Сверхчеловеческого отдела"
ITEM.outfitCategory = "armor"
ITEM.quality = "legendary" -- Качество
ITEM.bDropOnDeath = true -- Выпадение при смерти
ITEM.IsMask = true -- Броня Маска
ITEM.price = 3000 -- Цена
ITEM.width = 2 -- Ширина
ITEM.height = 3 -- Высота
ITEM.weight = 4 -- Вес
ITEM.resistance = true

-- V-Класс Защиты (среднее значение 0.64)
ITEM.damage = {
			0.8, -- Пулестойкость
			0.8, -- Радиация
			0.8, -- Огонь
			0.8, -- Разрыв
			0.8 -- Взрыв
}

ITEM.protect = 0.85
ITEM.model = "models/nemez/combine_soldiers/combine_soldier_prop_vest_urban.mdl"
ITEM.replacements = "models/sniper/combine_sniper.mdl"