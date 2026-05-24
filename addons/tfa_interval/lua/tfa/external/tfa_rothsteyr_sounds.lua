local path = "weapons/tfa_ww1_steyr1907/"
local pref = "TFA_WW1_Steyr1907"
local hudcolor = Color(255, 255, 255, 255)

TFA.AddWeaponSound(pref .. ".Slideback", path .. "rothsteyr1907_boltback.wav")
TFA.AddWeaponSound(pref .. ".Sliderelease", path .. "rothsteyr1907_boltrelease.wav")
TFA.AddWeaponSound(pref .. ".Bulletsin", path .. "rothsteyr1907_bulletsin.wav")
TFA.AddWeaponSound(pref .. ".Clipout", path .. "rothsteyr1907_clip_remove.wav")
TFA.AddWeaponSound(pref .. ".Clipin", path .. "rothsteyr1907_clipin.wav")

if killicon and killicon.Add then
	killicon.Add("tfa_ww1_steyr1907", "vgui/hud/tfa_ww1_steyr1907", hudcolor)
end