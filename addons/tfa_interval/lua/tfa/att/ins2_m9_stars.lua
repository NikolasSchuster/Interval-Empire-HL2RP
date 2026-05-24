if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Samurai Edge Classic"
ATTACHMENT.Description = {}
ATTACHMENT.Icon = "entities/tfa_ins2_m9_stars.png"
ATTACHMENT.ShortName = "S.T.A.R.S."

ATTACHMENT.WeaponTable = {
	["MaterialTable_V"] = {
		[1] = "models/weapons/tfa_ins2/m9/stars/weapon_m9_dm",
	},
	["MaterialTable_W"] = {
		[1] = "models/weapons/tfa_ins2/m9/stars/weapon_w_m9_dm",
		[2] = "models/weapons/tfa_ins2/m9/stars/weapon_m9_dm",
	}
}

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end
