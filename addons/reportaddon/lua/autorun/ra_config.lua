/*----------------------------------------------------------------------
Leak by Famouse

Play good games:↓
store.steampowered.com/curator/32364216

Subscribe to the channel:↓
https://www.youtube.com/c/Famouse

More leaks in the discord:↓ 
https://discord.gg/rFdQwzm
------------------------------------------------------------------------*/

reportconfig = {}

------------------------------------------------------------------------------
-------------------------------CONFIG-----------------------------------------

---------------------- // PERMISSIONS // ----------------------
reportconfig.PermissionType = "ULX" -- ULX / ServerGuard / SteamID
reportconfig.Admins = {"owner", "superadmin", "admin", "trial admin", "moderator", "trial mod", "helper"} -- Your normal staff (if permission type is set to SteamID put your staff's StaemID's in here)
reportconfig.Superadmin = {"owner", "superadmin"} -- Your higher ranking staff (these people can remove staff data, push the staff data to the next week and delete reports) (if permission type is set to SteamID put your staff's StaemID's in here)
reportconfig.adminList = true -- Should it show admins on the report list?

---------------------- // DEFEUALT REPORT REASONS // ----------------------
reportconfig.ReportReasons = { -- The reasons to report a player
	[1] = "RDM",
	[2] = "RDA",
	[3] = "Prop Push",
	[4] = "Prop Spam",
	[5] = "Prop Block",
	[6] = "Racist",
	[7] = "Fail RP",
	[8] = "Other",
	[9] = "Other",
	[10] = "Other",
	[11] = "Other",
	[12] = "Other",
	[13] = "Other",
	[14] = "Other"
}

reportconfig.showJobs = true -- Do you want players jobs to be listed in !report menu?
reportconfig.jobsToRoles = false -- Replace where it say's "Jobs" with "roles"

---------------------- // CHAT COMMANDS // ----------------------
reportconfig.ReportCommand = "report" -- open the report menu
reportconfig.ReportAdminCommand = "reportadmin" -- opens the report admin menu
reportconfig.ReportHistoryCommand = "reporthistory" -- open the report history menu
reportconfig.ReportLoggerCommand = "logger" -- shows the logger
reportconfig.warnCommand = "warns" -- opens the warn menu

---------------------- // LOGGER // ----------------------
reportconfig.blogsSupport = false -- When you press "View Logs" it opens blogs instead of the built in logger?
reportconfig.DarkRPLogs = true -- Enable DarkRP logs?

---------------------- // WARN SySTEM // ----------------------
reportconfig.aWarn = false -- Do you have want to utilize awarn support instead of the built in warn system which comes with the report addon?
reportconfig.aWarnMessage = "Rule breaking" -- The defeault warn message
reportconfig.warnNotification = 0 -- 0 = Everyone | 1 = Admins only

---------------------- // MISC // ----------------------
reportconfig.staffTotalTimeUpdator = 600 --How often it will update how long your staff has been on the server
reportconfig.cursorShownOnNotification = false -- If you want the cursor to show when a notification comes in
reportconfig.notiActiveTime = 30 -- How long you want there to be a notifcation for

---------------------- // LANGUAGE // ----------------------
reportconfig.Language = "English" -- English / Français

