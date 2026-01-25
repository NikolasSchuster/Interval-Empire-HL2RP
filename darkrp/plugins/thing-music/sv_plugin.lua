local PLUGIN = PLUGIN

util.AddNetworkString("ixPickupRadio")

net.Receive("ixPickupRadio", function(len, ply)
    local ent = net.ReadEntity()
    if not IsValid(ent) then return end
    if ent:GetPos():Distance(ply:GetPos()) > 100 then return end
    if ent:GetClass() ~= "ix_permaradio" then return end
    if ent:GetNetVar("placed", 0) ~= ply:GetCharacter():GetID() then return end

    local character = ply:GetCharacter()
    local inventory = character:GetInventory()

    ent:Remove()
    inventory:Add("musicradio")
end)