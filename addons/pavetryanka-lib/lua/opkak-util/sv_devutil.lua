concommand.Add("dev_rem_lookat",function(ply)
    local ent = ply:GetEyeTrace().Entity
    if ent and IsValid(ent) then
        ent:Remove()
    end
end)

concommand.Add("dev_printpos",function(ply)
    local pos = ply:GetPos()
    ply:ChatPrint("| Vector("..math.Round(pos.x)..","..math.Round(pos.y)..","..math.Round(pos.z)..")")
end)