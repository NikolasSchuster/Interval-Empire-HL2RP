ITEM.name = "Упаковка ГО #2"
ITEM.skin = 2
ITEM.items = {"cp_uniform_helix", "cp_uniform_helix", "cp_uniform_helix",}
ITEM.model = Model("models/union/props/combine_cmb_citizen_cloth_pack.mdl")
ITEM.description = "Упаковка с униформой."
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
