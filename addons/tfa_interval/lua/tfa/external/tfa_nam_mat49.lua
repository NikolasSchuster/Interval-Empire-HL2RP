local path = "weapons/tfa_nam_mat49/"
local pref = "Weapon_Mat49"
local hudcolor = Color(255, 255, 255, 255)

sound.Add( {
	name = "TFA_MAT49_FIRE.1",
	channel = CHAN_STATIC,
	volume = 1.0,
	level = 97,
	pitch = { 100 },
	sound = {"weapons/tfa_nam_mat49/mat49_1.wav", "weapons/tfa_nam_mat49/mat49_2.wav", "weapons/tfa_nam_mat49/mat49_3.wav"}
} )

sound.Add( {
	name = "TFA_MAT49_TAIL.1",
	channel = CHAN_WEAPON,
	volume = 1.0,
	level = 97,
	pitch = { 96, 104 },
	sound = {"weapons/tfa_nam_mat49/mat49_762_tail.wav"}
} )

sound.Add( {
	name = "TFA_MAT49_LOOP.1",
	channel = CHAN_WEAPON,
	volume = 1.0,
	level = 97,
	pitch = { 100 },
	sound = {"weapons/tfa_nam_mat49/mat49_9mm_loop.wav"}
} )

sound.Add( {
	name = "TFA_MAT49_TAIL.2",
	channel = CHAN_WEAPON,
	volume = 1.0,
	level = 97,
	pitch = { 100, 110 },
	sound = {"weapons/tfa_nam_mat49/mat49_762_tail.wav"}
} )

sound.Add( {
	name = "TFA_MAT49_LOOP.2",
	channel = CHAN_WEAPON,
	volume = 1.0,
	level = 97,
	pitch = { 117 },
	sound = {"weapons/tfa_nam_mat49/mat49_762_loop.wav"}
} )

TFA.AddWeaponSound(pref .. ".Boltunlock", path .. "mp40_boltunlock.wav")
TFA.AddWeaponSound(pref .. ".Boltlock", path .. "mp40_boltlock.wav")
TFA.AddWeaponSound(pref .. ".Boltback", path .. "mp40_boltback.wav")
TFA.AddWeaponSound(pref .. ".Empty", path .. "mp40_empty.wav")
TFA.AddWeaponSound(pref .. ".Magrelease", path .. "mp40_magrelease.wav")
TFA.AddWeaponSound(pref .. ".Magout", path .. "mp40_magout.wav")
TFA.AddWeaponSound(pref .. ".Magin", path .. "mp40_magin.wav")
TFA.AddWeaponSound(pref .. ".Maghit", path .. "mp40_maghit.wav")

if killicon and killicon.Add then
	killicon.Add("tfa_nam_mat49", "vgui/hud/tfa_nam_mat49", hudcolor)
end