

AddCSLuaFile()

ENT.Base = "base_entity"
ENT.Type = "anim"
ENT.PrintName = "Гражданский терминал CID"
ENT.Category = "НЕ СОХРАНЯТЬ"
ENT.Spawnable = true
ENT.RenderGroup = RENDERGROUP_BOTH

if SERVER then
    function ENT:Initialize()
        self:SetModel("models/props_c17/consolebox01a.mdl")
        self:SetSolid(SOLID_VPHYSICS)
        self:SetUseType(SIMPLE_USE)
        self.nextUseTime = 0
        self.inUseBy = nil
        self.inMenu = false
    end

    function ENT:Use(user)
        if not IsValid(user) or not user:IsPlayer() then return end

        if CurTime() < self.nextUseTime then
            user:Notify("Терминал перезагружается, подождите.")
            return
        end

        -- Если уже используется другим игроком
        if IsValid(self.inUseBy) and self.inUseBy ~= user then
            user:Notify("Терминал уже используется.")
            return
        end

        self.nextUseTime = CurTime() + 2
        self.inUseBy = user
        self.inMenu = true

        -- Открываем интерфейс
        netstream.Start(user, "OpenCitizenTerminal")
    end

    -- Закрыть меню (вызывается с клиента)
    function ENT:CloseMenu(ply)
        if IsValid(ply) and self.inUseBy == ply then
            self.inUseBy = nil
            self.inMenu = false
            self.nextUseTime = CurTime() + 1
        end
    end

    -- Сброс при дисконнекте
    function ENT:OnRemove()
        if IsValid(self.inUseBy) then
            netstream.Start(self.inUseBy, "CloseCitizenTerminal")
            self.inUseBy = nil
        end
    end

    function ENT:Think()
        if IsValid(self.inUseBy) and not self.inUseBy:IsPlayer() then
            self.inUseBy = nil
            self.inMenu = false
        end
        self:NextThink(CurTime() + 1)
        return true
    end
else
    -- Клиентская часть: только отрисовка модели
    function ENT:Draw()
        self:DrawModel()
    end
end