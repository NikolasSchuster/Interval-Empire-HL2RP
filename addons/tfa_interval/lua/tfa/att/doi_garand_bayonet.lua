if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Bayonet"
ATTACHMENT.Description = {
	TFA.AttachmentColors["="], "+zoom to use",
}
ATTACHMENT.Icon = "entities/doi_garand_bayonet.png"
ATTACHMENT.ShortName = "BAYO"

ATTACHMENT.WeaponTable = {
	["VElements"] = {
		["bayonet"] = {
			["active"] = true
		}
	},
	["WElements"] = {
		["bayonet"] = {
			["active"] = true
		}
	},
	["Animations"] = {
		["bash"] = {
			["type"] = TFA.Enum.ANIMATION_SEQ,
			["value"] = "base_melee_end",
		}
	},
	["SprintAnimation"] = {
		["loop"] = {
			["value"] = "base_sprint_bayonet",
		}
	},
	["Secondary"] = {
		["BashDamage"] = function(wep, val) return val * 3 end,
		["BashLength"] = function(wep, val) return val * 1.5 end,
		["BashDamageType"] = DMG_SLASH,
		["BashHitSound"] = Sound("TFA_DOI_GARAND.BayonetHitWorld"),
		["BashHitSound_Flesh"] = Sound("TFA_DOI_GARAND.BayonetHitFlesh"),
	},
}

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end