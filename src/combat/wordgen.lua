WordGen = {}

function WordGen.draw(kind, n)
  if kind == "prefix" then return Rng.sample(Prefixes.pool, n) end
  if kind == "base"   then return Rng.sample(Bases.pool, n) end
  if kind == "suffix" then return Rng.sample(Suffixes.pool, n) end
  return {}
end

function WordGen.redrawOne(array, kind)
  local idx = love.math.random(1, #array)
  local newCard = WordGen.draw(kind, 1)[1]
  array[idx] = newCard
  return array
end

return WordGen
