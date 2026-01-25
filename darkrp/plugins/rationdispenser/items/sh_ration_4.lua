
ITEM.name = "Рацион Служебный"
ITEM.model = Model("models/willardnetworks/rations/wn_new_ration.mdl")
ITEM.skin = 3
ITEM.description = "Термоусадочная упаковка содержащая немного еды."
ITEM.items = {"pot_wate_3", "pot_wate_3", "cnd_porridge", "baton_hleba", "coffee", "chocolate"}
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
