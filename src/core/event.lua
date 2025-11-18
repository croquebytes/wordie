Event = { listeners = {} }

function Event.on(name, fn)
  if not Event.listeners[name] then Event.listeners[name] = {} end
  table.insert(Event.listeners[name], fn)
end

function Event.emit(name, ...)
  local list = Event.listeners[name]
  if not list then return end
  for _,fn in ipairs(list) do fn(...) end
end

return Event
