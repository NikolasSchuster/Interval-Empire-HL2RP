
AddCSLuaFile()

local PLUGIN = PLUGIN

ENT.Type = "anim"
ENT.PrintName = "Рацион Купонный"
ENT.Category = "HL2 RP"
ENT.Spawnable = true
ENT.AdminOnly = true
ENT.PhysgunDisable = true
ENT.bNoPersist = true

ENT.Displays = {
	[1] = {"ОЖИДАНИЕ", color_white, true},
	[2] = {"ПРОВЕРКА", Color(255, 200, 0)},
	[3] = {"ВЫДАЧА", Color(0, 255, 0)},
	[4] = {"ПРЕВЫШ. ЛИМИТ", Color(255, 0, 0)},
	[5] = {"ПОДОЖДИТЕ", Color(255, 200, 0)},
	[6] = {"ВЫКЛЮЧЕНО", Color(255, 0, 0), true},
	[7] = {"ОЖИДАНИЕ", Color(255, 0, 0)},
	[8] = {"ПОДГОТОВКА", Color(0, 255, 0)},
	[9] = {"ОШИБКА", Color(255, 0, 0)},
	[10] = {"ЗАВЕРШЕНО", Color(0, 255, 0)}
}

local INSERT_ID = 1
local CHECKING = 2
local DISPENSING = 3
local FREQ_LIMIT = 4
local WAIT = 5
local OFFLINE = 6
local INSERT_ID_RED = 7
local PREPARING = 8
local INVALID_CID = 9

-- INSERT_ID |-> CHECKING |-> PREPARING -> DISPENSING -> WAIT -> INSERT_ID
--			 |			  |-> FREQ LIMIT -- used too quickly (ration interval)
--			 |-> INSERT_ID_RED -- no CID in inv
--			 |-> OFFLINE -- dispenser turned off
-- INVALID_CID: selected CID not instanced server side; should never happen but sanity check

function ENT:SetupDataTables()
	self:NetworkVar("Int", 0, "Display")
	self:NetworkVar("Bool", 1, "Enabled")
end

