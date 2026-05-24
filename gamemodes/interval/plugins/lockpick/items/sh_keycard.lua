-- the code organization has gone awol
ITEM.name = "Ключ карта Партии"
ITEM.description = "Специальная ключ-карта, открывающая двери вселенского союза."
ITEM.price = 1
ITEM.skin = 3
ITEM.newSkin = 3
ITEM.model = "models/union/props/new_item_key_card.mdl"
ITEM.category = "Инструменты"
ITEM.bDropOnDeath = true
ITEM.functions.Use = {
	OnRun = function(itemTable)
		local chance = math.random(1, 100)
		local client = itemTable.player
		local data = {}
			data.start = client:GetShootPos()
			data.endpos = data.start + client:GetAimVector() * 96
			data.filter = client
		local target = util.TraceLine(data).Entity
		for _, v in ipairs(ents.FindByClass("ix_combinelock")) do
			if (target == v.door) then
				chance = 50

				if (IsValid(target) and target:IsDoor()) then
					itemTable.bBeingUsed = true
					client:SetAction("Открываю...", 1)

					client:DoStaredAction(target, function()
						client:EmitSound("weapons/357/357_reload3.wav")
						client:NotifyLocalized("lockpickingFailed")
						itemTable:Remove()
					end, 1, function()
						client:SetAction()
						itemTable.bBeingUsed = false
					end)
				else
					itemTable.player:NotifyLocalized("notLockpickable")
				end
				return false	
			end
		end
		if (IsValid(target) and target:IsDoor()) then
			itemTable.bBeingUsed = true
			client:SetAction("Открываю...", 1)

			client:DoStaredAction(target, function()
				target:Fire("open", "", 0)
				target:Fire("setanimation", "open", 0)
				if (target:IsLocked()) then
					target:Fire("unlock", "", 0)
				end
				target:EmitSound("doors/latchunlocked1.wav")
				client:NotifyLocalized("lockpickingSuccess")
				
				
				end, 1, function()
					client:SetAction()
					itemTable.bBeingUsed = false
				end)
		else
			itemTable.player:NotifyLocalized("notLockpickable")
		end
			

		return false
		end,
	OnCanRun = function(itemTable)
		return !IsValid(itemTable.entity) or itemTable.bBeingUsed
	end
}

function ITEM:CanTransfer(inventory, newInventory)
	return self.bBeingUsed
end
