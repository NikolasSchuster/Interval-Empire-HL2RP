local path = "weapons/tfa_ww2_type11/"
local pref = "TFA_WW2_TYPE11"
local hudcolor = Color(255, 255, 255, 255)

sound.Add( {
	name = "TFA_WW2_TYPE11.1",
	channel = CHAN_STATIC,
	volume = 1.0,
	level = 93,
	pitch = { 100 },
	sound = {"weapons/tfa_ww2_type11/type11_fire-1.wav", "weapons/tfa_ww2_type11/type11_fire-2.wav", "weapons/tfa_ww2_type11/type11_fire-3.wav"}
} )

TFA.AddWeaponSound(pref .. ".Boltback", path .. "type11_boltback.wav")
TFA.AddWeaponSound(pref .. ".Boltforward", path .. "type11_boltforward.wav")
TFA.AddWeaponSound(pref .. ".Magout", path .. "type11_magout.wav")
TFA.AddWeaponSound(pref .. ".Magin", path .. "type11_magin.wav")
TFA.AddWeaponSound(pref .. ".Clipinsert", path .. "type11_clip_insert.wav")
TFA.AddWeaponSound(pref .. ".ChamberClose", path .. "type11_chamber_close.wav")
TFA.AddWeaponSound(pref .. ".ChamberPushUp", path .. "type11_chamber_push_up.wav")

if killicon and killicon.Add then
	killicon.Add("tfa_ww2_type11", "vgui/hud/tfa_ww2_type11", hudcolor)
end