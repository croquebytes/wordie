Util = {}

function Util.clamp(x, lo, hi)
  return math.max(lo, math.min(hi, x))
end

function Util.centerText(text, y, w)
  local ww = w or love.graphics.getWidth()
  local font = love.graphics.getFont()
  local tw = font:getWidth(text)
  love.graphics.print(text, (ww - tw)/2, y)
end

return Util
