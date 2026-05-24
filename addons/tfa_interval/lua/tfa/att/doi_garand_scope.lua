if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "M1D Scope"
ATTACHMENT.Description = {
	TFA.AttachmentColors["+"], "4X Magnification",
}
ATTACHMENT.Icon = "entities/doi_garand_scope.png"
ATTACHMENT.ShortName = "M1D"

ATTACHMENT.Base = "ins2_scope_base"
ATTACHMENT.WeaponTable = {
	["VElements"] = {
		["scope"] = {
			["active"] = true,
			["ins2_sightanim_idle"] = "scope_idle",
			["ins2_sightanim_iron"] = "scope_zoom",
		}
	},
	["WElements"] = {
		["scope"] = {
			["active"] = true
		}
	},
	["Primary"] = {
		["IronAccuracy"] = function(wep, val) return val * 0.05 end,
	},
	["Secondary"] = {
		["ScopeZoom"] = function(wep, val) return 4 end,
		["IronFOV"] = function(wep, val) return 55 end
	},
	["INS2_SightVElement"] = "scope",
	["INS2_SightSuffix"] = "4X"
}

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end