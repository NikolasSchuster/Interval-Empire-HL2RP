local PLUGIN = PLUGIN

PLUGIN.name = "Ration Dispenser Replacer"
PLUGIN.author = "Fruity"
PLUGIN.description = "Makes ration dispenser work the way we want."
PLUGIN.TIMER_DELAY = 60 -- tick every minute

ix.config.Add("rationCreditCap", 75, "Максимальное количество кредитов которое личность может иметь при себе чтобы всё ещё иметь возможность получать кредиты из рационов.", nil, {
	data = {min = 0, max = 500},
	category = "economy"
})

ix.config.Add("rationLoyalistCapMult", 2, "Множитель для порога рационных кредитов для лоялистов третьего уровня и выше.", nil, {
	data = {min = 0, max = 10},
	category = "economy"
})

ix.lang.AddTable("russian", {
	creditCapReached = "Вы достигли порога кредитов, рационные кредиты не были выданы.",
	creditCapWages = "Вы достигли порога кредитов, но было выдано %d кредитов из зарплаты."
})

if (SERVER) then
	ix.log.AddType("ixRationsToggleDispenser", function(client, bOn)
		return string.format("%s %s раздатчик рационов.", client:Name(), bOn and "включил" or "выключил")
	end)

	ix.log.AddType("ixRationsCoupon", function(client, amount)
		return string.format("%s воспользовался купоном у раздатчика рационов, получив %d кредитов.", client:Name(), amount)
	end)

	ix.log.AddType("ixRationDispensing", function(client, amount, wages, ration)
		return string.format("%s получил свой рацион, получая %d кредитов, %d зарплаты и %s в рационе.", client:Name(), amount, wages, ration)
	end)

	function PLUGIN:ClientNextUsageTick(client)
		local character = client:GetCharacter()

		if (!character) then return end
		for _, v in ipairs(character:GetInventory():GetItemsByUniqueID("id_card")) do
			if (v:GetData("active") == false) then continue end

			local progress = v:GetData("nextRationTime", 60 * ix.config.Get("rationInterval"))
			v:SetData("nextRationTime", progress + 1)
		end
	end

	function PLUGIN:PlayerLoadedCharacter(client, character)
		local uniqueID = "ixDispenserTimer" .. client:UniqueID()

		if timer.Exists(uniqueID) then
			timer.Remove(uniqueID)
		end

		timer.Create(uniqueID, PLUGIN.TIMER_DELAY, 0, function()
			if (IsValid(client)) then
				PLUGIN:ClientNextUsageTick(client)
			else
				timer.Remove(uniqueID)
			end
		end)
	end
end
