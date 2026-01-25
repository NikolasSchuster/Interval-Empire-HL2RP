
ITEM.name = "Рацион Гражданский"
ITEM.model = Model("models/willardnetworks/rations/wn_new_ration.mdl")
ITEM.skin = 5
ITEM.description = "Термоусадочная упаковка содержащая немного еды."
ITEM.items = {"pot_wate_2", "pot_wate_2", "nutrient_slurry_2"}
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
