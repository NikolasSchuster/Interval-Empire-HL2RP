local meta = FindMetaTable("Player")

--
function meta:SH_NearAccessoryVendor()
	if (SH_ACC.FreeAccess) then
		return true
	end

	local pos = self:GetPos()
	for _, v in ipairs (ents.FindByClass("npc_accessory_vendor")) do
		if (v:GetPos():Distance(pos) <= 256) then
			return true
		end
	end

	return false
end

function meta:SH_HasAccessoryChanger()
	local swep = self:GetActiveWeapon()
	if (IsValid(swep) and swep:GetClass() == "sh_accessory_changer") then
		return swep
	end

	return false
end

function meta:SH_HasAccessoryItem(id)
	local acc = SH_ACC:GetAccessory(id)
	if not acc then return end

	local character = self:GetCharacter()
	if not character then return false end

	local hasItem = false
	local inventory = character:GetInventory()
	if not inventory then return false end

	for k, v in pairs(inventory:GetItems()) do
		if v.accessory and v.accessory == id then
			hasItem = v
			break
		end
	end

	return hasItem
end

function meta:SH_HasAccessory(id)
	if (!self.SH_AccessoryInfo) then
		return false
	end

	return self.SH_AccessoryInfo.inventory[id] ~= nil
end

function meta:SH_HasAccessoryEquipped(id)
	if (!self.SH_AccessoryInfo) then
		return false
	end

	return self.SH_AccessoryInfo.equipped[id] ~= nil
end

function meta:SH_CanAdjustAccessories()
	local ap = SH_ACC.AllowAdjustingPlayers[self:SteamID()]
	if (ap ~= nil) then
		return ap
	end

	local au = SH_ACC.AllowAdjustingUsergroups[self:GetUserGroup()]
	if (au ~= nil) then
		return au
	end

	return SH_ACC.AllowAdjusting
end

function meta:SH_GetAccessoryPurchaseFrac()
	return SH_ACC.PurchaseFracPlayers[self:SteamID()] or SH_ACC.PurchaseFracUsergroups[self:GetUserGroup()] or SH_ACC.PurchaseFrac
end

function meta:SH_GetAccessorySellFrac()
	return SH_ACC.SellFracPlayers[self:SteamID()] or SH_ACC.SellFracUsergroups[self:GetUserGroup()] or SH_ACC.SellFrac
end

function meta:SH_GetAccessoryAdjustFactor()
	return SH_ACC.AdjustFactorPlayers[self:SteamID()] or SH_ACC.AdjustFactorUsergroups[self:GetUserGroup()] or SH_ACC.AdjustFactor
end

function meta:SH_GetAccessoryLimit()
	return SH_ACC.MaximumWearablePlayers[self:SteamID()] or SH_ACC.MaximumWearableUsergroups[self:GetUserGroup()] or SH_ACC.MaximumWearable
end

function meta:SH_CanSellAccessories()
	local sp = SH_ACC.AllowSellingPlayers[self:SteamID()]
	if (sp ~= nil) then
		return sp
	end

	local su = SH_ACC.AllowSellingUsergroups[self:GetUserGroup()]
	if (su ~= nil) then
		return su
	end

	return SH_ACC.AllowSelling
end

function meta:SH_GetNumEquippedAccessories()
	if (!self.SH_AccessoryInfo) then
		return 0
	end

	return table.Count(self.SH_AccessoryInfo.equipped)
end

-- DarkRP 2.4.3 compatibility
function SH_ACC.CanAfford(ply, i)
	if VOIDONATE then
		return ply:DonateFunds() >= i
	end

	return false
end

-- boo
local function attachCurrency(str)
	local config = GAMEMODE.Config
	if (!config) then
		str = tonumber(str)
		return PL_VOIDONATE(str)
	end

	local cr = config.currency or "$"
	return config.currencyLeft and cr .. str or str .. cr
end

function SH_ACC.formatMoney(n)
	return PL_VOIDONATE(n)
end