if (SERVER) then
	function ENT:SpawnFunction(client, trace)
		local dispenser = ents.Create("ix_rationdispenser")

		dispenser:SetPos(trace.HitPos)
		dispenser:SetAngles(trace.HitNormal:Angle())
		dispenser:Spawn()
		dispenser:Activate()
		dispenser:SetEnabled(true)

		Schema:SaveRationDispensers()
		return dispenser
	end

	function ENT:Initialize()
		self:SetModel("models/props_junk/watermelon01.mdl")
		self:SetSolid(SOLID_VPHYSICS)
		self:SetMoveType(MOVETYPE_VPHYSICS)
		self:DrawShadow(false)
		self:SetUseType(SIMPLE_USE)
		self:SetDisplay(INSERT_ID)
		self:SetEnabled(true)

		self.dispenser = ents.Create("prop_dynamic")
		self.dispenser:SetModel("models/props_combine/combine_dispenser.mdl")
		self.dispenser:SetPos(self:GetPos())
		self.dispenser:SetAngles(self:GetAngles())
		self.dispenser:SetParent(self)
		self.dispenser:Spawn()
		self.dispenser:Activate()
		self:DeleteOnRemove(self.dispenser)

		self.dummy = ents.Create("prop_physics")
		self.dummy:SetModel("models/weapons/w_package.mdl")
		self.dummy:SetPos(self:GetPos())
		self.dummy:SetAngles(self:GetAngles())
		self.dummy:SetMoveType(MOVETYPE_NONE)
		self.dummy:SetNotSolid(true)
		self.dummy:SetNoDraw(true)
		self.dummy:SetParent(self.dispenser, 1)
		self.dummy:Spawn()
		self.dummy:Activate()
		self:DeleteOnRemove(self.dummy)

		local physics = self.dispenser:GetPhysicsObject()
		physics:EnableMotion(false)
		physics:Sleep()

		self.canUse = true
		self.nextUseTime = CurTime()
	end

	function ENT:Use(client)
		if (!self.canUse or self.nextUseTime > CurTime()) then
			return
		end

		if client.CantUseRation then
			client:NotifyLocalized("Вам нужно подождать перед тем как вы сможете использовать это!..")
			return false
		end

		client.CantUseRation = true

		timer.Simple(10.2, function()
			if client then
				client.CantUseRation = false
			end
		end)

		if (client:Team() == FACTION_SERVERADMIN or client:IsCombine() or client:Team() == FACTION_ADMIN) then
			if (client:KeyDown(IN_SPEED)) then
				self:SetEnabled(!self:GetEnabled())
				self:EmitSound(self:GetEnabled() and "buttons/combine_button1.wav" or "buttons/combine_button2.wav")

				Schema:SaveRationDispensers()

				self.nextUseTime = CurTime() + 2

				ix.log.Add(client, "ixRationsToggleDispenser", self:GetEnabled())
				return
			end
		end

		if (!self:GetEnabled()) then
			self:DisplayError(OFFLINE)
			return
		end

		local character = client:GetCharacter()
		local idCards = character:GetInventory():GetItemsByUniqueID("cid")

		local givingItem = false
		for k, v in pairs(character:GetInventory():GetItems()) do
			if v.base == "base_coupons" then
				client:Notify("Вы получили предмет " .. ix.item.Get(v.reward).name .. " при помощи купона " .. v.name)
				-- character:GetInventory():Add(v.reward)
				self:SpawnRation(v.reward)
				v:Remove()

				self:SetDisplay(DISPENSING)

				givingItem = true
				break
			end
		end

		if givingItem then
			return
		end

		if (#idCards > 0) then
			-- display checking message
			self.canUse = false
			self:SetDisplay(CHECKING)
			self:EmitSound("ambient/machines/combine_terminal_idle2.wav")

			-- Check for citizen id(s)
			if (#idCards == 1) then
				idCards[1]:LoadOwnerGenericData(self.CheckIdCard, self.CheckIdError, client, self)
			else
				netstream.Start(client, "CIDSelectorDispenser", self)
			end
		else
			self:DisplayError(INSERT_ID_RED)
		end
	end

	netstream.Hook("SelectIDCardDispenser", function(client, idCard, cidName, entity)
		local idCardItem = ix.item.instances[idCard]
		if (idCardItem) then
			idCardItem:LoadOwnerGenericData(entity.CheckIdCard, entity.CheckIdError, client, entity)
		else
			entity:DisplayError(INVALID_CID)
		end
	end)

    netstream.Hook("SelectIDCardDispenserCoupon", function(client, idCard, cidName, entity)
        local idCardItem = ix.item.instances[idCard]
        if (idCardItem and client.ixCouponUsed) then
            if client:GetCharacter() then
                if client:GetCharacter():GetInventory() then
                    if client:GetCharacter():GetInventory():GetItemByID(client.ixCouponUsed) then
                        local couponItem = ix.item.instances[client.ixCouponUsed]
                        local couponAmount = couponItem.amount or 0
                        idCardItem:LoadOwnerGenericData(entity.CheckIdCardCoupon, entity.CheckIdError, client, entity, couponAmount)

                        return
                    end
                end
            end
        end

        entity:DisplayError(INVALID_CID)
    end)

	function ENT:IDCardCheck(idCard, genericData, client, entity)
		if (idCard:GetData("active", false) == false) then
			entity:CreateCombineAlert(client, "ДЕАКТИВИРОВАННАЯ КАРТА БЫЛА ИСПОЛЬЗОВАНА В РАЗДАТЧИКЕ РАЦИОНОВ", FREQ_LIMIT)
			return false
		end

		local isBOL = genericData.bol
		local isAC = genericData.anticitizen
		if (isBOL or isAC) then
			local text = isBOL and "РАЗЫСКИВАЕМОЕ ЛИЦО ОБНАРУЖЕН ИСПОЛЬЗУЮЩИМ РАЗДАТЧИК РАЦИОНОВ" or "НАРУШИТЕЛЬ ОБНАРУЖЕН ИСПОЛЬЗУЮЩИМ РАЗДАТЧИК РАЦИОНОВ"
			entity:CreateCombineAlert(client, text, isAC and FREQ_LIMIT)
			-- only halt if isAC, allow it to continue for BOL
			if (isAC) then
				return false
			end
		end

		return true
	end

	function ENT.CheckIdCard(idCard, genericData, client, entity)
		if entity:IDCardCheck(idCard, genericData, client, entity) then
			entity:CheckRationTime(client, idCard, genericData)
		end
	end

	function ENT.CheckIdCardCoupon(idCard, genericData, client, entity, couponAmount)
		if entity:IDCardCheck(idCard, genericData, client, entity) then
			if (idCard:GetData("nextRationTime", 0) >= 60 * ix.config.Get("rationInterval")) then
				client:NotifyLocalized("Вам уже доступен рацион!")
				return false
			end

			entity:EmitSound("ambient/levels/labs/coinslot1.wav")
			timer.Simple(1, function()
				if IsValid(entity) then
					entity:EmitSound("Friends/friend_online.wav")
				end
			end)

			entity:SetDisplay(8)
			entity.canUse = false

			timer.Simple(2, function()
				if IsValid(entity) then
					entity:EmitSound("Friends/friend_join.wav")
					entity:SetDisplay(10)

					idCard:GiveCredits(couponAmount)

					if ix.item.instances[client.ixCouponUsed] then
						ix.item.instances[client.ixCouponUsed]:Remove()
					end

					client.ixCouponUsed = nil

					ix.log.Add(client, "ixRationsCoupon", couponAmount)

					timer.Simple(2, function()
						if IsValid(entity) then
							entity.canUse = true
							entity:SetDisplay(1)
						end
					end)
				end
			end)
		end
	end

	function ENT.CheckIdError(idCard, client, entity)
		entity:DisplayError(INVALID_CID)
		client.ixCouponUsed = nil
	end

	function ENT:CheckRationTime(client, idCard, genericData)
		if (!idCard:GetData("nextRationTime")) then
			idCard:SetData("nextRationTime", 60 * ix.config.Get("rationInterval"))
		end

		timer.Simple(math.random(1.8, 2.2), function()
			if (idCard:GetData("nextRationTime", 0) >= 60 * ix.config.Get("rationInterval")) then
				self:SetDisplay(PREPARING)
				self:EmitSound("ambient/machines/combine_terminal_idle3.wav")

				local ration = "ration"
				local maxCredits = ix.config.Get("rationCreditCap")
				local rationCredits = ix.config.Get("rationCredits", 10)

				if (genericData.combine) then
					rationCredits = rationCredits + 4
					maxCredits = maxCredits * ix.config.Get("rationLoyalistCapMult") * 2
					ration = "civil_protection_ration"
				elseif (genericData.socialCredits >= 200) then
					maxCredits = maxCredits * ix.config.Get("rationLoyalistCapMult")
					ration = "loyalist_ration"
				end

				local credits = idCard:GetCredits()
				local newCredits = math.max(credits, math.min(maxCredits, credits + rationCredits))
				idCard:SetCredits(newCredits + (genericData.wages or 0))

				if (newCredits <= credits) then
					if (genericData.wages and genericData.wages > 0) then
						client:NotifyLocalized("creditCapWages", genericData.wages)
					else
						client:NotifyLocalized("creditCapReached")
					end
				end

				ix.log.Add(client, "ixRationDispensing", newCredits - credits, genericData.wages or 0, ration)

				timer.Simple(10.2, function()
					idCard:SetData("nextRationTime", 0)
					self:SpawnRation(ration)
				end)

				local uniqueID = "ixDispenserTimer" .. client:UniqueID()
				if (!timer.Exists(uniqueID)) then
					PLUGIN:CreateRationTimer(client)
				end
			else
				self:DisplayError(FREQ_LIMIT)
				client:NotifyLocalized("Ваш следующий рацион будет доступен через "..math.Round( ((ix.config.Get("rationInterval", 0) * 60) - idCard:GetData("nextRationTime", 0)) / 60, 2).." часов")
			end
		end)
	end

	function ENT:SpawnRation(rationType)
		self:SetDisplay(DISPENSING)

		rationType = rationType or "ration"
		local releaseDelay = 1.2
		local itemTable = ix.item.Get(rationType)

		self.dummy:SetModel(itemTable:GetModel())
		self.dummy:SetNoDraw(false)
		self.dummy:Fire("SetParentAttachment", "package_attachment")

		self.dispenser:Fire("SetAnimation", "dispense_package")
		self:EmitSound("ambient/machines/combine_terminal_idle4.wav")

		timer.Simple(releaseDelay, function()
			ix.item.Spawn(rationType, self.dummy:GetPos(), function(item, entity)
				self.dummy:SetNoDraw(true)
			end, self.dummy:GetAngles())

			-- display cooldown notice
			timer.Simple(releaseDelay, function()
				self:SetDisplay(WAIT)
			end)

			-- make dispenser usable
			timer.Simple(releaseDelay + 4, function()
				self.canUse = true
				self:SetDisplay(INSERT_ID)
			end)
		end)
	end

	function ENT:CreateCombineAlert(client, message, error)
		local location = client:GetArea()
		if (location == "") then
			location = "НЕИЗВЕСТНАЯ ЛОКАЦИЯ"
		end

		Schema:AddImportantCombineDisplayMessage(message.." НА 10-20 "..location, Color(255, 0, 0, 255))
		if (error) then
			self:DisplayError(error)
		end
	end

	function ENT:DisplayError(id, length)
		id = id or 6
		length = length or 2

		self:SetDisplay(id)
		self:EmitSound("buttons/combine_button_locked.wav")
		self.canUse = false

		timer.Simple(length, function()
			self:SetDisplay(INSERT_ID)
			self.canUse = true
		end)
	end

	function ENT:OnRemove()
		if (!ix.shuttingDown) then
			Schema:SaveRationDispensers()
		end
	end

	netstream.Hook("ClosePanelsDispenser", function(client, entity)
		timer.Simple(1, function()
			if entity then
				entity.canUse = true
			end
		end)

		if entity then
			entity:SetDisplay(INSERT_ID)
			entity:EmitSound("ambient/machines/combine_terminal_idle1.wav")
		end
	end)
else
	surface.CreateFont("ixRationDispenser", {
		font = "Default",
		size = 20,
		weight = 800,
		extended = true,
		antialias = false
	})

	function ENT:Draw()
		local position, angles = self:GetPos(), self:GetAngles()
		local display = self:GetEnabled() and self.Displays[self:GetDisplay()] or self.Displays[6]

		angles:RotateAroundAxis(angles:Forward(), 90)
		angles:RotateAroundAxis(angles:Right(), 270)

		cam.Start3D2D(position + self:GetForward() * 7.6 + self:GetRight()*  8.5 + self:GetUp() * 3, angles, 0.1)
			render.PushFilterMin(TEXFILTER.NONE)
			render.PushFilterMag(TEXFILTER.NONE)

			surface.SetDrawColor(color_black)
			surface.DrawRect(10, 16, 153, 40)

			surface.SetDrawColor(60, 60, 60)
			surface.DrawOutlinedRect(9, 16, 155, 40)

			local alpha = display[3] and 255 or math.abs(math.cos(RealTime() * 2) * 255)
			local color = ColorAlpha(display[2], alpha)

			draw.SimpleText(display[1], "ixRationDispenser", 86, 36, color, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

			render.PopFilterMin()
			render.PopFilterMag()
		cam.End3D2D()
	end

	local function ExitCallback()
		netstream.Start("ClosePanelsDispenser", LocalPlayer().activeRationDispenser)
		LocalPlayer().activeRationDispenser = nil
	end
	local function SelectCallback(idCardID, cid, cidName, ent)
		netstream.Start("SelectIDCardDispenser", idCardID, cidName, ent)
	end

	netstream.Hook("CIDSelectorDispenser", function(entity)
		LocalPlayer().activeRationDispenser = entity

		local cidSelector = vgui.Create("CIDSelector")
		cidSelector.activeEntity = entity
		cidSelector.ExitCallback = ExitCallback
		cidSelector.SelectCallback = SelectCallback
	end)

	local function SelectCallbackCoupon(idCardID, cid, cidName, ent)
		netstream.Start("SelectIDCardDispenserCoupon", idCardID, cidName, ent)
	end

	netstream.Hook("CIDSelectorCoupon", function(entity, amount)
		LocalPlayer().activeRationDispenser = entity

		local cidSelector = vgui.Create("CIDSelector")
		cidSelector.activeEntity = entity
		cidSelector.ExitCallback = ExitCallback
		cidSelector.SelectCallback = SelectCallbackCoupon
	end)
end
