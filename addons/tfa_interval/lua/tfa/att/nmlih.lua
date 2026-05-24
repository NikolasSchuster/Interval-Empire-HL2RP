if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Tactical Flashlight Attachment" --no more light in hell --fuckinog idiot
--ATTACHMENT.ID = "base" -- normally this is just your filename

ATTACHMENT.Icon = "entities/flask.png" --Revers to label, please give it an icon though!  This should be the path to a png, like "entities/tfa_ammo_match.png"
ATTACHMENT.ShortName = "FLASH"

ATTACHMENT.WeaponTable = {
["VElements"] = {
		["flaslight"] = { --purposely typo'd to prevent any mixups
			["active"] = true
		}
	},
	["WElements"] = {
		["flaslight"] = {
			["active"] = true
		}
	},
	["FlashlightAttachment"] = 1,
	["FlashlightDistance"] = 12 * 205,
	["FlashlightBrightness"] = 1, --this doesn't do anything seemingly?? idfk
	["FlashlightFOV"] = 70,
	["FlashlightMaterial"] = "effects/flashlight001.vmt",
	["FlashlightSoundToggleOn"] = Sound("TFA_EFT.FlashlightOn"),
	["FlashlightSoundToggleOff"] = Sound("TFA_EFT.FlashlightOff")
}

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end