reportconfig.enLang = {
	["has_reported"] = "has reported",
	["for"] = "for",
	["try_again"] = "Try again in 10 seconds",
	["no_reason_provided"] = "No reason provided",
	["player_not_found"] = "Player not found, make sure to put their exact name. If you want the menu do !report (without a space)",
	["no_stats"] = "You have no stats to convert!",
	["migrating_staff_stat"] = "Migrating staff stat",
	["report_sent"] = "Your report has been sent",
	["no_reason"] = "No Reason",
	["no_notes"] = "No Notes",
	["npc_other"] = "NPC/Other",
	["unkown"] = "Unkown",
	["nobody"] = "Nobody",
	["lost_report"] = "You lost the report",
	["has_been_warned_by"] = "has been warned by",
	["job"] = "Job",
	["role"] = "Role",
	["name"] = "Name",
	["rank"] = "Rank",
	["nobody"] = "Nobody",
	["classified"] = "Classified",
	["enter_message"] = "Enter a message... (optional)",
	["no_extra_notes"] = "No extra notes provided",
	["cancel"] = "Cancel",
	["submit"] = "Submit",
	["rate_the_staff"] = "Rate the staff",
	["want_did_you_think_of"] = "What did you think of",
	["warned"] = "Warned:",
	["warner"] = "Warner:",
	["reason"] = "Reason:",
	["total_warns"] = "Total Warns: ",
	["time"] = "Time",
	["warned2"] = "Warned",
	["warner2"] = "Warner",
	["reason2"] = "Reason",
	["prev_page"] = "Previous page",
	["next_page"] = "Next page",
	["return"] = "Return",
	["current_open_reports"] = "Current Open Reports:",
	["current_claimed_reports"] = "Current Claimed Reports:",
	["staff_online"] = "Staff online:",
	["reporter"] = "Reporter",
	["reported"] = "Reported",
	["claimed_by"] = "Claimed by",
	["delete"] = "Delete",
	["view_stats"] = "View Stats",
	["delete_all_reports"] = "Delete all reports",
	["offline"] = "Offline",
	["online"] = "Online",
	["current_time"] = "Current time:",
	["claimed_by"] = "Claimed By:",
	["name2"] = "Name:",
	["job2"] = "Job:",
	["status"] = "Status:",
	["time_of_report"] = "Time of report:",
	["steamid"] = "SteamID:",
	["more_info"] = "More information",
	["less_info"] = "Less information",
	["click_me"] = "Click me",
	["reporter_won"] = "Reporter Won",
	["reported_won"] = "Reported Won",
	["nobody_won"] = "Nobody Won",
	["warn_looser"] = "Warn looser?",
	["claim_report"] = "Claim report",
	["view_logs"] = "View logs",
	["show_buttons"] = "Show buttons",
	["hide_buttons"] = "Hide buttons",
	["bring"] = "Bring",
	["goto"] = "Goto",
	["jail"] = "Jail",
	["un_jail"] = "Un Jail",
	["freeze"] = "Freeze",
	["un_freeze"] = "Un Freeze",
	["click_to_target_player"] = "Click to target player",
	["warns"] = "Warns:",
	["rating"] = "Rating:",
	["reviews"] = "Reviews:",
	["extra_notes2"] = "Extra notes:",
	["reporter3"] = "Reporter:",
	["reported3"] = "Reported:",
	["qucik_claim"] = "Quick Claim",
	["new_report_recieved"] = "A new report has been recieved",
	["there_are_currently"] = "There are currently",
	["active_reports"] = "active reports",
	["click_a_staff"] = "Click a staff",
	["staff"] = "Staff",
	["closed"] = "Closed",
	["score"] = "Score",
	["reviews2"] = "Reviews",
	["trends"] = "Trends",
	["staff_info"] = "Staff info:",
	["last_visit"] = "Last visit:",
	["total_time"] = "Total time:",
	["remove_staff"] = "Remove Staff",
	["are_you_sure"] = "Are you sure?",
	["yes"] = "Yes",
	["no"] = "No",
	["you_need_staff_to_display_the_graph"] = "You need staff to display the graph",
	["next_week"] = "Nexk Week",
	["view_details"] = "View details",
	["report_history"] = "Report History",
	["winner"] = "Winner",
	["date"] = "Date",
	["handler"] = "Handler",
	["showing_results"] = "Showing results",
	["search_for_handler"] = "Search for handler",
	["delete_warn"] = "Delete warn",
	["total_warns"] = "Total warns:",
	["said"] = 'said "',
	["connected"] = "connected",
	["discon"] = "disconnected",
	["spawned"] = "spawned",
	["killed_himself"] = "killed himself",
	["killed_by"] = "killed by",
	["with"] = "with",
	["took"] = "took",
	["damage_from"] = "damage from",
	["used_the"] = "used the",
	["tool"] = "tool",
	["changed_from"] = "changed from",
	["to"] = "to",
	["warranted"] = "warrented",
	["for"] = "for",
	["wanted"] = "wanred",
	["money_changed_by"] = "money changed by",
	["arrested"] = "arrested",
	["there_are_currently"] = "There are currently",
	["active_reports"] = "active reports",
	["quick_claim"] = "Claim"
}

