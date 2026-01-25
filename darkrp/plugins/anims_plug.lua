local PLUGIN = PLUGIN

PLUGIN.name = "Фикс новых анимаций"
PLUGIN.author = "Лаверенс"
PLUGIN.description = "Фикс для новых моделек из Т-позы"

---ix.anim.SetModelClass("Моделька", "player") -- ПРИМЕР

--- АНИМАЦИИ ---
-- player -- ОБЫЧНЫЙ ИГРОК
-- citizen_male -- (МУЖ) ГРАЖДАНСКИЙ
-- citizen_female -- (ЖЕН) ГРАЖДАНСКИЙ
-- metrocop -- ГО
-- metropolice -- (ГО) ОСОБЫЙ СЛУЧИЙ МОЖЕТ СОЗДАВАТЬ ОШИБКИ В КОНСОЛЕ (НЕНЕСУТ ВРЕДА В ИГРУ)
-- overwatch -- OTA
-- vortigaunt -- ВОРТИГОНТ
-- zombie -- ЗОМБИ


---------- АДМИН ----------
ix.anim.SetModelClass("models/alpha/teis/rstar/alpha/alpha_npc.mdl", "citizen_female")
ix.anim.SetModelClass("models/rainbowgat_player.mdl", "player")
ix.anim.SetModelClass("models/zekkriel/ichthyomonster.mdl", "player")
ix.anim.SetModelClass("models/zekkriel/ratbear.mdl", "player")

---------- ЛОЯЛИСТЫ ----------
-- МУЖЧИНЫ
ix.anim.SetModelClass("models/consul.mdl", "citizen_male")
ix.anim.SetModelClass("models/player/suitologl.mdl", "citizen_male")
ix.anim.SetModelClass("models/player/barney.mdl", "player")
ix.anim.SetModelClass("models/player/gordon.mdl", "player")
ix.anim.SetModelClass("models/player/grigori_closed.mdl", "player")
ix.anim.SetModelClass("models/player/kleiner.mdl", "player")
ix.anim.SetModelClass("models/player/odessa.mdl", "player")
ix.anim.SetModelClass("models/player/scifi_louis.mdl", "player")
ix.anim.SetModelClass("models/player/scifi_mp1.mdl", "player")
ix.anim.SetModelClass("models/player/scifi_mp2.mdl", "player")
ix.anim.SetModelClass("models/player/scifi_mp3.mdl", "player")
ix.anim.SetModelClass("models/player/scifi_plr.mdl", "player")
ix.anim.SetModelClass("models/player/scifi_male_01.mdl", "player")
ix.anim.SetModelClass("models/player/scifi_male_02.mdl", "player")
ix.anim.SetModelClass("models/player/scifi_male_03.mdl", "player")
ix.anim.SetModelClass("models/player/scifi_male_04.mdl", "player")
ix.anim.SetModelClass("models/player/scifi_male_05.mdl", "player")
ix.anim.SetModelClass("models/player/scifi_male_06.mdl", "player")
ix.anim.SetModelClass("models/player/scifi_male_07.mdl", "player")
ix.anim.SetModelClass("models/player/scifi_male_08.mdl", "player")
ix.anim.SetModelClass("models/player/scifi_male_09.mdl", "player")

-- ЖЕНЩИНЫ
ix.anim.SetModelClass("models/player/scifi_fang.mdl", "player")
ix.anim.SetModelClass("models/player/scifi_hawke.mdl", "player")
ix.anim.SetModelClass("models/player/scifi_rochelle.mdl", "player")
ix.anim.SetModelClass("models/player/scifi_wraith.mdl", "player")
ix.anim.SetModelClass("models/player/scifi_zoey.mdl", "player")
ix.anim.SetModelClass("models/player/scifi_female_01.mdl", "player")
ix.anim.SetModelClass("models/player/scifi_female_02.mdl", "player")
ix.anim.SetModelClass("models/player/scifi_female_03.mdl", "player")
ix.anim.SetModelClass("models/player/scifi_female_04.mdl", "player")
ix.anim.SetModelClass("models/player/scifi_female_06.mdl", "player")

---------- ГРАЖДАНСКИЕ ----------
-- МУЖЧИНЫ
ix.anim.SetModelClass("models/humans/pandafishizens/male_01.mdl", "citizen_male")
ix.anim.SetModelClass("models/humans/pandafishizens/male_02.mdl", "citizen_male")
ix.anim.SetModelClass("models/humans/pandafishizens/male_03.mdl", "citizen_male")
ix.anim.SetModelClass("models/humans/pandafishizens/male_04.mdl", "citizen_male")
ix.anim.SetModelClass("models/humans/pandafishizens/male_05.mdl", "citizen_male")
ix.anim.SetModelClass("models/humans/pandafishizens/male_06.mdl", "citizen_male")
ix.anim.SetModelClass("models/humans/pandafishizens/male_07.mdl", "citizen_male")
ix.anim.SetModelClass("models/humans/pandafishizens/male_08.mdl", "citizen_male")
ix.anim.SetModelClass("models/humans/pandafishizens/male_09.mdl", "citizen_male")
ix.anim.SetModelClass("models/humans/pandafishizens/male_10.mdl", "citizen_male")
ix.anim.SetModelClass("models/humans/pandafishizens/male_11.mdl", "citizen_male")
ix.anim.SetModelClass("models/humans/pandafishizens/male_12.mdl", "citizen_male")
ix.anim.SetModelClass("models/humans/pandafishizens/male_15.mdl", "citizen_male")

