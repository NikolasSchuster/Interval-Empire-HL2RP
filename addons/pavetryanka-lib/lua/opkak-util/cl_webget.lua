opkak_utils = opkak_utils or {}

local dataFolder = "webget"

if not file.Exists(dataFolder,"DATA") then
    file.CreateDir(dataFolder)
end



function opkak_utils.webget(url,outname)
    local splitStr = string.Explode(".",url)

    local extension = splitStr[#splitStr]

    http.Fetch(url,
        function(body,length,headers,code)
            file.Write(dataFolder.."/"..outname.."."..extension,body)
        end,

        function(message)
            ErrorNoHalt("HTTP Opkak:",message)
        end
    )
    return Material("data/"..dataFolder..outname.."."..extension)
end

local wgetList = {
}

opkak_utils.webContent = opkak_utils.webContent or {}

/*for fname,url in pairs(wgetList) do
    local mat = opkak_utils.webget(url,fname)
    opkak_utils.webContent[fname] = mat
end*/