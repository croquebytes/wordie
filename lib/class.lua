-- lib/class.lua
-- Tiny inheritance helper with proper __call propagation

local Class = {}
Class.__index = Class

-- called when you do: MyClass(...)
setmetatable(Class, {
  __call = function(cls, ...)
    local self = setmetatable({}, cls)
    if self.init then self:init(...) end
    return self
  end
})

function Class:extend()
  local cls = {}
  -- copy fields from parent
  for k, v in pairs(self) do
    if k:sub(1,2) ~= "__" then
      cls[k] = v
    end
  end
  cls.__index = cls
  -- IMPORTANT: keep the same metatable chain so __call survives
  setmetatable(cls, getmetatable(self) or self)
  return cls
end

return Class
