if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "'Gras' Sword Bayonet"
ATTACHMENT.ShortName = "SBay"
ATTACHMENT.Description = {
	TFA.Attachments.Colors["+"], "1.5x bash damage", "1.5x bash reach", TFA.Attachments.Colors["-"], "Less Movement",
}
ATTACHMENT.Icon = "entities/gras_sword_bayonet.png"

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
			["value"] = "base_melee_bayonet",
		},
                             ["bash_empty"] = {
			["type"] = TFA.Enum.ANIMATION_SEQ,
			["value"] = "base_melee_bayonet_empty",
		},
	},
	["Secondary"] = {
		["BashDamage"] = function(wep, val) return val * 1.5 end,
		["BashLength"] = function(wep, val) return val * 1.5 end,
		["BashDamageType"] = DMG_SLASH,
                ["BashSound"] = Sound("weapons/tfa_nam_ithaca37/bayonet_draw_01.wav"),
		["BashHitSound"] = Sound("weapons/tfa_nam_ithaca37/bayonet_hitworld_01.wav"),
		["BashHitSound_Flesh"] = Sound("weapons/tfa_nam_ithaca37/bayonet_hitflesh_01.wav"),
	},
        ["MoveSpeed"] = function(wep,stat) return stat * 0.97 end,
	["IronSightsMoveSpeed"] = function(wep,stat) return stat * 0.97 end,
        ["SprintAnimation"] = {
		["loop"] = {
			["value"] = "base_sprint",
                                           ["value_empty"] = "base_sprint_empty",
		}
	}
}


if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end
