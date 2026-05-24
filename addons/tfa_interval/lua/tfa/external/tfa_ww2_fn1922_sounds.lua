local path = "weapons/tfa_ww2_fn1922/"
local pref = "TFA_WW2_FN1922"
local hudcolor = Color(255, 255, 255, 255)

TFA.AddWeaponSound(pref .. ".Magout", path .. "fn1922_magout.wav")
TFA.AddWeaponSound(pref .. ".Magin", path .. "fn1922_magin.wav")
TFA.AddWeaponSound(pref .. ".Boltrelease", path .. "fn1922_boltrelease.wav")
TFA.AddWeaponSound(pref .. ".Boltback", path .. "fn1922_boltback.wav")
TFA.AddWeaponSound(pref .. ".Maghit", path .. "fn1922_maghit.wav")

if killicon and killicon.Add then
	killicon.Add("tfa_ww2_fn1922", "vgui/hud/tfa_ww2_fn1922", hudcolor)
end