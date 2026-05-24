
ITEM.name = "Купоны"
ITEM.model = Model("models/willardnetworks/misc/idcard.mdl")
ITEM.description = "Специальные талоны используются в качестве доплаты или получения того, что на них указано."
ITEM.amount = 10
ITEM.category = "Бумага"

ITEM.functions.Use = {
	name = "Использовать",
	OnRun = function(itemTable)
		local client = itemTable.player
		local character = client:GetCharacter()
		local errorMsg = "Вам нужно быть рядом и вы должны смотреть на раздатчик рациона чтобы сделать это."
		local entity = client:GetEyeTraceNoCursor().Entity
		
		if (IsValid(entity)) then			
			if (entity:GetClass() != "ix_rationdispenser") then
				client:NotifyLocalized(errorMsg)
				return false
			end
			
			if (client:GetShootPos():Distance(entity:GetPos()) > 50) then
				client:NotifyLocalized(errorMsg)
				return false
			end
			
			if (!entity.canUse or entity.nextUseTime > CurTime()) or !entity:GetEnabled() then
				client:NotifyLocalized("Этот раздатчик рациона выключен или же уже в пользовании.")
				return false
			else
				client.ixCouponUsed = itemTable.id
				-- Check for citizen id(s)
				local idCards = character:GetInventory():GetItemsByUniqueID("id_card")
				if (#idCards == 1) then
					idCards[1]:LoadOwnerGenericData(entity.CheckIdCardCoupon, entity.CheckIdError, client, entity, itemTable.amount)
				else
					netstream.Start(client, "CIDSelectorCoupon", entity)
				end
				
				return false
			end
		end
		
		client:NotifyLocalized(errorMsg)
		return false
	end
}
