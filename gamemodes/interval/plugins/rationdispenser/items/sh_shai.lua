ITEM.name = "Упаковка чая"
ITEM.model = Model("models/synapse/misc_props/synapse_misc_tall_metal_box.mdl")
ITEM.description = "Пачка зелёного чая. Радует то, что хоть чай настоящий."
ITEM.items = {"pacetik_shai", "pacetik_shai", "pacetik_shai", "pacetik_shai", "pacetik_shai", "pacetik_shai", "pacetik_shai", "pacetik_shai", "pacetik_shai", "pacetik_shai",}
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
