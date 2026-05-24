--AUDIO
TFA.AddFireSound("TFA_MISC_SMG2.1", "weapons/tfa_misc/smg2/smg2-1.wav", false, "")
TFA.AddFireSound("TFA_MISC_SMG2.2", "weapons/tfa_misc/smg2/smg2-2.wav", false, "")

TFA.AddWeaponSound("TFA_MISC_SMG2.Draw", "weapons/tfa_misc/smg2/smg2_draw.wav", "")
TFA.AddWeaponSound("TFA_MISC_SMG2.Magout", "weapons/tfa_misc/smg2/smg2_magout.wav", "")
TFA.AddWeaponSound("TFA_MISC_SMG2.Magin", "weapons/tfa_misc/smg2/smg2_magin.wav", "")
TFA.AddWeaponSound("TFA_MISC_SMG2.Empty", "weapons/tfa_misc/smg2/smg2_empty.wav", "")

sound.Add(
{
	name = "TFA_MISC_SMG2.Explode",
	channel = CHAN_WEAPON,
	level = 140,
	sound = { "weapons/tfa_misc/smg2/plasmaboom1.wav",
	"weapons/tfa_misc/smg2/plasmaboom2.wav",
	"weapons/tfa_misc/smg2/plasmaboom3.wav"}
} )

--PARTICLES

SMG2ParticleFiles = {}
table.insert(SMG2ParticleFiles, #SMG2ParticleFiles, "tfa_smg2_parts")

SMG2ParticleEffects = {}
table.insert(SMG2ParticleEffects, #SMG2ParticleEffects, "tfa_muzzleflash_smg2")
table.insert(SMG2ParticleEffects, #SMG2ParticleEffects, "tfa_muzzleflash_smg2_alt")
table.insert(SMG2ParticleEffects, #SMG2ParticleEffects, "tfa_tracer_smg2")
table.insert(SMG2ParticleEffects, #SMG2ParticleEffects, "tfa_smg2_plasmanade_explode")
table.insert(SMG2ParticleEffects, #SMG2ParticleEffects, "tfa_smg2_plasmanade_glow")

for k, v in pairs(SMG2ParticleFiles) do
	game.AddParticles("particles/" .. v .. ".pcf")
end

for k, v in pairs(SMG2ParticleEffects) do
	PrecacheParticleSystem(v)
end

--ENT CODE STUFF

function VectorNormalize( v )
	local l = v:Length();
	if (l != 0.0) then
		v = v / l;
	else
		// FIXME:
		// Just copying the existing implemenation; shouldn't res.z == 0?
		v.x = 0.0;
		v.y = 0.0; v.z = 1.0;
	end
	return v;
end

function CrossProduct(a, b)
	return Vector( a.y*b.z - a.z*b.y, a.z*b.x - a.x*b.z, a.x*b.y - a.y*b.x );
end

--KILLICON

if killicon and killicon.Add then
	killicon.Add( "tfa_misc_smg2", "vgui/killicon/tfa_misc_smg2", Color( 255, 80, 0, 191 ) )
	killicon.Add( "tfa_smg2_plasmanade", "vgui/killicon/tfa_misc_smg2", Color( 255, 80, 0, 191 ) )
end