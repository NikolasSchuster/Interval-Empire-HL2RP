ITEM.name = "Музыкальный радиоприемник"
ITEM.description = "Музыкальный радиоприемник."
ITEM.model = Model("models/devcon/mrp/props/player_2.mdl")
ITEM.category = "Музыкальные кассеты"
ITEM.width = 2
ITEM.height = 1
ITEM.NoRemove = true
ITEM.iconCam = {
	pos = Vector(-0.5, 50, 2),
	ang = Angle(0, 270, 0),
	fov = 25.29
}

ITEM.functions.Place = {
	name = "Установить",
	OnRun = function(itemTable)
		local client = itemTable.player
		local data = {}
			data.start = client:GetShootPos()
			data.endpos = data.start + client:GetAimVector() * 96
			data.filter = client

		local lock = scripted_ents.Get("ix_permaradio"):SpawnFunction(client, util.TraceLine(data))
		lock:SetNetVar("placed", client:GetCharacter():GetID())

		if (IsValid(lock)) then
			client:EmitSound("physics/metal/weapon_impact_soft2.wav", 75, 80)
		else
			return false
		end
	end
}
