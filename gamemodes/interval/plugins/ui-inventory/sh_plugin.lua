PLUGIN.name = "Inventory UI"

ix.util.Include("sv_plugin.lua")
ix.util.Include("sh_wepselect.lua")
ix.util.Include("libs/cl_httpmaterial.lua")
ix.util.Include("libs/sh_character.lua")
ix.util.Include("ui/cl_tab_inventory.lua")
ix.util.Include("ui/cl_inventory.lua")
ix.util.Include("ui/cl_plugin.lua")
ix.util.Include("ui/cl_skin.lua")

hook.Add("GetDefaultAttributePoints", "GetDefaultAttributePoints1", function(client, payload)
    return 30
end)

if (CLIENT) then
    ix.lang.AddTable("russian", {
        optInventoryUiSounds = "UI звуки инвентаря",
        optdInventoryUiSounds = "Включает UI звуки при перемещении предметов в инвентаре",
    })

    ix.option.Add("inventoryUiSounds", ix.type.bool, true, {
        category = "general"
    })

    ix.lang.AddTable("russian", {
        optDrawAmmoHUD = "Отображение интерфейса патронов"
    })
    
    ix.option.Add("drawAmmoHUD", ix.type.bool, false, {
        category = "general"
    })

    PLUGIN.Inspection = PLUGIN.Inspection or {}

    local PLUGIN = PLUGIN

    hook.Add("Think", "interval.InspectionLoading", function()
        local data = ix.data.Get("inspection", {}) or {}
        if not data or table.IsEmpty(data) then return end
        
        PLUGIN.Inspection = data

        print("Inspection: " .. table.Count(data) .. " items loaded")
        
        hook.Remove("Think", "interval.InspectionLoading")
    end)
end

PLUGIN.itemstochoice = {
    [1] = {ItemUID = "uniform_citizen_torso_15", price = 30},  
    [2] = {ItemUID = "uniform_citizen_torso_16", price = 30},  
    [3] = {ItemUID = "uniform_citizen_torso_3", price = 30},  
    [4] = {ItemUID = "uniform_citizen_torso_5", price = 30},  
    [5] = {ItemUID = "uniform_citizen_torso_6", price = 30},  
    [6] = {ItemUID = "uniform_citizen_torso_4", price = 30},  
    [7] = {ItemUID = "uniform_citizen_legs1", price = 20}, 
    [8] = {ItemUID = "uniform_citizen_legs4", price = 20},  
    [9] = {ItemUID = "uniform_citizen_legs10", price = 20},
    [10] = {ItemUID = "uniform_citizen_glasses_1", price = 10},  
    [11] = {ItemUID = "uniform_citizen_headgear2", price = 15},  
    [12] = {ItemUID = "uniform_citizen_headgear4", price = 15},  
    [13] = {ItemUID = "uniform_citizen_headgear1", price = 15},  
    [14] = {ItemUID = "uniform_citizen_hands1", price = 15},  
    [15] = {ItemUID = "ration_2", price = 30},   
    [16] = {ItemUID = "pot_pivo", price = 25},
    [17] = {ItemUID = "radio", price = 20},
    [18] = {ItemUID = "flashlight", price = 15},
    [19] = {ItemUID = "gazik", price = 35},   
    [20] = {ItemUID = "gasmaskfilter", price = 15},    
    [21] = {ItemUID = "littlebag", price = 45},
    [22] = {ItemUID = "paper_list", price = 10},
    [23] = {ItemUID = "coupon_priority", price = 50},
    [24] = {ItemUID = "coupon_basic", price = 25},
    [25] = {ItemUID = "tocen_5", price = 25},
}

