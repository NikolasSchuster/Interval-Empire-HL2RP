ITEM.name = "Упаковка ГСР #1"
ITEM.skin = 1
ITEM.model = Model("models/union/props/combine_cmb_citizen_cloth_pack.mdl")
ITEM.description = "Упаковка с рабочей одеждой."
ITEM.items = {"uniform_gsr_torso3", "uniform_gsr_legs3", "uniform_citizen_hands4",}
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
