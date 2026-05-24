hook.Add("CreateMove", "RTBRTertiaryFire", function(cmd)
	local ply = LocalPlayer()
	if not IsValid(ply) or not ply:Alive() or not IsValid(ply:GetActiveWeapon()) then return end

	if string.StartsWith(ply:GetActiveWeapon():GetClass(), "weapon_rtbr_") then
		if input.IsMouseDown(MOUSE_MIDDLE) then
			cmd:AddKey(IN_WEAPON1)
		else
			cmd:RemoveKey(IN_WEAPON1)
		end
	end
end)