ix.char.RegisterVar("skin", {
    field = "skin",
    alias = "Skin",
    customTitle = "// Скин персонажа",
    fieldType = ix.type.number,
    default = 0,
    index = 2,
    OnSet = function(self, value)
        local client = self:GetPlayer()

        if IsValid(client) and client:GetCharacter() == self then
            client:SetSkin(value)
        end

        self.vars.skin = value
    end,
    OnGet = function(self, default)
        return self.vars.skin or default
    end,
    OnValidate = function(self, value, payload)
        local faction = ix.faction.indices[payload.faction]

        -- Запрещаем выбор скина для фракции FACTION_CP
        if faction.skinChange == false then
            return true , "Выбор скина запрещен для этой фракции."
        end

        if not faction.skinChange then
            return false, "unknownError"
        end

        return value or 0
    end,
    ShouldDisplay = function(self, container, payload)
        local faction = ix.faction.indices[payload.faction]

        -- Не отображаем интерфейс выбора скина для фракции FACTION_CP
        if faction.skinChange == false then
            return false
        end

        return faction.skinChange or false
    end,
    OnDisplay = function(self, container, payload)
        local function EmitChange(pitch)
            LocalPlayer():EmitSound("weapons/ar2/ar2_empty.wav", 75, pitch or 150, 0.25)
        end

        local parent = container:GetParent():GetParent()
        local modelPanel = parent.descriptionModel
        local attributesModel = parent.attributesModel
        local factionModel = parent.factionModel

        if not IsValid(modelPanel) then return end

        local skinSelect = container:Add("ixChoiceButton")
        skinSelect:SetTall(50)
        skinSelect:SetText("Скин")
        skinSelect:Dock(TOP)
        skinSelect:DockMargin(8, 20, 0, 30)
        skinSelect:SetOptions({
            [1] = "1",
            [2] = "2",
            [3] = "3",
            [4] = "4",
            [5] = "5",
            [6] = "6",
            [7] = "7",
            [8] = "8",
            [9] = "9",
            [10] = "10",
        })
        -- skinSelect:GetLabel():SetFont("ixSmallFont")
        -- skinSelect:GetLabel():SetText("")
        -- skinSelect:SetMin(0)
        -- skinSelect:SetMax(10)
        -- skinSelect:SetValue(0)
        -- skinSelect.nextUpdate = 0

        function skinSelect:OnValueUpdated(this)
            payload:Set("skin", skinSelect.selected)

            attributesModel:SetModel(factionModel:GetModel(), 0, skinSelect.selected)
            attributesModel.Entity:SetSkin(skinSelect.selected)
            modelPanel:SetModel(factionModel:GetModel(), 0, skinSelect.selected)
            modelPanel.Entity:SetSkin(skinSelect.selected)
            factionModel:SetModel(factionModel:GetModel(), 0, skinSelect.selected)
            factionModel.Entity:SetSkin(skinSelect.selected)
        end

        local faction = ix.faction.indices[payload.faction]
        local models = faction:GetModels(LocalPlayer())

        modelPanel._SetModel = modelPanel._SetModel or modelPanel.SetModel
        attributesModel._SetModel = attributesModel._SetModel or attributesModel.SetModel
        factionModel._SetModel = factionModel._SetModel or factionModel.SetModel
        
        return skinSelect
    end,
})

ix.char.RegisterVar("selectedItems", {
    field = "selectedItems",
    fieldType = ix.type.text,
    default = {},
})

ix.char.RegisterVar("height", {
    field = "height",
    alias = "Height",
    customTitle = "// Рост персонажа",
    fieldType = ix.type.number,
    default = 0,
    index = 2,
    OnSet = function(self, value)
        local client = self:GetPlayer()

        if IsValid(client) and client:GetCharacter() == self then
            client:SetHeight(value)
        end

        self.vars.height = value
    end,
    OnGet = function(self, default)
        return self.vars.height or default
    end,
    OnValidate = function(self, value, payload)
        local faction = ix.faction.indices[payload.faction]

        return true
    end,
    ShouldDisplay = function(self, container, payload)
        local faction = ix.faction.indices[payload.faction]

        return true
    end,
    OnDisplay = function(self, container, payload)
        local function EmitChange(pitch)
            LocalPlayer():EmitSound("weapons/ar2/ar2_empty.wav", 75, pitch or 150, 0.25)
        end

        local parent = container:GetParent():GetParent()
        local modelPanel = parent.descriptionModel

        if not IsValid(modelPanel) then return end

        local heightSelect = container:Add("ixChoiceButton")
        heightSelect:SetTall(50)
        heightSelect:SetText("Рост")
        heightSelect:Dock(TOP)
        heightSelect:DockMargin(8, 20, 0, 30)
        heightSelect:SetOptions({
            [1] = "160",
            [2] = "165",
            [3] = "170",
            [4] = "175",
            [5] = "180",
            [6] = "185",
            [7] = "190",
        })
        -- skinSelect:GetLabel():SetFont("ixSmallFont")
        -- skinSelect:GetLabel():SetText("")
        -- skinSelect:SetMin(0)
        -- skinSelect:SetMax(10)
        -- skinSelect:SetValue(0)
        -- skinSelect.nextUpdate = 0

        function heightSelect:OnValueUpdated(this)
            payload:Set("height", heightSelect.selected)
        end

        local faction = ix.faction.indices[payload.faction]
        local models = faction:GetModels(LocalPlayer())

        modelPanel._SetModel = modelPanel._SetModel or modelPanel.SetModel
        return heightSelect
    end,
})

hook.Add("CharacterLoaded", "ixCharSkin", function( char )
  local client = char:GetPlayer()
  if char and char.vars and char.vars.skin then
    client:SetSkin( char.vars.skin )
  end
end)