local inspect = function(v)
  if type(v) ~= "table" then return tostring(v) end
  local parts = {"{"}
  for k,val in pairs(v) do
    table.insert(parts, tostring(k) .. "=" .. inspect(val) .. ", ")
  end
  table.insert(parts, "}")
  return table.concat(parts, " ")
end
return inspect
