local path = "weapons/tfa_verdun_madsen/"
local pref = "TFA_WW1_VERDUN_MADSEN"
local hudcolor = Color(255, 255, 255, 255)

sound.Add( {
	name = "TFA_VERDUN_MADSEN.1",
	channel = CHAN_STATIC,
	volume = 1.0,
	level = 93,
	pitch = { 100 },
	sound = {"weapons/tfa_verdun_madsen/STG60-1.wav", "weapons/tfa_verdun_madsen/STG60-2.wav", "weapons/tfa_verdun_madsen/STG60-3.wav"}
} )

TFA.AddWeaponSound(pref .. ".Magrelease", path .. "ak74_magrelease.wav")
TFA.AddWeaponSound(pref .. ".Magout", path .. "ak47_magout.wav")
TFA.AddWeaponSound(pref .. ".Boltback", path .. "fnfal_boltback.wav")
TFA.AddWeaponSound(pref .. ".Boltrelease", path .. "ak47_boltrelease.wav")
TFA.AddWeaponSound(pref .. ".Magin", path .. "fnfal_magin.wav")


if killicon and killicon.Add then
	killicon.Add("tfa_verdun_madsen", "vgui/hud/tfa_verdun_madsen", hudcolor)
end