
ITEM.name = "Рацион"
ITEM.model = Model("models/uu_branded/weapons/w_packati.mdl")
ITEM.description = "Упаковка, в которой находиться еда и немного денег."
ITEM.items = {"drink_water", "food_mre", "food_bread"}

ITEM.functions.Open = {
	OnRun = function(itemTable)
		local client = itemTable.player
		local character = client:GetCharacter()

		for k, v in ipairs(itemTable.items) do
			if (!character:GetInventory():Add(v)) then
				ix.item.Spawn(v, client)
			end
		end

		character:GiveMoney(ix.config.Get("rationTokens", 20))
		client:EmitSound("ambient/fire/mtov_flame2.wav", 75, math.random(160, 180), 0.35)
	end
}
