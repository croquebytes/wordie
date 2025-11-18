local Enemies = {}

local defs = {
  slime = function(level)
    local hp = 35 + 5*level
    return {
      id = "slime",
      name = "Slime",
      hp = hp, maxhp = hp,
      atk = 6 + level,
      intent = "bonk"
    }
  end
}

function Enemies.make(id, level)
  return assert(defs[id], "Unknown enemy "..tostring(id))(level or 1)
end

return Enemies
