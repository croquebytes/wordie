Game = {
  state = nil,
  states = {},
  font = nil,
}

function Game:load()
  love.math.setRandomSeed(os.time())
  self.font = love.graphics.newFont(16)
  love.graphics.setFont(self.font)

  -- Initialize asset system
  Assets:init()

  self.states["title"] = TitleState()
  self.states["heroselect"] = HeroSelectState()
  self.states["options"] = OptionsState()
  self.states["reward"] = RewardState()
  self.states["event"] = EventState()
  self.states["battle"] = BattleStateV2()  -- Use new battle system
  self:goto("title")
end

function Game:goto(name, ...)
  self.state = self.states[name]
  assert(self.state, "Unknown state: "..tostring(name))
  if self.state.enter then self.state:enter(...) end
end

function Game:update(dt)
  Timer.update(dt)
  if self.state and self.state.update then self.state:update(dt) end
end

function Game:draw()
  if self.state and self.state.draw then self.state:draw() end
end

function Game:keypressed(key)
  -- Let states handle their own escape behavior
  if self.state and self.state.keypressed then self.state:keypressed(key) end
end

function Game:mousepressed(x, y, button)
  if self.state and self.state.mousepressed then
    self.state:mousepressed(x, y, button)
  end
end

return Game
