AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")

include("shared.lua")

function ENT:Use(client)
	if client:KeyDownLast(IN_USE) then return end 
	if (not client:IsPlayer()) then return end
    if (client:GetCharacter()) then
        net.Start("ixRadioMenu")
            net.WriteEntity(client)
            net.WriteEntity(self)
        net.Send(client)
    end
end

function ENT:Initialize()
    self:SetModel(self.Model)
    self:PhysicsInit(SOLID_VPHYSICS)
    self:SetMoveType(MOVETYPE_VPHYSICS)
    self:SetSolid(SOLID_VPHYSICS)
    local phys = self:GetPhysicsObject()
    if (phys:IsValid()) then
        phys:EnableMotion(false)
        phys:Wake()
    end
end

function ENT:SpawnFunction(client, trace)
    local ent = ents.Create("ix_permaradio")
    ent:SetPos(trace.HitPos + Vector(0, 0, 4))
    ent:Spawn()
    ent:Activate()
    ent:SetNetVar("placed", client:GetCharacter():GetID())
    return ent
end

hook.Add('CanPlayerHoldObject', 'ix_permaradio', function(ply, ent)
    if ent:GetClass() == 'ix_permaradio' then return true end
end)