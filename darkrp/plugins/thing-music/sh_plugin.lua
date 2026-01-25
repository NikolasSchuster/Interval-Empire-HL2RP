PLUGIN.name = "Music"

ix.util.Include("sv_plugin.lua")
ix.util.Include("sv_hooks.lua")
ix.util.Include("cl_hooks.lua")

if (CLIENT) then
    net.Receive("ixRadioMenu", function(Length)
        local client = net.ReadEntity()
        local ent = net.ReadEntity()

        local character = client:GetCharacter()
        local inventory = character:GetInventory()

        local MENU = sie_radial
        MENU:ClearOptions()
        MENU:CreateRadialMenu(true)

        if isnumber(ent:GetNetVar("placed", false)) then
            MENU:AddOption({
                name = "Подобрать",
                icon = "arrow_up",
                callback = function()
                    netstream.Start("ixPickupEntity", ent)
                    net.Start("ixPickupRadio")
                        net.WriteEntity(ent)
                    net.SendToServer()
                end
            })

            if ent:GetNetVar('CurMusic', nil) ~= nil then
                MENU:AddOption({
                    name = "Выключить",
                    icon = "cross",
                    callback = function()
                            netstream.Start("ixRadioStop", ent)
                    end
                })
            end
        end

        -- MENU:AddOption({
        --     name = "Музыка",
        --     icon = "music",
        --     newmenu = true,
        --     callback = function()
        --         MENU:ClearOptions()
        --         MENU:CreateRadialMenu()

        --         for _, track1 in ipairs(ent.Record or {}) do
        --             if MENU:GetOption(track1.category) then continue end
        --             MENU:AddOption({
        --                 name = track1.category,
        --                 icon = "music",
        --                 newmenu = true,
        --                 callback = function()
        --                     MENU:ClearOptions()
        --                     MENU:CreateRadialMenu()
        --                     MENU.selectedCategory = track1.category
        
        --                     for trackID, track2 in ipairs(ent.Record) do
        --                         if MENU:GetOption(track2.name) then continue end
        --                         if track2.category ~= MENU.selectedCategory then continue end
        
        --                         MENU:AddOption({
        --                             name = track2.name,
        --                             icon = "music",
        --                             callback = function()
        --                                 if ent.MusicRadio then
        --                                     netstream.Start("ixRadioPlay", ent, trackID)
        --                                     MENU.selectedCategory = nil
        --                                 end
        --                             end
        --                         })
        --                     end
        --                 end
        --             })
        --         end
        --     end
        -- })

        local hasCassete = false
        for _, cassette in pairs(inventory:GetItems()) do
            local music = cassette:GetData("submitted", false) and cassette:GetData("music", nil) or cassette.music
            if istable(music) then
                hasCassete = true
                break
            end
        end

        if hasCassete then
            MENU:AddOption({
                name = "Кассеты",
                icon = "cd_eject",
                newmenu = true,
                callback = function()
                    MENU:ClearOptions()
                    MENU:CreateRadialMenu()

                    for _, cassette in pairs(inventory:GetItems()) do
                        local music = cassette:GetData("submitted", false) and cassette:GetData("music", nil) or cassette.music
                        
                        if not istable(music) then continue end
                        if MENU:GetOption(cassette:GetName()) then continue end
                        
                        MENU:AddOption({
                            name = cassette:GetName(),
                            icon = "cd_go",
                            newmenu = true,
                            callback = function()
                                MENU:ClearOptions()
                                MENU:CreateRadialMenu()
                                MENU.selectedCategory = cassette:GetName()
            
                                for trackName, trackTable in pairs(music) do
                                    if MENU:GetOption(trackName) then continue end
            
                                    MENU:AddOption({
                                        name = trackName,
                                        icon = "cd",
                                        callback = function()
                                            if ent.MusicRadio then
                                                netstream.Start("ixCassetteRadioPlay", ent, cassette:GetID(), trackName)
                                                MENU.selectedCategory = nil
                                            end
                                        end
                                    })
                                end
                            end
                        })
                    end
                end
            })
        end

        MENU:AddOption({
            name = "Громкость",
            icon = "cog",
            callback = function()
                MENU:ClearOptions()
                MENU:CreateRadialMenu()

                Derma_StringRequest("Громкость приёмника", "Введи громкость приёмника (от 1 до 100)", ent:GetNetVar("Volume", 1) * 100, function(vol)
                    if vol and vol ~= "" then
                        if tonumber(vol) < 101 and tonumber(vol) > 0 then
                            netstream.Start("ixRadioVolume", ent, tonumber(vol))
                        end
                    end
                end)
            end
        })
    end)
else
    util.AddNetworkString("ixRadioMenu")
end