local path = "weapons/tfa_ww1_gras1874/"
local pref = "TFA_WW1_GRAS1874"
local hudcolor = Color(255, 255, 255, 255)

TFA.AddWeaponSound(pref .. ".Hammer", path .. "graus1874_hammer.wav")
TFA.AddWeaponSound(pref .. ".Boltlatch", path .. "graus1874_boltlatch.wav")
TFA.AddWeaponSound(pref .. ".Insertbullet", path .. "graus1874_bulletinsert.wav")
TFA.AddWeaponSound(pref .. ".Boltrelease", path .. "graus1874_boltrelease.wav")
TFA.AddWeaponSound(pref .. ".Boltback", path .. "graus1874_boltback.wav")
TFA.AddWeaponSound(pref .. ".Boltforward", path .. "graus1874_boltforward.wav")

if killicon and killicon.Add then
	killicon.Add("tfa_ww1_gras1874", "vgui/hud/tfa_ww1_gras1874", hudcolor)
end