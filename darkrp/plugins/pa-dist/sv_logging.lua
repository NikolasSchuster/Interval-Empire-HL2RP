local PLUGIN = PLUGIN

ix.log.AddType("paConsoleToggle", function(client, ...)
    local arg = {...}
    return string.format("%s has %s a PA Console with the title of %s.", client:Name(), arg[1], arg[2])
end)


ix.log.AddType("paConsoleMessage", function(client, ...)
    local arg = {...}
    return string.format("%s has sent a message to a PA Console with the content of %s.", client:Name(), arg[1])
end)

ix.log.AddType("paConsoleIllegalRange", function(client, ...)
    local arg = {...}
    return string.format("%s has attempted to use a PA Console while not in range of one. Possible net message abuse.", client:Name())
end)