reportconfig.frLang = {
	["has_reported"] = "a signalé",
	["for"] = "pour",
	["try_again"] = "Réessayez dans 10 secondes",
	["no_reason_provided"] = "Pas de raison donnée",
	["player_not_found"] = "Joueur introuvable, assurez-vous d’avoir entré le nom exact. Si vous voulez le menu faites !report (sans espace)",
	["no_stats"] = "Vous n’avez pas de statistiques à convertir!",
	["migrating_staff_stat"] = "Migration de statistiques d’administration",
	["report_sent"] = "Votre signalement a été envoyé",
	["no_reason"] = "Pas de raison",
	["no_notes"] = "Pas de notes",
	["npc_other"] = "PNJ/Autre",
	["unkown"] = "Inconnu",
	["nobody"] = "Personne",
	["lost_report"] = "Vous avez perdu le signalement",
	["has_been_warned_by"] = "a été signalé par",
	["job"] = "Emploi",
	["role"] = "Role",
	["name"] = "Nom",
	["rank"] = "Rang",
	["classified"] = "Classifié",
	["enter_message"] = "Entrez un message... (optionnel)",
	["no_extra_notes"] = "Pas de note supplémentaire fournie",
	["cancel"] = "Annuler",
	["submit"] = "Envoyer",
	["rate_the_staff"] = "Notez l’administrateur",
	["want_did_you_think_of"] = "Qu’avez-vous pensé de",
	["warned"] = "A signalé:",
	["warner"] = "Warner:",
	["reason"] = "Raison:",
	["total_warns"] = "Signalements totaux: ",
	["time"] = "Moment",
	["warned2"] = "A signalé",
	["warner2"] = "Warner",
	["reason2"] = "Raison",
	["prev_page"] = "Page précédente",
	["next_page"] = "Page suivante",
	["return"] = "Retour",
	["current_open_reports"] = "Signalements ouverts actuellement:",
	["current_claimed_reports"] = "Signalements acceptés actuellement:",
	["staff_online"] = "Administrateurs en ligne:",
	["reporter"] = "Signaleur",
	["reported"] = "Signalé",
	["claimed_by"] = "Accepté par",
	["delete"] = "Supprimer",
	["view_stats"] = "Voir les statistiques",
	["delete_all_reports"] = "Supprimer tous les rapports",
	["offline"] = "Hors-ligne",
	["online"] = "En ligne",
	["current_time"] = "Temps actuel:",
	["claimed_by"] = "Accepté par:",
	["name2"] = "Nom:",
	["job2"] = "Emploi:",
	["status"] = "Status:",
	["time_of_report"] = "Date de signalement:",
	["steamid"] = "SteamID:",
	["more_info"] = "Plus d’information",
	["less_info"] = "Moins d’information",
	["click_me"] = "Cliquez ici",
	["reporter_won"] = "Signaleur a gagné",
	["reported_won"] = "Signalé a gagné",
	["nobody_won"] = "Personne n’a gagné",
	["warn_looser"] = "Avertir le perdant?",
	["claim_report"] = "Accepter le signalement",
	["view_logs"] = "Voir les logs",
	["show_buttons"] = "Afficher les boutons",
	["hide_buttons"] = "Cacher le bouton",
	["bring"] = "Ramener",
	["goto"] = "Aller à",
	["jail"] = "Emprisonner",
	["un_jail"] = "Faire sortir de prison",
	["freeze"] = "Immobiliser",
	["un_freeze"] = "Désimmobiliser",
	["click_to_target_player"] = "Cliquer pour cibler le joueur",
	["warns"] = "Avertissements:",
	["rating"] = "Note:",
	["reviews"] = "Commentaires:",
	["extra_notes2"] = "Notes supplémentaires:",
	["reporter3"] = "Signaleur:",
	["reported3"] = "Signalé:",
	["qucik_claim"] = "Accepter (rapide)",
	["new_report_recieved"] = "Un nouveau signalement a été reçu",
	["there_are_currently"] = "Il y a actuellement",
	["active_reports"] = "signalements actifs",
	["click_a_staff"] = "Cliquer sur un administrateur",
	["staff"] = "Administrateur",
	["closed"] = "Fermé",
	["score"] = "Score",
	["reviews2"] = "Commentaires",
	["trends"] = "Tendances",
	["staff_info"] = "Information d’administrateur:",
	["last_visit"] = "Dernière visite:",
	["total_time"] = "Temps total:",
	["remove_staff"] = "Supprimer l’administrateur",
	["are_you_sure"] = "Êtes-vous sûr(e) ?",
	["yes"] = "Oui",
	["no"] = "Non",
	["you_need_staff_to_display_the_graph"] = "Vous devez être un administrateur pour voir les graphiques",
	["next_week"] = "Semaine suivante",
	["view_details"] = "Voir les détails",
	["report_history"] = "Historique de signalement",
	["winner"] = "Gagnant",
	["date"] = "Date",
	["handler"] = "En charge",
	["showing_results"] = "Affichage des résultats",
	["search_for_handler"] = "Recherche des administrateurs en charge",
	["delete_warn"] = "Supprimer les signalements",
	["total_warns"] = "Signalements totaux:",
	["said"] = 'a dit "',
	["connected"] = "s’est connecté",
	["discon"] = "s’est déconnecté",
	["spawned"] = "est apparu",
	["killed_himself"] = "s’est suicidé",
	["killed_by"] = "a été tué par",
	["with"] = "avec",
	["took"] = "a reçu",
	["damage_from"] = "dégâts de",
	["used_the"] = "a utillisé",
	["tool"] = "outil",
	["changed_from"] = "a changé de",
	["to"] = "à",
	["warranted"] = "a mis en place un mandat",
	["for"] = "pour",
	["wanted"] = "signalé",
	["money_changed_by"] = "argent changé par",
	["arrested"] = "arrêté",
	["there_are_currently"] = "Il y a actuellement",
	["active_reports"] = "signalements actifs",
	["quick_claim"] = "Accepter"
}

