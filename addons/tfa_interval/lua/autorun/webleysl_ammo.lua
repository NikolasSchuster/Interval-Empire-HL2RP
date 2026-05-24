function AddAmmoType(name, text)
game.AddAmmoType({name = name,
dmgtype = DMG_BULLET})

if CLIENT then
language.Add(name .. "_ammo", text)
end
end

AddAmmoType(".455 W&S Auto", ".455 W&S Auto")
