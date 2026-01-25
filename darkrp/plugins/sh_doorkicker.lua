PLUGIN.name = "Doorkick"
PLUGIN.author = "B4tr1p"
PLUGIN.description = "Adds doorkick to the server."


ix.config.Add("strneeded", 0, "How much strength is needed to kick a dor.", nil, {
	data = {min = 0, max = 30.0, decimals = 1},
	category = "Doorkick"
})


ix.config.Add("combineonly", false, "Whether or not doorkick is restricted to combines the server.", nil, {
	category = "Doorkick"
})


ix.command.Add("Doorkick", {
    description = "Выбей эту дверь!",
    adminOnly = FALSE,

	OnRun = function(self, client, arguments)

		-- Get the door the player is looking at.
		local entity = client:GetEyeTrace().Entity
		local current = client:GetLocalVar("str", 0)
		-- Validate it is a door.
		print(ix.config.Get("combineonly", false) )
		print(client:IsCombine())
	if(ix.config.Get("combineonly", false)) then
		if(client:IsCombine()) then
					if (IsValid(entity) and entity:IsDoor() and !entity:GetNetVar("disabled")) then
						if (client:GetPos():Distance(entity:GetPos())< 100) then	
							if (client:GetCharacter():GetAttribute("str", 0)) then
								if(current < 95) then		
									print(client:GetCharacter():GetAttribute("str", 0))
								--	 client:ForceSequence("adoorkick") --Влетает с ноги так ещё и со звуками проходит вперёд, забаговано, не ставить без костыля
									client:ForceSequence("kickdoorbaton")
									timer.Simple( 0.8, function()
											
									entity:Fire("unlock")
									entity:Fire("open")
									entity:EmitSound("physics/wood/wood_plank_break1.wav", 100, 100)
									end )
								else
									client:Notify("Не хватает стамины!")
								end
							else
								client:Notify("Ты недостаточно силён!")
							end
						else
							client:Notify("Подойди ближе!")
						end
					else
						client:Notify("Смотри на дверь!")
					end
		else
		client:Notify("You are not a combine")
		end
	else
		if (IsValid(entity) and entity:IsDoor() and !entity:GetNetVar("disabled")) then
			if (client:GetPos():Distance(entity:GetPos())< 100) then	
				if (client:GetCharacter():GetAttribute("str", 0)) then
					if(current > 0) then		
						print(client:GetCharacter():GetAttribute("str", 0))
					
					--	 client:ForceSequence("adoorkick") --Влетает с ноги так ещё и со звуками проходит вперёд, забаговано, не ставить без костыля
					--	client:ForceSequence("kickdoor")
						client:ForceSequence("kickdoorbaton")
						timer.Simple( 0.5, function()
											
									entity:Fire("unlock")
									entity:Fire("open")
									end )
					else
						client:Notify("You don't have enough stamina!5")
					end
				else
					client:Notify("You are not strong enough to perform this action!6")
				end
			else
				client:Notify("You are not close enough!7")
			end
		else
			client:Notify("You are not looking at a door!8")
		end
	end
    end
})