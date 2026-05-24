-- This is the accessory list. It comes with accessories from a few add-ons (which can be enabled in accessory_addons.lua).
-- If you want to add a new accessory, you can use the SH_ACC:AddAccessory function.
-- To register an accessory, the id, model and slots are mandatory.
-- "id" is an unique identifier for the accessory.
-- "model" is the model of the accessory. Multi-model accessories are not supported.
-- "slots" are the slots that the accessory occupies. A slot may have only one accessory at a time (normally). An accessory can occupy multiple slots (a full face mask for example)
-- There are other settings such as:
-- "name", "price", "skin", "bodygroups", "material", "color", "scale", "canPurchase", "canSell",
-- "usergroups", "steamids", "jobs", "jobsexclude"
-- ...but these are optional.
-- After registering your entity, you need to set up an offset in accessory_offsets.lua

SH_SLOT_HEAD = 1
SH_SLOT_EYES = 2
SH_SLOT_MOUTH = 4
SH_SLOT_BACK = 8
SH_SLOT_NECK = 16
SH_SLOT_CHEST = 32
SH_SLOT_BELT = 64
SH_SLOT_RHAND = 128

SH_ACC.List = {}

local precached = {}

function SH_ACC:AddAccessory(id, data)
	local mdl = data.mdl
	local slots = data.slot or data.slots

	assert(id and id ~= "", "empty accessory id")
	assert(mdl and id ~= "", "empty model name")
	assert(slots and slots > 0, "unassigned slot")

	local name = data.name or "Accessory"
	local description = data.description or nil
	local price = data.price or 0

	local skin = data.skin or 0
	local bodygroups = data.bodygroups or {}
	local material = data.material or ""
	local color = data.color or Color(255, 255, 255)
	local scale = data.scale or 1
	local canPurchase = data.canPurchase or nil
	local canSell = data.canSell or nil
	local usergroups = data.usergroups or nil
	local steamids = data.steamids or nil
	local inGame = data.inGame or nil
	local isUnique = data.isUnique or nil
	local sequence = data.sequence or nil
	local dirtyOffset = data.dirtyOffset or nil

	local isCigarette = data.isCigarette or nil
	local cigAngles = data.cigAngles or nil
	local cigFov = data.cigFov or nil
	local item = data.item or nil
	local smokePosUp = data.smokePosUp or nil
	local smokePosFw = data.smokePosFw or nil
	local smokePosFPP = data.smokePosFPP or nil

	assert(self.List[id] == nil, "accessory with id '" .. id .. "' already exists")

	self.List[id] = {
		id = id,
		mdl = mdl:lower(),
		slots = slots,

		name = name,
		description = description,
		price = price,
		inGame = inGame,
		isUnique = isUnique,
		sequence = sequence,
		dirtyOffset = dirtyOffset,
		isCigarette = isCigarette,
		cigAngles = cigAngles,
		cigFov = cigFov,
		item = item,
		smokePosUp = smokePosUp,
		smokePosFw = smokePosFw,
		smokePosFPP = smokePosFPP,

		skin = skin,
		bodygroups = bodygroups,
		material = material,
		color = color,
		scale = scale,

		canPurchase = canPurchase,
		canSell = canSell,
		usergroups = usergroups,
		steamids = steamids,
	}

	if (!precached[mdl]) then
		util.PrecacheModel(mdl)
		precached[mdl] = true
	end

	return self.List[id]
end

function SH_ACC:GetAccessory(id)
	return self.List[id]
end

function SH_ACC:CopyAccessory(id, acc, data)
	local newacc = table.Copy(acc)
	for k, v in pairs (data) do
		newacc[k] = v
	end

	return self:AddAccessory(id, newacc)
end

local New = function(...)
	return SH_ACC:AddAccessory(...)
end

local Copy = function(...)
	return SH_ACC:CopyAccessory(...)
end

local a = New("cigarette1", {
    isCigarette = true,
    cigAngles = Angle(1, 0, 0),
    item = "cigarette",
	smokePosUp = 0,
	smokePosFPP = 9.1,

    isUnique = true,
    name = "Сигарета",
    price = 0,
    slot = SH_SLOT_MOUTH,
    showInInventory = true,
    mdl = "models/phycitnew.mdl"
})

New("cigarette_willard", {
    isCigarette = true,
    cigAngles = Angle(1, 0, 0),
    item = "cigarette_willard",
	smokePosUp = 0,
	smokePosFPP = 9.1,
    isUnique = true,
    name = "Обычная сигарета",
    price = 0,
    slot = SH_SLOT_MOUTH,
    showInInventory = true,
    mdl = "models/willardnetworks/cigarettes/cigarette.mdl"
})

New("cigar_cuban", {
    isCigarette = true,
    cigAngles = Angle(1, 0, 0),
    item = "cigar_cuban",
	smokePosUp = 0,
	smokePosFPP = 9.1,
    isUnique = true,
    name = "Кубинская сигара",
    price = 0,
    slot = SH_SLOT_MOUTH,
    showInInventory = true,
    mdl = "models/union/props/hartman_cigar_001.mdl"
})

New("pipe", {
    isCigarette = true,
    cigAngles = Angle(1, 0, 0),
    item = "pipe",
	smokePosUp = 0,
	smokePosFPP = 9.1,
    isUnique = true,
    name = "Курительная трубка",
    price = 0,
    slot = SH_SLOT_MOUTH,
    showInInventory = true,
    mdl = "models/hls/alyxports/tabletop_pipe.mdl"
})

SH_ACC.discount = 0.1

if not SH_ACC.discounted then
    for k, v in pairs(SH_ACC.List) do
        if not v.price or v.price <= 0 then continue end
        local perc = v.price * SH_ACC.discount
        local newPrice = v.price - perc

        SH_ACC.List[k].price = newPrice
    end

    SH_ACC.discounted = true
end