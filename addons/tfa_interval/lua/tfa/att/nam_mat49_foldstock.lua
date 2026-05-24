if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Folded Stock"
ATTACHMENT.ShortName = "FOLD" --Abbreviation, 5 chars or less please
--ATTACHMENT.ID = "base" -- normally this is just your filename
ATTACHMENT.Description = {
 TFA.Attachments.Colors["+"], "Greatly Higher Moving Speed",
 TFA.Attachments.Colors["+"], "Lower Ironsights Recoil",
 TFA.Attachments.Colors["-"], "Decentered Sights",
 TFA.Attachments.Colors["-"], "Higher Recoil"
 }
ATTACHMENT.Icon = "entities/tfa_mat49_stock.png" --Revers to label, please give it an icon though!  This should be the path to a png, like "entities/tfa_ammo_match.png"

ATTACHMENT.WeaponTable = {
	["IronSightsPos"] = function( wep, val ) return Vector{ 5, -2, 0 } or val end,
	["IronRecoilMultiplier"] = function( wep, val ) return 0.5 or val end,
	["MoveSpeed"] = function( wep, val ) return 1 or val end,
	["IronSightsMoveSpeed"] = function( wep, val ) return 1 or val end,
	["Primary"] = {
		["KickUp"] = function( wep, stat ) return stat * 1.45 end,
		["KickDown"] = function( wep, stat ) return stat * 1.05 end
	}
}
