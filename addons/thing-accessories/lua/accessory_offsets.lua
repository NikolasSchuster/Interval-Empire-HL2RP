local B_HEAD = "ValveBiped.Bip01_Head1"
local B_SPINE1 = "ValveBiped.Bip01_Spine1"
local B_SPINE2 = "ValveBiped.Bip01_Spine2"

local V = Vector
local A = Angle

function SH_ACC:GetOffset(mdl, ply)
	if (!self.Offsets[mdl]) then
		return false
	end

	local playerModel = ply:GetModel():lower()
	local offsets = self.Offsets[mdl][playerModel] or self.Offsets[mdl].default or false

	return offsets
end

function SH_ACC:GetModelOffset(bone, ply)
	return false
end

function SH_ACC:DefineOffsetEasy(mdl, bone, pos, ang)
	if (!self.Offsets[mdl]) then
		self.Offsets[mdl] = {}
	end
	self.Offsets[mdl].default = {
		bone = bone,
		pos = pos,
		ang = ang,
	}
end

local function Offset(mdl, bone, pos, ang)
	SH_ACC:DefineOffsetEasy(mdl, bone, pos, ang)
end

local function OffsetForModel(accessoryMdl, playerMdl, bone, pos, ang)
	if (!SH_ACC.Offsets[accessoryMdl]) then
		SH_ACC.Offsets[accessoryMdl] = {}
	end
	SH_ACC.Offsets[accessoryMdl][playerMdl:lower()] = {
		bone = bone,
		pos = pos,
		ang = ang,
	}
end

/*
	PREDEFINED OFFSETS
*/

SH_ACC.Offsets = {}

Offset("models/modified/hat07.mdl", B_HEAD, V(4.8, -0.5, 0.2), A(0, -70, -90))

-- Обычная сигарета

Offset("models/phycitnew.mdl", B_HEAD, Vector(0.964, 5.16, 0.0708), Angle(96.7, 95.9, 0))
OffsetForModel("models/phycitnew.mdl", "models/half-dead/metrollfix/f3b1.mdl", B_HEAD, Vector(0.7, 4.98, -0.00291), Angle(87.7, 95.9, 0))
OffsetForModel("models/phycitnew.mdl", "models/cobalt/female.mdl", B_HEAD, Vector(-0.78, 2.98, -0.00291), Angle(87.7, 95.9, 0))
OffsetForModel("models/phycitnew.mdl", "models/cobalt/signalvariance/act_digger_a3.mdl", B_HEAD, Vector(0.31, 5.48, -0.00291), Angle(90.7, 95.9, 0))

-- Трубка

Offset("models/hls/alyxports/tabletop_pipe.mdl", B_HEAD, Vector(0.964, 5.16, 0.0708), Angle(96.7, 95.9, 0))
OffsetForModel("models/hls/alyxports/tabletop_pipe.mdl", "models/half-dead/metrollfix/f3b1.mdl", B_HEAD, Vector(0.7, 4.98, -0.00291), Angle(87.7, 95.9, 0))
OffsetForModel("models/hls/alyxports/tabletop_pipe.mdl", "models/cobalt/female.mdl", B_HEAD, Vector(-0.78, 2.98, -0.00291), Angle(87.7, 95.9, 0))
OffsetForModel("models/hls/alyxports/tabletop_pipe.mdl", "models/cobalt/signalvariance/act_digger_a3.mdl", B_HEAD, Vector(0.31, 5.48, -0.00291), Angle(90.7, 95.9, 0))

-- Willard сигарета

Offset("models/willardnetworks/cigarettes/cigarette.mdl", B_HEAD, Vector(0.964, 5.16, 0.0708), Angle(96.7, 95.9, 0))
OffsetForModel("models/willardnetworks/cigarettes/cigarette.mdl", "models/half-dead/metrollfix/f3b1.mdl", B_HEAD, Vector(0.7, 4.98, -0.00291), Angle(87.7, 95.9, 0))
OffsetForModel("models/willardnetworks/cigarettes/cigarette.mdl", "models/cobalt/female.mdl", B_HEAD, Vector(-0.78, 2.98, -0.00291), Angle(87.7, 95.9, 0))
OffsetForModel("models/willardnetworks/cigarettes/cigarette.mdl", "models/cobalt/signalvariance/act_digger_a3.mdl", B_HEAD, Vector(0.31, 5.48, -0.00291), Angle(90.7, 95.9, 0))
Offset("models/willardnetworks/cigarettes/cigarette_pack.mdl", B_SPINE2, Vector(0, -4, 0), Angle(0, 90, 90))

-- Сигара

