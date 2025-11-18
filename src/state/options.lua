-- src/state/options.lua
-- Options/Settings menu

OptionsState = State:extend()

function OptionsState:init()
  self.options = {
    { name = "Resume Game", action = "resume" },
    { name = "Return to Title", action = "title" },
    { name = "Quit Game", action = "quit" },
  }
  self.selected = 1
  self.return_state = nil
end

function OptionsState:enter(return_state)
  self.return_state = return_state or "title"
  self.selected = 1
end

function OptionsState:update(dt)
end

function OptionsState:draw()
  -- Semi-transparent overlay
  love.graphics.setColor(0, 0, 0, 0.8)
  love.graphics.rectangle("fill", 0, 0, 800, 600)

  -- Menu box
  love.graphics.setColor(0.2, 0.2, 0.3)
  love.graphics.rectangle("fill", 200, 150, 400, 300, 10)
  love.graphics.setColor(1, 1, 1)
  love.graphics.rectangle("line", 200, 150, 400, 300, 10)

  -- Title
  Util.centerText("OPTIONS", 180, 24)

  -- Menu items
  local start_y = 250
  local spacing = 60

  for i, option in ipairs(self.options) do
    local y = start_y + (i - 1) * spacing
    local is_selected = (i == self.selected)

    if is_selected then
      love.graphics.setColor(0.4, 0.4, 0.6, 0.5)
      love.graphics.rectangle("fill", 220, y - 10, 360, 50, 5)
    end

    love.graphics.setColor(1, 1, 1)
    local text = option.name
    if is_selected then
      text = "> " .. text .. " <"
    end
    Util.centerText(text, y + 10, 18)
  end

  -- Instructions
  love.graphics.setColor(0.7, 0.7, 0.7)
  Util.centerText("[UP/DOWN] Select  |  [ENTER] Confirm  |  [ESC] Resume", 520, 14)
  love.graphics.setColor(1, 1, 1)
end

function OptionsState:keypressed(key)
  if key == "escape" then
    -- Resume game
    Game:goto(self.return_state)
    return
  end

  if key == "up" then
    self.selected = self.selected - 1
    if self.selected < 1 then
      self.selected = #self.options
    end
  end

  if key == "down" then
    self.selected = self.selected + 1
    if self.selected > #self.options then
      self.selected = 1
    end
  end

  if key == "return" or key == "space" then
    local action = self.options[self.selected].action

    if action == "resume" then
      Game:goto(self.return_state)
    elseif action == "title" then
      Game:goto("title")
    elseif action == "quit" then
      love.event.quit()
    end
  end
end

function OptionsState:mousepressed(x, y, button)
  if button ~= 1 then return end

  -- Check if clicked on menu item
  local start_y = 250
  local spacing = 60

  for i, option in ipairs(self.options) do
    local item_y = start_y + (i - 1) * spacing
    if x >= 220 and x <= 580 and y >= item_y - 10 and y <= item_y + 40 then
      self.selected = i
      -- Execute immediately on click
      local action = option.action
      if action == "resume" then
        Game:goto(self.return_state)
      elseif action == "title" then
        Game:goto("title")
      elseif action == "quit" then
        love.event.quit()
      end
      return
    end
  end
end

return OptionsState
