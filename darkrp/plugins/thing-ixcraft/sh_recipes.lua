--══════════════════════════════════════════════════════ОРУЖИЕ═════════════════════════════════════════════════════════════════════--

local RECIPE = {}

RECIPE.name = "Циркулярная пила"
RECIPE.model = "models/weapons/tfa_nmrih/w_me_abrasivesaw.mdl"
RECIPE.category = "Оружие"
RECIPE.bCraftInventory = true
RECIPE.time = 1000 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "toolbox",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_o"] = 6,
	["plastik_o"] = 4,
	["svehazashigan"] = 2,
	["met_provoda"] = 1,
	["met_plata"] = 1,
	["pacitors"] = 1,
	["bolti"] = 1,
	["gaiki"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 30
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_nmrih_asaw"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.5
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Бензопила"
RECIPE.model = "models/weapons/tfa_nmrih/w_me_chainsaw.mdl"
RECIPE.category = "Оружие"
RECIPE.bCraftInventory = true
RECIPE.time = 1000 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "toolbox",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_o"] = 8,
	["plastik_o"] = 4,
	["svehazashigan"] = 2,
	["met_provoda"] = 1,
	["met_plata"] = 1,
	["pacitors"] = 1,
	["bolti"] = 1,
	["gaiki"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 30
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_nmrih_chainsaw"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.5
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Молоток"
RECIPE.model = "models/weapons/tfa_nmrih/w_tool_barricade.mdl"
RECIPE.category = "Оружие"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_o"] = 3,
	["rezina_o"] = 1,
	["plastik_o"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_nmrih_bcd"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Гаечный ключ"
RECIPE.model = "models/weapons/tfa_nmrih/w_me_wrench.mdl"
RECIPE.category = "Оружие"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_o"] = 6,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_nmrih_wrench"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Бейсбольная бита"
RECIPE.model = "models/weapons/tfa_nmrih/w_me_bat_metal.mdl"
RECIPE.category = "Оружие"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_o"] = 7,
	["rezina_o"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_nmrih_bat"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Труба"
RECIPE.model = "models/weapons/tfa_nmrih/w_me_pipe_lead.mdl"
RECIPE.category = "Оружие"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_o"] = 6,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_nmrih_lpipe"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Сапёрная лопата"
RECIPE.model = "models/weapons/tfa_nmrih/w_me_etool.mdl"
RECIPE.category = "Оружие"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_o"] = 5,
	["plastik_o"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 5
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_nmrih_etool"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Лопата"
RECIPE.model = "models/weapons/tfa_nmrih/w_me_spade.mdl"
RECIPE.category = "Оружие"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "matalpila",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_o"] = 5,
	["drev_o"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 5
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_nmrih_spade"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Нож"
RECIPE.model = "models/weapons/tfa_nmrih/w_me_kitknife.mdl"
RECIPE.category = "Оружие"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_o"] = 2,
	["drev_o"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 5
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_nmrih_kknife"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Топор"
RECIPE.model = "models/weapons/tfa_nmrih/w_me_hatchet.mdl"
RECIPE.category = "Оружие"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "matalpila",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_o"] = 4,
	["drev_o"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 5
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_nmrih_hatchet"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Тесак"
RECIPE.model = "models/weapons/tfa_nmrih/w_me_cleaver.mdl"
RECIPE.category = "Оружие"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_o"] = 4,
	["drev_o"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 10
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_nmrih_cleaver"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.3
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разводной Ключ"
RECIPE.model = "models/weapons/tfa_nmrih/w_me_fubar.mdl"
RECIPE.category = "Оружие"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "matalpila",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_o"] = 8,
	["plastik_o"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 10
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_nmrih_fubar"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.3
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Кувалда"
RECIPE.model = "models/weapons/tfa_nmrih/w_me_sledge.mdl"
RECIPE.category = "Оружие"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "matalpila",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["iron_o"] = 2,
	["drev_o"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 10
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_nmrih_sledge"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.3
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Монтировка"
RECIPE.model = "models/weapons/tfa_nmrih/w_me_crowbar.mdl"
RECIPE.category = "Оружие"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "matalpila",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["iron_o"] = 2,
	["metal_o"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 15
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_nmrih_crowbar"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.4
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Мачете"
RECIPE.model = "models/weapons/tfa_nmrih/w_me_machete.mdl"
RECIPE.category = "Оружие"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_o"] = 3,
	["plastik_o"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 15
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_nmrih_machete"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.4
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Кирка"
RECIPE.model = "models/weapons/tfa_nmrih/w_me_pickaxe.mdl"
RECIPE.category = "Оружие"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "matalpila",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["iron_o"] = 3,
	["rezina_o"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 15
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_nmrih_pickaxe"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.4
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Пожарный топор"
RECIPE.model = "models/weapons/tfa_nmrih/w_me_axe_fire.mdl"
RECIPE.category = "Оружие"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "matalpila",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["iron_o"] = 5,
	["rezina_o"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 15
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_nmrih_fireaxe"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.4
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Катана"
RECIPE.model = "models/weapons/tfa_l4d_mw2019/melee/w_katana.mdl"
RECIPE.category = "Оружие"
RECIPE.bCraftInventory = true
RECIPE.time = 1500 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "tfa_nmrih_bcd",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["iron_o"] = 15,
	["gold_o"] = 1,
	["tkan_w"] = 2,
	["xim_a"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 100
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_mw2019_katana"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.4
}
PLUGIN.craft.Register(RECIPE)

--══════════════════════════════════════════════════════ПИСТОЛЕТЫ═════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Туз"
RECIPE.model = "models/weapons/comrade/w_samopal.mdl"
RECIPE.category = "Пистолеты"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["derv_1"] = 1,
	["metal_r"] = 1,
	["techaabatt"] = 1,
	["wires"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_st_samopal"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--
RECIPE = {}
RECIPE.name = "Намбу Тип 14"
RECIPE.model = "models/weapons/w_nambu_type_14.mdl"
RECIPE.category = "Пистолеты"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_1"] = 1,
	["drev_o"] = 1,
	["metal_o"] = 4,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 5
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_nam_nambu_type_14_remake"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Макаров"
RECIPE.model = "models/weapons/tfa_ins2/w_pm.mdl"
RECIPE.category = "Пистолеты"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_1"] = 1,
	["plastik_o"] = 1,
	["metal_o"] = 4,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 5
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_ins2_pm"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "P99"
RECIPE.model = "models/weapons/w_ins2_pist_p99.mdl"
RECIPE.category = "Пистолеты"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_1"] = 1,
	["plastik_o"] = 2,
	["metal_o"] = 5,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 10
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_ins2_walther_p99"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.3
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Глок-19"
RECIPE.model = "models/weapons/tfa_ins2/w_glock19.mdl"
RECIPE.category = "Пистолеты"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_1"] = 1,
	["plastik_o"] = 2,
	["metal_o"] = 5,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 15
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["models/weapons/tfa_ins2/w_glock19.mdl"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.3
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--
RECIPE = {}
RECIPE.name = "USP"
RECIPE.model = "models/weapons/tfa_ins2/w_usp_match.mdl"
RECIPE.category = "Пистолеты"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_1"] = 2,
	["plastik_o"] = 2,
	["metal_o"] = 5,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 20
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_ins2_usp_match"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.3
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Беретта-M9"
RECIPE.model = "models/weapons/tfa_ins2/w_m9.mdl"
RECIPE.category = "Пистолеты"
RECIPE.bCraftInventory = true
RECIPE.time = 400 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_2"] = 2,
	["plastik_o"] = 1,
	["iron_o"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 30
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_ins2_m9"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.4
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--
RECIPE = {}
RECIPE.name = "Рот-Штейр"
RECIPE.model = "models/weapons/w_steyr_1907.mdl"
RECIPE.category = "Пистолеты"
RECIPE.bCraftInventory = true
RECIPE.time = 400 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_2"] = 1,
	["drev_o"] = 1,
	["iron_o"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 40
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_ww1_steyr1907"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.4
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Револьвер M1879"
RECIPE.model = "models/weapons/w_reichsrevolver_verdun2.mdl"
RECIPE.category = "Пистолеты"
RECIPE.bCraftInventory = true
RECIPE.time = 400 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_2"] = 1,
	["drev_o"] = 1,
	["iron_o"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 50
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_verdun_reichsrevolver"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.4
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Револьвер Магнум"
RECIPE.model = "models/weapons/tfa_ins2/w_thanez_cobra.mdl"
RECIPE.category = "Пистолеты"
RECIPE.bCraftInventory = true
RECIPE.time = 400 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_3"] = 1,
	["rezina_o"] = 1,
	["iron_o"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 60
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_ins2_thanez_cobra"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.4
}
PLUGIN.craft.Register(RECIPE)

--══════════════════════════════════════════════════════════ПИСТОЛЕТЫ═ПУЛЕМЕТЫ══════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Кустартый GZ4"
RECIPE.model = "models/weapons/w_dm_borz9.mdl"
RECIPE.category = "Пистолеты-пулемёты"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_1"] = 1,
	["drev_o"] = 1,
	["metal_o"] = 5,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_borz_9smg"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "MP-40"
RECIPE.model = "models/tfa_ins2_wpns/steyrmp40/w_mp40.mdl"
RECIPE.category = "Пистолеты-пулемёты"
RECIPE.bCraftInventory = true
RECIPE.time = 600 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_1"] = 1,
	["plastik_o"] = 2,
	["iron_o"] = 4,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 10
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_ins2_wpn_steyrmp40"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "ППШ-41"
RECIPE.model = "models/weapons/w_ppsh.mdl"
RECIPE.category = "Пистолеты-пулемёты"
RECIPE.bCraftInventory = true
RECIPE.time = 600 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_1"] = 1,
	["drev_o"] = 2,
	["iron_o"] = 4,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 15
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_nam_ppsh41"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Стерлинг"
RECIPE.model = "models/weapons/tfa_ins2/w_sterling.mdl"
RECIPE.category = "Пистолеты-пулемёты"
RECIPE.bCraftInventory = true
RECIPE.time = 600 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_2"] = 1,
	["plastik_o"] = 1,
	["iron_o"] = 5,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 20
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_ins2_sterling"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.3
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "MP5K"
RECIPE.model = "models/tfa_ins2_wpns/hkmp5kpdw/w_mp5k.mdl"
RECIPE.category = "Пистолеты-пулемёты"
RECIPE.bCraftInventory = true
RECIPE.time = 900 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_2"] = 1,
	["plastik_o"] = 2,
	["iron_o"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 30
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_ins2_wpn_hkmp5kpdw"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.3
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Спектор"
RECIPE.model = "models/weapons/tfa_ins2/w_spectre.mdl"
RECIPE.category = "Пистолеты-пулемёты"
RECIPE.bCraftInventory = true
RECIPE.time = 900 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_2"] = 2,
	["plastik_o"] = 3,
	["iron_o"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 35
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_ins2_spectre"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.4
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Крисс Вектор"
RECIPE.model = "models/weapons/tfa_ins2/w_krissv.mdl"
RECIPE.category = "Пистолеты-пулемёты"
RECIPE.bCraftInventory = true
RECIPE.time = 900 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_3"] = 1,
	["plastik_o"] = 4,
	["iron_o"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 45
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_ins2_krissv"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.4
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Вереск"
RECIPE.model = "models/weapons/w_ins2_sr2m_veresk.mdl"
RECIPE.category = "Пистолеты-пулемёты"
RECIPE.bCraftInventory = true
RECIPE.time = 1200 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_3"] = 1,
	["plastik_o"] = 3,
	["iron_o"] = 4,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 60
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_ins2_sr2m_veresk"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.5
}
PLUGIN.craft.Register(RECIPE)

--══════════════════════════════════════════════════════════════ДРОБОВИКИ═════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Выблядок"
RECIPE.model = "models/weapons/comrade/w_shotga.mdl"
RECIPE.category = "Дробовики"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "matalpila",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_r"] = 10,
	["bolti"] = 1,
	["gaiki"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_st_shotga"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Винчестер-1887"
RECIPE.model = "models/weapons/tfa_l4d2/w_1887.mdl"
RECIPE.category = "Дробовики"
RECIPE.bCraftInventory = true
RECIPE.time = 600 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_1"] = 1,
	["metal_o"] = 7,
	["drev_o"] = 2,
	["bolti"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 10
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_l4d2_1887"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Двустволка"
RECIPE.model = "models/weapons/w_doublebarrel_new.mdl"
RECIPE.category = "Дробовики"
RECIPE.bCraftInventory = true
RECIPE.time = 900 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_1"] = 2,
	["iron_o"] = 4,
	["drev_o"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 15
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_doublebarrel"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Охотничья беретта V10"
RECIPE.model = "models/weapons/tfa_nmrih/w_fa_sv10.mdl"
RECIPE.category = "Дробовики"
RECIPE.bCraftInventory = true
RECIPE.time = 1200 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_2"] = 1,
	["iron_o"] = 5,
	["drev_o"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 20
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_nmrih_sv10"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.3
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Моссберг-500"
RECIPE.model = "models/weapons/tfa_nmrih/w_fa_500a.mdl"
RECIPE.category = "Дробовики"
RECIPE.bCraftInventory = true
RECIPE.time = 1500 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_2"] = 1,
	["iron_o"] = 5,
	["drev_o"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 25
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_nmrih_500a"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.3
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Стивенс-620"
RECIPE.model = "models/weapons/w_nam_stevens620.mdl"
RECIPE.category = "Дробовики"
RECIPE.bCraftInventory = true
RECIPE.time = 1800 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_2"] = 2,
	["iron_o"] = 6,
	["drev_o"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 35
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_nam_stevens620"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.4
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "АА-12"
RECIPE.model = "models/weapons/tfa_ins2/w_aa12.mdl"
RECIPE.category = "Дробовики"
RECIPE.bCraftInventory = true
RECIPE.time = 2100 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_3"] = 1,
	["iron_o"] = 12,
	["plastik_o"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 40
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_ins2_aa12"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.4
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Ремингтон-870"
RECIPE.model = "models/weapons/tfa_nmrih/w_fa_870.mdl"
RECIPE.category = "Дробовики"
RECIPE.bCraftInventory = true
RECIPE.time = 2400 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_3"] = 1,
	["iron_o"] = 8,
	["plastik_o"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 50
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_nmrih_870"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.4
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Spas-12"
RECIPE.model = "models/weapons/tfa_ins2/w_spas12_bri.mdl"
RECIPE.category = "Дробовики"
RECIPE.bCraftInventory = true
RECIPE.time = 2700 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_3"] = 2,
	["iron_o"] = 10,
	["plastik_o"] = 3,
	["rezina_o"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 60
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_ins2_spas12"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.5
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════АВТОМАТЫ══════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Mac-38"
RECIPE.model = "models/weapons/w_ww2_mas38.mdl"
RECIPE.category = "Автоматы"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_1"] = 1,
	["iron_o"] = 1,
	["metal_o"] = 6,
	["drev_o"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_fml_lefrench_mas38"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Акм"
RECIPE.model = "models/weapons/tfa_ins2/w_akm_bw.mdl"
RECIPE.category = "Автоматы"
RECIPE.bCraftInventory = true
RECIPE.time = 600 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_1"] = 2,
	["tkan_g"] = 1,
	["skoth"] = 1,
	["metal_o"] = 6,
	["drev_o"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 10
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_ins2_akm_bw"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "AR-9"
RECIPE.model = "models/tfa_ins2_wpns/ak9/w_aks74u.mdl"
RECIPE.category = "Автоматы"
RECIPE.bCraftInventory = true
RECIPE.time = 600 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_1"] = 2,
	["zapshasti_2"] = 1,
	["iron_o"] = 4,
	["plastik_o"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 20
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_ins2_wpn_ak9"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "G36C"
RECIPE.model = "models/tfa_ins2_wpns/hkg36compact/w_g36c.mdl"
RECIPE.category = "Автоматы"
RECIPE.bCraftInventory = true
RECIPE.time = 700 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_2"] = 1,
	["iron_o"] = 6,
	["plastik_o"] = 8,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 30
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_ins2_wpn_hkg36compact"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "MP7A1"
RECIPE.model = "models/weapons/smg1/w_smg1.mdl"
RECIPE.category = "Автоматы"
RECIPE.bCraftInventory = true
RECIPE.time = 700 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_2"] = 1,
	["iron_o"] = 2,
	["plastik_o"] = 6,
	["orgsteklo"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 40
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_rtbr_smg1"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.3
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Мк-18"
RECIPE.model = "models/tfa_ins2_wpns/mk18cqbr/w_mk18.mdl"
RECIPE.category = "Автоматы"
RECIPE.bCraftInventory = true
RECIPE.time = 1000 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_2"] = 2,
	["iron_o"] = 8,
	["plastik_o"] = 5,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 50
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_ins2_wpn_mk18cqbr"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.3
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Ил-86"
RECIPE.model = "models/weapons/tfa_ins2/w_l85a2.mdl"
RECIPE.category = "Автоматы"
RECIPE.bCraftInventory = true
RECIPE.time = 1000 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_2"] = 2,
	["zapshasti_3"] = 1,
	["iron_o"] = 10,
	["plastik_o"] = 6,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 70
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_ins2_l85a2"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.4
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Ас-Вал"
RECIPE.model = "models/weapons/w-asval.mdl"
RECIPE.category = "Автоматы"
RECIPE.bCraftInventory = true
RECIPE.time = 1000 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_3"] = 1,
	["iron_o"] = 7,
	["plastik_o"] = 6,
	["rezina_o"] = 6,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 80
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_inss_asval"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.4
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "FN-SCAR"
RECIPE.model = "models/weapons/w_ins2_fn_scar_h_ssr.mdl"
RECIPE.category = "Автоматы"
RECIPE.bCraftInventory = true
RECIPE.time = 1000 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_3"] = 2,
	["iron_o"] = 12,
	["plastik_o"] = 7,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 90
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_ins2_scar_h_ssr"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.5
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "OICW-27"
RECIPE.model = "models/weapons/oicw/w_oicw.mdl"
RECIPE.category = "Вооружение"
RECIPE.bCraftInventory = true
RECIPE.time = 1200 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "bio_key",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["smola"] = 20,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_rtbr_oicw"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.0
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "OICW-29"
RECIPE.model = "models/weapons/schwarzkruppzo/w_oicw.mdl"
RECIPE.category = "Вооружение"
RECIPE.bCraftInventory = true
RECIPE.time = 1200 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "bio_key",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["smola"] = 30,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_hl2_oicw"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.0
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "ИМП-2"
RECIPE.model = "models/weapons/tfa_misc/w_combine_smg.mdl"
RECIPE.category = "Вооружение"
RECIPE.bCraftInventory = true
RECIPE.time = 900 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "bio_key",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["smola"] = 15
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_misc_smg2"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.0
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════ПУЛЕМЕТЫ════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Кастрат"
RECIPE.model = "models/weapons/ww1pack/w_smg0818.mdl"
RECIPE.category = "Пулеметы"
RECIPE.bCraftInventory = true
RECIPE.time = 800 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_1"] = 1,
	["iron_o"] = 4,
	["plastik_o"] = 9,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 10
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_ww1_smg0818"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Ручной пулемет Тип-11"
RECIPE.model = "models/weapons/w_ww2_type11.mdl"
RECIPE.category = "Пулеметы"
RECIPE.bCraftInventory = true
RECIPE.time = 1000 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_1"] = 1,
	["drev_o"] = 1,
	["metal_o"] = 4,
	["iron_o"] = 7,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 20
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_ww2_type11"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Мадсен"
RECIPE.model = "models/weapons/w_verdun_madsen.mdl"
RECIPE.category = "Пулеметы"
RECIPE.bCraftInventory = true
RECIPE.time = 1000 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_2"] = 1,
	["drev_o"] = 2,
	["metal_o"] = 6,
	["iron_o"] = 9,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 40
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_verdun_madsen"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.3
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Ручной пулемет Брен"
RECIPE.model = "models/weapons/w_mach_brenmk3.mdl"
RECIPE.category = "Пулеметы"
RECIPE.bCraftInventory = true
RECIPE.time = 1000 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_2"] = 2,
	["drev_o"] = 2,
	["metal_o"] = 5,
	["iron_o"] = 8,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 50
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["blast_tfa_brenmk3"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.4
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Стоунер LMG-A1"
RECIPE.model = "models/tfa_ins2_wpns/kacstoner/w_m249.mdl"
RECIPE.category = "Пулеметы"
RECIPE.bCraftInventory = true
RECIPE.time = 1000 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_3"] = 2,
	["iron_o"] = 10,
	["plastik_o"] = 7,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 70
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_ins2_wpn_kacstoner"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.5
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "GR-9"
RECIPE.model = "models/weapons/hmg/w_gr9.mdl"
RECIPE.category = "Вооружение"
RECIPE.bCraftInventory = true
RECIPE.time = 1000 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "bio_key",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["smola"] = 40
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_rtbr_hmg"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.0
}
PLUGIN.craft.Register(RECIPE)

--══════════════════════════════════════════════════════ВИНТОВКИ═════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Ругер 10/22"
RECIPE.model = "models/weapons/tfa_nmrih/w_fa_ruger1022_25mag.mdl"
RECIPE.category = "Винтовки"
RECIPE.bCraftInventory = true
RECIPE.time = 600 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_1"] = 1,
	["rezina_o"] = 3,
	["iron_o"] = 4,
	["plastik_o"] = 12,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 15
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_nmrih_rug1022_25"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Винчестер-1892"
RECIPE.model = "models/weapons/tfa_nmrih/w_fa_win1892.mdl"
RECIPE.category = "Винтовки"
RECIPE.bCraftInventory = true
RECIPE.time = 900 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_1"] = 2,
	["drev_o"] = 2,
	["iron_o"] = 9,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 20
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_nmrih_1892"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Спрингфилд 1873"
RECIPE.model = "models/weapons/w_preww1_trapdoor1873.mdl"
RECIPE.category = "Винтовки"
RECIPE.bCraftInventory = true
RECIPE.time = 1000 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_1"] = 1,
	["kosha_o"] = 2,
	["drev_o"] = 4,
	["iron_o"] = 7,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 30
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_preww1_trapdoor1873"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Винтовка Гра-1874"
RECIPE.model = "models/weapons/w_gras1874.mdl"
RECIPE.category = "Винтовки"
RECIPE.bCraftInventory = true
RECIPE.time = 1000 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_2"] = 1,
	["metal_o"] = 3,
	["drev_o"] = 7,
	["iron_o"] = 10,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 40
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_ww1_gras1874"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Винтовка Мосина"
RECIPE.model = "models/weapons/w_ins2_mosin_nagant.mdl"
RECIPE.category = "Винтовки"
RECIPE.bCraftInventory = true
RECIPE.time = 1000 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_2"] = 1,
	["metal_o"] = 2,
	["drev_o"] = 9,
	["iron_o"] = 6,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 50
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_ins2_wpn_mosinnagant"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.3
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Сако-85"
RECIPE.model = "models/weapons/tfa_nmrih/w_fa_sako85.mdl"
RECIPE.category = "Винтовки"
RECIPE.bCraftInventory = true
RECIPE.time = 1000 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_2"] = 2,
	["metal_o"] = 2,
	["drev_o"] = 7,
	["iron_o"] = 5,
	["plastik_o"] = 3,
	["orgsteklo"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 60
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_nmrih_sako"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.3
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "AWM"
RECIPE.model = "models/weapons/w_ins2_warface_awm.mdl"
RECIPE.category = "Винтовки"
RECIPE.bCraftInventory = true
RECIPE.time = 1000 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_3"] = 1,
	["metal_o"] = 6,
	["iron_o"] = 4,
	["plastik_o"] = 8,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 75
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_ins2_warface_awm"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.4
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Беретта M98B"
RECIPE.model = "models/weapons/w_ins2_warface_barret_m98b.mdl"
RECIPE.category = "Винтовки"
RECIPE.bCraftInventory = true
RECIPE.time = 1000 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_3"] = 2,
	["metal_o"] = 7,
	["iron_o"] = 12,
	["plastik_o"] = 8,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 90
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_ins2_barrett_m98_bravo"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.5
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "LAR"
RECIPE.model = "models/weapons/sniper/w_sniper.mdl"
RECIPE.category = "Вооружение"
RECIPE.bCraftInventory = true
RECIPE.time = 1000 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "bio_key",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["smola"] = 45
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_rtbr_sniperrifle"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.0
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════ОСОБОЕ═════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Гвоздобой"
RECIPE.model = "models/weapons/nail_gun/w_smg1.mdl"
RECIPE.category = "Особое"
RECIPE.bCraftInventory = true
RECIPE.time = 900 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_1"] = 1,
	["metal_o"] = 6,
	["wires"] = 1,
	["pressure_gauge"] = 1,
	["dichlorvos"] = 1,
	["plastik_o"] = 10,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 10
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_bocw_nailgun"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Боевая ракетница"
RECIPE.model = "models/weapons/flaregun/w_flaregun.mdl"
RECIPE.category = "Особое"
RECIPE.bCraftInventory = true
RECIPE.time = 900 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_2"] = 1,
	["plastik_o"] = 4,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 20
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["flaregun"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Дрын"
RECIPE.model = "models/weapons/crossbow/w_crossbow.mdl"
RECIPE.category = "Особое"
RECIPE.bCraftInventory = true
RECIPE.time = 1500 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["iron_o"] = 5,
	["battery"] = 1,
	["mgserd"] = 2,
	["pressure_gauge"] = 1,
	["met_provoda"] = 1,
	["pressure_sensor"] = 1,
	["thermalmodule"] = 1,
	["pacitors"] = 2,
	["gaiki"] = 1,
	["bolti"] = 1,
	["dichlorvos"] = 1,
	["plast_isalenta"] = 1,
	["svehazashigan"] = 1,
	["xim_a"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 40
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_rtbr_crossbow"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.3
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Дрын усовершенствованного прототипа"
RECIPE.model = "models/weapons/steambow/w_crossbow.mdl"
RECIPE.category = "Особое"
RECIPE.bCraftInventory = true
RECIPE.time = 1500 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["iron_o"] = 5,
	["battery"] = 1,
	["mgserd"] = 2,
	["pressure_gauge"] = 1,
	["met_provoda"] = 1,
	["pressure_sensor"] = 1,
	["thermalmodule"] = 1,
	["pacitors"] = 2,
	["gaiki"] = 1,
	["bolti"] = 1,
	["dichlorvos"] = 1,
	["plast_isalenta"] = 1,
	["svehazashigan"] = 1,
	["xim_a"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 80
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["drinkplus"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.4
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Тау пушка"
RECIPE.model = "models/weapons/gauss/w_gauss.mdl"
RECIPE.category = "Особое"
RECIPE.bCraftInventory = true
RECIPE.time = 5000 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["pacitors"] = 1,
	["wires"] = 1,
	["plast_isalenta"] = 1,
	["battery"] = 1,
	["gold_o"] = 1,
	["med_o"] = 3,
	["iron_o"] = 7,
	["xim_a"] = 4,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 80
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["gauss"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.7
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Гранатомет"
RECIPE.model = "models/weapons/w_panzerfaust3_sandstorm.mdl"
RECIPE.category = "Особое"
RECIPE.bCraftInventory = true
RECIPE.time = 2000 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_3"] = 5,
	["iron_o"] = 8,
	["plastik_o"] = 1,
	["rezina_o"] = 1,
	["orgsteklo"] = 1,
	["xim_a"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 100
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_ins2_panzerfaust3"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.7
}
PLUGIN.craft.Register(RECIPE)

--══════════════════════════════════════════════════════════ОРУЖИЕ═РАЗБОР══════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Рабор молотка"
RECIPE.model = "models/weapons/tfa_nmrih/w_tool_barricade.mdl"
RECIPE.category = "Разборка оружия"
RECIPE.bCraftInventory = true
RECIPE.time = 50 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tfa_nmrih_bcd"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_r"] = 2,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор гаечного ключа"
RECIPE.model = "models/weapons/tfa_nmrih/w_me_wrench.mdl"
RECIPE.category = "Разборка оружия"
RECIPE.bCraftInventory = true
RECIPE.time = 70 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tfa_nmrih_wrench"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_r"] = 3,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор бейсбольной биты"
RECIPE.model = "models/weapons/tfa_nmrih/w_me_bat_metal.mdl"
RECIPE.category = "Разборка оружия"
RECIPE.bCraftInventory = true
RECIPE.time = 80 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tfa_nmrih_bat"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_r"] = 4,
	["rezina_o"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор трубы"
RECIPE.model = "models/weapons/tfa_nmrih/w_me_pipe_lead.mdl"
RECIPE.category = "Разборка оружия"
RECIPE.bCraftInventory = true
RECIPE.time = 80 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tfa_nmrih_lpipe"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_r"] = 3,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор сапёрной лопаты"
RECIPE.model = "models/weapons/tfa_nmrih/w_me_etool.mdl"
RECIPE.category = "Разборка оружия"
RECIPE.bCraftInventory = true
RECIPE.time = 90 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tfa_nmrih_etool"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_r"] = 3,
	["plastik_o"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор лопаты"
RECIPE.model = "models/weapons/tfa_nmrih/w_me_spade.mdl"
RECIPE.category = "Разборка оружия"
RECIPE.bCraftInventory = true
RECIPE.time = 90 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tfa_nmrih_spade"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_r"] = 3,
	["derv_1"] = 2,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор ножа"
RECIPE.model = "models/weapons/tfa_nmrih/w_me_kitknife.mdl"
RECIPE.category = "Разборка оружия"
RECIPE.bCraftInventory = true
RECIPE.time = 70 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tfa_nmrih_kknife"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_r"] = 1,
	["derv_1"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор топора"
RECIPE.model = "models/weapons/tfa_nmrih/w_me_hatchet.mdl"
RECIPE.category = "Разборка оружия"
RECIPE.bCraftInventory = true
RECIPE.time = 80 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tfa_nmrih_hatchet"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_r"] = 3,
	["derv_1"] = 2,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор тесака"
RECIPE.model = "models/weapons/tfa_nmrih/w_me_cleaver.mdl"
RECIPE.category = "Разборка оружия"
RECIPE.bCraftInventory = true
RECIPE.time = 70 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tfa_nmrih_cleaver"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_r"] = 3,
	["derv_1"] = 2,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор разводного ключа"
RECIPE.model = "models/weapons/tfa_nmrih/w_me_fubar.mdl"
RECIPE.category = "Разборка оружия"
RECIPE.bCraftInventory = true
RECIPE.time = 100 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tfa_nmrih_fubar"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_r"] = 4,
	["plastik_o"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор кувалды"
RECIPE.model = "models/weapons/tfa_nmrih/w_me_sledge.mdl"
RECIPE.category = "Разборка оружия"
RECIPE.bCraftInventory = true
RECIPE.time = 100 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tfa_nmrih_sledge"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_o"] = 3,
	["derv_1"] = 2,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор монтировки"
RECIPE.model = "models/weapons/tfa_nmrih/w_me_crowbar.mdl"
RECIPE.category = "Разборка оружия"
RECIPE.bCraftInventory = true
RECIPE.time = 100 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tfa_nmrih_crowbar"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_o"] = 2,
	["metal_r"] = 3,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор мачете"
RECIPE.model = "models/weapons/tfa_nmrih/w_me_machete.mdl"
RECIPE.category = "Разборка оружия"
RECIPE.bCraftInventory = true
RECIPE.time = 80 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tfa_nmrih_machete"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_r"] = 2,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор кирки"
RECIPE.model = "models/weapons/tfa_nmrih/w_me_pickaxe.mdl"
RECIPE.category = "Разборка оружия"
RECIPE.bCraftInventory = true
RECIPE.time = 100 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tfa_nmrih_pickaxe"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["rezina_o"] = 1,
	["metal_o"] = 5,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.3
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор пожарного топора"
RECIPE.model = "models/weapons/tfa_nmrih/w_me_axe_fire.mdl"
RECIPE.category = "Разборка оружия"
RECIPE.bCraftInventory = true
RECIPE.time = 100 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tfa_nmrih_fireaxe"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["rezina_o"] = 1,
	["metal_o"] = 4,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.3
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор катаны"
RECIPE.model = "models/weapons/tfa_l4d_mw2019/melee/w_katana.mdl"
RECIPE.category = "Разборка оружия"
RECIPE.bCraftInventory = true
RECIPE.time = 100 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tfa_mw2019_katana"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["nit_1"] = 1,
	["metal_o"] = 16,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.3
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

--═══════════════════════════════════════════════════БРОНИЖИЛЕТЫ═СОПРОТИВЛЕНИЯ═════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Зеленый жилетка"
RECIPE.model = "models/eft_props/gear/chestrigs/cr_vestwild.mdl"
RECIPE.category = "Бронежилеты"
RECIPE.bCraftInventory = true
RECIPE.time = 500 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tkan_g"] = 6,
	["nit_1"] = 2,
	["metal_r"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["citizen_armor"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Чугунная броня"
RECIPE.model = "models/willardnetworks/skills/explosive_material.mdl"
RECIPE.category = "Бронежилеты"
RECIPE.bCraftInventory = true
RECIPE.time = 200 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["fryingpan"] = 5,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["cast_iron_armor"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Кустарный бронированный жилет"
RECIPE.model = "models/eft_props/gear/chestrigs/cr_ctacticall.mdl"
RECIPE.category = "Бронежилеты"
RECIPE.bCraftInventory = true
RECIPE.time = 600 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["skin1"] = 5,
	["nit_1"] = 3,
	["metal_r"] = 4,
	["skoth"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 10
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["rebel_armor_1"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Кустарный бронежилет"
RECIPE.model = "models/eft_props/gear/armor/cr/cr_tagilla.mdl"
RECIPE.category = "Бронежилеты"
RECIPE.bCraftInventory = true
RECIPE.time = 700 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tkan_o"] = 5,
	["nit_1"] = 4,
	["metal_o"] = 4,
	["iron_o"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 20
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["rebel_armor_2"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Кустарный полицейский бронежилет"
RECIPE.model = "models/eft_props/gear/armor/ar_kirasa_black.mdl"
RECIPE.category = "Бронежилеты"
RECIPE.bCraftInventory = true
RECIPE.time = 800 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["kosha_o"] = 4,
	["nit_2"] = 4,
	["tkan_o"] = 4,
	["iron_o"] = 4,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 30
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["rebel_armor_3"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Старый советский бронежилет"
RECIPE.model = "models/eft_props/gear/armor/cr/cr_6b3.mdl"
RECIPE.category = "Бронежилеты"
RECIPE.bCraftInventory = true
RECIPE.time = 900 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["skin4"] = 5,
	["nit_3"] = 3,
	["tkan_w"] = 4,
	["iron_o"] = 4,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 40
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["rebel_armor_4"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.3
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Тяжелый бронежилет"
RECIPE.model = "models/eft_props/gear/armor/ar_korundvm.mdl"
RECIPE.category = "Бронежилеты"
RECIPE.bCraftInventory = true
RECIPE.time = 1000 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["skin2"] = 6,
	["skin5"] = 3,
	["nit_3"] = 4,
	["tkan_w"] = 4,
	["iron_o"] = 6,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 50
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["rebel_armor_5"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.4
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Кустарный бронежилет СЧОП"
RECIPE.model = "models/nemez/combine_soldiers/combine_soldier_prop_vest.mdl"
RECIPE.category = "Бронежилеты"
RECIPE.bCraftInventory = true
RECIPE.time = 1200 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["skin3"] = 6,
	["skin4"] = 4,
	["nit_3"] = 6,
	["tkan_w"] = 4,
	["iron_o"] = 8,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 60
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["rebel_armor_6"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.5
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Защитный костюм H.E.V"
RECIPE.model = "models/jofoyo/hev_mark3_body.mdl"
RECIPE.category = "Бронежилеты"
RECIPE.bCraftInventory = true
RECIPE.time = 2000 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["gold_o"] = 10,
	["iron_o"] = 10,
	["med_o"] = 10,
	["xim_a"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 70
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["rebel_sup_armor"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.7
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════БРОНИЖИЛЕТЫ═ГО═════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Легкий патрульный бронежилет ГО 〔Фокстрот〕"
RECIPE.model = "models/lrh/items/cp_lca_vest.mdl"
RECIPE.category = "Бронежилеты ГО"
RECIPE.bCraftInventory = true
RECIPE.time = 200 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "bio_key",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["smola"] = 5,
	["med_o"] = 5,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["cp_armor_1"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.0
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Патрульный бронежилет ГО 〔Сегмент〕"
RECIPE.model = "models/lrh/items/cp_lca_vest.mdl"
RECIPE.category = "Бронежилеты ГО"
RECIPE.bCraftInventory = true
RECIPE.time = 400 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "bio_key",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["smola"] = 10,
	["med_o"] = 5,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["cp_armor_2"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.0
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Специальный бронежилет ГО 〔Ордер〕"
RECIPE.model = "models/lrh/items/cp_lca_vest.mdl"
RECIPE.category = "Бронежилеты ГО"
RECIPE.bCraftInventory = true
RECIPE.time = 600 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "bio_key",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["smola"] = 15,
	["iron_o"] = 10,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["cp_armor_3"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.0
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Специальный тактический бронежилет ГО 〔Браво〕"
RECIPE.model = "models/lrh/items/cp_lca_vest.mdl"
RECIPE.category = "Бронежилеты ГО"
RECIPE.bCraftInventory = true
RECIPE.time = 800 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "bio_key",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["smola"] = 20,
	["iron_o"] = 5,
	["gold_o"] = 5,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["cp_armor_4"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.0
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Силовая броня ГО 〔Авангард〕"
RECIPE.model = "models/lrh/items/cp_lca_vest.mdl"
RECIPE.category = "Бронежилеты ГО"
RECIPE.bCraftInventory = true
RECIPE.time = 1000 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "bio_key",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["smola"] = 25,
	["iron_o"] = 5,
	["xim_b"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["cp_armor_5"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.0
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Снаряжение SHADOW-OWS"
RECIPE.model = "models/nemez/combine_soldiers/combine_soldier_prop_vest_beta.mdl"
RECIPE.category = "Бронежилеты СЧОП"
RECIPE.bCraftInventory = true
RECIPE.time = 600 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "bio_key",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["smola"] = 10,
	["med_o"] = 10,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ota_shadow_ows"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.0
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Снаряжение SHADOW-EOW"
RECIPE.model = "models/nemez/combine_soldiers/combine_soldier_prop_vest_beta.mdl"
RECIPE.category = "Бронежилеты СЧОП"
RECIPE.bCraftInventory = true
RECIPE.time = 600 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "bio_key",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["smola"] = 15,
	["med_o"] = 15,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ota_shadow_eow"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.0
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Снаряжение SHADOW-OWC"
RECIPE.model = "models/nemez/combine_soldiers/combine_soldier_prop_vest_beta.mdl"
RECIPE.category = "Бронежилеты СЧОП"
RECIPE.bCraftInventory = true
RECIPE.time = 600 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "bio_key",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["smola"] = 15,
	["med_o"] = 15,
	["rezina_o"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ota_shadow_owc"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.0
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Снаряжение STORM-OWS"
RECIPE.model = "models/nemez/combine_soldiers/combine_soldier_prop_vest_urban.mdl"
RECIPE.category = "Бронежилеты СЧОП"
RECIPE.bCraftInventory = true
RECIPE.time = 900 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "bio_key",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["smola"] = 5,
	["iron_o"] = 15,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ota_storm_ows"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.0
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Снаряжение STORM-EOW"
RECIPE.model = "models/nemez/combine_soldiers/combine_soldier_prop_vest_urban.mdl"
RECIPE.category = "Бронежилеты СЧОП"
RECIPE.bCraftInventory = true
RECIPE.time = 900 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "bio_key",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["smola"] = 10,
	["iron_o"] = 20,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ota_storm_eow"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.0
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Снаряжение STORM-OWC"
RECIPE.model = "models/nemez/combine_soldiers/combine_soldier_prop_vest_urban.mdl"
RECIPE.category = "Бронежилеты СЧОП"
RECIPE.bCraftInventory = true
RECIPE.time = 900 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "bio_key",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["smola"] = 10,
	["iron_o"] = 25,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ota_storm_owc"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.0
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Модифицированный Комплект KING-OWK"
RECIPE.model = "models/nemez/combine_soldiers/combine_soldier_prop_vest_elite.mdl"
RECIPE.category = "Бронежилеты СЧОП"
RECIPE.bCraftInventory = true
RECIPE.time = 700 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "bio_key",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["smola"] = 20,
	["gold_o"] = 15,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ota_king_owk"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.0
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Модифицированный Комплект KING-SWC"
RECIPE.model = "models/nemez/combine_soldiers/combine_soldier_prop_vest_elite.mdl"
RECIPE.category = "Бронежилеты СЧОП"
RECIPE.bCraftInventory = true
RECIPE.time = 700 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "bio_key",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["smola"] = 20,
	["gold_o"] = 15,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ota_king_swc"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.0
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Снаряжение NOVA-OWS"
RECIPE.model = "models/nemez/combine_soldiers/combine_soldier_prop_vest.mdl"
RECIPE.category = "Бронежилеты СЧОП"
RECIPE.bCraftInventory = true
RECIPE.time = 900 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "bio_key",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["smola"] = 10,
	["iron_o"] = 10,
	["rezina_o"] = 10,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ota_nova_ows"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.0
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Снаряжение NOVA-OWС"
RECIPE.model = "models/nemez/combine_soldiers/combine_soldier_prop_vest.mdl"
RECIPE.category = "Бронежилеты СЧОП"
RECIPE.bCraftInventory = true
RECIPE.time = 900 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "bio_key",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["smola"] = 12,
	["iron_o"] = 12,
	["rezina_o"] = 11,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ota_nova_owc"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.0
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Модифицированный Комплект HIGHTMARES-CGS"
RECIPE.model = "models/nemez/combine_soldiers/combine_soldier_prop_vest.mdl"
RECIPE.category = "Бронежилеты СЧОП"
RECIPE.bCraftInventory = true
RECIPE.time = 1000 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "bio_key",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["smola"] = 30,
	["gold_o"] = 6,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ota_nightmares_cgs"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.0
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Снаряжение SPECTOR-INR"
RECIPE.model = "models/nemez/combine_soldiers/combine_soldier_prop_vest_urban.mdl"
RECIPE.category = "Бронежилеты СЧОП"
RECIPE.bCraftInventory = true
RECIPE.time = 700 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "bio_key",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["smola"] = 15,
	["rezina_o"] = 15,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ota_spector_inr"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.0
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Снаряжение SPECTOR-SOW"
RECIPE.model = "models/nemez/combine_soldiers/combine_soldier_prop_vest_urban.mdl"
RECIPE.category = "Бронежилеты СЧОП"
RECIPE.bCraftInventory = true
RECIPE.time = 700 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "bio_key",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["smola"] = 10,
	["rezina_o"] = 10,
	["xim_c"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ota_spector_sow"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.0
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Снаряжение SPECTOR-HSU"
RECIPE.model = "models/nemez/combine_soldiers/combine_soldier_prop_vest_elite.mdl"
RECIPE.category = "Бронежилеты СЧОП"
RECIPE.bCraftInventory = true
RECIPE.time = 1200 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "bio_key",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["smola"] = 15,
	["iron_o"] = 15,
	["xim_a"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ota_spector_hsu"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.0
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Снаряжение [Бремя тени]"
RECIPE.model = "models/willardnetworks/update_items/jacket01_item.mdl"
RECIPE.category = "[Униформа] Теневого рая"
RECIPE.bCraftInventory = true
RECIPE.time = 700 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "drawing_1",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["rezina_o"] = 6,
	["kosha_o"] = 6,
	["iron_o"] = 6,
	["skin2"] = 4,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 45
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["org_shadow_paradise"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Снаряжение [Ордена розы]"
RECIPE.model = "models/willardnetworks/clothingitems_conscripts/torso_vest_2.mdl"
RECIPE.category = "[Униформа] Ордена розы"
RECIPE.bCraftInventory = true
RECIPE.time = 600 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "drawing_2",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_o"] = 6,
	["rezina_o"] = 3,
	["kosha_o"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 15
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["org_order_flaming_rose"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Снаряжение [Бармена]"
RECIPE.model = "models/willardnetworks/update_items/peacoat_item.mdl"
RECIPE.category = "[Униформа] Преверженцев"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "drawing_3",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_r"] = 3,
	["rezina_o"] = 2,
	["skin2"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["org_bartender"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Снаряжение [Химика]"
RECIPE.model = "models/willardnetworks/update_items/cajacket1_item.mdl"
RECIPE.category = "[Униформа] Преверженцев"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "drawing_3",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_r"] = 3,
	["rezina_o"] = 2,
	["xim_d"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["org_chemist"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Снаряжение [Солдата]"
RECIPE.model = "models/willardnetworks/clothingitems_conscripts/torso_vest_1.mdl"
RECIPE.category = "[Униформа] Преверженцев"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "drawing_3",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_r"] = 3,
	["kosha_o"] = 2,
	["nit_1"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["org_soldier"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Модифицированный комплект OMU"
RECIPE.model = "models/nemez/combine_soldiers/combine_soldier_prop_vest_elite.mdl"
RECIPE.category = "[Униформа] Shori"
RECIPE.bCraftInventory = true
RECIPE.time = 700 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "drawing_4",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["smola"] = 10,
	["iron_o"] = 6,
	["xim_c"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["org_shori_fm"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.0
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Модифицированный комплект AMU[MPM]"
RECIPE.model = "models/nemez/combine_soldiers/combine_soldier_prop_vest_elite.mdl"
RECIPE.category = "[Униформа] Shori"
RECIPE.bCraftInventory = true
RECIPE.time = 700 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "drawing_4",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["smola"] = 10,
	["iron_o"] = 6,
	["xim_c"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["org_shori_ml"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.0
}
PLUGIN.craft.Register(RECIPE)

--══════════════════════════════════════════════════════ОДЕЖДА══════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Маленькая сумка"
RECIPE.model = "models/willardnetworks/clothingitems/satchel.mdl"
RECIPE.category = "Снаряжение"
RECIPE.bCraftInventory = true
RECIPE.time = 150 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["kosha_o"] = 2,
	["tkan_o"] = 2,
	["nit_2"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 20
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["littlebag"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Большая сумка"
RECIPE.model = "models/willardnetworks/clothingitems/backpack.mdl"
RECIPE.category = "Снаряжение"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["kosha_o"] = 2,
	["tkan_w"] = 2,
	["nit_3"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 40
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["bigbag"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Безспальчиковые кожанные перчатки"
RECIPE.model = "models/willardnetworks/clothingitems/hands_glove_fingerless.mdl"
RECIPE.category = "[Одежда] Перчатки"
RECIPE.bCraftInventory = true
RECIPE.time = 100 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["kosha_o"] = 1,
	["nit_1"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_hands1"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Кожанные перчатки"
RECIPE.model = "models/willardnetworks/clothingitems/hands_glove.mdl"
RECIPE.category = "[Одежда] Перчатки"
RECIPE.bCraftInventory = true
RECIPE.time = 100 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["kosha_o"] = 1,
	["nit_1"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_hands3"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Зеленые резиновые перчатки"
RECIPE.model = "models/willardnetworks/clothingitems/gloves_medical.mdl"
RECIPE.category = "[Одежда] Перчатки"
RECIPE.bCraftInventory = true
RECIPE.time = 100 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["rezina_o"] = 1,
	["nit_2"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 5
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_hands4"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Тряпичная повязка на голову"
RECIPE.model = "models/willardnetworks/clothingitems/head_facewrap.mdl"
RECIPE.category = "[Одежда] Головной убор"
RECIPE.bCraftInventory = true
RECIPE.time = 50 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tkan_g"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_headgear18"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Тряпичная балаклава"
RECIPE.model = "models/willardnetworks/clothingitems/head_facewrap.mdl"
RECIPE.category = "[Одежда] Головной убор"
RECIPE.bCraftInventory = true
RECIPE.time = 70 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tkan_g"] = 4,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_headgear17"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Серая шапка"
RECIPE.model = "models/willardnetworks/clothingitems/head_beanie_update.mdl"
RECIPE.category = "[Одежда] Головной убор"
RECIPE.bCraftInventory = true
RECIPE.time = 130 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tkan_g"] = 2,
	["nit_1"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 5
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_headgear1"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Зеленая шапка"
RECIPE.model = "models/willardnetworks/clothingitems/head_beanie_green.mdl"
RECIPE.category = "[Одежда] Головной убор"
RECIPE.bCraftInventory = true
RECIPE.time = 130 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tkan_g"] = 2,
	["nit_1"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 5
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_headgear2"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Черная шапка"
RECIPE.model = "models/willardnetworks/clothingitems/head_beanie_update.mdl"
RECIPE.category = "[Одежда] Головной убор"
RECIPE.bCraftInventory = true
RECIPE.time = 130 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tkan_g"] = 2,
	["nit_1"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 5
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_headgear3"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Синяя шапка"
RECIPE.model = "models/willardnetworks/clothingitems/head_beanie_blue.mdl"
RECIPE.category = "[Одежда] Головной убор"
RECIPE.bCraftInventory = true
RECIPE.time = 130 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tkan_g"] = 2,
	["nit_1"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 5
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_headgear4"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Синяя кепка"
RECIPE.model = "models/willardnetworks/clothingitems/head_hat.mdl"
RECIPE.category = "[Одежда] Головной убор"
RECIPE.bCraftInventory = true
RECIPE.time = 180 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tkan_o"] = 2,
	["plastik_o"] = 1,
	["nit_2"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 15
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_headgear7"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Серая кепка"
RECIPE.model = "models/willardnetworks/clothingitems/head_confederatehat.mdl"
RECIPE.category = "[Одежда] Головной убор"
RECIPE.bCraftInventory = true
RECIPE.time = 180 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tkan_o"] = 2,
	["plastik_o"] = 1,
	["nit_2"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 15
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_headgear5"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Рыбацкая шляпа"
RECIPE.model = "models/willardnetworks/clothingitems/head_boonie.mdl"
RECIPE.category = "[Одежда] Головной убор"
RECIPE.bCraftInventory = true
RECIPE.time = 160 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tkan_o"] = 4,
	["nit_2"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 15
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_headgear6"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Казырка"
RECIPE.model = "models/willardnetworks/clothingitems/head_hat2.mdl"
RECIPE.category = "[Одежда] Головной убор"
RECIPE.bCraftInventory = true
RECIPE.time = 200 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tkan_o"] = 4,
	["nit_2"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 20
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_headgear8"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Винтажная замшевая кепка"
RECIPE.model = "models/eft_props/gear/headwear/head_leather_cap.mdl"
RECIPE.category = "[Одежда] Головной убор"
RECIPE.bCraftInventory = true
RECIPE.time = 200 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tkan_o"] = 3,
	["plastik_o"] = 1,
	["nit_2"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 20
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_headgear11"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Кепка-восьмиклинка"
RECIPE.model = "models/eft_props/gear/headwear/head_leather_cap.mdl"
RECIPE.category = "[Одежда] Головной убор"
RECIPE.bCraftInventory = true
RECIPE.time = 200 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tkan_w"] = 3,
	["plastik_o"] = 1,
	["nit_2"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 20
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_headgear14"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Шапка ушанка"
RECIPE.model = "models/eft_props/gear/headwear/head_ushanka.mdl"
RECIPE.category = "[Одежда] Головной убор"
RECIPE.bCraftInventory = true
RECIPE.time = 200 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tkan_w"] = 6,
	["nit_3"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 25
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_headgear10"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Черный берет"
RECIPE.model = "models/eft_props/gear/headwear/head_beret_blk.mdl"
RECIPE.category = "[Одежда] Головной убор"
RECIPE.bCraftInventory = true
RECIPE.time = 230 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["skin2"] = 3,
	["nit_3"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 30
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_headgear19"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.3
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Белая строительная каска"
RECIPE.model = "models/willardnetworks/update_items/workercap_item.mdl"
RECIPE.category = "[Одежда] Головной убор"
RECIPE.bCraftInventory = true
RECIPE.time = 250 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["plastik_o"] = 5,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 30
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_headgear9"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.3
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Шлем танкиста"
RECIPE.model = "models/eft_props/gear/helmets/helmet_tsh_4m2.mdl"
RECIPE.category = "[Одежда] Головной убор"
RECIPE.bCraftInventory = true
RECIPE.time = 270 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["kosha_o"] = 2,
	["rezina_o"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 35
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_headgear16"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.3
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Советская каска"
RECIPE.model = "models/eft_props/gear/helmets/helmet_s_sh_68.mdl"
RECIPE.category = "[Одежда] Головной убор"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["uniform_citizen_headgear3"] = 2,
	["iron_o"] = 2,
	["kosha_o"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 40
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_headgear12"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.4
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Шлем спецназа"
RECIPE.model = "models/eft_props/gear/helmets/helmet_k1c.mdl"
RECIPE.category = "[Одежда] Головной убор"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["plastik_o"] = 5,
	["iron_o"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 45
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_headgear15"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.4
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Бронешлем «Алтын»"
RECIPE.model = "models/eft_props/gear/helmets/helmet_maska_1sh_killa.mdl"
RECIPE.category = "[Одежда] Головной убор"
RECIPE.bCraftInventory = true
RECIPE.time = 350 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["plastik_o"] = 6,
	["iron_o"] = 4,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 50
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_headgear13"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.4
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Однаразовая медицинская маска"
RECIPE.model = "models/willardnetworks/update_items/medicmask_item.mdl"
RECIPE.category = "[Одежда] Маски"
RECIPE.bCraftInventory = true
RECIPE.time = 100 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tkan_o"] = 1,
	["nit_2"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 10
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_headstrap_1"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Черная бандана"
RECIPE.model = "models/eft_props/gear/facecover/facecover_mask.mdl"
RECIPE.category = "[Одежда] Маски"
RECIPE.bCraftInventory = true
RECIPE.time = 100 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tkan_g"] = 2,
	["nit_1"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 10
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_headstrap_2"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Балаклава"
RECIPE.model = "models/eft_props/gear/facecover/facecover_scavbalaclava.mdl"
RECIPE.category = "[Одежда] Маски"
RECIPE.bCraftInventory = true
RECIPE.time = 150 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tkan_o"] = 3,
	["nit_2"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 15
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_headstrap_6"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Голова хоккейного маскота"
RECIPE.model = "models/eft_props/gear/facecover/facecover_hockey_02.mdl"
RECIPE.category = "[Одежда] Маски"
RECIPE.bCraftInventory = true
RECIPE.time = 180 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["plastik_o"] = 5,
	["tkan_o"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 20
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_headstrap_4"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Маска чумного доктора"
RECIPE.model = "models/eft_props/gear/facecover/facecover_pestily.mdl"
RECIPE.category = "[Одежда] Маски"
RECIPE.bCraftInventory = true
RECIPE.time = 200 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["kosha_o"] = 4,
	["orgsteklo"] = 2,
	["nit_3"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 25
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_headstrap_5"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Самодельная балаклава с черепом"
RECIPE.model = "models/eft_props/gear/facecover/facecover_boss_black_knight.mdl"
RECIPE.category = "[Одежда] Маски"
RECIPE.bCraftInventory = true
RECIPE.time = 230 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["uniform_citizen_headstrap_6"] = 1,
	["met_provoda"] = 2,
	["nit_3"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 30
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_headstrap_3"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.3
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Сварачная маска"
RECIPE.model = "models/props_junk/cardboard_box004a.mdl"
RECIPE.category = "[Одежда] Маски"
RECIPE.bCraftInventory = true
RECIPE.time = 250 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["iron_o"] = 3,
	["plastik_o"] = 1,
	["orgsteklo"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 35
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_headstrap_7"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.3
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Очки пилота"
RECIPE.model = "models/props_junk/cardboard_box004a.mdl"
RECIPE.category = "[Одежда] Очки"
RECIPE.bCraftInventory = true
RECIPE.time = 100 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["rezina_o"] = 1,
	["plastik_o"] = 1,
	["metal_r"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_glasses_2"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Обычные очки"
RECIPE.model = "models/willardnetworks/clothingitems/glasses.mdl"
RECIPE.category = "[Одежда] Очки"
RECIPE.bCraftInventory = true
RECIPE.time = 120 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["orgsteklo"] = 1,
	["plastik_o"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 5
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_glasses_1"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Сварочные очки"
RECIPE.model = "models/eft_props/gear/eyewear/glasses_welder.mdl"
RECIPE.category = "[Одежда] Очки"
RECIPE.bCraftInventory = true
RECIPE.time = 150 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["orgsteklo"] = 1,
	["plastik_o"] = 1,
	["rezina_o"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 10
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_glasses_5"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Солнцезащитные очки с квадратной оправой"
RECIPE.model = "models/characters/badasses/glasses/aviator.mdl"
RECIPE.category = "[Одежда] Очки"
RECIPE.bCraftInventory = true
RECIPE.time = 170 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["orgsteklo"] = 1,
	["metal_o"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 15
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_glasses_3"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Солнцезащитные очки с круглой оправой"
RECIPE.model = "models/eft_props/gear/eyewear/glasses_aoron.mdl"
RECIPE.category = "[Одежда] Очки"
RECIPE.bCraftInventory = true
RECIPE.time = 200 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["orgsteklo"] = 1,
	["metal_o"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 15
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["uniform_citizen_glasses_4"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

--══════════════════════════════════════════════════════ПАТРОНЫ═════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Гильзы"
RECIPE.model = "models/illusion/eftcontainers/nailpack.mdl"
RECIPE.category = "Обработка"
RECIPE.bCraftInventory = true
RECIPE.time = 80 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_o"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["gilz"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Арбалетные болты"
RECIPE.model = "models/Items/CrossbowRounds.mdl"
RECIPE.category = "Обработка"
RECIPE.bCraftInventory = true
RECIPE.time = 100 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_r"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["crossbowammo"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Пистолетные патроны"
RECIPE.model = "models/Items/BoxSRounds.mdl"
RECIPE.category = "Сбор патронов"
RECIPE.bCraftInventory = true
RECIPE.time = 120 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["gilz"] = 1,
	["porox1"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["pistolammo"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Автоматные патроны"
RECIPE.model = "models/Items/BoxMRounds.mdl"
RECIPE.category = "Сбор патронов"
RECIPE.bCraftInventory = true
RECIPE.time = 150 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["gilz"] = 1,
	["porox2"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 5
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["smg1ammo"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Дробовые патроны"
RECIPE.model = "models/Items/BoxBuckshot.mdl"
RECIPE.category = "Сбор патронов"
RECIPE.bCraftInventory = true
RECIPE.time = 150 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["gilz"] = 1,
	["porox2"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 10
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["shotgunammo"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Револьверные патроны"
RECIPE.model = "models/items/357ammo.mdl"
RECIPE.category = "Сбор патронов"
RECIPE.bCraftInventory = true
RECIPE.time = 150 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["gilz"] = 1,
	["porox2"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 15
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["357ammo"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Снайперские патроны"
RECIPE.model = "models/items/boxoicwrounds.mdl"
RECIPE.category = "Сбор патронов"
RECIPE.bCraftInventory = true
RECIPE.time = 200 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["gilz"] = 1,
	["porox3"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 20
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["sniperammo"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Подствольная граната"
RECIPE.model = "models/items/ar2_grenade.mdl"
RECIPE.category = "Взрывчатка"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["gilz"] = 1,
	["porox3"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 30
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["underbarrel_grenade"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.3
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Ракета"
RECIPE.model = "models/weapons/w_missile_closed.mdl"
RECIPE.category = "Взрывчатка"
RECIPE.bCraftInventory = true
RECIPE.time = 700 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_o"] = 3,
	["porox3"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 50
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["rocketammo"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.5
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Граната"
RECIPE.model = "models/Items/grenadeAmmo.mdl"
RECIPE.category = "Взрывчатка"
RECIPE.bCraftInventory = true
RECIPE.time = 250 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_o"] = 2,
	["porox1"] = 1,
	["porox3"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 20
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["grenade"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["weps"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

--════════════════════════════════════════════════════ЕДА═════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Тесто"
RECIPE.model = "models/willardnetworks/food/dough.mdl"
RECIPE.category = "Обработка"
RECIPE.bCraftInventory = true
RECIPE.time = 80 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["cmb_flour"] = 1,
	["cmb_droz"] = 1,
	["pot_wate_2"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["baking_dough"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plit"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Булка Хлеб"
RECIPE.model = "models/willardnetworks/food/wn_food_loaf.mdl"
RECIPE.category = "Выпечка"
RECIPE.bCraftInventory = true
RECIPE.time = 200 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["baking_dough"] = 1,
	["cmb_oil"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 5
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["baton_hleba"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plit"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Кусок хлеба"
RECIPE.model = "models/willardnetworks/food/wn_food_loaf_slice.mdl"
RECIPE.category = "Обработка"
RECIPE.bCraftInventory = true
RECIPE.time = 30 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "tfa_nmrih_kknife",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["baton_hleba"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["bulka_hleba"] = 6
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plit"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Сэндвич"
RECIPE.model = "models/willardnetworks/food/sandwich.mdl"
RECIPE.category = "Обработка"
RECIPE.bCraftInventory = true
RECIPE.time = 100 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "tfa_nmrih_kknife",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["bulka_hleba"] = 4,
	["kapusta"] = 1,
	["pomidor"] = 1,
	["leech"] = 4,
	["cmb_spices"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 10
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["sandwich"] = 4
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plit"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.2
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Бургер"
RECIPE.model = "models/foodnhouseholditems/burgergtasa.mdl"
RECIPE.category = "Обработка"
RECIPE.bCraftInventory = true
RECIPE.time = 100 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "tfa_nmrih_kknife",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["bulka_hleba"] = 8,
	["kapusta"] = 1,
	["headcrab_steik"] = 1,
	["cmb_spices"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 15
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["burger"] = 4
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plit"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.3
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Блинчик"
RECIPE.model = "models/willardnetworks/food/pancake.mdl"
RECIPE.category = "Жареное"
RECIPE.bCraftInventory = true
RECIPE.time = 100 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["cmb_flour"] = 1,
	["pot_wate_2"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 20
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["crap"] = 2
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plit"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.3
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Жареная картошка"
RECIPE.model = "models/willardnetworks/food/eggmix.mdl"
RECIPE.category = "Жареное"
RECIPE.bCraftInventory = true
RECIPE.time = 150 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "tfa_nmrih_kknife",
  "fryingpan",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["potato"] = 2,
	["cmb_oil"] = 1,
	["cmb_grain"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 25
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["potato_fried"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plit"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Чипсы"
RECIPE.model = "models/bioshockinfinite/bag_of_hhips.mdl"
RECIPE.category = "Жареное"
RECIPE.bCraftInventory = true
RECIPE.time = 150 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "tfa_nmrih_kknife",
  "fryingpan",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["potato"] = 1,
	["cmb_oil"] = 1,
	["cmb_grain"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 15
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["chips"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plit"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Консервированный суп"
RECIPE.model = "models/swas/swas_can_open05.mdl"
RECIPE.category = "Консервы"
RECIPE.bCraftInventory = true
RECIPE.time = 30 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "opener",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["cnd_soup"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["canned_soup"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plit"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Консервированная каша"
RECIPE.model = "models/swas/swas_can_open03.mdl"
RECIPE.category = "Консервы"
RECIPE.bCraftInventory = true
RECIPE.time = 30 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "opener",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["cnd_porridge"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["canned_porridge"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plit"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Консервированный горох"
RECIPE.model = "models/swas/swas_can_open02.mdl"
RECIPE.category = "Консервы"
RECIPE.bCraftInventory = true
RECIPE.time = 30 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "opener",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["cnd_peas"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["canned_peas"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plit"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Консервированная говядина"
RECIPE.model = "models/swas/swas_can_open04.mdl"
RECIPE.category = "Консервы"
RECIPE.bCraftInventory = true
RECIPE.time = 30 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "opener",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["cnd_beef"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["canned_beef"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plit"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Консервированная фасоль"
RECIPE.model = "models/swas/swas_can_open01.mdl"
RECIPE.category = "Консервы"
RECIPE.bCraftInventory = true
RECIPE.time = 30 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "opener",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["cnd_beans"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["canned_beans"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plit"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Жареная гнилая плоть"
RECIPE.model = "models/willardnetworks/food/steak2.mdl"
RECIPE.category = "Жареное"
RECIPE.bCraftInventory = true
RECIPE.time = 100 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["xen_rotten_flesh"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["fried_rotten_flesh"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plit"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Приготовление кофе"
RECIPE.model = "models/willardnetworks/food/coffee.mdl"
RECIPE.category = "Напитки"
RECIPE.bCraftInventory = true
RECIPE.time = 150 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "kettle",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["pot_wate_2"] = 1,
	["coffee"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["obr_coffee"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plit"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Приготовление чая"
RECIPE.model = "models/props_se/propper/metal_cup_mug.mdl"
RECIPE.category = "Напитки"
RECIPE.bCraftInventory = true
RECIPE.time = 150 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "kettle",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["pot_wate_2"] = 1,
	["pacetik_shai"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["obr_tea"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plit"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Жаренная пиявка"
RECIPE.model = "models/willardnetworks/food/cooked_leech.mdl"
RECIPE.category = "Жареное"
RECIPE.bCraftInventory = true
RECIPE.time = 150 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["raw_leech"] = 1,
	["cmb_extract"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 5
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["leech"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plit"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Шашлык из хедкраба"
RECIPE.model = "models/willardnetworks/food/meatskewer2.mdl"
RECIPE.category = "Жареное"
RECIPE.bCraftInventory = true
RECIPE.time = 100 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["xen_headcrab_meat"] = 1,
	["cmb_spices"] = 1,
	["cmb_grain"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 10
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["shashlik_headcrab"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plit"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.2
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Шашлык из жука"
RECIPE.model = "models/willardnetworks/food/meatskewer.mdl"
RECIPE.category = "Жареное"
RECIPE.bCraftInventory = true
RECIPE.time = 100 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["xen_beetle_meat"] = 1,
	["cmb_spices"] = 1,
	["cmb_grain"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 10
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["shashlik_pig"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plit"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.2
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Рыбный стейк"
RECIPE.model = "models/willardnetworks/food/fishsteak.mdl"
RECIPE.category = "Жареное"
RECIPE.bCraftInventory = true
RECIPE.time = 200 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "fryingpan",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["fish"] = 1,
	["cmb_oil"] = 1,
	["cmb_extract"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 20
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["fried_piece_fish"] = 6
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plit"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.2
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Жареный стейк из хедкраба"
RECIPE.model = "models/willardnetworks/food/meat6.mdl"
RECIPE.category = "Жареное"
RECIPE.bCraftInventory = true
RECIPE.time = 200 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "fryingpan",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["xen_headcrab_meat"] = 1,
	["cmb_spices"] = 1,
	["cmb_oil"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 30
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["headcrab_steik"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plit"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.2
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Жареное мясо жука"
RECIPE.model = "models/swas/swas_plate_food2.mdl"
RECIPE.category = "Жареное"
RECIPE.bCraftInventory = true
RECIPE.time = 200 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "fryingpan",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["xen_beetle_meat"] = 1,
	["cmb_spices"] = 1,
	["cmb_extract"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 40
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["fried_beetle"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plit"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.2
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Жареное мясо пришельца"
RECIPE.model = "models/willardnetworks/food/meat4.mdl"
RECIPE.category = "Жареное"
RECIPE.bCraftInventory = true
RECIPE.time = 200 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "fryingpan",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["xen_alien_meat"] = 1,
	["cmb_spices"] = 1,
	["cmb_extract"] = 1,
	["cmb_grain"] = 1,
	["cmb_calorie"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 50
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["fried_alien_meat"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plit"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.3
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Лапша"
RECIPE.model = "models/willardnetworks/food/noodles.mdl"
RECIPE.category = "Варёное"
RECIPE.bCraftInventory = true
RECIPE.time = 120 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "kettle",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["dried_noodles"] = 1,
	["cmb_extract"] = 1,
	["pot_wate_2"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["obr_lapsha"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plit"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Мясной пирог"
RECIPE.model = "models/willardnetworks/food/pie.mdl"
RECIPE.category = "Выпечка"
RECIPE.bCraftInventory = true
RECIPE.time = 400 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "tfa_nmrih_kknife",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["baking_dough"] = 2,
	["xen_headcrab_meat"] = 2,
	["xen_beetle_meat"] = 1,
	["cmb_extract"] = 1,
	["cmb_spices"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 35
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["meat_pie"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plit"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.3
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Жаркое из хедкраба"
RECIPE.model = "models/willardnetworks/food/stew1.mdl"
RECIPE.category = "Варёное"
RECIPE.bCraftInventory = true
RECIPE.time = 600 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "pan",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["xen_headcrab_meat"] = 1,
	["morcovka"] = 1,
	["pomidor"] = 1,
	["cmb_extract"] = 1,
	["cmb_grain"] = 1,
	["pot_wate_2"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 40
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["headcrab_stew"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plit"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.3
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Жаркое из стража"
RECIPE.model = "models/willardnetworks/food/meatysoup.mdl"
RECIPE.category = "Варёное"
RECIPE.bCraftInventory = true
RECIPE.time = 600 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "pan",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["guardian_meat"] = 1,
	["morcovka"] = 1,
	["pomidor"] = 1,
	["cmb_extract"] = 1,
	["cmb_grain"] = 1,
	["pot_wate_2"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 50
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["guard_roast"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plit"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.3
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Овощной суп"
RECIPE.model = "models/willardnetworks/food/vegetablesoup.mdl"
RECIPE.category = "Варёное"
RECIPE.bCraftInventory = true
RECIPE.time = 600 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "pan",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["kapusta"] = 1,
	["morcovka"] = 1,
	["pomidor"] = 1,
	["pot_wate_2"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 40
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["obr_ovhsup"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plit"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.3
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Суп из хедкраба"
RECIPE.model = "models/willardnetworks/food/whitesoup.mdl"
RECIPE.category = "Варёное"
RECIPE.bCraftInventory = true
RECIPE.time = 600 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "pan",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["xen_headcrab_meat"] = 1,
	["morcovka"] = 1,
	["pomidor"] = 1,
	["cmb_extract"] = 1,
	["cmb_grain"] = 1,
	["cmb_calorie"] = 1,
	["pot_wate_2"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 50
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["headcrab_sup"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plit"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.3
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Суп из жука"
RECIPE.model = "models/swas/swas_bowl_food1.mdl"
RECIPE.category = "Варёное"
RECIPE.bCraftInventory = true
RECIPE.time = 600 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "pan",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["xen_beetle_meat"] = 1,
	["cmb_oil"] = 1,
	["cmb_extract"] = 1,
	["cmb_grain"] = 1,
	["cmb_spices"] = 1,
	["pot_wate_2"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 60
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["beetle_soup"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plit"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.4
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разделка обычного хедкраба"
RECIPE.model = "models/swas/swas_headcrabclassic.mdl"
RECIPE.category = "Разделка"
RECIPE.bCraftInventory = true
RECIPE.time = 100 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "tfa_nmrih_kknife",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["xen_headcrab_carcass_o"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["xen_headcrab_meat"] = 1,
	["skin1"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разделка быстрого хедкраба"
RECIPE.model = "models/swas/swas_headcrab.mdl"
RECIPE.category = "Разделка"
RECIPE.bCraftInventory = true
RECIPE.time = 100 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "tfa_nmrih_kknife",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["xen_headcrab_carcass_b"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["xen_headcrab_meat"] = 1,
	["skin1"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разделка ядовитого хедкраба"
RECIPE.model = "models/swas/swas_headcrabblack.mdl"
RECIPE.category = "Разделка"
RECIPE.bCraftInventory = true
RECIPE.time = 100 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "tfa_nmrih_cleaver",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["xen_headcrab_carcass_i"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 15
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["xen_headcrab_meat"] = 1,
	["skin2"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.1
}
PLUGIN.craft.Register(RECIPE)

--══════════════════════════════════════════════════════АЛКОГОЛЬ════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Самогон"
RECIPE.model = "models/willardnetworks/food/wine4.mdl"
RECIPE.category = "Алкоголь"
RECIPE.bCraftInventory = true
RECIPE.time = 500 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["pot_wate_2"] = 3,
	["sahar"] = 2,
	["arbuz"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 20
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["pot_samogon"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["smgo"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Пиво"
RECIPE.model = "models/hlvr/props/bottles/garbage_glassbottle001a.mdl"
RECIPE.category = "Алкоголь"
RECIPE.bCraftInventory = true
RECIPE.time = 600 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["pot_wate_2"] = 3,
	["cmb_grain"] = 2,
	["cmb_droz"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 30
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["pot_pivo"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["smgo"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.2
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Вино"
RECIPE.model = "models/hlvr/props/bottles/garbage_glassbottle001a.mdl"
RECIPE.category = "Алкоголь"
RECIPE.bCraftInventory = true
RECIPE.time = 700 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["pot_wate_2"] = 3,
	["sahar"] = 2,
	["pot_wate_3"] = 1,
	["cmb_droz"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 40
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["pot_pivo"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["smgo"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.2
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Бурбон"
RECIPE.model = "models/hlvr/props/bottles/bottle_o_gin.mdl"
RECIPE.category = "Алкоголь"
RECIPE.bCraftInventory = true
RECIPE.time = 800 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["pot_wate_2"] = 3,
	["sahar"] = 2,
	["canned_corn"] = 1,
	["cmb_droz"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 50
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["pot_burbon"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["smgo"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.3
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Водка"
RECIPE.model = "models/willardnetworks/food/alcohol_bottle.mdl"
RECIPE.category = "Алкоголь"
RECIPE.bCraftInventory = true
RECIPE.time = 900 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["pot_wate_2"] = 3,
	["sahar"] = 2,
	["fruct_ananas"] = 1,
	["cmb_droz"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 60
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["pot_vodka"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["smgo"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.4
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Жидкий экстракт"
RECIPE.model = "models/willardnetworks/food/concoction.mdl"
RECIPE.category = "Алкоголь"
RECIPE.bCraftInventory = true
RECIPE.time = 1000 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["pot_wate_2"] = 3,
	["sahar"] = 2,
	["xen_fruit"] = 1,
	["xen_extract"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
cooking = 70
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["xen_concoction"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["smgo"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
cooking = 0.5
}
PLUGIN.craft.Register(RECIPE)

--══════════════════════════════════════════════════════МЕЛИКОМЕНТЫ═════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Грязные бинты"
RECIPE.model = "models/stuff/bandages_dirty.mdl"
RECIPE.category = "Медицина"
RECIPE.bCraftInventory = true
RECIPE.time = 100 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tkan_g"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
med = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["binto2"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
med = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Стерильные бинты"
RECIPE.model = "models/stuff/bandages.mdl"
RECIPE.category = "Медицина"
RECIPE.bCraftInventory = true
RECIPE.time = 150 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tkan_o"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
med = 5
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["bint"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
med = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Аптечка первой помощи"
RECIPE.model = "models/illusion/eftcontainers/ai2.mdl"
RECIPE.category = "Медицина"
RECIPE.bCraftInventory = true
RECIPE.time = 200 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["bint"] = 1,
	["medk"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
med = 10
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["healthkit"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
med = 0.2
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Гражданская аптечка"
RECIPE.model = "models/illusion/eftcontainers/carmedkit.mdl"
RECIPE.category = "Медицина"
RECIPE.bCraftInventory = true
RECIPE.time = 250 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["healthkit"] = 1,
	["bint"] = 1,
	["medk"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
med = 20
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["medkit2"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
med = 0.2
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Военная аптечка"
RECIPE.model = "models/illusion/eftcontainers/ifak.mdl"
RECIPE.category = "Медицина"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["medkit2"] = 1,
	["bint"] = 2,
	["medk"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
med = 30
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["healthkit_army"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
med = 0.3
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Маленькая аптечка с биогелем"
RECIPE.model = "models/healthvial.mdl"
RECIPE.category = "Медицина"
RECIPE.bCraftInventory = true
RECIPE.time = 400 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["xen_extract"] = 1,
	["smola"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
med = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["medcombine1"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
med = 0.0
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Большая аптечка с биогелем"
RECIPE.model = "models/Items/HealthKit.mdl"
RECIPE.category = "Медицина"
RECIPE.bCraftInventory = true
RECIPE.time = 600 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["xen_extract"] = 2,
	["smola"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
med = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["medcombine2"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
med = 0.0
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Жидкий экстракт"
RECIPE.model = "models/willardnetworks/syringefull.mdl"
RECIPE.category = "Медицина"
RECIPE.bCraftInventory = true
RECIPE.time = 700 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["xen_extract"] = 1,
	["syrige"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
med = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["stimulant"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
med = 0.0
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Шприц с 'ВИРУСОРТ'"
RECIPE.model = "models/willardnetworks/skills/medx.mdl"
RECIPE.category = "Яды"
RECIPE.bCraftInventory = true
RECIPE.time = 700 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["xim_b"] = 1,
	["plastik_o"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
med = 50
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["plutanim"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["xim"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
med = 0.4
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Таблетки 'РАДИОФОРТЕ'"
RECIPE.model = "models/willardnetworks/skills/buffout.mdl"
RECIPE.category = "Таблетки"
RECIPE.bCraftInventory = true
RECIPE.time = 800 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["medk"] = 5,
	["plastik_o"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
med = 50
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["plutanim"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["xim"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
med = 0.4
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "FAK-7"
RECIPE.model = "models/weapons/w_medkit_bms.mdl"
RECIPE.category = "Медпак"
RECIPE.bCraftInventory = true
RECIPE.time = 700 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["xen_extract"] = 3,
	["motherboard"] = 1,
	["calculator"] = 1,
	["lampahka"] = 1,
	["rezina_o"] = 1,
	["xim_d"] = 1,
	["xim_c"] = 1,
	["xim_b"] = 1,
	["xim_a"] = 1,
	["plastik_o"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
med = 70
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["medkit"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["xim"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
med = 0.4
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════РУДЫ═══════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Обработка меди"
RECIPE.model = "models/oldprops/ore_copper.mdl"
RECIPE.category = "Выплавка"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["med_nd"] = 3,
	["caol_nb"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 5
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["med_o"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plav"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Обработка железа"
RECIPE.model = "models/oldprops/ore_iron.mdl"
RECIPE.category = "Выплавка"
RECIPE.bCraftInventory = true
RECIPE.time = 400 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["iron_nd"] = 3,
	["caol_nb"] = 4,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 10
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["iron_o"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plav"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Обработка золота"
RECIPE.model = "models/oldprops/ore_gold.mdl"
RECIPE.category = "Выплавка"
RECIPE.bCraftInventory = true
RECIPE.time = 500 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["gold_nd"] = 3,
	["caol_nb"] = 6,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 15
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["gold_o"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plav"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Выплавка слитка"
RECIPE.model = "models/willard/work/silveringot.mdl"
RECIPE.category = "Переплавка"
RECIPE.bCraftInventory = true
RECIPE.time = 420 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["bolti"] = 3,
	["gaiki"] = 3,
	["gvozdi"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["iron_o"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["plav"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════ИНСТРУМЕНТЫ═══════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Фонарик"
RECIPE.model = "models/willardnetworks/skills/flashlight.mdl"
RECIPE.category = "Электроника"
RECIPE.bCraftInventory = true
RECIPE.time = 130 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["plastik_o"] = 2,
	["lampahka"] = 1,
	["wires"] = 1,
	["techaabatt"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 5
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["flashlight"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Рация"
RECIPE.model = "models/illusion/eftcontainers/gasanalyser.mdl"
RECIPE.category = "Электроника"
RECIPE.bCraftInventory = true
RECIPE.time = 140 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["plastik_o"] = 2,
	["met_plata"] = 1,
	["wires"] = 1,
	["techaabatt"] = 1,
	["tetris"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 10
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["radio"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Сковородка"
RECIPE.model = "models/synapse/alyxports/pan_1.mdl"
RECIPE.category = "Кухонная утварь"
RECIPE.bCraftInventory = true
RECIPE.time = 200 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["iron_o"] = 1,
	["metal_o"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 15
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["fryingpan"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.2
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Кострюля"
RECIPE.model = "models/synapse/alyxports/pan_2.mdl"
RECIPE.category = "Кухонная утварь"
RECIPE.bCraftInventory = true
RECIPE.time = 200 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["iron_o"] = 2,
	["metal_o"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 20
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["pan"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.2
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Чайник"
RECIPE.model = "models/synapse/alyxports/kettle_01.mdl"
RECIPE.category = "Кухонная утварь"
RECIPE.bCraftInventory = true
RECIPE.time = 200 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["iron_o"] = 4,
	["metal_o"] = 2,
	["plastik_o"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 25
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["kettle"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.2
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Отвертка"
RECIPE.model = "models/synapse/alyxports/screwdriver_1.mdl"
RECIPE.category = "Инструменты"
RECIPE.bCraftInventory = true
RECIPE.time = 200 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_o"] = 1,
	["plastik_o"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["otvertka"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Открывашка"
RECIPE.model = "models/hlvr/props/bottles/tabletop_bottleopener.mdl"
RECIPE.category = "Инструменты"
RECIPE.bCraftInventory = true
RECIPE.time = 200 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_o"] = 1,
	["drev_o"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 5
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["opener"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Ножовка"
RECIPE.model = "models/props_se/workshop/saw_metal.mdl"
RECIPE.category = "Инструменты"
RECIPE.bCraftInventory = true
RECIPE.time = 200 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_o"] = 3,
	["plastik_o"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 10
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["matalpila"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Гаечный ключ"
RECIPE.model = "models/props_se/workshop/monkeywrench01.mdl"
RECIPE.category = "Инструменты"
RECIPE.bCraftInventory = true
RECIPE.time = 400 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["iron_o"] = 6,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 20
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["toolbox"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.2
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Набор отмычек"
RECIPE.model = "models/bioshockinfinite/lockpick.mdl"
RECIPE.category = "Инструменты"
RECIPE.bCraftInventory = true
RECIPE.time = 400 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["iron_o"] = 1,
	["kosha_o"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 30
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["hairpin"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.3
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Активатор невидемости"
RECIPE.model = "models/zrtbr/dayone_battery.mdl"
RECIPE.category = "Инструменты"
RECIPE.bCraftInventory = true
RECIPE.time = 200 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["smola"] = 5,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["invisable"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.0
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Нарезка железа"
RECIPE.model = "models/willard/work/silveringot.mdl"
RECIPE.category = "Материалы"
RECIPE.bCraftInventory = true
RECIPE.time = 250 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "matalpila",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["iron_o"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 25
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_o"] = 4
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.2
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Обработка древесины"
RECIPE.model = "models/Items/item_item_crate_chunk02.mdl"
RECIPE.category = "Переработка"
RECIPE.bCraftInventory = true
RECIPE.time = 120 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["derv_1"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 5
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["drev_o"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Обработка ткани"
RECIPE.model = "models/willardnetworks/skills/fabric.mdl"
RECIPE.category = "Переработка"
RECIPE.bCraftInventory = true
RECIPE.time = 120 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tkan_g"] = 1,
	["porochok"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 10
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tkan_o"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Очищение ткани"
RECIPE.model = "models/willardnetworks/skills/stitched_cloth.mdl"
RECIPE.category = "Переработка"
RECIPE.bCraftInventory = true
RECIPE.time = 170 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tkan_o"] = 1,
	["bottle_bleach"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 20
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tkan_w"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.2
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Очищение метала"
RECIPE.model = "models/willardnetworks/props/reshaped_metal.mdl"
RECIPE.category = "Переработка"
RECIPE.bCraftInventory = true
RECIPE.time = 170 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_r"] = 1,
	["xim_d"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 10
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_o"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.2
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Обработка кожи"
RECIPE.model = "models/mosi/fallout4/props/junk/components/leather.mdl"
RECIPE.category = "Переработка"
RECIPE.bCraftInventory = true
RECIPE.time = 170 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["skin1"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 10
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["kosha_o"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.2
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Изготовление ниток плохого качества"
RECIPE.model = "models/mosi/fallout4/props/junk/components/fiberglass.mdl"
RECIPE.category = "Переработка"
RECIPE.bCraftInventory = true
RECIPE.time = 80 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tkan_g"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["nit_1"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Изготовление ниток нормального качества"
RECIPE.model = "models/mosi/fallout4/props/junk/components/ballisticfiber.mdl"
RECIPE.category = "Переработка"
RECIPE.bCraftInventory = true
RECIPE.time = 120 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tkan_o"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 10
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["nit_2"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.2
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Изготовление ниток высокого качества"
RECIPE.model = "models/mosi/fallout4/props/junk/components/fiberoptic.mdl"
RECIPE.category = "Переработка"
RECIPE.bCraftInventory = true
RECIPE.time = 120 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tkan_w"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 20
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["nit_3"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.2
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Изготовление оружейных запчастей низкого качества"
RECIPE.model = "models/illusion/eftcontainers/weaponparts.mdl"
RECIPE.category = "Оружейные запчасти"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_o"] = 5,
	["xim_d"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 10
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["zapshasti_1"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.2
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Изготовление оружейных запчастей среднего качества"
RECIPE.model = "models/mosi/fnv/props/health/repairkit.mdl"
RECIPE.category = "Оружейные запчасти"
RECIPE.bCraftInventory = true
RECIPE.time = 400 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_o"] = 6,
	["iron_o"] = 2,
	["xim_c"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 20
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["zapshasti_2"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.3
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Изготовление оружейных запчастей высокого качества"
RECIPE.model = "models/mosi/fallout4/props/junk/modcrate.mdl"
RECIPE.category = "Оружейные запчасти"
RECIPE.bCraftInventory = true
RECIPE.time = 500 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["iron_o"] = 4,
	["gold_o"] = 2,
	["xim_b"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 30
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["zapshasti_3"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.4
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Изготовление легкого пороха"
RECIPE.model = "models/illusion/eftcontainers/gpgreen.mdl"
RECIPE.category = "Переработка"
RECIPE.bCraftInventory = true
RECIPE.time = 160 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["ser_nb"] = 2,
	["caol_nb"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["porox1"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Изготовление усиленного пороха"
RECIPE.model = "models/illusion/eftcontainers/gpblue.mdl"
RECIPE.category = "Переработка"
RECIPE.bCraftInventory = true
RECIPE.time = 210 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["ser_nb"] = 3,
	["caol_nb"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 20
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["porox2"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.2
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Изготовление концентрированного пороха"
RECIPE.model = "models/illusion/eftcontainers/gpred.mdl"
RECIPE.category = "Переработка"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["ser_nb"] = 5,
	["caol_nb"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 30
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["porox3"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.3
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

--═════════════════════════════════════════════════════РЕМ═НАБОРЫ═══════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Рем набор I-Класса"
RECIPE.model = "models/willardnetworks/skills/toolkit.mdl"
RECIPE.category = "Рем наборы"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tkan_g"] = 5,
	["metal_r"] = 5,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["repair_class1"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Рем набор II-Класса"
RECIPE.model = "models/willardnetworks/skills/toolkit.mdl"
RECIPE.category = "Рем наборы"
RECIPE.bCraftInventory = true
RECIPE.time = 400 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tkan_o"] = 5,
	["metal_o"] = 5,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 15
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["repair_class2"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.2
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Рем набор III-Класса"
RECIPE.model = "models/willardnetworks/skills/toolkit.mdl"
RECIPE.category = "Рем наборы"
RECIPE.bCraftInventory = true
RECIPE.time = 500 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tkan_o"] = 5,
	["metal_o"] = 7,
	["copper_wire"] = 4,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 30
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["repair_class3"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.2
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Рем набор IV-Класса"
RECIPE.model = "models/willardnetworks/skills/toolkit.mdl"
RECIPE.category = "Рем наборы"
RECIPE.bCraftInventory = true
RECIPE.time = 600 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["nit_2"] = 5,
	["metal_o"] = 7,
	["kosha_o"] = 4,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 45
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["repair_class4"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.3
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Рем набор V-Класса"
RECIPE.model = "models/willardnetworks/skills/toolkit.mdl"
RECIPE.category = "Рем наборы"
RECIPE.bCraftInventory = true
RECIPE.time = 700 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["rezina_o"] = 5,
	["iron_o"] = 5,
	["nit_3"] = 4,
	["tkan_w"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 60
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["repair_class5"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.3
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Рем набор VI-Класса"
RECIPE.model = "models/willardnetworks/skills/toolkit.mdl"
RECIPE.category = "Рем наборы"
RECIPE.bCraftInventory = true
RECIPE.time = 700 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tkan_w"] = 4,
	["plastik_o"] = 6,
	["kosha_o"] = 3,
	["iron_o"] = 2,
	["copper_wire"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 75
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["repair_class6"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.4
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Рем набор VII-Класса"
RECIPE.model = "models/willardnetworks/skills/toolkit.mdl"
RECIPE.category = "Рем наборы"
RECIPE.bCraftInventory = true
RECIPE.time = 800 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["rezina_o"] = 3,
	["plastik_o"] = 3,
	["kosha_o"] = 3,
	["iron_o"] = 3,
	["med_o"] = 3,
	["gold_o"] = 3,
	["tkan_w"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 90
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["repair_class7"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.5
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Ремонтный набор для оружия〔Кустарный〕"
RECIPE.model = "models/illusion/eftcontainers/toolset.mdl"
RECIPE.category = "Рем наборы"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["plast_isalenta"] = 1,
	["otvertka"] = 1,
	["metal_o"] = 1,
	["zapshasti_1"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 15
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["hobo_kit_1"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Ремонтный набор для оружия〔Базовый〕"
RECIPE.model = "models/illusion/eftcontainers/toolset.mdl"
RECIPE.category = "Рем наборы"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["plast_isalenta"] = 2,
	["otvertka"] = 2,
	["metal_o"] = 2,
	["zapshasti_1"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 30
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["hobo_kit_2"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.2
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Ремонтный набор для оружия〔Улучшеный〕"
RECIPE.model = "models/illusion/eftcontainers/toolset.mdl"
RECIPE.category = "Рем наборы"
RECIPE.bCraftInventory = true
RECIPE.time = 300 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["plast_isalenta"] = 3,
	["otvertka"] = 3,
	["metal_o"] = 3,
	["zapshasti_1"] = 3,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 45
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["hobo_kit_3"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.3
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

--═════════════════════════════════════════════════════════════ОБВЕСЫ══════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Штык нож «1874»"
RECIPE.model = "models/illusion/eftcontainers/ammocase.mdl"
RECIPE.category = "Обвесы"
RECIPE.bCraftInventory = true
RECIPE.time = 500 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_o"] = 1,
	["plastik_o"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 10
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tfa_sword_bayonet_gras"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Универсальный «Ствол»"
RECIPE.model = "models/illusion/eftcontainers/ammocase.mdl"
RECIPE.category = "Обвесы"
RECIPE.bCraftInventory = true
RECIPE.time = 500 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_o"] = 2,
	["plastik_o"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 15
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ins2_br_heavy"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Универсальный «Лазер»"
RECIPE.model = "models/illusion/eftcontainers/ammocase.mdl"
RECIPE.category = "Обвесы"
RECIPE.bCraftInventory = true
RECIPE.time = 500 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["lampahka"] = 1,
	["techaabatt"] = 1,
	["plastik_o"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 20
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ins2_ub_laser"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Универсальный «Рукоятка»"
RECIPE.model = "models/illusion/eftcontainers/ammocase.mdl"
RECIPE.category = "Обвесы"
RECIPE.bCraftInventory = true
RECIPE.time = 500 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["plastik_o"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 25
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ins2_fg_grip"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Универсальный «Глушитель»"
RECIPE.model = "models/illusion/eftcontainers/ammocase.mdl"
RECIPE.category = "Обвесы"
RECIPE.bCraftInventory = true
RECIPE.time = 500 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["plastik_o"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 30
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ins2_br_supp"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Универсальный «Фонарик»"
RECIPE.model = "models/illusion/eftcontainers/ammocase.mdl"
RECIPE.category = "Обвесы"
RECIPE.bCraftInventory = true
RECIPE.time = 500 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["lampahka"] = 1,
	["techaabatt"] = 1,
	["plastik_o"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 30
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ins2_ub_flashlight"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Универсальный магазин «Пистолетный»"
RECIPE.model = "models/illusion/eftcontainers/ammocase.mdl"
RECIPE.category = "Обвесы"
RECIPE.bCraftInventory = true
RECIPE.time = 500 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_1"] = 1,
	["iron_o"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 35
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ins2_mag_ext_pistol"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Универсальный магазин «Ппш-41»"
RECIPE.model = "models/illusion/eftcontainers/ammocase.mdl"
RECIPE.category = "Обвесы"
RECIPE.bCraftInventory = true
RECIPE.time = 500 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["zapshasti_1"] = 1,
	["iron_o"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 40
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ins2_mag_drum_75rd"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Прицел «Кобра»"
RECIPE.model = "models/illusion/eftcontainers/ammocase.mdl"
RECIPE.category = "Обвесы"
RECIPE.bCraftInventory = true
RECIPE.time = 500 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["plastik_o"] = 1,
	["orgsteklo"] = 1,
	["xim_d"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 45
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ins2_si_kobra"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Прицел «Эотех»"
RECIPE.model = "models/illusion/eftcontainers/ammocase.mdl"
RECIPE.category = "Обвесы"
RECIPE.bCraftInventory = true
RECIPE.time = 500 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["plastik_o"] = 1,
	["orgsteklo"] = 1,
	["xim_d"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 50
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ins2_si_eotech"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Прицел «Рдс»"
RECIPE.model = "models/illusion/eftcontainers/ammocase.mdl"
RECIPE.category = "Обвесы"
RECIPE.bCraftInventory = true
RECIPE.time = 500 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["plastik_o"] = 2,
	["orgsteklo"] = 1,
	["xim_c"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 55
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ins2_si_rds"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Прицел «Рдс-x2»"
RECIPE.model = "models/illusion/eftcontainers/ammocase.mdl"
RECIPE.category = "Обвесы"
RECIPE.bCraftInventory = true
RECIPE.time = 500 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["plastik_o"] = 2,
	["orgsteklo"] = 1,
	["xim_c"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 60
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ins2_si_2xrds"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Прицел «С-79»"
RECIPE.model = "models/illusion/eftcontainers/ammocase.mdl"
RECIPE.category = "Обвесы"
RECIPE.bCraftInventory = true
RECIPE.time = 500 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["plastik_o"] = 2,
	["orgsteklo"] = 1,
	["xim_c"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 65
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ins2_si_c79"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Прицел «Сузат-4x»"
RECIPE.model = "models/illusion/eftcontainers/ammocase.mdl"
RECIPE.category = "Обвесы"
RECIPE.bCraftInventory = true
RECIPE.time = 500 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["plastik_o"] = 2,
	["orgsteklo"] = 1,
	["xim_b"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 70
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ins2_si_l85a2_susat"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Прицел «По-4x24»"
RECIPE.model = "models/illusion/eftcontainers/ammocase.mdl"
RECIPE.category = "Обвесы"
RECIPE.bCraftInventory = true
RECIPE.time = 500 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["plastik_o"] = 2,
	["orgsteklo"] = 1,
	["xim_b"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 75
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ins2_si_po4x"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Прицел «Мосин»"
RECIPE.model = "models/illusion/eftcontainers/ammocase.mdl"
RECIPE.category = "Обвесы"
RECIPE.bCraftInventory = true
RECIPE.time = 500 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["plastik_o"] = 2,
	["orgsteklo"] = 1,
	["xim_c"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 20
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ins2_si_mosin"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Прицел «Мк-4»"
RECIPE.model = "models/illusion/eftcontainers/ammocase.mdl"
RECIPE.category = "Обвесы"
RECIPE.bCraftInventory = true
RECIPE.time = 500 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["plastik_o"] = 2,
	["orgsteklo"] = 1,
	["xim_b"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
enginer = 40
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ins2_si_mx4"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["odes"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
enginer = 0.1
}
PLUGIN.craft.Register(RECIPE)

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

--════════════════════════════════════════════════════════════ХИМИКАТЫ═════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Химикат безопасной кислотности"
RECIPE.model = "models/willardnetworks/skills/chemical_flask1.mdl"
RECIPE.category = "Химикаты"
RECIPE.bCraftInventory = true
RECIPE.time = 600 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["ohistitel"] = 1,
	["porochok"] = 1,
	["shampyn"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
med = 30
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["xim_d"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["xim"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
med = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Химикат пониженной кислотности"
RECIPE.model = "models/willardnetworks/skills/chemical_flask2.mdl"
RECIPE.category = "Химикаты"
RECIPE.bCraftInventory = true
RECIPE.time = 750 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["xim_d"] = 2,
	["milo_a"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
med = 40
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["xim_c"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["xim"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
med = 0.2
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Химикат повышенной кислотности"
RECIPE.model = "models/willardnetworks/skills/chemical_flask4.mdl"
RECIPE.category = "Химикаты"
RECIPE.bCraftInventory = true
RECIPE.time = 850 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["xim_c"] = 2,
	["ydobrebie"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
med = 50
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["xim_b"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["xim"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
med = 0.3
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Химикат усиленной кислотности"
RECIPE.model = "models/willardnetworks/skills/chemical_flask3.mdl"
RECIPE.category = "Химикаты"
RECIPE.bCraftInventory = true
RECIPE.time = 1000 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["xim_b"] = 2,
	["klei"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
med = 60
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["xim_a"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["xim"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
med = 0.4
}
PLUGIN.craft.Register(RECIPE)

--═══════════════════════════════════════════════════════ОБРАБОТКА═══════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Обработка смолы"
RECIPE.model = "models/union/props/combine_rifle_ammo01.mdl"
RECIPE.category = "Обработка"
RECIPE.bCraftInventory = true
RECIPE.time = 120 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["crude_resin"] = 5,
	["plastik_o"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
med = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["smola"] = 1
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
med = 0.0
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор электрической плиты"
RECIPE.model = "models/props_se/propper/plitka.mdl"
RECIPE.category = "Разборка электроники"
RECIPE.bCraftInventory = true
RECIPE.time = 100 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["electric_stove"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_r"] = 6,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор шнура от компьютера"
RECIPE.model = "models/illusion/eftcontainers/powercord.mdl"
RECIPE.category = "Разборка электроники"
RECIPE.bCraftInventory = true
RECIPE.time = 100 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["shnur"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["rezina_o"] = 1,
	["wires"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор телевизора"
RECIPE.model = "models/alyxintprops/tv_soviet_2.mdl"
RECIPE.category = "Разборка электроники"
RECIPE.bCraftInventory = true
RECIPE.time = 100 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tv"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["plastik_o"] = 4,
	["metal_o"] = 1,
	["wires"] = 1,
	["orgsteklo"] = 4,
	["met_plata"] = 4,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор тетриса"
RECIPE.model = "models/illusion/eftcontainers/tetriz.mdl"
RECIPE.category = "Разборка электроники"
RECIPE.bCraftInventory = true
RECIPE.time = 80 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["tetris"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["plastik_o"] = 1,
	["wires"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор термомодуля"
RECIPE.model = "models/illusion/eftcontainers/thermalmodule.mdl"
RECIPE.category = "Разборка электроники"
RECIPE.bCraftInventory = true
RECIPE.time = 100 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["thermalmodule"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["plastik_o"] = 1,
	["metal_r"] = 3,
	["met_plata"] = 1,
	["pacitors"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор проводов от аккумулятора"
RECIPE.model = "models/illusion/eftcontainers/militarycable.mdl"
RECIPE.category = "Разборка электроники"
RECIPE.bCraftInventory = true
RECIPE.time = 70 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "tfa_nmrih_kknife",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["met_provoda"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["rezina_o"] = 1,
	["copper_wire"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор передатчика"
RECIPE.model = "models/illusion/eftcontainers/wirelesstransmitter.mdl"
RECIPE.category = "Разборка электроники"
RECIPE.bCraftInventory = true
RECIPE.time = 100 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["transmitter"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["plastik_o"] = 2,
	["wires"] = 1,
	["met_plata"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор оперативной памяти"
RECIPE.model = "models/illusion/eftcontainers/virtex.mdl"
RECIPE.category = "Разборка электроники"
RECIPE.bCraftInventory = true
RECIPE.time = 80 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["ram"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["plastik_o"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор материнской платы"
RECIPE.model = "models/illusion/eftcontainers/militaryboard.mdl"
RECIPE.category = "Разборка электроники"
RECIPE.bCraftInventory = true
RECIPE.time = 95 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["motherboard"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["plastik_o"] = 1,
	["pacitors"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор магнитного сердечника"
RECIPE.model = "models/mosi/fallout4/props/junk/highpoweredmagnet.mdl"
RECIPE.category = "Разборка электроники"
RECIPE.bCraftInventory = true
RECIPE.time = 65 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["mgserd"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_r"] = 3,
	["wires"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор лампочки"
RECIPE.model = "models/illusion/eftcontainers/lightbulb.mdl"
RECIPE.category = "Разборка электроники"
RECIPE.bCraftInventory = true
RECIPE.time = 50 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["lampahka"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["orgsteklo"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор калькулятора"
RECIPE.model = "models/alyxintprops/tabletop_calculator_0.mdl"
RECIPE.category = "Разборка электроники"
RECIPE.bCraftInventory = true
RECIPE.time = 60 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["calculator"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["plastik_o"] = 1,
	["wires"] = 1,
	["pacitors"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор инженерной платы"
RECIPE.model = "models/illusion/eftcontainers/circuitboard.mdl"
RECIPE.category = "Разборка электроники"
RECIPE.bCraftInventory = true
RECIPE.time = 85 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["met_plata"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["plastik_o"] = 1,
	["pacitors"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор блока питания"
RECIPE.model = "models/illusion/eftcontainers/powersupplyunit.mdl"
RECIPE.category = "Разборка электроники"
RECIPE.bCraftInventory = true
RECIPE.time = 90 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["power_unit"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_r"] = 3,
	["wires"] = 1,
	["copper_wire"] = 1,
	["pacitors"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор айфона"
RECIPE.model = "models/illusion/eftcontainers/gphone.mdl"
RECIPE.category = "Разборка электроники"
RECIPE.bCraftInventory = true
RECIPE.time = 85 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["iphone"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_r"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор автомобильного аккумулятора"
RECIPE.model = "models/illusion/eftcontainers/carbattery.mdl"
RECIPE.category = "Разборка электроники"
RECIPE.bCraftInventory = true
RECIPE.time = 100 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
  "matalpila",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["battery"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["xim_d"] = 1,
	["plastik_o"] = 1,
	["metal_r"] = 6,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор ssd диска"
RECIPE.model = "models/illusion/eftcontainers/flashstorage.mdl"
RECIPE.category = "Разборка электроники"
RECIPE.bCraftInventory = true
RECIPE.time = 90 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["ssd"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["ram"] = 2,
	["plastik_o"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор rx580"
RECIPE.model = "models/illusion/eftcontainers/graphicscard.mdl"
RECIPE.category = "Разборка электроники"
RECIPE.bCraftInventory = true
RECIPE.time = 80 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["plast_video_karta"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["plastik_o"] = 1,
	["motherboard"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор термометра"
RECIPE.model = "models/illusion/eftcontainers/thermometer.mdl"
RECIPE.category = "Разборка приборов"
RECIPE.bCraftInventory = true
RECIPE.time = 75 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["pressure_sensor"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_r"] = 2,
	["orgsteklo"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор манометра"
RECIPE.model = "models/illusion/eftcontainers/pressuregauge.mdl"
RECIPE.category = "Разборка приборов"
RECIPE.bCraftInventory = true
RECIPE.time = 85 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "matalpila",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["pressure_gauge"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_r"] = 3,
	["orgsteklo"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор масляной лампы"
RECIPE.model = "models/props_se/propper/garage/oil_lamp.mdl"
RECIPE.category = "Разборка приборов"
RECIPE.bCraftInventory = true
RECIPE.time = 75 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["oil_lamp"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["orgsteklo"] = 2,
	["metal_r"] = 2,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор игрушечной ракеты"
RECIPE.model = "models/union/props/toy_rocket.mdl"
RECIPE.category = "Разборка пластика"
RECIPE.bCraftInventory = true
RECIPE.time = 40 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["rocket"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["plastik_o"] = 2,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор игрушечного грузовика"
RECIPE.model = "models/props_se/toy_truck.mdl"
RECIPE.category = "Разборка пластика"
RECIPE.bCraftInventory = true
RECIPE.time = 60 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["toy_truck"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["plastik_o"] = 4,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор кубика А"
RECIPE.model = "models/union/props/toy_cube_letter_1.mdl"
RECIPE.category = "Разборка дерева"
RECIPE.bCraftInventory = true
RECIPE.time = 55 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "matalpila",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["cubea"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["derv_1"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор кубика Б"
RECIPE.model = "models/union/props/toy_cube_letter_2.mdl"
RECIPE.category = "Разборка дерева"
RECIPE.bCraftInventory = true
RECIPE.time = 55 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "matalpila",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["cubeb"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["derv_1"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор куклы"
RECIPE.model = "models/union/props/doll01.mdl"
RECIPE.category = "Разборка пластика"
RECIPE.bCraftInventory = true
RECIPE.time = 65 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "matalpila",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["doll"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["plastik_o"] = 2,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор бронзового льва"
RECIPE.model = "models/illusion/eftcontainers/lionstatue.mdl"
RECIPE.category = "Разборка украшений"
RECIPE.bCraftInventory = true
RECIPE.time = 90 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "matalpila",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["bronzalev"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_r"] = 5,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор подвески с гномом"
RECIPE.model = "models/synapse/misc_props/synapse_misc_gnome.mdl"
RECIPE.category = "Разборка украшений"
RECIPE.bCraftInventory = true
RECIPE.time = 30 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["gnome_pendant"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_r"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор статуэтки коня"
RECIPE.model = "models/illusion/eftcontainers/horse.mdl"
RECIPE.category = "Разборка украшений"
RECIPE.bCraftInventory = true
RECIPE.time = 70 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "matalpila",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["statuakon"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_r"] = 2,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор статуэтки кота"
RECIPE.model = "models/illusion/eftcontainers/catfigurine.mdl"
RECIPE.category = "Разборка украшений"
RECIPE.bCraftInventory = true
RECIPE.time = 80 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "matalpila",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["statuakot"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["derv_1"] = 4,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор часов ролексов"
RECIPE.model = "models/illusion/eftcontainers/rolex.mdl"
RECIPE.category = "Разборка украшений"
RECIPE.bCraftInventory = true
RECIPE.time = 70 -- [ВРЕМЯ КРАФТА]
RECIPE.tools = {
  "otvertka",
}
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["rolex"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_o"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор старого коженного брезента"
RECIPE.model = "models/mosi/fallout4/props/junk/hide.mdl"
RECIPE.category = "Разборка ткани"
RECIPE.bCraftInventory = true
RECIPE.time = 65 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["brizent"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["kosha_o"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор старого одеяла"
RECIPE.model = "models/mosi/fallout4/props/junk/hidebundle.mdl"
RECIPE.category = "Разборка ткани"
RECIPE.bCraftInventory = true
RECIPE.time = 75 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["odialo"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tkan_g"] = 3,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор старого матраса"
RECIPE.model = "models/synapse/misc_props/synapse_misc_blanket.mdl"
RECIPE.category = "Разборка ткани"
RECIPE.bCraftInventory = true
RECIPE.time = 90 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["matras"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tkan_g"] = 6,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор баллончика с дихлофосом"
RECIPE.model = "models/alyxintprops/tabletop_bugspray_0.mdl"
RECIPE.category = "Разборка метала"
RECIPE.bCraftInventory = true
RECIPE.time = 65 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["dichlorvos"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_r"] = 2,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор резиновой трубки"
RECIPE.model = "models/illusion/eftcontainers/silicontube.mdl"
RECIPE.category = "Разборка разное"
RECIPE.bCraftInventory = true
RECIPE.time = 55 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["rezinova_trubka"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["rezina_o"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор пластиковой бутылки"
RECIPE.model = "models/hlvr/props/bottles/plastic_bottle_2.mdl"
RECIPE.category = "Разборка пластика"
RECIPE.bCraftInventory = true
RECIPE.time = 45 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["plasticova_butilka"] = 2,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["plastik_o"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор пластиковой бутыли"
RECIPE.model = "models/hlvr/props/bottles/waterbottle_broken.mdl"
RECIPE.category = "Разборка пластика"
RECIPE.bCraftInventory = true
RECIPE.time = 75 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["plasticova_banka"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["plastik_o"] = 2,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор пустой банки"
RECIPE.model = "models/props_nunk/popcan01a.mdl"
RECIPE.category = "Разборка метала"
RECIPE.bCraftInventory = true
RECIPE.time = 30 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["empty_can"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_r"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор банки с краской"
RECIPE.model = "models/props_se/storage/paintbucket01.mdl"
RECIPE.category = "Разборка пластика"
RECIPE.bCraftInventory = true
RECIPE.time = 80 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["can_paint"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["plastik_o"] = 3,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор бутылки с отбеливателем"
RECIPE.model = "models/hlvr/props/bottles/washing_detergent_bottle001.mdl"
RECIPE.category = "Разборка пластика"
RECIPE.bCraftInventory = true
RECIPE.time = 70 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["bottle_bleach"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["plastik_o"] = 2,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор вентилятора"
RECIPE.model = "models/union/props/fan.mdl"
RECIPE.category = "Разборка приборов"
RECIPE.bCraftInventory = true
RECIPE.time = 75 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["fan"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_r"] = 8,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор карманных часов"
RECIPE.model = "models/mosi/fallout4/props/junk/watch.mdl"
RECIPE.category = "Разборка приборов"
RECIPE.bCraftInventory = true
RECIPE.time = 75 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["pocket_watch"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["orgsteklo"] = 1,
	["metal_o"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор черепашки"
RECIPE.model = "models/willardnetworks/skills/turtle.mdl"
RECIPE.category = "Разборка ткани"
RECIPE.bCraftInventory = true
RECIPE.time = 60 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["shell"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["tkan_g"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор тостера"
RECIPE.model = "models/mosi/fallout4/props/junk/toaster.mdl"
RECIPE.category = "Разборка приборов"
RECIPE.bCraftInventory = true
RECIPE.time = 85 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["toaster"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_r"] = 3,
	["wires"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор расчески"
RECIPE.model = "models/mosi/fallout4/props/junk/hairbrush.mdl"
RECIPE.category = "Разборка дерева"
RECIPE.bCraftInventory = true
RECIPE.time = 40 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["comb"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["derv_1"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор ржавой корзинки"
RECIPE.model = "models/mosi/fallout4/props/junk/shoppingbasket.mdl"
RECIPE.category = "Разборка метала"
RECIPE.bCraftInventory = true
RECIPE.time = 60 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["rusty_basket"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_r"] = 2,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор лупы"
RECIPE.model = "models/mosi/fallout4/props/junk/magnifyingglass.mdl"
RECIPE.category = "Разборка приборов"
RECIPE.bCraftInventory = true
RECIPE.time = 50 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["magnifying_glass"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["orgsteklo"] = 1,
	["derv_1"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор мехонического коня"
RECIPE.model = "models/mosi/fallout4/props/junk/buttercup_toy.mdl"
RECIPE.category = "Разборка метала"
RECIPE.bCraftInventory = true
RECIPE.time = 85 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["pony_toy"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["rezina_o"] = 1,
	["metal_r"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор кегли"
RECIPE.model = "models/mosi/fallout4/props/junk/bowlingpin01.mdl"
RECIPE.category = "Разборка дерева"
RECIPE.bCraftInventory = true
RECIPE.time = 65 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["skittle"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["derv_1"] = 3,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор герба царя"
RECIPE.model = "models/union/props/crest_golden.mdl"
RECIPE.category = "Разборка метала"
RECIPE.bCraftInventory = true
RECIPE.time = 100 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["coat_kign"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_r"] = 4,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор жетона с волком"
RECIPE.model = "models/union/props/crest_wolf.mdl"
RECIPE.category = "Разборка метала"
RECIPE.bCraftInventory = true
RECIPE.time = 80 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["token_wolf"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_r"] = 2,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор жетона с фениксом"
RECIPE.model = "models/union/props/crest_eagle.mdl"
RECIPE.category = "Разборка метала"
RECIPE.bCraftInventory = true
RECIPE.time = 80 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["token_phoenix"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_r"] = 2,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Разбор костыля"
RECIPE.model = "models/mosi/fnv/props/junk/crutches.mdl"
RECIPE.category = "Разборка метала"
RECIPE.bCraftInventory = true
RECIPE.time = 90 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["crutch"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["metal_r"] = 3,
	["derv_1"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["hr"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Изготовление фильтра"
RECIPE.model = "models/willardnetworks/props/sovietfilter.mdl"
RECIPE.category = "Воздух"
RECIPE.bCraftInventory = true
RECIPE.time = 120 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["metal_o"] = 1,
	["tkan_o"] = 1,
	["xim_d"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 5
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["gasmaskfilter"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Изготовление противогаза"
RECIPE.model = "models/willardnetworks/clothingitems/head_gasmask.mdl"
RECIPE.category = "Воздух"
RECIPE.bCraftInventory = true
RECIPE.time = 250 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["rezina_o"] = 3,
	["orgsteklo"] = 1,
	["nit_2"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 15
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["gazik"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.1
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Изготовление дозиметра"
RECIPE.model = "models/illusion/eftcontainers/geigercounter.mdl"
RECIPE.category = "Воздух"
RECIPE.bCraftInventory = true
RECIPE.time = 400 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["plastik_o"] = 2,
	["pressure_gauge"] = 1,
	["met_plata"] = 1,
	["orgsteklo"] = 1,
	["wires"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
entretien = 30
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["dosimetr"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["stol"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
entretien = 0.2
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

RECIPE = {}
RECIPE.name = "Изготовление шприца для инъекций"
RECIPE.model = "models/willardnetworks/syringeemptyy.mdl"
RECIPE.category = "Медицина"
RECIPE.bCraftInventory = true
RECIPE.time = 140 -- [ВРЕМЯ КРАФТА]
RECIPE.requirements = { -- [ПРЕДМЕТЫ ДЛЯ КРАФТА]
	["smola"] = 2,
	["metal_o"] = 1,
}
RECIPE.skill = { -- [ТРЕБУЕМЫЙ СКИЛ ДЛЯ КРАФТА]
med = 0
}
RECIPE.results = { -- [РЕЗУЛЬТАТ КРАФТА]
	["syrige"] = 1,
}
RECIPE.workbench = { -- [ВЫБОР СТАНКА]
  ["rep"] = true
}
RECIPE.boost = { -- [ПРОКАЧКА СКИЛ]
med = 0.0
}
PLUGIN.craft.Register(RECIPE)

--════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--