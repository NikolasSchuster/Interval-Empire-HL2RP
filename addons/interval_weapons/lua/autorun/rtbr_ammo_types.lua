rtbr_max_akm_rounds		= CreateConVar("rtbr_max_akm_rounds",	120	)
rtbr_max_oicw_rounds	= CreateConVar("rtbr_max_oicw_rounds",	90	)
rtbr_max_flare_rounds	= CreateConVar("rtbr_max_flare_rounds",	12	)

hook.Add( "Initialize", "RTBRAmmoTypes", function()
	game.AddAmmoType( {name = "rtbr_akm",	dmgtype = DMG_BULLET,	tracer = TRACER_LINE_AND_WHIZ,	maxcarry = "rtbr_max_akm_rounds",	minsplash = 4, maxsplash = 8 } )
	game.AddAmmoType( {name = "rtbr_oicw",	dmgtype = DMG_BULLET,	tracer = TRACER_LINE_AND_WHIZ,	maxcarry = "rtbr_max_oicw_rounds",	minsplash = 4, maxsplash = 8 } )
	game.AddAmmoType( {name = "rtbr_flare",	dmgtype = DMG_BURN,		tracer = TRACER_NONE,			maxcarry = "rtbr_max_flare_rounds",	minsplash = 4, maxsplash = 8 } )
end )
