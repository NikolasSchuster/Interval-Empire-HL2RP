ITEM.name = "Аптечка"
ITEM.model = "models/items/provisions/food_ratio/food_ratio02.mdl"
ITEM.width = 1
ITEM.height = 1
ITEM.description = "Восстанавливает здоровье и поднимает раненных"
ITEM.category = "Medical"

ITEM.quantity = 10
ITEM.medAttr = 0

ITEM.healSeconds = 10
ITEM.healthPoint = 0
ITEM.armorPoint = 0

ITEM.elidReset = false

if (CLIENT) then
	function ITEM:PaintOver(item, w, h)
		local quantity = item:GetData("quantity", item.quantity or 1)

		if (quantity > 1) then
			draw.SimpleText(quantity, "DermaDefault", w - 5, h - 5, color_white, TEXT_ALIGN_RIGHT, TEXT_ALIGN_BOTTOM, 1, color_black)
		end
    end
end

local function Heal(client, target, amount, seconds, itemid)
	if amount == 0 then return end

	local amount = amt or amount
	local seconds = sec or seconds

	local medic = client:GetCharacter():GetAttribute("medical", 0) or 0
	local plusPer = amount/100*medic
	amount = amount + plusPer
	
	local neg = amount < 0
	amount = math.abs(amount)

	if client:Alive() and target:Alive() then
		local id = "gfHeal_"..itemid

		timer.Create(id, (seconds/amount), amount, function()
			if not target:IsValid() or not target:Alive() then
				timer.Destroy(id)
				return	
			end


			target:SetHealth(math.Clamp(target:Health() + (neg and -1 or 1), 2, target:GetMaxHealth()))
		end)
	end
end

ITEM.functions.UseOn = {
	name = "Использовать на...",
	tip = "Подсказка",
	icon = "icon16/arrow_up.png",
	OnRun = function(item)
        local client = item.player
        local traces = client:GetEyeTraceNoCursor()
        local trace = traces.Entity
		if trace:IsPlayer() then

			if trace:GetNetVar("lastHealt", 0) > CurTime() then
				client:Notify("Вы не можете применить аптечку к этому игроку!")
				return false
			end

			if client:Alive() and item:GetOwner() == client then

				if not IsValid(trace) or not trace:Alive() then
					client:Notify("Игрок не найден!")
					return false
				end

				local dist = 100
				local distSqr = dist * dist
				if client:GetPos():DistToSqr( trace:GetPos() ) > distSqr then
					client:Notify("Игрок слишком далеко!")
					return false
				end

				if item.healthPoint then
					Heal(client, trace, item.healthPoint, item.healSeconds, item:GetID())
				end
				if item.elidReset == true then
					local char = client:GetCharacter()
					char:SetElid(0)
				end
				trace:SetNetVar("lastHealt", CurTime()+item.healSeconds)

				if item:GetData("quantity") <= 1 then
					return true
				else
					item:SetData("quantity", item:GetData("quantity") - 1)
					return false
				end
			end
		else
			client:Notify("Игрок не найден!")
			return false
		end
		return false
	end
}

ITEM.functions.Use = {
    name = "Лечить себя",
    tip = "Подсказка",
    icon = "icon16/arrow_up.png",
    OnRun = function(item)
        local client = item.player
	
		if client:GetNetVar("lastHealt", 0) > CurTime() then
			client:Notify("Вы не можете применить 2 аптечки за раз!")
			return false
		end

		if client:Alive() and item:GetOwner() == client then
			if item.healthPoint then
				Heal(client, client, item.healthPoint, item.healSeconds, item:GetID())
			end
			if item.elidReset == true then
				local char = client:GetCharacter()
				char:SetElid(0)
			end
			client:SetNetVar("lastHealt", CurTime()+item.healSeconds)

			if item:GetData("quantity") <= 1 then
				return true
			else
				item:SetData("quantity", item:GetData("quantity") - 1)
				return false
			end
		end
		return false
	end

}

function ITEM:OnInstanced(invID, x, y, item)
	item:SetData("quantity", item.quantity or 1)
end
