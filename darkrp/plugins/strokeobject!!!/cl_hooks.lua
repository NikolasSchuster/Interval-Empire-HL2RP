--[[
         AstreaProject 2020
        Half-Life 2 RolePlay

        Contributor(s):
                        Selenter // https://steamcommunity.com/id/selenter/
]]--

local PLUGIN = PLUGIN

ix.option.Add("StrokeObject", ix.type.bool, true, {
    category = "performance"
})


PLUGIN.alpha = 0
PLUGIN.color_items = {
    ["base_weapons"] = Color(255,0,0),
    ["base_ammo"] = Color(255,0,0),
    ["base_food"] = Color(0,255,0),
    ["base_medical"] = Color(233,19,226),
    ["base_equip_weapon"] = Color(255,0,0)
}
PLUGIN.halo_tbl = {
    ["ix_item"] = {color = Color(255, 255, 255)},
    ["prop_door_rotating"] = {color = Color(237, 203, 62)},
    ["ix_container"] = {color = Color(237, 203, 62)},
    ["ix_rationdispenser"] = {color = Color(22, 98, 165)},
    ["ix_combinelock"] = {iscombine = true,color = Color(22, 98, 165)},
    ["ix_vendor"] = {color = Color(22, 98, 165)},
    ["ix_vendor_new"] = {color = Color(22, 98, 165)},
    ["ix_dissolver_terminal"] = {iscombine = true,color = Color(22, 98, 165)},
    ["ix_tree"] = {color = Color(22, 98, 165)},
    ["ix_rock"] = {color = Color(22, 98, 165)},
    ["ix_apparatus"] = {color = Color(237, 203, 62)},
    ["ix_bonfire"] = {color = Color(22, 98, 165)},
    ["ix_workbench"] = {color = Color(22, 98, 165)},
    ["ix_plate"] = {color = Color(22, 98, 165)},
    ["ix_stove"] = {color = Color(22, 98, 165)},
    ["ix_leaderboxes"] = {color = Color(237, 203, 62)},
    ["ix_ragdoll"] = {color = Color(255, 255, 255)},
    ["weed_pot"] = {color = Color(237, 203, 62)},
    ["ix_garbage"] = {color = Color(237, 203, 62)},
}

local object_entity = {}
local lastTraceEntity
function PLUGIN:PreDrawHalos()
    local client = LocalPlayer()
    local character = client:GetCharacter()
    local trace = client:GetEyeTrace()
    local pos = client:GetPos()

    if client:Alive() and character then
        if not ix.option.Get("StrokeObject", true) then goto retrieval end

        lastTraceEntity = trace.Entity

        for _, v in pairs(ents.FindInSphere(client:GetPos(), 2000)) do
            local entity = self.halo_tbl[v:GetClass()]
            if self.halo_tbl[v:GetClass()] then
                object_entity[v] = object_entity[v] or 0

                local entityPos = v:GetPos()
                if lastTraceEntity == v and pos:Distance(entityPos) <= 130 then
                    if entity.iscombine then
                        if client:IsCombine() then
                            object_entity[v] = Lerp(FrameTime() * 3, object_entity[v], 255)
                        end
                    else
                        object_entity[v] = Lerp(FrameTime() * 3, object_entity[v], 255)
                    end
                else
                    object_entity[v] = Lerp(FrameTime() * 3, object_entity[v], 0)
                end
            end
        end

        for entity, alpha in pairs(object_entity) do
            if alpha > 2 and IsValid(entity) then
                local entityClass = entity:GetClass()
                local objectColor = self.halo_tbl[entityClass].color

                if entityClass == "ix_item" then
                    local itemBase = entity:GetItemTable().base
                    local itemColor = self.color_items[itemBase]

                    if itemColor then
                        objectColor = itemColor
                    end
                end

                halo.Add({entity}, ColorAlpha(objectColor, alpha), 2, 2, 2, true, false )
            end
        end

        ::retrieval::
    end
end