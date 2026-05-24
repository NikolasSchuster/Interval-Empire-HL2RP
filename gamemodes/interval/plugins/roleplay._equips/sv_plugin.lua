local PLUGIN = PLUGIN

local ScaleDamage = {
	[DMG_BULLET] = 1, -- пули
	[DMG_SLASH] = 2, -- порезы
	[DMG_SHOCK] = 3, -- электро
	[DMG_BURN] = 4, --термо
	[DMG_RADIATION] = 5, -- радиация
	[DMG_ACID] = 6, -- кислота
	[DMG_BLAST] = 7, -- взрыв
	[DMG_FALL] = 8, -- падение



	-------- дальше все это пули, ибо некоторые базы тот же FA:S, Metro, TFA, используют разные индексы предположим (DMG_BULLET = 2, DMG_NEVERGIB = 4096, 2+4096=4098 - пуля от стандартного 9mm pistol из HL2)
    [4098] = 1,
	[8194] = 1,
}


local HER = {
	"armor",
	"head_balaclava",
	"helmet",
	"head_glasses",
	"legs",
	"unloading",
}

function PLUGIN:GetDamageType(dmgtype)
	return ScaleDamage[dmgtype]
end

-- function PLUGIN:ScalePlayerDamage( ply, hitgroup, dmginfo )
-- 	if ply:IsBot() then return end
-- 	local equip_inv = ply:GetEquipInventory()
-- 	if not equip_inv then return end

-- 	local damage
-- 	local Type = self:GetDamageType(dmginfo:GetDamageType())

-- 	for i = 1, #HER do
-- 		local item = equip_inv:GetItemAtSlot(HER[i])

-- 		if (item and item.HitGroupScaleDmg[hitgroup]) then
-- 			local cond = item:GetData("wearcondition", 0)

-- 			if cond > 0 then
-- 				damage = (damage or 1) * item.damage[Type]
-- 			end
-- 		end
-- 	end

-- 	if not damage then return end
--     dmginfo:ScaleDamage(damage)
-- end


-- function PLUGIN:PlayerHurt( ply, attacker, health, damageTaken )
-- 	if ply:IsBot() then return end

-- 	if (ply:IsPlayer()) then
-- 		local equip_inv = ply:GetEquipInventory()
-- 		if not equip_inv then return end
-- 		local dmg = damageTaken/20

-- 		for i = 1, #HER do
-- 			local item = equip_inv:GetItemAtSlot(HER[i])

-- 			if item then
-- 				local wearc = item:GetData("wearcondition", 0)

-- 				if wearc > 0 then
-- 					if (wearc - dmg) > 0 then
-- 						item:SetData("wearcondition", wearc - dmg)
-- 					else
-- 						item:SetData("wearcondition", 0)
-- 					end
-- 				end
-- 			end
-- 		end
-- 	end
-- end