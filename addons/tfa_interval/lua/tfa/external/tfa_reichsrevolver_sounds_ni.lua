local path = "weapons/tfa_verdun_reichsrevolver/"
local pref = "TFA_WW1_Reichsrevolver"
local hudcolor = Color(255, 255, 255, 255)

TFA.AddWeaponSound(pref .. ".HammerCock", path .. "reichsrevolver_fullcock.wav")
TFA.AddWeaponSound(pref .. ".Eject", path .. "reichsrevolver_eject.wav")
TFA.AddWeaponSound(pref .. ".Insert", path .. "reichsrevolver_insert.wav")
TFA.AddWeaponSound(pref .. ".Open", path .. "reichsrevolver_open.wav")
TFA.AddWeaponSound(pref .. ".Close", path .. "reichsrevolver_close.wav")

if killicon and killicon.Add then
	killicon.Add("tfa_verdun_reichsrevolver", "vgui/hud/tfa_verdun_reichsrevolver", hudcolor)
end