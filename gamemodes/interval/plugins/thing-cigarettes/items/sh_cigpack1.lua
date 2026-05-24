ITEM.name = "Сигареты"
ITEM.description = "Пачка сигарет с логотипом Альянса"
ITEM.model = "models/closedboxshit.mdl"
ITEM.category = "Полезное"
ITEM.price = 25
ITEM.chance = 25
-- ITEM.noDrop = false
ITEM.noSpawn = true
ITEM.cigarettes = 25
ITEM.cigItem = "cigarette"
ITEM.exRender = true

function ITEM:GetName()
	return self.name
end

function ITEM:GetDescription()
	return self.description
end

ITEM.functions.Smokes = {
	name = 'Достать сигарету',
    icon = 'icon16/pill.png',
	OnRun = function(item)
		local client = item.player

		local cigarettes = item:GetData("cigarettes", item.cigarettes)

		if cigarettes <= 0 then
			return false
		end

		cigarettes = cigarettes - 1

		item:SetData("cigarettes", cigarettes)
		client:EmitSound("weapons/fas2tfa/switch4.wav", 70, 65, 0.1)
		client:GetCharacter():GetInventory():Add(item.cigItem, 1)
		
        return false
	end,
	OnCanRun = function(item)
		return item:GetData("cigarettes", item.cigarettes) > 0
	end
}

if CLIENT then
	function ITEM:PopulateTooltip(tooltip)
		if self:GetData("cigarettes", self.cigarettes) then
			local row = tooltip:AddRowAfter( "description", "matchesInfo" )
            row:SetText(("Сигарет в пачке: %s шт."):format(self:GetData("cigarettes", self.cigarettes)))
            row:SetBackgroundColor( derma.GetColor( "Info", tooltip ) )
            row:SizeToContents()
		end
	end
else
    function ITEM:OnInstanced()
        self:SetData("cigarettes", self.cigarettes)
    end
end