ITEM.name = "Жидкий экстракт"
ITEM.model = "models/willardnetworks/syringefull.mdl"
ITEM.description = "Одноразовое средство, которое сможет поднять человека из состояния присмерти (сильного кровотечения)."
ITEM.category = "Медикаменты"

ITEM.functions.Stabilize = { 
	name = "Вколоть",
	tip = "Вколоть шприц раненому напротив",
	icon = "icon16/user_add.png",
	OnRun = function(item)
		local player = item.player
		local trace = player:GetEyeTraceNoCursor()
		local target = trace.Entity

		if(!target.ixPlayer) then
			player:Notify("Вы должны смотреть на раненого!")
			return false
		end
	
		player:SetAction("Вкалываем...", 10)
		player:DoStaredAction(target, function()
			hook.Run("Revive", target.ixPlayer)
		end, 10)

	end,

	OnCanRun =  function(item)
		local ent = item.player:GetEyeTraceNoCursor().Entity
		
		return ent:IsRagdoll()
	end
}
