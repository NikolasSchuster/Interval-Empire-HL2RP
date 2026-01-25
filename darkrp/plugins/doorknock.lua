PLUGIN.name = "Combine search and knock anims"
PLUGIN.author = "Tapo4ek"
PLUGIN.description = "Adds 2 anims to the server."

--- Не забыть доделать обыск(2 анимки+механ) и костыль для двери. Сделать после выебона
function PLUGIN:SetupActs()
ix.act.Register("Doorknock", "metrocop", {
		sequence = "Adoorknock",
	})
	
ix.act.Register("Search", "metrocop", {
		sequence = "Spreadwall",
	})
end
