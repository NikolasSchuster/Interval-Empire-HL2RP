local PLUGIN = PLUGIN
local overlays = {
	[10] = "morganicism/metroredux/gasmask/metromask6",
	[20] = "morganicism/metroredux/gasmask/metromask5",
	[40] = "morganicism/metroredux/gasmask/metromask4",
	[60] = "morganicism/metroredux/gasmask/metromask3",
	[80] = "morganicism/metroredux/gasmask/metromask2",
	[100] = "morganicism/metroredux/gasmask/metromask1",
}

function PLUGIN:RenderScreenspaceEffects()
	local equip_inv = LocalPlayer().GetEquipInventory and LocalPlayer():GetEquipInventory()
	if not equip_inv then return end

    local item = equip_inv:GetItemAtSlot("head_gasmask")
    if not item then return end
	local armorHealth = item:GetData("wearcondition", 100)

	for num, overlay in pairs(overlays) do
		if armorHealth <= num then
			DrawMaterialOverlay(overlay, 0.2)
			break
		end
	end
end