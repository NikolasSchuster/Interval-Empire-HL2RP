--[[
	ix.container.Register(model, {
		name = "Crate",
		description = "A simple wooden create.",
		width = 4,
		height = 4,
		locksound = "",
		opensound = ""
	})
]]--
--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

ix.container.Register("models/willardnetworks/safe.mdl", {
	name = "Сейф",
	description = "Большой металический сейф.",
	width = 7, -- ШИРИНА
	height = 7, -- ВЫСОТА
})

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

ix.container.Register("models/props_wasteland/controlroom_filecabinet001a.mdl", {
	name = "Маленькая картотека",
	description = "Маленькая металический картотека.",
	width = 4, -- ШИРИНА
	height = 5, -- ВЫСОТА
})

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

ix.container.Register("models/props_wasteland/controlroom_filecabinet002a.mdl", {
	name = "Большая картотека",
	description = "Маленькая металический картотека.",
	width = 5, -- ШИРИНА
	height = 9, -- ВЫСОТА
})

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

ix.container.Register("models/wn7new/advcrates/n7_locker.mdl", {
	name = "Металлический шкафчик",
	description = "Простой металлический шкафчик.",
	width = 4, -- ШИРИНА
	height = 9, -- ВЫСОТА
})

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

ix.container.Register("models/props_wasteland/controlroom_storagecloset001a.mdl", {
	name = "Большой металлический шкафчик",
	description = "Большой металлический шкафчик.",
	width = 10, -- ШИРИНА
	height = 12, -- ВЫСОТА
})

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

ix.container.Register("models/props_se/propper/sovok_furniture_komod.mdl", {
	name = "Тумбочка",
	description = "Деревянная тумбочка.",
	width = 8, -- ШИРИНА
	height = 6, -- ВЫСОТА
})

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

ix.container.Register("models/union/furniture/refrigerator01a.mdl", {
	name = "Холодильник",
	description = "Большой металический сейф.",
	width = 7, -- ШИРИНА
	height = 10, -- ВЫСОТА
})

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

ix.container.Register("models/union/furniture/chamber01a.mdl", {
	name = "Большой холодильник",
	description = "Огромный Холодильник туда поместится даже человек.",
	width = 10, -- ШИРИНА
	height = 12, -- ВЫСОТА
})

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

ix.container.Register("models/items/ammocrate_smg1.mdl", {
	name = "Ящик с боеприпасами",
	description = "Тяжелый ящик с боеприпасами.",
	width = 10,
	height = 7,
	OnOpen = function(entity, activator)
		local closeSeq = entity:LookupSequence("Close")
		entity:ResetSequence(closeSeq)

		timer.Simple(2, function()
			if (entity and IsValid(entity)) then
				local openSeq = entity:LookupSequence("Open")
				entity:ResetSequence(openSeq)
			end
		end)
	end
})

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

ix.container.Register("models/hls/alyxports/combine_locker.mdl", {
	name = "Малый хромированный ящик Союза",
	description = "Небольшой хромированный ящик со светодиодами",
	width = 5,
	height = 4,
	OnOpen = function(entity, activator)
		local closeSeq = entity:LookupSequence("Close")
		entity:ResetSequence(closeSeq)

		timer.Simple(2, function()
			if (entity and IsValid(entity)) then
				local openSeq = entity:LookupSequence("Open")
				entity:ResetSequence(openSeq)
			end
		end)
	end
})

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

ix.container.Register("models/hls/alyxports/combine_locker_standing.mdl", {
	name = "Большой хромированный ящик Союза",
	description = "Большой хромированный ящик со светодиодами",
	width = 6,
	height = 8,
	OnOpen = function(entity, activator)
		local closeSeq = entity:LookupSequence("Close")
		entity:ResetSequence(closeSeq)

		timer.Simple(2, function()
			if (entity and IsValid(entity)) then
				local openSeq = entity:LookupSequence("Open")
				entity:ResetSequence(openSeq)
			end
		end)
	end
})

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

ix.container.Register("models/items/ammocrate_rockets.mdl", {
	name = "Ящик с боеприпасами",
	description = "Тяжелый ящик с боеприпасами.",
	width = 10,
	height = 7,
	OnOpen = function(entity, activator)
		local closeSeq = entity:LookupSequence("Close")
		entity:ResetSequence(closeSeq)

		timer.Simple(2, function()
			if (entity and IsValid(entity)) then
				local openSeq = entity:LookupSequence("Open")
				entity:ResetSequence(openSeq)
			end
		end)
	end
})

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

ix.container.Register("models/items/ammocrate_ar2.mdl", {
	name = "Ящик с боеприпасами",
	description = "Тяжелый ящик с боеприпасами.",
	width = 10,
	height = 7,
	OnOpen = function(entity, activator)
		local closeSeq = entity:LookupSequence("Close")
		entity:ResetSequence(closeSeq)

		timer.Simple(2, function()
			if (entity and IsValid(entity)) then
				local openSeq = entity:LookupSequence("Open")
				entity:ResetSequence(openSeq)
			end
		end)
	end
})

ix.container.Register("models/items/ammocrate_grenade.mdl", {
	name = "Ящик с боеприпасами",
	description = "Тяжелый ящик с боеприпасами.",
	width = 10,
	height = 7,
	OnOpen = function(entity, activator)
		local closeSeq = entity:LookupSequence("Close")
		entity:ResetSequence(closeSeq)

		timer.Simple(2, function()
			if (entity and IsValid(entity)) then
				local openSeq = entity:LookupSequence("Open")
				entity:ResetSequence(openSeq)
			end
		end)
	end
})

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

ix.container.Register("models/props_forest/footlocker01_closed.mdl", {
	name = "Сундучок",
	description = "Небольшой сундук для хранения вещей.",
	width = 7,
	height = 5
})

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

ix.container.Register("models/props_se/propper/framed_crate_static.mdl", {
	name = "Ящик",
	description = "Ящик для хранения вещей.",
	width = 7,
	height = 7
})

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

ix.container.Register("models/willardnetworks/skills/explosive_material.mdl", {
	name = "Маленький ящик",
	description = "Ящик, созданный из особых материалов, невозможно взломать или разрушить.",
	width = 6,
	height = 6
})

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

ix.container.Register("models/willardnetworks/skills/toolkit.mdl", {
	name = "Средний ящик",
	description = "Ящик, созданный из особых материалов, невозможно взломать или разрушить.",
	width = 10,
	height = 10
})

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

ix.container.Register("models/props_se/junk/metal_case_static.mdl", {
	name = "Большой ящик",
	description = "Ящик, созданный из особых материалов, невозможно взломать или разрушить.",
	width = 15,
	height = 15
})

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--