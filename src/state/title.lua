TitleState = State:extend()

function TitleState:draw()
  Util.centerText("WORD BOUND", 100, 32)
  Util.centerText("A Roguelike Word-Crafting Adventure", 140)
  Util.centerText("Press [ENTER] to Select Hero", 220)
  Util.centerText("Q/W: cycle prefix  |  A/S: cycle base  |  Z/X: cycle suffix  |  SPACE: attack", 280)

  love.graphics.setColor(0.5, 0.5, 0.5)
  Util.centerText("Combine PREFIX + BASE + SUFFIX to create powerful spells", 350)
  love.graphics.setColor(1, 1, 1)
end

function TitleState:keypressed(key)
  if key == "return" or key == "kpenter" then
    Game:goto("heroselect")
  end
end

return TitleState
