Rng = {}
function Rng.choice(t)
  return t[love.math.random(1, #t)]
end
function Rng.sample(t, n)
  local copy = {}
  for i,v in ipairs(t) do copy[i]=v end
  local out = {}
  for i=1, math.min(n, #copy) do
    local idx = love.math.random(1, #copy)
    table.insert(out, table.remove(copy, idx))
  end
  return out
end
return Rng
