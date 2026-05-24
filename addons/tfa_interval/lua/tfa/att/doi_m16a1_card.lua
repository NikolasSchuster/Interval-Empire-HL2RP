if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Ace of Hearts"
ATTACHMENT.Description = {
	TFA.AttachmentColors["="], "Cosmetic",
}
ATTACHMENT.Icon = "entities/doi_m16a1_card.png"
ATTACHMENT.ShortName = "CARD"

ATTACHMENT.WeaponTable = {
	["VElements"] = {
		["card"] = {
			["active"] = true
		},
	},
	["WElements"] = {
		["card"] = {
			["active"] = true
		},
	},
}

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end