if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Inox"
ATTACHMENT.Description = {}
ATTACHMENT.Icon = "entities/tfa_ins2_m9_inox.png"
ATTACHMENT.ShortName = "Inox"

ATTACHMENT.WeaponTable = {
	["MaterialTable_V"] = {
		[1] = "models/weapons/tfa_ins2/m9/inox/weapon_m9_dm",
	},
	["MaterialTable_W"] = {
		[1] = "models/weapons/tfa_ins2/m9/inox/weapon_w_m9_dm",
		[2] = "models/weapons/tfa_ins2/m9/inox/weapon_m9_dm",
	}
}

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end
