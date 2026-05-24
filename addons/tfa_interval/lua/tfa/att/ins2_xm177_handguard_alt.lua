if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Heat Shroud Handguard"
ATTACHMENT.Description = {
	TFA.AttachmentColors["="], "Cosmetic",
}
ATTACHMENT.Icon = "entities/ins2_xm177_handguard_alt.png"
ATTACHMENT.ShortName = "HEAT"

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