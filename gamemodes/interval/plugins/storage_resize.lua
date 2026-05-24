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

ix.container.Register("models/props_se/new_mailbox_1.mdl", {
	name = "Маленькая картотека",
	description = "Маленькая металический картотека.",
	width = 6, -- ШИРИНА
	height = 4, -- ВЫСОТА
})

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

ix.container.Register("models/wn7new/advcrates/n7_drawer.mdl", {
	name = "Большая картотека",
	description = "Большой металический картотека.",
	width = 5, -- ШИРИНА
	height = 8, -- ВЫСОТА
})

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

ix.container.Register("models/wn7new/advcrates/n7_locker.mdl", {
	name = "Металлический шкафчик",
	description = "Простой металлический шкафчик.",
	width = 4, -- ШИРИНА
	height = 8, -- ВЫСОТА
})

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

ix.container.Register("models/props_se/propper/sovok_lockers_set_1.mdl", {
	name = "Большой металлический шкафчик",
	description = "Большой металлический шкафчик.",
	width = 8, -- ШИРИНА
	height = 9, -- ВЫСОТА
})

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

ix.container.Register("models/props_se/propper/sovok_furniture_komod.mdl", {
	name = "Тумбочка",
	description = "Деревянная тумбочка.",
	width = 6, -- ШИРИНА
	height = 4, -- ВЫСОТА
})

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

ix.container.Register("models/union/furniture/refrigerator01a.mdl", {
	name = "Холодильник",
	description = "Большой металический сейф.",
	width = 6, -- ШИРИНА
	height = 9, -- ВЫСОТА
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
	width = 8,
	height = 6,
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
	width = 8,
	height = 6,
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
	width = 8,
	height = 6,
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
	width = 8,
	height = 6,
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
	width = 6,
	height = 5
})

--═════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════════--

ix.container.Register("models/props_se/propper/framed_crate_static.mdl", {
	name = "Ящик",
	description = "Ящик для хранения вещей.",
	width = 5,
	height = 5
})