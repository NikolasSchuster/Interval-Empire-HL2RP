AddCSLuaFile()

ENT.Base		= "rtbr_item_base"
ENT.Model		= Model("models/items/boxflares.mdl")
ENT.PrintName	= "Flare Rounds"
ENT.Category	= "Raising The Bar: Redux"
ENT.Spawnable	= true

function ENT:MyTouch(ply)
	return ply:GiveAmmo(5, "rtbr_flare") > 0
end
