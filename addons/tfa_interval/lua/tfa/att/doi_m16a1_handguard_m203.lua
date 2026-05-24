if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "M203 Handguard"
ATTACHMENT.Description = {
	TFA.AttachmentColors["+"], "Allows the M203 40mm grenade launcher to be attached",
}
ATTACHMENT.Icon = "entities/doi_m16a1_handguard_m203.png"
ATTACHMENT.ShortName = "M203H"

ATTACHMENT.WeaponTable = {
	["Bodygroups_V"] = {
		[1] = 1
	},
	["Bodygroups_W"] = {
		[1] = 1
	},
}

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end