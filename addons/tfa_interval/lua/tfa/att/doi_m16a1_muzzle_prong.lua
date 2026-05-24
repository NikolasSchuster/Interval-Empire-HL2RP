if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "M16 Flash Hider"
ATTACHMENT.Description = {
	TFA.AttachmentColors["="], "3 prong style muzzle device from the original M16",
}
ATTACHMENT.Icon = "entities/doi_m16a1_muzzle_prong.png"
ATTACHMENT.ShortName = "PRONG"

ATTACHMENT.WeaponTable = {
	["Bodygroups_V"] = {
		[2] = 1
	},
	["Bodygroups_W"] = {
		[2] = 1
	},
}

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end