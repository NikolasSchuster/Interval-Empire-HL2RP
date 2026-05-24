if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Miku Hatsune"
ATTACHMENT.Description = {
	Color(0, 255, 179), "- We're 100% MIKU.",
	Color(255, 255, 255), "- Me too."
}
ATTACHMENT.Icon = "entities/tfa_ins2_skin_mk18cqbr_miku.png"
ATTACHMENT.ShortName = "MIKU"

ATTACHMENT.WeaponTable = {
	["VElements"] = {
		["base1"] = {
			material = "models/tfa_ins2_wpns/mk18cqbrmiku/weapon_mk18_dm"
		},
		["base2"] = {
			material = "models/tfa_ins2_wpns/mk18cqbrmiku/weapon_mk18_dm"
		},
		["suppressor"] = {
			material = "models/tfa_ins2_wpns/mk18cqbrmiku/weapon_mk18_sil_dm"
		},
		["sights_folded"] = {
			material = "models/tfa_ins2_wpns/mk18cqbrmiku/weapon_mk18_sight_dm"
		}
	},
	["MaterialTable_V"] = {
		[1] = "models/tfa_ins2_wpns/mk18cqbrmiku/weapon_mk18_dm"
	}
}

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end