-- ЖЕНЩИНЫ
ix.anim.SetModelClass("models/humans/pandafishizens/female_01.mdl", "citizen_female")
ix.anim.SetModelClass("models/humans/pandafishizens/female_02.mdl", "citizen_female")
ix.anim.SetModelClass("models/humans/pandafishizens/female_03.mdl", "citizen_female")
ix.anim.SetModelClass("models/humans/pandafishizens/female_04.mdl", "citizen_female")
ix.anim.SetModelClass("models/humans/pandafishizens/female_06.mdl", "citizen_female")
ix.anim.SetModelClass("models/humans/pandafishizens/female_07.mdl", "citizen_female")
ix.anim.SetModelClass("models/humans/pandafishizens/female_11.mdl", "citizen_female")
ix.anim.SetModelClass("models/humans/pandafishizens/female_17.mdl", "citizen_female")
ix.anim.SetModelClass("models/humans/pandafishizens/female_18.mdl", "citizen_female")
ix.anim.SetModelClass("models/humans/pandafishizens/female_19.mdl", "citizen_female")
ix.anim.SetModelClass("models/humans/pandafishizens/female_24.mdl", "citizen_female")
ix.anim.SetModelClass("models/humans/pandafishizens/female_25.mdl", "citizen_female")

---------- ГРАЖДАНСКАЯ-ОБОРОНА ----------
ix.anim.SetModelClass("models/sgb/inspector.mdl", "metrocop")
ix.anim.SetModelClass("models/models/gavnetimodels/bratishkamodels.mdl", "metrocop")
ix.anim.SetModelClass("models/rised_project/metropolice/rised_mpf_01.mdl", "metrocop")
ix.anim.SetModelClass("models/rised_project/metropolice/rised_mpf_02.mdl", "metrocop")
ix.anim.SetModelClass("models/rised_project/metropolice/rised_mpf_03.mdl", "metrocop")
ix.anim.SetModelClass("models/rised_project/metropolice/rised_mpf_04.mdl", "metrocop")
ix.anim.SetModelClass("models/rised_project/metropolice/rised_mpf_05.mdl", "metrocop")
ix.anim.SetModelClass("models/rised_project/metropolice/rised_mpf_06.mdl", "metrocop")
ix.anim.SetModelClass("models/rised_project/metropolice/rised_mpf_07.mdl", "metrocop")
ix.anim.SetModelClass("models/rised_project/metropolice/rised_mpf_08.mdl", "metrocop")
ix.anim.SetModelClass("models/rised_project/metropolice/rised_mpf_09.mdl", "metrocop")

---------- OTA ----------
ix.anim.SetModelClass("models/combine_soldiergrunt.mdl", "overwatch") -- OWK
ix.anim.SetModelClass("models/combine_soldierproto.mdl", "overwatch") -- OWS
ix.anim.SetModelClass("models/mamont/mamont_helix.mdl", "overwatch")
ix.anim.SetModelClass("models/combine_darkelite_soldier.mdl", "overwatch") -- OWC
ix.anim.SetModelClass("models/combine_soldier2000.mdl", "overwatch") -- OWS STORM
ix.anim.SetModelClass("models/combine_soldiergrunt.mdl", "overwatch")
ix.anim.SetModelClass("models/player/soldier_stripped.mdl", "player")
ix.anim.SetModelClass("models/combine_overwatch_soldier.mdl", "overwatch")
ix.anim.SetModelClass("models/assaslek/player/assaslek.mdl", "player") -- SAK
------------СОПРОТЕВЛЕНИЕ--------------
ix.anim.SetModelClass("models/vortigaunt_slave.mdl", "vortigaunt")
ix.anim.SetModelClass("models/vortigaunt.mdl", "vortigaunt")
ix.anim.SetModelClass("models/jofoyo/hev_mark3_human.mdl", "player")
------------ЛЕГИОН СМЕРТИ--------------
ix.anim.SetModelClass("models/magma/reich/reich_hood.mdl", "citizen_male")
ix.anim.SetModelClass("models/magma/reich/officer_reich.mdl", "citizen_male")
ix.anim.SetModelClass("models/magma/reich/reich_fuhrer.mdl", "player")

---------- ОРГАНИЗАЦИИ ---------- 
ix.anim.SetModelClass("models/player/tech_titanfall2_pulsepilot_female.mdl", "citizen_female")
ix.anim.SetModelClass("models/policeleaves/police.mdl", "metrocop")
ix.anim.SetModelClass("models/player/cp/tormentor/kira_the_tormentor_by_mrblih4ik.mdl", "metrocop")
ix.anim.SetModelClass("models/player/combmedic/combine_soldier_medic.mdl", "player") -- SHORI
ix.anim.SetModelClass("models/soldier_bvd_npc.mdl", "citizen_male")
ix.anim.SetModelClass("models/player/niik/paragon.mdl", "citizen_male")
ix.anim.SetModelClass("models/humans/group03/chemsuit.mdl", "player")
ix.anim.SetModelClass("models/auditor/mwr/chr/ghillie/chr_sas_ghillie.mdl", "player")
ix.anim.SetModelClass("models/hecu_fix/male_02.mdl", "player")