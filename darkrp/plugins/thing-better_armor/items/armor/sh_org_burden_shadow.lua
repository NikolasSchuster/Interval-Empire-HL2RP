ITEM.name = 'Снаряжение [Бремя тени]'
ITEM.description = "Боевой комплект брони служителей таинственного культа Теневого Рая. От него идет запах свечей, благовоней и крови, скорее всего человеческой. На внутренней стороне капюшона нарисовано око."
ITEM.category = "[Униформа] Теневого рая"
ITEM.outfitCategory = "armor"
ITEM.quality = "legendary" -- Качество
ITEM.bDropOnDeath = true -- Выпадение при смерти
ITEM.IsMask = true -- Броня Маска
ITEM.price = 3000 -- Цена
ITEM.width = 2 -- Ширина
ITEM.height = 3 -- Высота
ITEM.weight = 7 -- Вес
ITEM.resistance = true
ITEM.NoRemove = true

-- V-Класс Защиты (среднее значение 0.64)
ITEM.damage = {
			0.50, -- Пулестойкость
			0.95, -- Радиация
			0.95, -- Огонь
			0.63, -- Разрыв
			0.63 -- Взрыв
}

ITEM.protect = 0.45
ITEM.model = "models/willardnetworks/update_items/jacket01_item.mdl"
ITEM.replacements = {
    ["models/humans/pandafishizens/male_01.mdl"] = "models/luminatas/orion/male19_ghost.mdl",
    ["models/humans/pandafishizens/male_02.mdl"] = "models/luminatas/orion/male4_ghost.mdl",
    ["models/humans/pandafishizens/male_03.mdl"] = "models/luminatas/orion/male19_ghost.mdl",
    ["models/humans/pandafishizens/male_04.mdl"] = "models/luminatas/orion/male11_ghost.mdl",
    ["models/humans/pandafishizens/male_05.mdl"] = "models/luminatas/orion/male2_ghost.mdl",
    ["models/humans/pandafishizens/male_06.mdl"] = "models/luminatas/orion/male11_ghost.mdl",
    ["models/humans/pandafishizens/male_07.mdl"] = "models/luminatas/orion/male2_ghost.mdl",
    ["models/humans/pandafishizens/male_08.mdl"] = "models/luminatas/orion/male4_ghost.mdl",
    ["models/humans/pandafishizens/male_09.mdl"] = "models/luminatas/orion/male4_ghost.mdl",
    ["models/humans/pandafishizens/male_10.mdl"] = "models/luminatas/orion/male2_ghost.mdl",
    ["models/humans/pandafishizens/male_11.mdl"] = "models/luminatas/orion/male2_ghost.mdl",
    ["models/humans/pandafishizens/male_12.mdl"] = "models/luminatas/orion/male19_ghost.mdl",
    ["models/humans/pandafishizens/male_15.mdl"] = "models/luminatas/orion/male11_ghost.mdl",
    ["models/humans/pandafishizens/male_16.mdl"] = "models/luminatas/orion/male11_ghost.mdl",

	["models/humans/pandafishizens/female_01.mdl"] = "models/luminatas/orion/male2_ghost.mdl",
    ["models/humans/pandafishizens/female_02.mdl"] = "models/luminatas/orion/male2_ghost.mdl",
    ["models/humans/pandafishizens/female_03.mdl"] = "models/luminatas/orion/male19_ghost.mdl",
    ["models/humans/pandafishizens/female_04.mdl"] = "models/luminatas/orion/male2_ghost.mdl",
    ["models/humans/pandafishizens/female_05.mdl"] = "models/luminatas/orion/male2_ghost.mdl",
    ["models/humans/pandafishizens/female_06.mdl"] = "models/luminatas/orion/male2_ghost.mdl",
    ["models/humans/pandafishizens/female_07.mdl"] = "models/luminatas/orion/male19_ghost.mdl",
    ["models/humans/pandafishizens/female_11.mdl"] = "models/luminatas/orion/male2_ghost.mdl",
    ["models/humans/pandafishizens/female_17.mdl"] = "models/luminatas/orion/male2_ghost.mdl",
    ["models/humans/pandafishizens/female_18.mdl"] = "models/luminatas/orion/male2_ghost.mdl",
    ["models/humans/pandafishizens/female_19.mdl"] = "models/luminatas/orion/male19_ghost.mdl",
    ["models/humans/pandafishizens/female_24.mdl"] = "models/luminatas/orion/male2_ghost.mdl",
    ["models/humans/pandafishizens/female_25.mdl"] = "models/luminatas/orion/male19_ghost.mdl",
}