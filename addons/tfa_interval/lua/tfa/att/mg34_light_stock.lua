if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "FORGE TAC Ultralight"
--ATTACHMENT.ID = "base" -- normally this is just your filename
ATTACHMENT.Description = { TFA.AttachmentColors["+"], "Increase Movement Speed by 20%",TFA.AttachmentColors["-"], "Increase Recoil by 15%",TFA.AttachmentColors["-"], "Increase Spread by 10%" }
ATTACHMENT.Icon = "entities/mg34_light.png" --Revers to label, please give it an icon though!  This should be the path to a png, like "entities/tfa_ammo_match.png"
ATTACHMENT.ShortName = "Stock"

ATTACHMENT.WeaponTable = {
	["Bodygroups_V"] = {
		[1] = 1,
		},
	["Bodygroups_W"] = {
		[1] = 1,
		},
		["Primary"] = {
		["KickUp"] = function(wep,stat) return stat * 1.15 end,
		["KickDown"] = function(wep,stat) return stat * 1.15 end,
		["Spread"] = function(wep,stat) return stat * 1.1 end,
	},
	["MoveSpeed"] = 0.84,
}

function ATTACHMENT:Attach(wep)
	wep.Silenced = false
	wep:SetSilenced(wep.Silenced)
end

function ATTACHMENT:Detach(wep)
	wep.Silenced = false
	wep:SetSilenced(wep.Silenced)
end

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end
