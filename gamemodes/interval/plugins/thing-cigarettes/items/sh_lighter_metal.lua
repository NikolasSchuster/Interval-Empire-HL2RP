ITEM.name = "Металлическая зажигалка"
ITEM.model = "models/willardnetworks/cigarettes/zippo.mdl"
ITEM.description = "Качественная металлическая зажигалка с бензиновой заправкой. Надежная и долговечная."
ITEM.width = 1
ITEM.height = 1
ITEM.price = 80
ITEM.category = "Полезное"
ITEM.lighterFuel = 200

if CLIENT then
	function PLUGIN:PopulateItemTooltip( tooltip, item )
		if item.lighterFuel then
			local row = tooltip:AddRowAfter( "description", "lighterInfo" )
            row:SetText(("Топлива: %s%%"):format(item:GetData("fuel", item.lighterFuel)))
            row:SetBackgroundColor( derma.GetColor( "Info", tooltip ) )
            row:SizeToContents()
		end
	end
else
    function ITEM:OnInstanced()
        self:SetData("fuel", self.lighterFuel)
    end
end

ITEM.functions.Light = {
    name = 'Подкурить сигарету',
    icon = 'icon16/fire.png',
    OnRun = function(item)
      local client = item.player
      local cigarette = client:HasCigarette()

      if not cigarette then client:SideTip(TIP_ERROR, "У тебя нет сигареты во рту!") return false end
      if client:GetNetVar("smoking", nil) then client:Notify("У тебя уже есть зажжённая сигарета!") return false end

      local fuel = item:GetData("fuel", item.lighterFuel)
      fuel = fuel - 3
      item:SetData("fuel", fuel)

      if fuel <= 0 then
        client:Notify("Зажигалка закончилась! Нужно заправить.")
        item:SetData("fuel", 0)
      end

      client:EmitSound("interval/lighter_metal.mp3", 70, 100, 1)
      client:SetNetVar("smoking", true)

      if cigarette == "cigar_cuban" then
        StartCigarDurability(client, cigarette)
        timer.Create("ixCigarette." .. client:SteamID64(), 300, 1, function()
          if IsValid(client) then
            if timer.Exists("ixCigarDurability." .. client:SteamID64()) then
              timer.Remove("ixCigarDurability." .. client:SteamID64())
            end
            local char = client:GetCharacter()
            if char then
              local inv = char:GetInventory()
              for _, v in pairs(inv:GetItems()) do
                if v.accessory == cigarette and v.maxDurability then
                  v:SetData("isLit", false)
                  break
                end
              end
            end
            client:SH_UnequipAccessory(cigarette)
          end
        end)
      else
        timer.Create("ixCigarette." .. client:SteamID64(), 120, 1, function()
          if IsValid(client) then
            client:SH_UnequipAccessory(cigarette)
          end
        end)
      end

      return false
    end
}
