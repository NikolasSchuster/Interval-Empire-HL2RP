include('shared.lua')

function ENT:OnPopulateEntityInfo(tooltip)
    local title = tooltip:AddRow("name")
    title:SetImportant()
    title:SetText(self.Name)
    title:SetBackgroundColor(ix.config.Get("color"))
    title:SizeToContents()

    local description = tooltip:AddRow("description")
    description:SetText(self.Desc)
    description:SizeToContents()
end

ENT.MusicRadius = 1500 * 1500
function ENT:Think()
    local tgtTrackID = self:GetNetVar('CurMusic')
    local curTrackID = self.curTrackID

    if not tgtTrackID then
        if curTrackID then
            self:StopMusic()
        end
        return
    end

    local dist = self:GetPos():DistToSqr(LocalPlayer():GetPos())
    if (not curTrackID or (curTrackID and curTrackID ~= tgtTrackID)) and dist < self.MusicRadius then
        self:StartMusic(tgtTrackID, self:GetNetVar('MusicStart', 0), self:GetNetVar("MusicURL", nil))
    elseif curTrackID and dist > self.MusicRadius then
        self:StopMusic()
    end

    self:NextThink(CurTime() + 0.25)
    return true
end

local function playMusicSound(ent, chan, track, startTime)
    if not IsValid(chan) then
        ent.curTrackID = nil
        return
    end

    ent.channel = chan
    ent.timerName = 'PermaRadio_UpdatePos' .. ent:EntIndex()
    ent.stopTime = CurTime() + track.duration

    local function channelThink()
        if not IsValid(ent) or not IsValid(chan) or CurTime() > ent.stopTime then
            if IsValid(ent.channel) then
                ent.channel:Stop()
            end
            timer.Remove(ent.timerName)
            return
        end

        chan:SetPos(ent:GetPos())

        if ent:GetNetVar("Volume", nil) then
            if chan:GetVolume() ~= ent:GetNetVar("Volume", nil) then
                chan:SetVolume(ent:GetNetVar("Volume"))
            end
        end
    end

    timer.Create(ent.timerName, 0.25, 0, channelThink)
    channelThink()

    if IsValid(chan) then
        chan:Play()
        chan:SetVolume(0)
        timer.Simple(1.25, function()
            if not IsValid(chan) then return end
            chan:SetVolume(ent:GetNetVar("Volume", nil) or track.volume or 1)
            chan:SetTime(math.Clamp(CurTime() - startTime, 0, track.duration))
        end)
    end
end

function ENT:StartMusic(trackID, startTime, isURL)
    local track = {}

    trackDuration = trackDuration or 0

    if isURL then
        track.sound = self:GetNetVar("MusicURL", nil)
        track.duration = self:GetNetVar("MusicDuration", nil)
        track.volume = self:GetNetVar("MusicVolume", 1)
    else
        track = self.Record[trackID]
    end

    if not track or CurTime() > startTime + track.duration then return end

    self:StopMusic()

    self.curTrackID = trackID

    if not isURL then
        sound.PlayFile(track.sound, '3d noplay noblock', function(chan)
            playMusicSound(self, chan, track, startTime)
        end)
    else
        sound.PlayURL(track.sound, '3d noplay noblock', function(chan, s, e)
            playMusicSound(self, chan, track, startTime)
        end)
    end
end

function ENT:StopMusic()
    if IsValid(self.channel) then
        self.channel:Stop()
    end
    if self.timerName then
        timer.Remove(self.timerName)
    end
    self.curTrackID = nil
end

function ENT:OnRemove()
    self:StopMusic()
end