if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Garand Thumb"
ATTACHMENT.Description = {
	TFA.AttachmentColors["-"], "Reloading is painful",
}
ATTACHMENT.Icon = "entities/doi_garand_thumb.png"
ATTACHMENT.ShortName = "THUMB"

ATTACHMENT.WeaponTable = {
	["Animations"] = {
		["reload_empty"] = function(wep, _val)
			local val = table.Copy(_val)
			if val.type == TFA.Enum.ANIMATION_SEQ then
				val.value = val.value .. "_garandthumb"
			else
				val.type = TFA.Enum.ANIMATION_SEQ --Sequence or act
				val.value = "base_reload_empty_garandthumb"
			end
			return (wep:CheckVMSequence(val.value) and val or _val), true, true
		end,
	},
}

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end