local PLUGIN = PLUGIN

print("Rostd's Public Service Announcement plugin loaded.")

net.Receive("paConsole", function()
    local chatClass = net.ReadString()
    vgui.Create("createPSA"):Populate(chatClass)
    
end)

net.Receive("startAnnouncement", function()
    surface.PlaySound( ix.config.Get("announcementSound") )
end)