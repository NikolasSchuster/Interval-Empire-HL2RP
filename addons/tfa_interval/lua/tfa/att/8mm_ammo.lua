if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "8mm Ammo"
ATTACHMENT.ShortName = "8mm" --Abbreviation, 5 chars or less please
--ATTACHMENT.ID = "base" -- normally this is just your filename
ATTACHMENT.Description = {
 TFA.Attachments.Colors["-"], "25% less damage",
 TFA.Attachments.Colors["+"], "15% less spread",
 TFA.Attachments.Colors["+"], "Less Jam"
 }
ATTACHMENT.Icon = "entities/tfa_ammo_magnum.png" --Revers to label, please give it an icon though!  This should be the path to a png, like "entities/tfa_ammo_match.png"

ATTACHMENT.WeaponTable = {
	["Primary"] = {
		["Damage"] = function(wep,stat) return stat * 0.75 end,
                ["Spread"] = function( wep, stat ) return stat * 0.85 end,
		["IronAccuracy"] = function( wep, stat ) return stat * 0.75 end,
                ["JamChance"] = function( wep, stat ) return stat * 0.75 end,
                ["JamFactor"] = function( wep, stat ) return stat * 0.75 end
	}
}
if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end
