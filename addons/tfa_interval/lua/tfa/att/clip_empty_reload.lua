if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Empty Reload Variation"
ATTACHMENT.Description = {
TFA.AttachmentColors["+"], "A satisfactory way to see your empty weapon being reloaded.",
TFA.AttachmentColors["="], "Enjoy",}
ATTACHMENT.Icon = "entities/empty_clip_reload_anim.png"
ATTACHMENT.ShortName = "Clippo"

ATTACHMENT.WeaponTable = {
	["Animations"] = {
		["reload"] = function(wep, _val)
			local val = table.Copy(_val)
			if val.type == TFA.Enum.ANIMATION_SEQ then
				val.value = val.value .. "_mag"
			else
				val.type = TFA.Enum.ANIMATION_SEQ --Sequence or act
				val.value = "reload_mag"
			end
			return (wep:CheckVMSequence(val.value) and val or _val), true, true
		end,
		["reload_empty"] = function(wep, _val)
			local val = table.Copy(_val)
			if val.type == TFA.Enum.ANIMATION_SEQ then
				val.value = val.value .. "_sex"
			else
				val.type = TFA.Enum.ANIMATION_SEQ --Sequence or act
				val.value = "reload_clip_empty"
			end
			return (wep:CheckVMSequence(val.value) and val or _val), true, true
		end,
	},
}

function ATTACHMENT:Attach(wep)
	wep:SetSkin(0)
end

function ATTACHMENT:Detach(wep)
	wep:SetSkin(0)
end

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end
