ITEM.name = 'Инструменты починки'
ITEM.model = Model('models/alyx_emptool_prop.mdl')
ITEM.width = 1
ITEM.height = 1
ITEM.description = 'Небольшая коробочка с инструментами для починки полей Альянса.'

ITEM.functions.Hack = {
  OnRun = function(item)
    local client = item.player
    local ent = item:get_terminal()
    local Interval = ix.plugin.list.ForceFields

    ent:hacked(false)
    Interval.PrintSuccess('Player: '..client:SteamID64()..'  :  Fixing "' ..ent.PrintName ..'" with ID: '..ent:GetNetVar('id') )
    return true
  end,
  OnCanRun = function(item)
    return not IsValid(item.entity) and IsValid(item:get_terminal()) -- IsValid(item:get_terminal())
  end,
}

function ITEM:get_terminal()
  local data = {}
  data.start = self.player:GetShootPos()
  data.endpos = data.start + self.player:GetAimVector() * 84
  data.filter = {self.player, self}

  local trace = util.TraceLine(data)
  local entity = trace.Entity

  if (IsValid(entity) and entity:GetClass() == 'ix_forcefield_terminal') then
    return entity
  end
end