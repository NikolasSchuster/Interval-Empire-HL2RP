if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Rifle Wrap"
ATTACHMENT.Description = {
	TFA.AttachmentColors["="], "Sniper camouflage",
}
ATTACHMENT.Icon = "entities/doi_garand_clothwrap.png"
ATTACHMENT.ShortName = "WRAP"

ATTACHMENT.WeaponTable = {
	["VElements"] = {
		["clothwrap"] = {
			["active"] = true
		}
	},
	["WElements"] = {
		["clothwrap"] = {
			["active"] = true
		}
	},
}

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end