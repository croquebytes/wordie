UI = {}

function UI.panel(x,y,w,h)
  love.graphics.setColor(0.1,0.1,0.1,0.6)
  love.graphics.rectangle("fill", x,y,w,h, 6,6)
  love.graphics.setColor(1,1,1,1)
  love.graphics.rectangle("line", x,y,w,h, 6,6)
end

function UI.choiceBox(x,y,w,h,label,isSelected)
  if isSelected then
    love.graphics.setColor(0.2,0.4,0.2,0.9)
  else
    love.graphics.setColor(0.15,0.15,0.15,0.7)
  end
  love.graphics.rectangle("fill", x,y,w,h, 6,6)
  love.graphics.setColor(1,1,1,1)
  love.graphics.rectangle("line", x,y,w,h, 6,6)
  love.graphics.print(label, x+8, y+8)
end

return UI
