ITEM.name = "Банка пиявок"
ITEM.model = Model("models/willardnetworks/food/cmb_food2.mdl")
ITEM.description = "Консервированные пиявки"
ITEM.items = {"raw_leech", "raw_leech", "raw_leech", "raw_leech"}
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
