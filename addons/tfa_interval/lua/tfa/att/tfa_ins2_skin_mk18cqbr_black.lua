if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Plain Black"
ATTACHMENT.Description = {
	Color(0, 0, 0), "- We're 100% BLACK.",
	Color(255, 255, 255), "- Me too."
}
ATTACHMENT.Icon = "entities/tfa_ins2_skin_mk18cqbr_black.png"
ATTACHMENT.ShortName = "BLACK"

ATTACHMENT.WeaponTable = {
	["VElements"] = {
		["base1"] = {
			material = "models/tfa_ins2_wpns/mk18cqbrblack/weapon_mk18_dm"
		},
		["base2"] = {
			material = "models/tfa_ins2_wpns/mk18cqbrblack/weapon_mk18_dm"
		},
		["sights_folded"] = {
			material = "models/tfa_ins2_wpns/mk18cqbrblack/weapon_mk18_sight_dm"
		}
	},
	["MaterialTable_V"] = {
		[1] = "models/tfa_ins2_wpns/mk18cqbrblack/weapon_mk18_dm"
	},
	["MaterialTable_W"] = {
		[1] = "models/tfa_ins2_wpns/mk18cqbrblack/weapon_w_mk18_dm"
	}
}

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end