local PLUGIN = PLUGIN

PLUGIN.name = "T-Pose Fixer"
PLUGIN.author = "DoopieWop"
PLUGIN.description = "Attempts to fix T-Posing for models."
PLUGIN.cached = PLUGIN.cached or {}

local translations = {
    male_shared = "citizen_male",
    female_shared = "citizen_female",
    police_animations = "metrocop",
    combine_soldier_anims = "overwatch",
    vortigaunt_anims = "vortigaunt",
    m_anm = "player",
    f_anm = "player",
}

local og = ix.anim.SetModelClass
function ix.anim.SetModelClass(model, class)
    if (!ix.anim[class]) then return end

    PLUGIN.cached[model:lower()] = class

    og(model, class)
end

local function UpdateAnimationTable(client)
	local baseTable = ix.anim[client.ixAnimModelClass] or {}
	
    client.ixAnimTable = baseTable[client.ixAnimHoldType]
	client.ixAnimGlide = baseTable["glide"]
end

function PLUGIN:PlayerModelChanged(ply, model)
    timer.Simple(0, function()
        if not IsValid(ply) then
            return
        end

        model = model:lower()

        if not self.cached[model] then
            local submodels = ply:GetSubModels()
            for k, v in ipairs(submodels) do
                local class = v.name:gsub(".*/([^/]+)%.%w+$", "%1"):lower()
                if translations[class] then
                    ix.anim.SetModelClass(model, translations[class])
                    break
                end
            end
        end
        
        ply.ixAnimModelClass = ix.anim.GetModelClass(model)

    	UpdateAnimationTable(ply)
    end)

    return true
end

function PLUGIN:OnReloaded()
    for k, v in pairs(self.cached) do
        ix.anim.SetModelClass(k, v)
    end
end

if SERVER then
    util.AddNetworkString("TPoseFixerSync")

    function PLUGIN:PlayerInitialSpawn(client)
        net.Start("TPoseFixerSync")
            net.WriteTable(self.cached)
        net.Send(client)
    end
else
    net.Receive("TPoseFixerSync", function()
        for k, v in pairs(net.ReadTable()) do
            ix.anim.SetModelClass(k, v)
        end
    end)
end

local vectorAngle = FindMetaTable("Vector").Angle
local normalizeAngle = math.NormalizeAngle

function PLUGIN:CalcMainActivity(client, velocity)
    local clientInfo = client:GetTable()
    local forcedSequence = client:GetNetVar("forcedSequence")

    if (forcedSequence) then
        if (client:GetSequence() != forcedSequence) then
            client:SetCycle(0)
        end

        return -1, forcedSequence
    end

    client:SetPoseParameter("move_yaw", normalizeAngle(vectorAngle(velocity)[2] - client:EyeAngles()[2]))

    clientInfo.CalcIdeal = ACT_MP_STAND_IDLE

    -- we could call the baseclass function, but it's faster to do it this way
    local BaseClass = GAMEMODE.BaseClass

    if (BaseClass:HandlePlayerNoClipping(client, velocity) or
        BaseClass:HandlePlayerDriving(client) or
        BaseClass:HandlePlayerVaulting(client, velocity) or
        BaseClass:HandlePlayerJumping(client, velocity) or
        BaseClass:HandlePlayerSwimming(client, velocity) or
        BaseClass:HandlePlayerDucking(client, velocity)) then -- luacheck: ignore 542
    else
        local length = velocity:Length2DSqr()

        if (length > 22500) then
            clientInfo.CalcIdeal = ACT_MP_RUN
        elseif (length > 0.25) then
            clientInfo.CalcIdeal = ACT_MP_WALK
        end
    end

    hook.Run("TranslateActivity", client, clientInfo.CalcIdeal)

    local sequenceOverride = clientInfo.CalcSeqOverride
    clientInfo.CalcSeqOverride = -1

    clientInfo.m_bWasOnGround = client:OnGround()
    clientInfo.m_bWasNoclipping = (client:GetMoveType() == MOVETYPE_NOCLIP and !client:InVehicle())

    return clientInfo.CalcIdeal, sequenceOverride or clientInfo.CalcSeqOverride or -1
end