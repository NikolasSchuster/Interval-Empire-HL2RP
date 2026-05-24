if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Sling Wrapped"
ATTACHMENT.Description = {
	TFA.AttachmentColors["="], "Cosmetic",
}
ATTACHMENT.Icon = "entities/doi_m16a1_sling.png"
ATTACHMENT.ShortName = "SLING"

ATTACHMENT.WeaponTable = {
	["VElements"] = {
		["sling"] = {
			["active"] = true
		},
	},
	["WElements"] = {
		["sling"] = {
			["active"] = true
		},
	},
}

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end