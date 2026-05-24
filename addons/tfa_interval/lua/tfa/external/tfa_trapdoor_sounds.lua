local path = "weapons/tfa_preww1_trapdoor1873/"
local pref = "TFA_PREWW1_TRAPDDOR"
local hudcolor = Color(255, 255, 255, 255)

TFA.AddWeaponSound(pref .. ".Boltlock", path .. "trapdoor_boltlock.wav")
TFA.AddWeaponSound(pref .. ".Boltlock2", path .. "trapdoor_boltlock2.wav")
TFA.AddWeaponSound(pref .. ".BreechOpen", path .. "trapdoor_breechopen.wav")
TFA.AddWeaponSound(pref .. ".Bulletout", path .. "trapdoor_bulletout.wav")
TFA.AddWeaponSound(pref .. ".Bulletin", path .. "trapdoor_bulletin.wav")
TFA.AddWeaponSound(pref .. ".BreechClose", path .. "trapdoor_breechclose.wav")

if killicon and killicon.Add then
	killicon.Add("tfa_preww1_trapdoor1873", "tfa_preww1_trapdoor1873", hudcolor)
                killicon.Add("tfa_ww2_m32", "tfa_ww2_m32", hudcolor)
                killicon.Add("tfa_verdun_vengeur", "tfa_verdun_vengeur", hudcolor)
                killicon.Add("tfa_isonzo_arditti_dagger", "tfa_isonzo_arditti_dagger", hudcolor)
                killicon.Add("tfa_ww2_m32_grenade", "tfa_ww2_m32", hudcolor)
end