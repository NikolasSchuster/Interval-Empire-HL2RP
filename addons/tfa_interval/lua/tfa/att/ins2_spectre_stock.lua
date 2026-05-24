if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Unfolded Stock"
ATTACHMENT.Description = {
	TFA.AttachmentColors["="], "Unobstructed iron sights",
	TFA.AttachmentColors["-"], "5% higher zoom time",
}
ATTACHMENT.Icon = "entities/tfa_ins2_spectre_stock.png"
ATTACHMENT.ShortName = "STOCK"

ATTACHMENT.WeaponTable = {
	["VElements"] = {
		["rail_sights"] = {
			["active"] = true
		},
		["sights_folded"] = {
			["active"] = false
		},
	},
	["WElements"] = {
		["rail_sights"] = {
			["active"] = true
		},
		["sights_folded"] = {
			["active"] = false
		},
	},
	["IronSightTime"] = function( wep, val ) return val * 1.05 end,
}

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end
