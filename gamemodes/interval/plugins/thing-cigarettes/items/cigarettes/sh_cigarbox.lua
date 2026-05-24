ITEM.name = "Коробка кубинских сигар"
ITEM.description = "Деревянная коробка с десятью премиальными кубинскими сигарами. Предмет роскоши."
ITEM.model = "models/union/props/hartman_cigarbox_001.mdl"
ITEM.width = 2
ITEM.height = 1
ITEM.price = 1400
ITEM.category = "Полезное"
ITEM.cigars = 10
ITEM.cigItem = "cigar_cuban"

if CLIENT then
	function PLUGIN:PopulateItemTooltip( tooltip, item )
		if item.cigars then
			local row = tooltip:AddRowAfter( "description", "cigarsInfo" )
            row:SetText(("Сигар в коробке: %s"):format(item:GetData("cigars", item.cigars)))
            row:SetBackgroundColor( derma.GetColor( "Info", tooltip ) )
            row:SizeToContents()
		end
	end
else
    function ITEM:OnInstanced()
        self:SetData("cigars", self.cigars)
    end

	function ITEM:OnLoaded()
		if (!self:GetData("cigars")) then
			self:SetData("cigars", self.cigars)
		end
	end
end

ITEM.functions.TakeCigar = {
	name = "Взять сигару",
	icon = "icon16/pill.png",
	OnRun = function(item)
		local client = item.player
		local cigars = item:GetData("cigars", item.cigars)
		
		if cigars <= 0 then
			client:Notify("Коробка пуста!")
			return false
		end

		local char = client:GetCharacter()
		local inv = char:GetInventory()
		
		local cigItem = ix.item.list[item.cigItem]
		if (!cigItem) then return false end

		if (!inv:Add(cigItem.uniqueID, 1)) then
			client:Notify("Недостаточно места в инвентаре!")
			return false
		end

		item:SetData("cigars", cigars - 1)
		
		if cigars - 1 <= 0 then
			return true
		end
		
		return false
	end,
	OnCanRun = function(item)
		return not IsValid(item.entity)
	end
}
