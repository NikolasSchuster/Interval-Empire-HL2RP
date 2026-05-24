if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Service Rifle"
ATTACHMENT.Description = {
	TFA.AttachmentColors["="], "Wood Furniture",
}
ATTACHMENT.Icon = "entities/doi_m16a1_skin_wood.png"
ATTACHMENT.ShortName = "SKIN"

ATTACHMENT.WeaponTable = {
	["Skin"] = 1
}

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end
