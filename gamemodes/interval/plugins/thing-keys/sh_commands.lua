local PLUGIN = PLUGIN

ix.command.Add("ixKeysCreateKey", {
    description = "Создает ключ для двери, на которую вы смотрите",
	OnRun = function(self, client, arguments)
		PLUGIN:Command_ixKeysCreateKey(client)
	end
})