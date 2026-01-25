
ITEM.name = "Шаблон ключа"
ITEM.description = "Шаблон для создания копии ключа."
ITEM.model = "models/jaggedsprings/key2.mdl"
ITEM.width = 1
ITEM.height = 1
ITEM.category = "Инструменты"

function ITEM:GetName()
	if !self:GetData("padlockName", nil) then
		return self.name .. " (Blank)"
	else
		return self.name
	end
end

function ITEM:GetDescription()
	if !self:GetData("padlockName", nil) then
		return "A blank, uncut key - can have a pattern copied from another key to make a duplicate."
	else
		return self.description
	end
end

ITEM.functions.combine = {
	OnRun = function(cloned, data)
		local clonedTo = ix.item.instances[data[1]]
		if clonedTo:GetData("padlockName", nil) then return false end

		local name = cloned:GetData("padlockName", nil)

		clonedTo:SetData("padlockName", name)
		clonedTo:SetData("padlock", cloned:GetData("padlock", nil))

		cloned.player:Notify("Created a copy of key '" .. name .. "'.")

		return false
	end,
	OnCanRun = function(item, data)
		return item:GetData("padlockName", nil) != nil and item:GetData("padlock", nil) != nil
	end
}

if (CLIENT) then
	function ITEM:PopulateTooltip(tooltip)
		local linked = self:GetData("padlockName", nil)

		if linked then
			local font = "ixSmallFont"

			local info = tooltip:AddRowAfter("description", "info")
			local text = "Opens: " .. linked
			info:SetText(text)
			info:SetFont(font)
			info:SizeToContents()
		end
    end
end