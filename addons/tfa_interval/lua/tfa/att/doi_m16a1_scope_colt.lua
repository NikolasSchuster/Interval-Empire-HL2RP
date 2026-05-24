if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "3X Scope"
--ATTACHMENT.ID = "base" -- normally this is just your filename
ATTACHMENT.Description = { TFA.AttachmentColors["+"], "3x zoom", TFA.AttachmentColors["-"], "20% higher zoom time",  TFA.AttachmentColors["-"], "5% slower aimed walking" }
ATTACHMENT.Icon = "entities/ins2_si_c79.png" --Revers to label, please give it an icon though!  This should be the path to a png, like "entities/tfa_ammo_match.png"
ATTACHMENT.ShortName = "3X"
ATTACHMENT.Base = "ins2_scope_base"
ATTACHMENT.WeaponTable = {
	["VElements"] = {
		["scope_colt"] = {
			["active"] = true,
			["ins2_sightanim_idle"] = "elcan_idle",
			["ins2_sightanim_iron"] = "elcan_zoom",
		}
	},
	["WElements"] = {
		["scope_colt"] = {
			["active"] = true
		}
	},
	["Primary"] = {
		["IronAccuracy"] = function(wep, val) return val * 0.6 end,
	},
	["Secondary"] = {
		["ScopeZoom"] = function( wep, val ) return 4.5 end
	},
	["INS2_SightVElement"] = "scope_colt",
	["INS2_SightSuffix"] = "COLTSCOPE"
}

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end