
local PLUGIN = PLUGIN

ITEM.name = "Замок для контейнера"
ITEM.uniqueID = "cont_lock_t1"
ITEM.model = "models/props_wasteland/prison_padlock001a.mdl"
ITEM.width = 1
ITEM.height = 1
ITEM.description = "Установите случайный пароль после установки."
ITEM.category = "Инструменты"

ITEM.functions.Lock = {
	name = "Установить замок",
	sound = "physics/metal/metal_grate_impact_soft1.wav",
	OnRun = function(itemTable)
		local client = itemTable.player
		local trace = client:GetEyeTraceNoCursor()
		local phys = trace.Entity:GetPhysicsObject()
		local allowedModels = {
			"models/props_se/propper/framed_crate_static.mdl", -- Деревянная Коробка
			"models/props_se/propper/sovok_lockers_set_1.mdl", -- Металический Шкаф
			"models/wn7new/advcrates/n7_locker.mdl", -- Металический Шкаф
			"models/props_se/propper/sovok_furniture_komod.mdl", -- Деревянный Шкаф
			"models/props_se/propper/sovok_furniture_shelf_v2.mdl", -- Большой Деревянный Шкаф
			"models/props_c17/furniturefridge001a.mdl", -- Холодильник
			"models/props_wasteland/kitchen_fridge001a.mdl", -- Большой Холодильник
			"models/props_junk/trashbin01a.mdl", -- Мусорный Пластиковый Контейнер
			"models/Items/ammocrate_smg1.mdl", -- Военный Сундук
			"models/props_wasteland/controlroom_filecabinet001a.mdl", -- Маленький Зеленый Шкаф
			"models/props_lab/filecabinet02.mdl", -- Маленький Зеленый Шкаф Картотека
			"models/props_wasteland/controlroom_filecabinet002a.mdl", -- Средний Зеленый Шкаф
			"models/props_wasteland/controlroom_storagecloset001a.mdl", -- Большой Зеленый Шкаф А
			"models/props_wasteland/controlroom_storagecloset001b.mdl" -- Большой Зеленый Шкаф Б
		}

		if (IsValid(trace.Entity)) then
			if trace.Entity.GetLocked then
				if trace.Entity:GetLocked() then
					client:NotifyLocalized("У этого контейнера уже имеется замок.")
					return false
				end
			end

			if (IsValid(phys)) then
				local model = string.utf8lower(trace.Entity:GetModel())
				if (trace.Entity:GetClass() == "ix_container") then
					if !client.CantPlace then
						if table.HasValue(allowedModels, model) then
							PLUGIN:SetContainerPassword(client, trace.Entity, true)
							client.CantPlace = true
							local position = Vector(0, 0, 0)
							local angles = Angle(0, 0, 0)
							local forward = trace.Entity:GetForward()
							local up = trace.Entity:GetUp()

							if model == "models/wn7new/advcrates/n7_locker.mdl" then
								position = Vector(22, 22, 17)
								angles = Angle(-15, 0, 0)
							elseif model == "models/props_se/propper/sovok_lockers_set_1.mdl" then
								position = Vector(0, -20, 50)
								angles = Angle(0, 90, 0)
							elseif model == "models/wn7new/advcrates/n7_locker.mdl" then
								position = Vector(15, 2, 10)  
							elseif model == "models/props_se/propper/sovok_furniture_shelf_v2.mdl" then
								position = Vector(30, 2, 40)
							elseif model == "models/props_wasteland/controlroom_filecabinet001a.mdl" then
								position = Vector(13, 13, 2)
							elseif model == "models/props_lab/filecabinet02.mdl" then
								position = Vector(17, 17, 2)
							elseif model == "models/props_wasteland/controlroom_filecabinet002a.mdl" then
								position = Vector(15, 15, 2)
							elseif model == "models/props_wasteland/controlroom_storagecloset001a.mdl" then
								position = Vector(16, 16, 2)
							elseif model == "models/props_wasteland/controlroom_storagecloset001b.mdl" then
								position = Vector(18, 18, 2)
							end

							trace.Entity.PasswordAttempts = {}

							local lockentity = ents.Create("ix_containerlock")
							lockentity:SetPos(trace.Entity:GetPos() + (position * forward) + (Vector(0, 0, position.z) * up))
							lockentity:SetAngles(trace.Entity:GetAngles() + angles)
							lockentity:SetParent(trace.Entity)
							lockentity:Spawn()
							
							timer.Simple(3, function()
								if client then
									client.CantPlace = false
								end
							end)
						else
							client:NotifyLocalized("Это не подходящая модель!")
							return false
						end
					else
						client:NotifyLocalized("Вам нужно подождать перед тем как вы сможете поставить это!..")
						return false
					end
				else
					client:NotifyLocalized("Это не подходящий контейнер!")
					return false
				end
			else
				client:NotifyLocalized("Это не подходящий контейнер!")
				return false
			end
		else
			client:NotifyLocalized("Это не подходящий контейнер!")
			return false
		end
	end
}