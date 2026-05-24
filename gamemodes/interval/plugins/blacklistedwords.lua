local PLUGIN = PLUGIN

PLUGIN.name = "Черный список слов"
PLUGIN.description = "Запрещает игрокам отправлять сообщения со словами, внесенными в черный список."
PLUGIN.author = "Riggs"
PLUGIN.schema = "Any"
PLUGIN.license = [[
Copyright 2024 Riggs

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
]]

if ( CLIENT ) then return end

PLUGIN.phrases = {
    "Oren Riff",
    "Константин Шичков",
    "79524465911",
    "+79524465911",
    "Шичков",
    "Бричеры",
    "бричеры",
	"Орена риффа",    
	"Орена Риффа",
	"Орена рифф",
    "Орен рифф"
}

ix.log.AddType("blacklistedPhraseSay", function(ply, word, text)
    local format = "%s (%s) has attempted to send a message with the blacklisted word \"%s\" (%s)."
    format = format:format(ply:GetName(), ply:SteamID64(), word, text)

    return format
end)

function PLUGIN:PrePlayerMessageSend(ply, chatType, text)
    local bFound = nil
    for _, phrase in ipairs(self.phrases) do
        if ( ix.util.StringMatches(text, phrase) ) then
            bFound = phrase
            break
        end
    end

    if ( bFound and isstring(bFound) and string.len(bFound) > 0 ) then
        ix.log.Add(ply, "blacklistedPhraseSay", bFound, text)
        ply:Notify("Ошибка \"" .. bFound .. "\".")
        return false
    end
end