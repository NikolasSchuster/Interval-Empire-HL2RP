if (character and item and item.base == "base_book") then
	local owner = item:GetData("owner", 0)

	if ((owner == 0 or owner == character:GetID()) and text:len() > 0) then
		item:SetText(text, character)
	end
end