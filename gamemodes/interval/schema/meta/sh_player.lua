local playerMeta = FindMetaTable("Player")

function playerMeta:IsCombine()
	local faction = self:Team()
	return faction == FACTION_CP or faction == FACTION_OVERWATCH or faction == FACTION_GUN or faction == FACTION_SOB or faction == FACTION_TSU or faction == FACTION_SAK or faction == FACTION_TETR or faction == FACTION_PROTOTYPE or faction == FACTION_OVB or faction == FACTION_HELIX or faction == FACTION_CMB or faction == FACTION_CMD or faction == FACTION_SEEKER or faction == FACTION_ACD or faction == FACTION_NOVA or faction == FACTION_SHADOW or faction == FACTION_STORM or faction == FACTION_KING or faction == FACTION_SPECTOR or faction == FACTION_NIGHTMARES or faction == FACTION_SHORI or faction == FACTION_HEAVEN
end

function playerMeta:IsCP()
    local faction = self:Team()
    local factionTable = ix.faction.Get(faction)
    return factionTable and factionTable.isCombineFaction and factionTable.isCombineFaction == true and true or (faction == FACTION_CP or faction == FACTION_SOB or faction == FACTION_TSU or faction == FACTION_OVB or faction == FACTION_HELIX or faction == FACTION_CMB or faction == FACTION_CMD or faction == FACTION_SEEKER or faction == FACTION_OVERSEER)
end



function playerMeta:IsOTA()
    local faction = self:Team()
    local factionTable = ix.faction.Get(faction)
    return factionTable and factionTable.isCombineFaction and factionTable.isCombineFaction == true and true or (faction == FACTION_OVERWATCH or faction == FACTION_SAK or faction == FACTION_TETR or faction == FACTION_ACD or faction == FACTION_NOVA or faction == FACTION_PHANTOM or faction == FACTION_SHADOW or faction == FACTION_STORM or faction == FACTION_KING or faction == FACTION_SPECTOR or faction == FACTION_NIGHTMARES or faction == FACTION_SHORI or faction == FACTION_HEAVEN)
end

function playerMeta:IsConscipts()
    local faction = self:Team()
    local factionTable = ix.faction.Get(faction)
    return factionTable and factionTable.isCombineFaction and factionTable.isCombineFaction == true and true or (FACTION_CONSCRIPT or faction == FACTION_PROTOTYPE)
end

function playerMeta:IsDispatch()
	local name = self:Name()
	local faction = self:Team()
	local bStatus = faction == FACTION_OVERWATCH

	if (!bStatus) then
		for k, v in ipairs({ "SCN", "DvL", "SeC" }) do
			if (Schema:IsCombineRank(name, v)) then
				bStatus = true

				break
			end
		end
	end

	return bStatus
end
