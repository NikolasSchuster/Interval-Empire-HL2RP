local currentVersion = "1.01"

local BanMessage = "Bypassing a ban using an alt. (alt: %s)"

hook.Add("SAM.AuthedPlayer", "CheckSteamFamily", function(ply) -- Check Family Share
	local ply_steamid = ply:SteamID()
	local ply_steamid64 = ply:SteamID64()
 
	local lender = ply:OwnerSteamID64()

	if (ply_steamid64 == lender) then return end

	lender = util.SteamIDFrom64(lender)
	sam.player.is_banned(lender, function(banned)
		if banned then
			RunConsoleCommand("sam", "banid", ply_steamid, "0", BanMessage:format(lender))
		end
	end)
end)

hook.Add("SAM.BannedPlayer", "SamBan", function(ply) -- Insert IP Into Ban After a Ban
	local ip = tostring(string.sub( tostring(ply:IPAddress() ), 1, string.len( tostring(ply:IPAddress() ) ) - 6 ))
	local SQL = sam.SQL
    SQL.Query("UPDATE sam_bans SET ip = '"..ip.."' WHERE steamid = '"..ply:SteamID().."'")
end)

function ModifySamDB() -- Add IP Column in DB
    local SQL = sam.SQL

	SQL.Query([[
		ALTER TABLE `sam_bans`
			ADD `ip` VARCHAR(30)
	]])

	file.Write( "sam_extras.txt", currentVersion )
end

function sam_modules_checkVersion()
	if !file.Exists( "sam_extras.txt", "DATA" ) then
		print("First time Running SamModules+ on Server.")
		print("Doing DB Modifications for Custom Sam Modules.")
		ModifySamDB()
		local sam_extras = {
			["Version"] = currentVersion
		}
		local vars = util.TableToJSON( sam_extras )
		file.Write( "sam_extras.txt", vars )
		return
	end
	local sam_extras_file = file.Read( "sam_extras.txt", "DATA" )
	local serverVersion = util.JSONToTable( sam_extras_file )
	print("SamModules+ Version: "..serverVersion["Version"])

	if serverVersion["Version"] != currentVersion then
		local sam_extras = {
			["Version"] = currentVersion
		}
		local vars = util.TableToJSON( sam_extras )
		file.Write( "sam_extras.txt", vars )
	end
end

function player_IP_Banned(ply)
	local SQL = sam.SQL
	local ip = tostring(string.sub( tostring(ply:IPAddress() ), 1, string.len( tostring(ply:IPAddress() ) ) - 6 ))
	local data = sql.Query( "SELECT steamid FROM sam_bans WHERE ip = '"..ip.."';")
	if ( data ) then
		local main = tostring(data[1]['steamid'])
		RunConsoleCommand("sam", "ban", ply:Name(), "0", BanMessage:format(main))
	else
		return 
	end
end

hook.Add("PlayerInitialSpawn", "SAM.AuthPlayerIp", function(ply)
	player_IP_Banned(ply)
end)

hook.Add("Initialize", "SAM.CheckVersion", function()
	sam_modules_checkVersion()
end)