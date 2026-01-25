ITEM.name = 'Улучшеная броня KLV'
ITEM.description = "Этот комплект основан на старой польской военной форме в камуфляже wz.93 'Pantera', разработанном в начале 90-х годов. Хаки-зеленая ткань с пятнами чёрного и коричневого создаёт характерный лесной узор. Поверх формы натянут самодельный маскхалат из лоскутов и сетки, который позволяет сливаться с мрачными ландшафтами. Главный элемент защиты — бронежилет KLV (Kamizelka Lekka Wojskowa), польский аналог натовских плитоносок. Он использует керамические вставки класса NIJ IV, способные выдерживать попадания из автоматов и винтовок калибра 7,62 мм, а также защищает от осколков. В партизанских условиях бронежилет был неоднократно ремонтирован: пластины заменялись, ткань прошивалась вручную, но он по-прежнему обеспечивает серьёзную защиту."
ITEM.category = "[Униформа] Личных персонажей"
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
			0.53, -- Пулестойкость
			0.9, -- Радиация
			0.9, -- Огонь
			0.75, -- Разрыв
			0.77 -- Взрыв
}

ITEM.protect = 0.75
ITEM.model = "models/willardnetworks/clothingitems_conscripts/torso_vest_1.mdl"
ITEM.replacements = "models/auditor/mwr/chr/ghillie/chr_sas_ghillie.mdl"