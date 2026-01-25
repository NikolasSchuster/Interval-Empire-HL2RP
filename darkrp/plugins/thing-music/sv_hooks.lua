netstream.Hook("ixRadioPlay", function(client, ent, trackID)
	if not IsValid(ent) or ent:GetClass() ~= 'ix_permaradio' then return end
	local track = ent.Record[trackID]
	if not track then return end

	if isnumber(ent:GetNetVar("placed", false)) then
		ent:SetNetVar("MusicDuration", nil)
		ent:SetNetVar("MusicURL", nil)
		ent:SetNetVar("MusicVolume", nil)

		ent:SetNetVar("CurMusic", trackID)
		ent:SetNetVar("MusicStart", CurTime())

		timer.Create('ix_permaradio.stop' .. ent:EntIndex(), track.duration, 1, function()
			if not IsValid(ent) then return end
			ent:SetNetVar('CurMusic', nil)
			ent:SetNetVar('MusicStart', nil)
		end)
	else
		client:EmitSound("weapons/ammo/money_1.mp3")
		client:GetCharacter():TakeMoney(1)

		ent:SetNetVar("MusicDuration", nil)
		ent:SetNetVar("MusicURL", nil)
		ent:SetNetVar("MusicVolume", nil)

		ent:SetNetVar("CurMusic", trackID)
		ent:SetNetVar("MusicStart", CurTime())

		timer.Create('ix_permaradio.stop' .. ent:EntIndex(), track.duration, 1, function()
			if not IsValid(ent) then return end
			ent:SetNetVar('CurMusic', nil)
			ent:SetNetVar('MusicStart', nil)
		end)
	end
end)

netstream.Hook("ixCassetteRadioPlay", function(client, ent, itemID, trackName)
	if not IsValid(ent) or ent:GetClass() ~= 'ix_permaradio' then return end
	if not itemID then return end

	local item
	for k, v in pairs(client:GetCharacter():GetInventory():GetItems()) do
		if v:GetID() == itemID then
			item = v
			break
		end
	end

	if not item then return end
	
	local track
	if item:GetData("music", nil) and item:GetData("submitted", false) then
		track = item:GetData("music")[trackName]
	else
		if istable(item.music) then
			track = item.music[trackName]
		end
	end
	if not track then return end

	if item:GetData("Durability", 300) < 1 then
		client:Notify("У этой кассеты закончились использования!")
		return
	end

	local curDurability = item:GetData("Durability", 300)
	item:SetData("Durability", math.max(0, curDurability - 1))

	if isnumber(ent:GetNetVar("placed", false)) then
		ent:SetNetVar("CurMusic", track.url)
		ent:SetNetVar("MusicDuration", track.duration)
		ent:SetNetVar("MusicURL", track.url)
		ent:SetNetVar("MusicVolume", track.volume)
		ent:SetNetVar("MusicStart", CurTime())

		timer.Create('ix_permaradio.stop' .. ent:EntIndex(), track.duration, 1, function()
			if not IsValid(ent) then return end
			ent:SetNetVar('CurMusic', nil)
			ent:SetNetVar("MusicDuration", nil)
			ent:SetNetVar('MusicStart', nil)
			ent:SetNetVar("MusicURL", nil)
			ent:SetNetVar("MusicVolume", nil)
		end)
	else
		client:EmitSound("weapons/ammo/money_1.mp3")
		client:GetCharacter():TakeMoney(1)

		ent:SetNetVar("CurMusic", track.url)
		ent:SetNetVar("MusicDuration", track.duration)
		ent:SetNetVar("MusicURL", track.url)
		ent:SetNetVar("MusicVolume", track.volume)
		ent:SetNetVar("MusicStart", CurTime())

		timer.Create('ix_permaradio.stop' .. ent:EntIndex(), track.duration, 1, function()
			if not IsValid(ent) then return end
			ent:SetNetVar('CurMusic', nil)
			ent:SetNetVar("MusicDuration", nil)
			ent:SetNetVar('MusicStart', nil)
			ent:SetNetVar("MusicURL", nil)
			ent:SetNetVar("MusicVolume", nil)
		end)
	end
end)

netstream.Hook("ixRadioVolume", function(client, ent, volume)
	if not IsValid(ent) or ent:GetClass() ~= 'ix_permaradio' then return end
	if not volume then return end
	if volume < 0 or volume > 100 then return end
	
	ent:SetNetVar("Volume", volume / 100)
end)

netstream.Hook("ixRadioStop", function(client, ent)
	if not IsValid(ent) or ent:GetClass() ~= 'ix_permaradio' then return end

	if isnumber(ent:GetNetVar("placed", false)) then
		ent:SetNetVar("CurMusic", nil)
		ent:SetNetVar("MusicStart", nil)

		if timer.Exists("ix_permaradio.stop" .. ent:EntIndex()) then
			timer.Remove('ix_permaradio.stop' .. ent:EntIndex())
		end
	end
end)

-- validation

local function ValidateURL(url)
    return url:find("dl.dropboxusercontent.com")
end

netstream.Hook("ixCassetteRequest", function(client, url, itemID)
    local item = ix.item.instances[itemID]
    if not item then return end
    if not url or not ValidateURL(url) then return end

    local trackTable = {
        ["Записанный трек"] = {
            url = url,
            volume = 0.5,
            duration = 1000
        }
    }

    item:SetData("music", trackTable)
    item:SetData("submitted", false)

    local formattedText = string.format("%s (%s) подал заявку на модерацию URL к кассете #%s. Рассмотри её, зайдя к нему в инвентарь и нажав на кассету с кастомными треками", client:Name(), client:SteamID(), item:GetID())
    for _, v in ipairs(player.GetAll()) do
        if v:IsAdmin() then
            v:Notify(formattedText)
        end
    end
end)

netstream.Hook("ixCassetteValidate", function(client, itemID, url, bool)
    if not client:IsAdmin() then return end
    local item = ix.item.instances[itemID]
    if not item then return end
    if not url or not ValidateURL(url) then return end

    if bool == true then
        item:SetData("submitted", true)
        item:SetData("uses", item:GetData("uses", 3) - 1)

        local formattedDiscordText = string.format("**%s (%s)** подтвердил кассету `%s` `✅`", client:Name(), client:SteamID(), item:GetID())
        local color = "#00d1b2"
    else
        item:SetData("submitted", false)

        local formattedDiscordText = string.format("**%s (%s)** отклонил кассету `%s` `☠️`", client:Name(), client:SteamID(), item:GetID())
        local color = "#f87d71"
    end
end)