local PLUGIN = PLUGIN

AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_gmodentity"
ENT.PrintName = "Терминал Администрации"
ENT.Category = "HL2 RP | PA System"
ENT.Spawnable = true
ENT.AdminOnly = true
ENT.chatClass = "pa"
ENT.displayPrefix = ""

ENT.displayTitle = nil



ENT.Backgrounds = {
    ["idle"] = Color(0, 102, 34, 100), -- dim green
    ["inUse"] = Color(0, 153, 51, 100), -- lit green
    ["angry"] = Color(210, 20, 20, 100), -- red
    ["disabled"] = Color(0, 0, 0, 150) -- black
}

ENT.Fonts = {
    ["idle"] = Color(0, 179, 60), -- green
    ["inUse"] = Color(0, 179, 60), -- light green
    ["angry"] = Color(239, 87, 87), -- red
    ["disabled"] = Color(255, 255, 255) -- white
}

function ENT:SetupDataTables()
    self:NetworkVar("Bool", 0, "BeingUsed")
    self:NetworkVar("Bool", 1, "Angry")
    self:NetworkVar("Bool", 2, "IsEnabled")

    self:NetworkVar("Int", 0, "Cooldown")
    self:NetworkVar("String", 0, "DisplayTitle")
    if (SERVER) then
		self:NetworkVarNotify("BeingUsed", self.OnChangeUsing)
	end
end

if (SERVER) then
    function ENT:Initialize()
        self:SetIsEnabled(true)
        self:SetModel("models/props_combine/breenconsole.mdl")
        self:SetSolid(SOLID_VPHYSICS)
        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_VPHYSICS)
        self:SetUseType(SIMPLE_USE)
        local phys = self:GetPhysicsObject()
        phys:EnableMotion(false)
        self.displayTitle = self.displayTitle or PLUGIN:GenerateRandomTitle(self.displayPrefix)
        self:SetDisplayTitle(self.displayTitle)
        PLUGIN:SaveTerminals()
        local owner = self:GetOwner()

        
    end



    function ENT:Anger()
        self:SetAngry(true)
        self:EmitSound("buttons/combine_button2.wav")
        timer.Simple(2, function()
            self:SetAngry(false)
        end)
    end

    function ENT:OnRemove()
        if(!ix.shuttingDown) then
            PLUGIN:SaveTerminals()
        end
    end

    function ENT:UserIsPermitted(client)
        
    end

    function ENT:Use(client)


        if(client:KeyDown(IN_SPEED)) then
            if(client:GetCharacter():IsCombine()) then
                self:SetIsEnabled(!self:GetIsEnabled())
                local sound = self:GetIsEnabled() and "buttons/combine_button1.wav" or "buttons/combine_button2.wav"
                self:EmitSound(sound)
                local action = self:GetIsEnabled() and "enabled" or "disabled"
                ix.log.Add( client, "paConsoleToggle", action, self:GetDisplayTitle() )
                Schema:AddCombineDisplayMessage(self:GetDisplayTitle() .. " " .. action .. " by " .. client:Name() .. ".", Color(0, 255, 255), nil, nil, "terminal")
                return
            end
        end

        if(self:GetIsEnabled() == false) then
            self:EmitSound("buttons/combine_button2.wav")
            
            return
        end
        if(self.nextUseTime and self.nextUseTime > CurTime()) then self:EmitSound("buttons/combine_button2.wav") return end
        if(self:GetAngry()) then return end
        if(self:GetBeingUsed()) then client:Notify("This console is already in use!") return end
        local character = client:GetCharacter()
        local inventory = character:GetInventory()
        local canUse = inventory:HasItem("pakey")


        if (!canUse) then
            self:SetAngry(true)
            self:EmitSound("buttons/combine_button2.wav")
            timer.Simple(2, function()
                self:SetAngry(false)
            end)
            return
        end
        self:SetBeingUsed(true)
        self:EmitSound("buttons/combine_button7.wav")
        net.Start("paConsole")
        net.WriteString(self.chatClass)
        net.Send(client)

        net.Receive("finishPAConsole", function()
            self:SetBeingUsed(false)
            m = net.ReadString()
            
            if(#m > 1 and PLUGIN:ValidateMessage(client, m, true) and !PLUGIN.messageInProgress) then
                self:SetCooldown(ix.config.Get("Cooldown", 60))
                self.nextUseTime = CurTime() + ix.config.Get("Cooldown", 60) 
                timer.Create("paConsoleCooldown" .. tostring(self:GetPos().x * client:GetPos().y + math.random(0, 3)), 1, ix.config.Get("Cooldown", 60), function()
                    self:SetCooldown(self:GetCooldown() - 1)
                end)
            end
            self:EmitSound("buttons/button15.wav")
        end)
    end


else
    function ENT:Draw()

        self:DrawModel()
        local textToDisplay = self:GetBeingUsed() and "В ПРОЦЕССЕ" or "ГОТОВО К РАБОТЕ"

        if(self:GetIsEnabled() == false) then
            textToDisplay = "СИСТЕМА ОФФЛАЙН"
        elseif(self:GetAngry()) then
            textToDisplay = "ТРЕБУЕТСЯ КЛЮЧ ДОСТУПА"
        elseif(self:GetCooldown() > 0) then
            local mins = math.floor(self:GetCooldown() / 60)
            local secs = self:GetCooldown() % 60
            textToDisplay = "ПЕРЕЗАГРУЗКА: " .. string.format("%02d", mins) .. ":" .. string.format("%02d", secs)
        elseif(self:GetBeingUsed()) then
            textToDisplay = "В ПРОЦЕССЕ"
        end

        local fontColor = self.Fonts["idle"]
        local colorBG = self.Backgrounds["idle"]

        if(self:GetIsEnabled() == false) then
            colorBG = self.Backgrounds["disabled"]
            fontColor = self.Fonts["disabled"]
        elseif(self:GetBeingUsed()) then
            colorBG = self.Backgrounds["inUse"]
            fontColor = self.Fonts["inUse"]
        elseif(self:GetAngry() or self:GetCooldown() > 0) then
            colorBG = self.Backgrounds["angry"]
            fontColor = self.Fonts["angry"]
        end
 
        -- start 2d3d
        local pos = self:GetPos()
        local ang = self:GetAngles()
        ang = Angle(0, ang.y - 0, 42.5)
        cam.Start3D2D(pos + self:GetUp() * 43.6, ang, 0.05)
        
        draw.RoundedBox(0, -175, -120, 285, 125, colorBG)
        draw.DrawText(self:GetDisplayTitle(), "ixMediumFont", -170, -120, fontColor, TEXT_ALIGN_LEFT)
        draw.DrawText(textToDisplay, "ixMediumFont", -30, -20, fontColor, TEXT_ALIGN_CENTER)
        cam.End3D2D()

    end
end