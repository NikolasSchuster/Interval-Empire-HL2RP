local path = "/weapons/hla_shotty/"
local pref = "HLA_SHOTTY"

TFA.AddFireSound(pref .. ".1", path .. "wep_shotgun_gunshot.wav", false, ")")

TFA.AddWeaponSound(pref .. ".Back", path .. "wep_shotgun_reload_rack_back.wav")
TFA.AddWeaponSound(pref .. ".Forward", path .. "wep_shotgun_reload_rack_forward.wav")
TFA.AddWeaponSound(pref .. ".Close", path .. "wep_shotgun_reload_close2.wav")
TFA.AddWeaponSound(pref .. ".Open", path .. "wep_shotgun_reload_open.wav")
TFA.AddWeaponSound(pref .. ".Shell", path .. "wep_shotgun_reload_insert_shells.wav")