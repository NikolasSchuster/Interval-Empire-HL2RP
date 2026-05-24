if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Rusty"
ATTACHMENT.Description = {}
ATTACHMENT.Icon = "entities/tfa_ins2_sterling_rusty.png"
ATTACHMENT.ShortName = "RS"

ATTACHMENT.WeaponTable = {
	["MaterialTable_V"] = {
		[1] = "models/weapons/tfa_ins2/sterling/rusty/weapon_sterling_dm",
	},
	["MaterialTable_W"] = {
		[1] = "models/weapons/tfa_ins2/sterling/rusty/weapon_w_sterling_dm",
	},
	["VElements"] = {
		standard_barrel = {
			materials = {
				[1] = "models/weapons/tfa_ins2/sterling/rusty/weapon_sterling_dm"
			}
		},
		suppressor = {
			materials = {
				[1] = "models/weapons/tfa_ins2/sterling/rusty/upgrades/weapon_sterling_attach_dm"
			}
		},
		rail_sights = {
			materials = {
				[1] = "models/weapons/tfa_ins2/sterling/rusty/upgrades/weapon_sterling_attach_dm"
			}
		},
		laser = {
			materials = {
				[1] = "models/weapons/tfa_ins2/sterling/rusty/upgrades/weapon_sterling_attach_dm"
			}
		},
		flashlight = {
			materials = {
				[2] = "models/weapons/tfa_ins2/sterling/rusty/upgrades/weapon_sterling_attach_dm"
			}
		},
	},
	["WElements"] = {
		standard_barrel = {
			materials = {
				[1] = "models/weapons/tfa_ins2/sterling/rusty/weapon_w_sterling_dm"
			}
		},
		suppressor = {
			materials = {
				[1] = "models/weapons/tfa_ins2/sterling/rusty/upgrades/weapon_w_sterling_attach_dm"
			}
		},
		rail_sights = {
			materials = {
				[1] = "models/weapons/tfa_ins2/sterling/rusty/upgrades/weapon_w_sterling_attach_dm"
			}
		},
	}
}

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end
