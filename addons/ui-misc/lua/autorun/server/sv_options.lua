function sie.NetOptions(client, options)
    netstream.Start(client, "sie.menu", options)
end

local opts = {
    [1] = {
        name = "TEST",
        icon = "elysium/icons/continue.png",
        OnRun = function()
            -- print(1)
        end
    }
}

-- sie.NetOptions(me, opts)
-- netstream.Start(me, "sie.Options", opts)