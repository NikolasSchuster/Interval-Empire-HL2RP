local hudcolor = Color(255, 255, 255, 255)
if killicon and killicon.Add then
	killicon.Add("tfa_nam_c96", "vgui/hud/tfa_nam_c96", hudcolor)
end

sound.Add(
{
    name = "Weapon_C96.Boltback",
    channel = CHAN_ITEM,
    volume = 1.0,
    soundlevel = 75,
    sound = "weapons/c96/handling/c96_boltback.wav"
})
sound.Add(
{
    name = "Weapon_C96.MagFetch",
    channel = CHAN_ITEM,
    volume = 1.0,
    soundlevel = 75,
    sound = "weapons/c96/handling/c96_magfetch.wav"
})
sound.Add(
{
    name = "Weapon_C96.MagFiddle",
    channel = CHAN_ITEM,
    volume = 1.0,
    soundlevel = 75,
    sound = "weapons/c96/handling/c96_magfiddle.wav"
})
sound.Add(
{
    name = "Weapon_C96.ClipIn",
    channel = CHAN_ITEM,
    volume = 1.0,
    soundlevel = 75,
    sound = "weapons/c96/handling/c96_strippr_clip_in.wav"
})
sound.Add(
{
    name = "Weapon_C96.RoundsIn_01",
    channel = CHAN_ITEM,
    volume = 1.0,
    soundlevel = 75,
    sound = "weapons/c96/handling/c96_strippr_clip_rounds_in_01.wav"
})
sound.Add(
{
    name = "Weapon_C96.RoundsIn_02",
    channel = CHAN_ITEM,
    volume = 1.0,
    soundlevel = 75,
    sound = "weapons/c96/handling/c96_strippr_clip_rounds_in_02.wav"
})
sound.Add(
{
    name = "Weapon_C96.ClipRemove",
    channel = CHAN_USER_BASE+10,
    volume = 1.0,
    soundlevel = 75,
    sound = "weapons/c96/handling/c96_strippr_clip_remove.wav"
})
sound.Add(
{
    name = "Weapon_C96.Boltrelease",
    channel = CHAN_ITEM,
    volume = 1.0,
    soundlevel = 75,
    sound = "weapons/c96/handling/c96_boltrelease.wav"
})
sound.Add(
{
    name = "Weapon_C96.Rattle",
    channel = CHAN_ITEM,
    volume = 1.0,
    soundlevel = 75,
    sound = "weapons/c96/handling/c96_rattle.wav"
})

