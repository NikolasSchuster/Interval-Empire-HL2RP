ATTRIBUTE.name = "Быстроходность"
ATTRIBUTE.description = "Вы настолько приисполнились в самопознании, что начали бегать быстрее."

function ATTRIBUTE:OnSetup(client, value)
	client:SetRunSpeed(ix.config.Get("runSpeed") + value)
end
