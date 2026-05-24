if CLIENT then
	killicon.Add( "tfa_mw_mg34", "vgui/killicons/tfa_mw_mg34killicons", Color(255, 0, 0, 255) )
end

-- MW19 MG34 Fire Sound

sound.Add( {
    name = "mg34_shot",
    channel = CHAN_WEAPON,
    volume = 0.9,
    level = SNDLVL_GUNFIRE,
    pitch = { 95, 105 },
    sound =  { "iw8_mg34/fire/fire1.ogg", "iw8_mg34/fire/fire2.ogg", "iw8_mg34/fire/fire3.ogg" }
} )

-- MW19 MG34 Foley Sound
local path = "iw8_mg34/foley/"

TFA.AddWeaponSound("weap_lm_mgolf34.AdsUp", path .. "weap_lm_mgolf34_ads_up.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.AdsDown", path .. "weap_lm_mgolf34_ads_down.wav", CHAN_USER_BASE)

TFA.AddWeaponSound("weap_lm_mgolf34.FirstRaiseMovement", path .. "wpn_iw8_mg34_first_raise_mvmnt.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.FirstRaiseStart", path .. "wpn_iw8_mg34_first_raise_start.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.FirstRaiseBoltBack", path .. "wpn_iw8_mg34_first_raise_bolt_back.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.FirstRaiseBoltForward", path .. "wpn_iw8_mg34_first_raise_bolt_forward.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.FirstRaiseEnd", path .. "wpn_iw8_mg34_first_raise_end.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.Start", path .. "wpn_iw8_mg34_start.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.End", path .. "wpn_iw8_mg34_end.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.RaiseSettle", path .. "wfoly_plr_lm_mgolf34_raise_settle.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.RaiseUp", path .. "wfoly_plr_lm_mgolf34_raise_up.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.Inspect1", path .. "wpn_iw8_mg34_inspect_part1.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.Inspect2", path .. "wpn_iw8_mg34_inspect_part2.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.Inspect3", path .. "wpn_iw8_mg34_inspect_part3.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.BoltBack", path .. "wpn_iw8_mg34_bolt_back.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.BoltForward", path .. "wpn_iw8_mg34_bolt_forward.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.Movement3", path .. "wpn_iw8_mg34_mvmnt3.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.Movement4", path .. "wpn_iw8_mg34_mvmnt4.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.Movement5", path .. "wpn_iw8_mg34_mvmnt5.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.Movement7", path .. "wpn_iw8_mg34_mvmnt7.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.Open", path .. "wpn_iw8_mg34_open.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.MagOff", path .. "wpn_iw8_mg34_mag_off.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.MagOn", path .. "wpn_iw8_mg34_mag_on.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.PlaceBelt", path .. "wpn_iw8_mg34_place_belt.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.Close", path .. "wpn_iw8_mg34_close.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.EmptyStart", path .. "wpn_iw8_mg34_empty_start.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.EmptyBoltBack", path .. "wpn_iw8_mg34_empty_bolt_back.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.EmptyBoltForward", path .. "wpn_iw8_mg34_empty_bolt_forward.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.EmptyOpen", path .. "wpn_iw8_mg34_empty_open.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.EmptyMovement4", path .. "wpn_iw8_mg34_empty_mvmnt4.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.EmptyMovement2", path .. "wpn_iw8_mg34_empty_mvmnt2.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.EmptyMovement5", path .. "wpn_iw8_mg34_empty_mvmnt5.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.EmptyMagOff", path .. "wpn_iw8_mg34_empty_mag_off.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.EmptyMagOn", path .. "wpn_iw8_mg34_empty_mag_on.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.EmptyPlaceBelt", path .. "wpn_iw8_mg34_empty_place_belt.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.EmptyClose", path .. "wpn_iw8_mg34_empty_close.wav", CHAN_USER_BASE)
TFA.AddWeaponSound("weap_lm_mgolf34.EmptyEnd", path .. "wpn_iw8_mg34_empty_end.wav", CHAN_USER_BASE)

