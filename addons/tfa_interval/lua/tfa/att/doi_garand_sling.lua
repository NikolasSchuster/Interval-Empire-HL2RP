if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Rifle Sling"
ATTACHMENT.Description = {
	TFA.AttachmentColors["+"], "Faster draw and holster",
}
ATTACHMENT.Icon = "entities/doi_garand_sling.png"
ATTACHMENT.ShortName = "SLING"

ATTACHMENT.WeaponTable = {
	["VElements"] = {
		["sling"] = {
			["active"] = true
		}
	},
	["WElements"] = {
		["sling"] = {
			["active"] = true
		}
	},
	["SequenceTimeOverride"] = {
		["base_draw"] = 0.8,
		["base_holster"] = 0.6,
	},
}

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end