ITEM.name = "Спички"
ITEM.model = "models/hls/alyxports/matchbox_0.mdl"
ITEM.description = "Коробок со спичками. Они слегка отсыревшие, но всё ещё пригодные для использования"
ITEM.width = 1
ITEM.height = 1
ITEM.price = 5
ITEM.chance = 50
ITEM.category = "Лут - Мусор"
ITEM.matchesCount = 20

if CLIENT then
	function PLUGIN:PopulateItemTooltip( tooltip, item )
		if item.matchesCount then
			local row = tooltip:AddRowAfter( "description", "matchesInfo" )
            row:SetText(("Спичек в коробке: %s"):format(item:GetData("matches", item.matchesCount)))
            row:SetBackgroundColor( derma.GetColor( "Info", tooltip ) )
            row:SizeToContents()
		end
	end
else
    function ITEM:OnInstanced()
        self:SetData("matches", math.random(0, self.matchesCount))
    end
end

ITEM.functions.Smoke = {
    name = 'Подкурить сигарету',
      icon = 'icon16/fire.png',
    OnRun = function(item)
      local client = item.player
      local cigarette = client:HasCigarette()

      if not cigarette then client:SideTip(TIP_ERROR, "У тебя нет сигареты во рту!")  return false end
      if client:GetNetVar("smoking", nil) then client:Notify("У тебя уже есть зажжённая сигарета!") return false end

      local matches = item:GetData("matches", item.matchesCount)
      matches = matches - 1
      item:SetData("matches", matches)

      if matches <= 0 then
        item:Remove()
      end

      client:EmitSound("interval/matches.mp3", 70, 100, 1)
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