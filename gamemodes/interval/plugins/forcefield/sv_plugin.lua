function PLUGIN:SaveData()
	local fterminal_data = {}
	local forcefield_data = {}

	for _, terminal in ipairs(ents.FindByClass('ix_forcefield_terminal')) do
		if IsValid(terminal) then
			fterminal_data[#fterminal_data + 1] = {
				id = terminal:id(),
				position = terminal:GetPos(),
				angles = terminal:GetAngles()
			}
		end
	end

	for _, forcefield in ipairs(ents.FindByClass('ix_forcefield')) do
		if IsValid(forcefield) then
			forcefield_data[#forcefield_data + 1] = {
				id = forcefield:id(),
				mode = forcefield:GetMode(),
				position = forcefield:GetPos(),
				angles = forcefield:GetAngles(),
				//access = forcefield:GetAccess()
			}
		end
	end

	ix.data.Set(self.name .. '_fterminal_data', fterminal_data)
	ix.data.Set(self.name .. '_forcefield_data', forcefield_data)
end

function PLUGIN:LoadData()
	local fterminal_data = ix.data.Get(self.name .. '_fterminal_data') or {}
	for _, v in ipairs(fterminal_data) do
		local terminal = ents.Create('ix_forcefield_terminal')
		if IsValid(terminal) then
			terminal:SetPos(v.position)
			terminal:SetAngles(v.angles)
			terminal:Spawn()
			terminal:SetNetVar('id', v.id)
		end
	end

	local forcefield_data = ix.data.Get(self.name .. '_forcefield_data') or {}
	for _, v in ipairs(forcefield_data) do
		local forcefield = ents.Create('ix_forcefield')
		if IsValid(forcefield) then
			forcefield:SetPos(v.position)
			forcefield:SetAngles(v.angles)
			forcefield:Spawn()
			forcefield:SetNetVar('id', v.id)
			
			-- Capitalized Mode assuming standard convention; adjust if custom
			--if forcefield.Mode then
				forcefield:SetMode(v.mode)
			--end
			
			//if v.access then
			//	forcefield:SetAccess(v.access)
			//end
		end
	end
end
