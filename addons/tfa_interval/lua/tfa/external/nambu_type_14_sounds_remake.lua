local hudcolor = Color(255, 255, 255, 255)
if killicon and killicon.Add then
	killicon.Add("tfa_nam_nambu_type_14_remake", "vgui/hud/tfa_nam_nambu_type_14_remake", hudcolor)
end

local path = "weapons/nambu_type_14/"
TFA.AddFireSound("TFA_Nambu_Type_14.1", path .. "shoot.wav", "shoot_2.wav", false, ")" )

sound.Add(
{
name = "Weapon_Type_14_Nambu.Boltrelease",
channel = CHAN_ITEM,
volume = VOL_NORM,
soundlevel = SNDLVL_NORM,
sound = "weapons/nambu_type_14/nambu_type_14_boltrelease.wav"
} )
sound.Add(
{
name = "Weapon_Type_14_Nambu.Empty",
channel = CHAN_ITEM,
volume = VOL_NORM,
soundlevel = SNDLVL_NORM,
sound = "weapons/nambu_type_14/nambu_type_14_boltrelease.wav"
} )

sound.Add(
{
name = "Weapon_Type_14_Nambu.Magout",
channel = CHAN_ITEM,
volume = VOL_NORM,
soundlevel = SNDLVL_NORM,
sound = "weapons/nambu_type_14/nambu_type_14_magout.wav"
} )
sound.Add(
{
name = "Weapon_Type_14_Nambu.Magin",
channel = CHAN_ITEM,
volume = VOL_NORM,
soundlevel = SNDLVL_NORM,
sound = "weapons/nambu_type_14/nambu_type_14_magin.wav"
} )
