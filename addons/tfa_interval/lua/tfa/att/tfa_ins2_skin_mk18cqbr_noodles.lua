if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Noodles"
ATTACHMENT.Description = {
	Color(209, 135, 135), "- We're 100% NOODLES.",
	Color(255, 255, 255), "- Me too."
}
ATTACHMENT.Icon = "entities/tfa_ins2_skin_mk18cqbr_noodles.png"
ATTACHMENT.ShortName = "NOODLES"

ATTACHMENT.WeaponTable = {
	["VElements"] = {
		["base1"] = {
			material = "models/tfa_ins2_wpns/mk18cqbrnoodles/weapon_mk18_dm"
		},
		["base2"] = {
			material = "models/tfa_ins2_wpns/mk18cqbrnoodles/weapon_mk18_dm"
		}
	},
	["MaterialTable_V"] = {
		[1] = "models/tfa_ins2_wpns/mk18cqbrnoodles/weapon_mk18_dm"
	}
}

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end