Offset("models/union/props/hartman_cigar_001.mdl", B_HEAD, Vector(0.964, 5.16, 0.0708), Angle(96.7, 95.9, 0))
OffsetForModel("models/union/props/hartman_cigar_001.mdl", "models/half-dead/metrollfix/f3b1.mdl", B_HEAD, Vector(0.7, 4.98, -0.00291), Angle(87.7, 95.9, 0))
OffsetForModel("models/union/props/hartman_cigar_001.mdl", "models/cobalt/female.mdl", B_HEAD, Vector(-0.78, 2.98, -0.00291), Angle(87.7, 95.9, 0))
OffsetForModel("models/union/props/hartman_cigar_001.mdl", "models/cobalt/signalvariance/act_digger_a3.mdl", B_HEAD, Vector(0.31, 5.48, -0.00291), Angle(90.7, 95.9, 0))


----- КАСТОМ ---------------------------------------------------------------------------------------X------Y-------Z-----|------X------Y-----Z-----
-----ЖЕНЩИНЫ ГРАЖДАНСКИЕ-----
OffsetForModel("models/phycitnew.mdl", "models/humans/pandafishizens/female_01.mdl", B_HEAD, Vector(0.0, 7.0, 0.0), Angle(2.3, -86, 52.2))
OffsetForModel("models/phycitnew.mdl", "models/humans/pandafishizens/female_02.mdl", B_HEAD, Vector(0.0, 7.0, 0.0), Angle(2.3, -86, 52.2))
OffsetForModel("models/phycitnew.mdl", "models/humans/pandafishizens/female_03.mdl", B_HEAD, Vector(0.3, 7.0, 0.0), Angle(2.3, -86, 52.2))
OffsetForModel("models/phycitnew.mdl", "models/humans/pandafishizens/female_04.mdl", B_HEAD, Vector(0.1, 6.6, 0.0), Angle(2.3, -86, 52.2))
OffsetForModel("models/phycitnew.mdl", "models/humans/pandafishizens/female_05.mdl", B_HEAD, Vector(0.0, 7.0, 0.0), Angle(2.3, -86, 52.2)) 
OffsetForModel("models/phycitnew.mdl", "models/humans/pandafishizens/female_06.mdl", B_HEAD, Vector(0.2, 7.0, 0.0), Angle(2.3, -86, 52.2))
OffsetForModel("models/phycitnew.mdl", "models/humans/pandafishizens/female_07.mdl", B_HEAD, Vector(0.3, 6.6, 0.0), Angle(2.3, -86, 52.2))
OffsetForModel("models/phycitnew.mdl", "models/humans/pandafishizens/female_11.mdl", B_HEAD, Vector(-0.2, 7.0, 0.0), Angle(2.3, -86, 52.2))
OffsetForModel("models/phycitnew.mdl", "models/humans/pandafishizens/female_17.mdl", B_HEAD, Vector(0.4, 7.0, 0.0), Angle(2.3, -86, 52.2))
OffsetForModel("models/phycitnew.mdl", "models/humans/pandafishizens/female_18.mdl", B_HEAD, Vector(0.0, 7.0, 0.0), Angle(2.3, -86, 52.2))
OffsetForModel("models/phycitnew.mdl", "models/humans/pandafishizens/female_19.mdl", B_HEAD, Vector(-0.4, 6.0, 0.0), Angle(2.3, -86, 52.2))
OffsetForModel("models/phycitnew.mdl", "models/humans/pandafishizens/female_24.mdl", B_HEAD, Vector(0.0, 7.0, 0.0), Angle(2.3, -86, 52.2))
OffsetForModel("models/phycitnew.mdl", "models/humans/pandafishizens/female_25.mdl", B_HEAD, Vector(0.0, 7.0, 0.0), Angle(2.3, -86, 52.2))

OffsetForModel("models/phycitnew.mdl", "models/humans/pandafishizens/male_01.mdl", B_HEAD, Vector(0.0, 7.0, 0.0), Angle(2.3, -86, 52.2))
OffsetForModel("models/phycitnew.mdl", "models/humans/pandafishizens/male_03.mdl", B_HEAD, Vector(0.0, 7.0, 0.0), Angle(2.3, -86, 52.2))
OffsetForModel("models/phycitnew.mdl", "models/humans/pandafishizens/male_04.mdl", B_HEAD, Vector(0.3, 7.0, 0.0), Angle(2.3, -86, 52.2))
OffsetForModel("models/phycitnew.mdl", "models/humans/pandafishizens/male_05.mdl", B_HEAD, Vector(0.1, 6.6, 0.0), Angle(2.3, -86, 52.2))
OffsetForModel("models/phycitnew.mdl", "models/humans/pandafishizens/male_06.mdl", B_HEAD, Vector(0.0, 7.0, 0.0), Angle(2.3, -86, 52.2)) 
OffsetForModel("models/phycitnew.mdl", "models/humans/pandafishizens/male_07.mdl", B_HEAD, Vector(0.2, 7.0, 0.0), Angle(2.3, -86, 52.2))
OffsetForModel("models/phycitnew.mdl", "models/humans/pandafishizens/male_08.mdl", B_HEAD, Vector(0.3, 6.6, 0.0), Angle(2.3, -86, 52.2))
OffsetForModel("models/phycitnew.mdl", "models/humans/pandafishizens/male_09.mdl", B_HEAD, Vector(-0.2, 7.0, 0.0), Angle(2.3, -86, 52.2))
OffsetForModel("models/phycitnew.mdl", "models/humans/pandafishizens/male_10.mdl", B_HEAD, Vector(0.4, 7.0, 0.0), Angle(2.3, -86, 52.2))
OffsetForModel("models/phycitnew.mdl", "models/humans/pandafishizens/male_11.mdl", B_HEAD, Vector(0.0, 7.0, 0.0), Angle(2.3, -86, 52.2))
OffsetForModel("models/phycitnew.mdl", "models/humans/pandafishizens/male_12.mdl", B_HEAD, Vector(-0.4, 6.0, 0.0), Angle(2.3, -86, 52.2))
OffsetForModel("models/phycitnew.mdl", "models/humans/pandafishizens/male_15.mdl", B_HEAD, Vector(0.0, 7.0, 0.0), Angle(2.3, -86, 52.2))
OffsetForModel("models/phycitnew.mdl", "models/humans/pandafishizens/male_16.mdl", B_HEAD, Vector(0.0, 7.0, 0.0), Angle(2.3, -86, 52.2))




