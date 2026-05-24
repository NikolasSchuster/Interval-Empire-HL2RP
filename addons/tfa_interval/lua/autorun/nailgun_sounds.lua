local defaultSoundTable = {
	channel = CHAN_AUTO, 
	volume = 1,
	level = 60, 
	pitchstart = 100,
	pitchend = 100,
	name = "noName",
	sound = "path/to/sound"
}

local fireSoundTable = {
	channel = CHAN_AUTO, 
	volume = 1,
	level = 97, 
	pitchstart = 92,
	pitchend = 112,
	name = "noName",
	sound = "path/to/sound"
}

-- "<" makes the sound directional, refer to https://developer.valvesoftware.com/wiki/Soundscripts#Sound_Characters
local function makeSoundDirectional(snd)
	if type(snd) == "table" then
		for key, sound in ipairs(snd) do
			snd[key] = "<" .. sound
		end
	else
		snd = "<" .. snd
	end
	
	return snd
end

local function addDefaultSound(name, snd)
	snd = makeSoundDirectional(snd)
	
	defaultSoundTable.name = name
	defaultSoundTable.sound = snd

	sound.Add(defaultSoundTable)
	
	-- precache the registered sounds
	if type(defaultSoundTable.sound) == "table" then
		for k, v in pairs(defaultSoundTable.sound) do
			util.PrecacheSound(v)
		end
	else
		util.PrecacheSound(snd)
	end
end

local function addFireSound(name, snd, volume, soundLevel, channel, pitchStart, pitchEnd, noDirection)
	-- use defaults if no args are provided
	volume = volume or 1
	soundLevel = soundLevel or 97
	channel = channel or CHAN_AUTO
	pitchStart = pitchStart or 92
	pitchEnd = pitchEnd or 112
	
	if not noDirection then
		snd = makeSoundDirectional(snd)
	end
	
	fireSoundTable.name = name
	fireSoundTable.sound = snd
	
	fireSoundTable.channel = channel
	fireSoundTable.volume = volume
	fireSoundTable.level = soundLevel
	fireSoundTable.pitchstart = pitchStart
	fireSoundTable.pitchend = pitchEnd
	
	sound.Add(fireSoundTable)
	
	-- precache the registered sounds
	
	if type(fireSoundTable.sound) == "table" then
		for k, v in pairs(fireSoundTable.sound) do
			util.PrecacheSound(v)
		end
	else
		util.PrecacheSound(snd)
	end
end

// reload/other sounds
addDefaultSound("weapon_nailgun.fire", "sm_nailgun/nailgun_fire.wav")
addDefaultSound("weapon_nailgun.fireburst", "sm_nailgun/nailgun_burst.wav")
addDefaultSound("weapon_nailgun.drop", "sm_nailgun/wfoly_nailgun_drop.wav")
addDefaultSound("weapon_nailgun.raise", "sm_nailgun/wfoly_nailgun_raise.wav")
addDefaultSound("weapon_nailgun.first_raise_start", "sm_nailgun/wfoly_nailgun_first_raise_start.wav")
addDefaultSound("weapon_nailgun.first_raise_mag_in", "sm_nailgun/wfoly_nailgun_first_raise_mag_in.wav")
addDefaultSound("weapon_nailgun.first_raise_end", "sm_nailgun/wfoly_nailgun_first_raise_end.wav")
addDefaultSound("weapon_nailgun.reload_empty_start", "sm_nailgun/wfoly_nailgun_reload_empty_start.wav")
addDefaultSound("weapon_nailgun.reload_empty_mag_in", "sm_nailgun/wfoly_nailgun_reload_empty_mag_in.wav")
addDefaultSound("weapon_nailgun.reload_empty_end", "sm_nailgun/wfoly_nailgun_reload_empty_end.wav")
addDefaultSound("weapon_nailgun.reload_start", "sm_nailgun/wfoly_nailgun_reload_start.wav")
addDefaultSound("weapon_nailgun.reload_mag_out", "sm_nailgun/wfoly_nailgun_reload_mag_out.wav")
addDefaultSound("weapon_nailgun.reload_mag_in_start", "sm_nailgun/wfoly_nailgun_reload_mag_in_start.wav")
addDefaultSound("weapon_nailgun.reload_mag_in", "sm_nailgun/wfoly_nailgun_reload_mag_in.wav")
addDefaultSound("wfoly_plr_smnailgun_reload_end", "sm_nailgun/wfoly_nailgun_reload_end.wav")
addDefaultSound("weapon_nailgun.inspect_v2_01", "sm_nailgun/wfoly_nailgun_inspect_v2_01.wav")
addDefaultSound("weapon_nailgun.inspect_v2_02", "sm_nailgun/wfoly_nailgun_inspect_v2_02.wav")
addDefaultSound("weapon_nailgun.inspect_v2_03", "sm_nailgun/wfoly_nailgun_inspect_v2_03.wav")
addDefaultSound("weapon_nailgun.inspect_v2_04", "sm_nailgun/wfoly_nailgun_inspect_v2_04.wav")
addDefaultSound("weapon_nailgun.inspect_v2_05", "sm_nailgun/wfoly_nailgun_inspect_v2_05.wav")
addDefaultSound("weapon_nailgun.inspect_v2_06", "sm_nailgun/wfoly_nailgun_inspect_v2_06.wav")