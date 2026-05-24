if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Dark Desert Marpat Camo"
ATTACHMENT.Description = {
	Color(209, 195, 135), "- We're 100% MARPAT.",
	Color(255, 255, 255), "- Me too."
}
ATTACHMENT.Icon = "entities/tfa_ins2_skin_mk18cqbr_marpat.png"
ATTACHMENT.ShortName = "MARPAT"

ATTACHMENT.WeaponTable = {
	["VElements"] = {
		["base1"] = {
			material = "models/tfa_ins2_wpns/mk18cqbrmarpat/weapon_mk18_dm"
		},
		["base2"] = {
			material = "models/tfa_ins2_wpns/mk18cqbrmarpat/weapon_mk18_dm"
		}
	},
	["MaterialTable_V"] = {
		[1] = "models/tfa_ins2_wpns/mk18cqbrmarpat/weapon_mk18_dm"
	}
}

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end