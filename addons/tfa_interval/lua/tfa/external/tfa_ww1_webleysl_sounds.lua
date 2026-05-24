local path = "weapons/webleyscott/"
local pref = "Weapon_WebleyScott"
local hudcolor = Color(255, 255, 255, 255)

TFA.AddFireSound(pref .. "_1", path .. "g98_fp.wav", false, ")")

TFA.AddWeaponSound(pref .. ".Magin", path .. "webley_semi_magin.wav")
TFA.AddWeaponSound(pref .. ".Magout", path .. "webley_semi_magout.wav")
TFA.AddWeaponSound(pref .. ".MagHit", path .. "webley_semi_maghit.wav")
TFA.AddWeaponSound(pref .. ".Boltback", path .. "webley_semi_boltback.wav")
TFA.AddWeaponSound(pref .. ".Boltrelease", path .. "webley_semi_boltrelease.wav")
TFA.AddWeaponSound(pref .. ".Magrelease", path .. "webley_semi_magrelease.wav")
TFA.AddWeaponSound(pref .. ".Empty", path .. "webley_semi_empty.wav")

if killicon and killicon.Add then
	killicon.Add("tfa_ww1_webleysl", "vgui/hud/tfa_ww1_webleysl", hudcolor)
end