local path = "weapons/tfa_doi/m16a1/"
local pref = "TFA_DOI_M16A1"
local hudcolor = Color(255, 80, 0, 191)

TFA.AddFireSound(pref .. ".1", path .. "m16_1.wav", true, ")")
TFA.AddFireSound(pref .. ".2", path .. "suppressed_1.wav", true, ")") --SUPPRESSED
TFA.AddFireSound(pref .. ".GL", path .. "m203_fp.wav", true, ")") --GRENADE FIRE

TFA.AddWeaponSound(pref .. ".IronIn", path .. "uni_ads_in_05.wav")
TFA.AddWeaponSound(pref .. ".IronOut", path .. "uni_ads_out_06.wav")

TFA.AddWeaponSound(pref .. ".Draw", path .. "uni_weapon_draw_03.wav")
TFA.AddWeaponSound(pref .. ".Holster", path .. "uni_weapon_holster_04.wav")

TFA.AddWeaponSound(pref .. ".Empty", path .. "m16_empty.wav")
TFA.AddWeaponSound(pref .. ".Boltback", path .. "boltback.wav")
TFA.AddWeaponSound(pref .. ".Boltrelease", path .. "boltrelease.wav")
TFA.AddWeaponSound(pref .. ".Hit", path .. "magtap.wav") --FORWARD ASSIST & MAG HIT
TFA.AddWeaponSound(pref .. ".Magrelease", path .. "m16_magrelease.wav")
TFA.AddWeaponSound(pref .. ".Magout", path .. "magout.wav")
TFA.AddWeaponSound(pref .. ".Magin", path .. "magin.wav")
TFA.AddWeaponSound(pref .. ".ROF", path .. "safety.wav") --FIRE SELECT

TFA.AddWeaponSound(pref .. ".M203Empty", path .. "m203_empty.wav")
TFA.AddWeaponSound(pref .. ".BipodRetract", path .. "uni_bipodretract.wav") --START USING GL
TFA.AddWeaponSound(pref .. ".BipodDeployEnd", path .. "uni_bipoddeploy_end.wav") --STOP USING GL
TFA.AddWeaponSound(pref .. ".M203OpenBarrel", path .. "m203_openbarrel.wav")
TFA.AddWeaponSound(pref .. ".M203CloseBarrel", path .. "m203_closebarrel.wav")
TFA.AddWeaponSound(pref .. ".M203GrenadeIn", path .. "m203_insertgrenade_01.wav")
--TFA.AddWeaponSound(pref .. ".M203GrenadeDrop", path .. ".wav")

--TFA.AddWeaponSound(pref .. ".", path .. ".wav")

if killicon and killicon.Add then
	killicon.Add("tfa_doi_m16a1", "vgui/killicons/tfa_doi_m16a1", hudcolor)
	killicon.Add("tfa_ins2_xm177", "vgui/killicons/tfa_ins2_xm177", hudcolor)
end
