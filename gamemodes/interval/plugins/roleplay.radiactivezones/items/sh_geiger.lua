ITEM.name = "Счетчик Гейгера"
ITEM.description = "Обычный старый счетчик Гейгера, максимум что он может сделать, так это условно узнать есть ли радиация."
ITEM.category = "[REBORN] ELECTRONIC"
ITEM.width = 1
ITEM.height = 1

ITEM.exRender = true
ITEM.model = "models/cmbmtk/eft/diagset.mdl"
ITEM.width = 1
ITEM.height = 1
ITEM.iconCam = {
	pos = Vector(0, 0, 200),
	ang = Angle(89.77, 0.19, 0),
	fov = 3.7
}


ITEM.equip_slot = "armband"

if (CLIENT) then
	function ITEM:PaintOver(item, w, h)
		if item.equip_slot_id ~= nil then
			surface.SetDrawColor(110, 255, 110, 100)
			surface.DrawRect(w - 14, h - 14, 8, 8)
		end
	end
end

if SERVER then
	function ITEM:Equip(client)
		client:EmitSound("buttons/button14.wav", 75, 110)
	end

	function ITEM:Unequip(client)
		client:EmitSound("buttons/button17.wav", 75, 110)
	end
end
