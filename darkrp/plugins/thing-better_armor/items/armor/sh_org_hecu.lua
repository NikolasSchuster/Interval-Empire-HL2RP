ITEM.name = "Усовершенствованный Бронежилет〔H.E.C.U〕"
ITEM.description = "Бронежилет имеющий на себе крепления для рюкзака и множество амуниции, достаточно тяжелый и широкий чтобы покрыть весь торс, на груди нашивка с надписью〔7-ми часовая? Повторим.〕"
ITEM.category = "[Униформа] HECU"
ITEM.outfitCategory = "armor"
ITEM.quality = "legendary" -- Качество
ITEM.bDropOnDeath = true -- Выпадение при смерти
ITEM.IsMask = true
ITEM.price = 10000
ITEM.width = 2
ITEM.height = 3
ITEM.weight = 5
ITEM.resistance = true
ITEM.NoRemove = true

-- X-Класс Защиты (среднее значение 0.05)
ITEM.damage = {
			0.65, -- Пулестойкость
			0.9, -- Радиация
			0.8, -- Огонь
			0.75, -- Разрыв
			0.75 -- Взрыв
}

ITEM.protect = 0.75
ITEM.model = "models/nemez/combine_soldiers/combine_soldier_prop_vest_elite_wpu.mdl"