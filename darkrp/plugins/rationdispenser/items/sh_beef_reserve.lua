ITEM.name = "Мясной резерв"
ITEM.model = Model("models/willardnetworks/food/cmb_food4.mdl")
ITEM.description = "Коробка со всежем мясом."
ITEM.items = {"xen_headcrab_meat", "xen_headcrab_meat",}
ITEM.category = "Поставочное"
ITEM.functions.Open = {
	name = "Открыть",
	OnRun = function(itemTable)
		local client = itemTable.player
		local character = client:GetCharacter()

		for _, v in ipairs(itemTable.items) do
			if (!character:GetInventory():Add(v)) then
				ix.item.Spawn(v, client)
			end
		end

		client:EmitSound("ambient/fire/mtov_flame2.wav", 75, math.random(160, 180), 0.35)
	end
}
