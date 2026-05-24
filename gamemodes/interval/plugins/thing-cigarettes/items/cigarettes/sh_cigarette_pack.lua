ITEM.name = "Пачка обычных сигарет"
ITEM.description = "Пачка из двадцати сигарет. Качественный довоенный табак."
ITEM.model = "models/willardnetworks/cigarettes/cigarette_pack.mdl"
ITEM.width = 1
ITEM.height = 1
ITEM.price = 450
ITEM.category = "Полезное"
ITEM.cigarettes = 20
ITEM.cigItem = "cigarette_willard"

if CLIENT then
	function PLUGIN:PopulateItemTooltip( tooltip, item )
		if item.cigarettes then
			local row = tooltip:AddRowAfter( "description", "cigarettesInfo" )
            row:SetText(("Сигарет в пачке: %s"):format(item:GetData("cigarettes", item.cigarettes)))
            row:SetBackgroundColor( derma.GetColor( "Info", tooltip ) )
            row:SizeToContents()
		end
	end
else
    function ITEM:OnInstanced()
        self:SetData("cigarettes", self.cigarettes)
    end

	function ITEM:OnLoaded()
		if (!self:GetData("cigarettes")) then
			self:SetData("cigarettes", self.cigarettes)
		end
	end
end

ITEM.functions.TakeCigarette = {
	name = "Взять сигарету",
	icon = "icon16/pill.png",
	OnRun = function(item)
		local client = item.player
		local cigarettes = item:GetData("cigarettes", item.cigarettes)
		
		if cigarettes <= 0 then
			client:Notify("Пачка пуста!")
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

		item:SetData("cigarettes", cigarettes - 1)
		
		if cigarettes - 1 <= 0 then
			return true
		end
		
		return false
	end,
	OnCanRun = function(item)
		return not IsValid(item.entity)
	end
}
