local path = "weapons/tfa_doi/garand/"
local pref = "TFA_DOI_GARAND"
local hudcolor = Color(255, 80, 0, 191)

TFA.AddFireSound(pref .. ".1", path .. "garand_fp.wav", true, ")")

TFA.AddWeaponSound(pref .. ".Draw", path .. "uni_weapon_draw_03.wav")
TFA.AddWeaponSound(pref .. ".Holster", path .. "uni_weapon_holster_04.wav")

TFA.AddWeaponSound(pref .. ".Ping", path .. "garand_ping_01.wav")
TFA.AddWeaponSound(pref .. ".Empty", path .. "garand_empty.wav")

TFA.AddWeaponSound(pref .. ".BayonetHitFlesh", {path .. "bayonet_hitflesh_01.wav", path .. "bayonet_hitflesh_02.wav", path .. "bayonet_hitflesh_03.wav"} )
TFA.AddWeaponSound(pref .. ".BayonetHitWorld", {path .. "bayonet_hitworld_01.wav", path .. "bayonet_hitworld_02.wav", path .. "bayonet_hitworld_03.wav"} )

TFA.AddWeaponSound(pref .. ".Boltback", path .. "Garand-BoltBack.wav")
TFA.AddWeaponSound(pref .. ".Boltrelease", path .. "Garand-BoltForward.wav")

TFA.AddWeaponSound(pref .. ".Magrelease", path .. "garand_magrelease.wav")
TFA.AddWeaponSound(pref .. ".Magout", path .. "Garand-Ping.wav")
TFA.AddWeaponSound(pref .. ".Magin", path .. "garand_magin.wav")
TFA.AddWeaponSound(pref .. ".MagHit", path .. "Garand-In.wav")

TFA.AddWeaponSound(pref .. ".DamageMajor", {path .. "pl_damage_major_05.wav", path .. "pl_damage_major_14.wav"} )
TFA.AddWeaponSound(pref .. ".BeginADS", path .. "uni_ads_in_01.wav")
TFA.AddWeaponSound(pref .. ".DamageMinor", {path .. "pl_damage_minor_05.wav", path .. "pl_damage_minor_14.wav"} )
TFA.AddWeaponSound(pref .. ".SprintWeaponLower", path .. "uni_weapon_lower_03.wav")

TFA.AddWeaponSound(pref .. ".IronIn", path .. "uni_ads_in_05.wav")
TFA.AddWeaponSound(pref .. ".IronOut", path .. "uni_ads_out_06.wav")

--TFA.AddWeaponSound(pref .. ".", path .. ".wav")

if killicon and killicon.Add then
	killicon.Add("tfa_doi_garand", "vgui/killicons/tfa_doi_garand", hudcolor)
end
