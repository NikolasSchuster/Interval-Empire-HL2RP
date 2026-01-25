ITEM.name = "Workbench Base"
ITEM.description = "It is a workbench. Can only be picked up by the first person to place it."
ITEM.category = "Верстаки"
ITEM.isWorkbench = true


ITEM.postHooks.drop = function(item, result)
    if (item.player and !item:GetData("placer")) then
        item:SetData("placer", item.player:GetCharacter():GetID())
    end
end

function ITEM:OnEntityCreated(entity)
    timer.Simple(1, function()
        if (IsValid(entity)) then
            local physObj = entity:GetPhysicsObject()
            physObj:EnableMotion(false)
        end
    end)
end

function ITEM:OnEntityTakeDamage(entity, damage)
    return false
end