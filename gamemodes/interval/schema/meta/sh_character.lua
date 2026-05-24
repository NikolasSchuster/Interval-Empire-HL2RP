
local CHAR = ix.meta.character

function CHAR:IsCombine()
	local faction = self:GetFaction()
	return faction == FACTION_CP or faction == FACTION_OVERWATCH or faction == FACTION_GUN or faction == FACTION_SOB or faction == FACTION_TSU or faction == FACTION_SAK or faction == FACTION_TETR or faction == FACTION_PROTOTYPE or faction == FACTION_OVB or faction == FACTION_HELIX or faction == FACTION_CMB or faction == FACTION_CMD or faction == FACTION_SEEKER or faction == FACTION_ACD or faction == FACTION_SHADOW or faction == FACTION_STORM or faction == FACTION_SPECTOR or faction == FACTION_KING or faction == FACTION_NOVA or faction == FACTION_NIGHTMARES or faction == FACTION_SHORI or faction == FACTION_HEAVEN
end
