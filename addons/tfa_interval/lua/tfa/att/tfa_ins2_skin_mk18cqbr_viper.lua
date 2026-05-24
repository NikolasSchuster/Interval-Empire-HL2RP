if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "The Viper"
ATTACHMENT.Description = {
	Color(221, 255, 167), "- We're 100% VIPER.",
	Color(255, 255, 255), "- Me too."
}
ATTACHMENT.Icon = "entities/tfa_ins2_skin_mk18cqbr_viper.png"
ATTACHMENT.ShortName = "VIPER"

ATTACHMENT.WeaponTable = {
	["VElements"] = {
		["base1"] = {
			material = "models/tfa_ins2_wpns/mk18cqbrviper/weapon_mk18_dm"
		},
		["base2"] = {
			material = "models/tfa_ins2_wpns/mk18cqbrviper/weapon_mk18_dm"
		},
		["suppressor"] = {
			material = "models/tfa_ins2_wpns/mk18cqbrviper/weapon_mk18_sil_dm"
		},
		["sights_folded"] = {
			material = "models/tfa_ins2_wpns/mk18cqbrviper/weapon_mk18_sight_dm"
		}
	},
	["MaterialTable_V"] = {
		[1] = "models/tfa_ins2_wpns/mk18cqbrviper/weapon_mk18_dm"
	},
	["MaterialTable_W"] = {
		[1] = "models/tfa_ins2_wpns/mk18cqbrviper/weapon_w_mk18_dm"
	}
}

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end