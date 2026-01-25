
local PLUGIN = PLUGIN

ITEM.name = "Сейф"
ITEM.uniqueID = "container_safe"
ITEM.model = "models/willardnetworks/safe.mdl"
ITEM.width = 2
ITEM.height = 2
ITEM.description = "Нерушимый сейф, в котором безопасно хранить вещи."
ITEM.category = "Хранилище"

ITEM.functions.Place = {
	OnRun = function(itemTable)
		local client = itemTable.player
		local trace = client:GetEyeTraceNoCursor()
		
		if (trace.HitPos:Distance( client:GetShootPos() ) <= 100) then
			if !client.CantPlace then
				client.CantPlace = true
				client.spawningSafe = true
				client:ConCommand("gm_spawn "..itemTable.model )
				client.spawningSafe = nil
				
				timer.Simple(3, function()
					if client then
						client.CantPlace = false
					end
				end)
			else
				client:NotifyLocalized("Вам нужно подождать перед тем как вы сможете поставить это!..")
				return false
			end
		else
			client:NotifyLocalized("Вы не можете разместить его настолько далеко!..")
			return false
		end
	end
}