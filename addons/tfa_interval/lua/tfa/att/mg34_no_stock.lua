if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "No Stock"
--ATTACHMENT.ID = "base" -- normally this is just your filename
ATTACHMENT.Description = { TFA.AttachmentColors["+"], "Increase Movement Speed by 43%",TFA.AttachmentColors["-"], "Increase Recoil by 23%",TFA.AttachmentColors["-"], "Increase Spread by 28%" }
ATTACHMENT.Icon = "entities/mg34_nostock.png" --Revers to label, please give it an icon though!  This should be the path to a png, like "entities/tfa_ammo_match.png"
ATTACHMENT.ShortName = "Stock"

ATTACHMENT.WeaponTable = {
	["Bodygroups_V"] = {
		[1] = 2,
		},
	["Bodygroups_W"] = {
		[1] = 2,
		},
		["Primary"] = {
		["KickUp"] = function(wep,stat) return stat * 1.23 end,
		["KickDown"] = function(wep,stat) return stat * 1.23 end,
		["Spread"] = function(wep,stat) return stat * 1.28 end,
	},
	["MoveSpeed"] = 1,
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