----- КАСТОМ ---------------------------------------------------------------------------------------X------Y-------Z-----|------X------Y-----Z-----
-----ЖЕНЩИНЫ ГРАЖДАНСКИЕ-----
OffsetForModel("models/hls/alyxports/tabletop_pipe.mdl", "models/humans/pandafishizens/female_01.mdl", B_HEAD, Vector(0.0, 7.0, 0.0), Angle(2.3, -86, 52.2)) -- +
OffsetForModel("models/hls/alyxports/tabletop_pipe.mdl", "models/humans/pandafishizens/female_02.mdl", B_HEAD, Vector(0.0, 7.0, 0.0), Angle(2.3, -86, 52.2)) -- +
OffsetForModel("models/hls/alyxports/tabletop_pipe.mdl", "models/humans/pandafishizens/female_03.mdl", B_HEAD, Vector(0.3, 7.0, 0.0), Angle(2.3, -86, 52.2)) -- +
OffsetForModel("models/hls/alyxports/tabletop_pipe.mdl", "models/humans/pandafishizens/female_04.mdl", B_HEAD, Vector(0.1, 6.6, 0.0), Angle(2.3, -86, 52.2)) -- +
OffsetForModel("models/hls/alyxports/tabletop_pipe.mdl", "models/humans/pandafishizens/female_05.mdl", B_HEAD, Vector(0.0, 7.0, 0.0), Angle(2.3, -86, 52.2)) -- +
OffsetForModel("models/hls/alyxports/tabletop_pipe.mdl", "models/humans/pandafishizens/female_06.mdl", B_HEAD, Vector(0.2, 7.0, 0.0), Angle(2.3, -86, 52.2))
OffsetForModel("models/hls/alyxports/tabletop_pipe.mdl", "models/humans/pandafishizens/female_07.mdl", B_HEAD, Vector(0.3, 6.6, 0.0), Angle(2.3, -86, 52.2)) -- +
OffsetForModel("models/hls/alyxports/tabletop_pipe.mdl", "models/humans/pandafishizens/female_11.mdl", B_HEAD, Vector(-0.2, 7.0, 0.0), Angle(2.3, -86, 52.2)) -- +
OffsetForModel("models/hls/alyxports/tabletop_pipe.mdl", "models/humans/pandafishizens/female_17.mdl", B_HEAD, Vector(0.4, 7.0, 0.0), Angle(2.3, -86, 52.2)) -- +
OffsetForModel("models/hls/alyxports/tabletop_pipe.mdl", "models/humans/pandafishizens/female_18.mdl", B_HEAD, Vector(0.0, 7.0, 0.0), Angle(2.3, -86, 52.2)) -- +
OffsetForModel("models/hls/alyxports/tabletop_pipe.mdl", "models/humans/pandafishizens/female_19.mdl", B_HEAD, Vector(-0.4, 6.0, 0.0), Angle(2.3, -86, 52.2)) -- +
OffsetForModel("models/hls/alyxports/tabletop_pipe.mdl", "models/humans/pandafishizens/female_24.mdl", B_HEAD, Vector(0.0, 7.0, 0.0), Angle(2.3, -86, 52.2)) -- +
OffsetForModel("models/hls/alyxports/tabletop_pipe.mdl", "models/humans/pandafishizens/female_25.mdl", B_HEAD, Vector(0.0, 7.0, 0.0), Angle(2.3, -86, 52.2)) -- +



-- Refresh the offsets
if (_FIRST_OFFSETS) then
	for _, v in ipairs (player.GetAll()) do
		if (v.SH_Accessories) then
			for id, cs in pairs (v.SH_Accessories) do
				local offset = SH_ACC:GetOffset(cs.m_sModel, v)
				cs.m_Offset = offset
			end
		end
	end
else
	_FIRST_OFFSETS = true
end