------------------------------END OF CONFIG-----------------------------------
------------------------------------------------------------------------------

if reportconfig.Language == "English" then
	BigLanguage = reportconfig.enLang
else
	BigLanguage = reportconfig.frLang
end

------------------------------------------------------------------------------

function isAdmin(ply)
	if reportconfig.PermissionType == "ULX" then
		for _, v in pairs(reportconfig.Admins) do
			if ply:IsUserGroup(v) then
				return true
			end
		end
	elseif reportconfig.PermissionType == "ServerGuard" then
		for _, v in pairs(reportconfig.Admins) do
			if serverguard.player:GetRank(ply) == v then
				return true
			end
		end
	else
		for _, v in pairs(reportconfig.Admins) do
			if ply:SteamID() == v then
				return true
			end
		end
	end
end

function isSuperAdmin(ply)
	if reportconfig.PermissionType == "ULX" then
		for _, v in pairs(reportconfig.Superadmin) do
			if ply:IsUserGroup(v) then
				return true
			end
		end
	elseif reportconfig.PermissionType == "ServerGuard" then
		for _, v in pairs(reportconfig.Superadmin) do
			if serverguard.player:GetRank(ply) == v then
				return true
			end
		end
	else
		for _, v in pairs(reportconfig.Superadmin) do
			if ply:SteamID() == v then
				return true
			end
		end
	end
end

/*------------------------------------------------------------------------
Donation for leaks

Qiwi Wallet         4890494419811120 
YandexMoney         410013095053302
WebMoney(WMR)       R235985364414
WebMoney(WMZ)       Z309855690994
------------------------------------------------------------------------*/