ITEM.name = "Подарочный набор «Ящик для игрушек»"
ITEM.model = Model("models/alyxintprops/cardboard_box_3_0.mdl")
ITEM.description = "Коробка с логотипом Дворца Шута. Внутри находится случайная «игрушка»!"
ITEM.items = {"armorbattery", "musicradio", "ration"}

ITEM.functions.Open = {
    OnRun = function(itemTable)
       local client = itemTable.player
       local character = client:GetCharacter()

       local randomItem = itemTable.items[math.random(1, #itemTable.items)]

       if (!character:GetInventory():Add(randomItem)) then
          ix.item.Spawn(randomItem, client)
       end

       client:EmitSound("weapons/c4_disarm.wav", 75, math.random(160, 180), 0.35)
    end
}