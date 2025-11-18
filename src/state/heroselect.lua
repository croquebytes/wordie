-- src/state/heroselect.lua
-- Hero selection screen

HeroSelectState = State:extend()

function HeroSelectState:init()
  self.heroes = Heroes
  self.selected_index = 1
  self.scroll_offset = 0
end

function HeroSelectState:enter()
  -- Reset selection
  self.selected_index = 1
  self.scroll_offset = 0
end

function HeroSelectState:update(dt)
end

function HeroSelectState:draw()
  love.graphics.clear(0.1, 0.1, 0.15)

  local title = "SELECT YOUR HERO"
  Util.centerText(title, 30, 24)

  local start_y = 80
  local item_height = 60
  local visible_items = 7

  -- Draw visible heroes
  for i = 1, math.min(visible_items, #self.heroes) do
    local hero_index = i + self.scroll_offset
    if hero_index > #self.heroes then break end

    local hero = self.heroes[hero_index]
    local y = start_y + (i - 1) * item_height
    local is_selected = hero_index == self.selected_index

    -- Selection highlight
    if is_selected then
      love.graphics.setColor(0.3, 0.3, 0.5, 0.5)
      love.graphics.rectangle("fill", 40, y - 5, 720, item_height - 10, 5)
    end

    love.graphics.setColor(1, 1, 1)

    -- Hero name and base word
    love.graphics.print(string.format("%s - %s", hero.name, hero.base_word), 60, y)

    -- Playstyle
    love.graphics.setColor(0.7, 0.7, 0.7)
    love.graphics.print(hero.playstyle:gsub("_", " "), 60, y + 20)

    -- Evolution line
    love.graphics.setColor(0.5, 0.8, 1.0)
    local evolutions = table.concat(hero.evolutions, " → ")
    love.graphics.print("Evolves: " .. evolutions, 60, y + 38)

    love.graphics.setColor(1, 1, 1)
  end

  -- Instructions
  Util.centerText("[UP/DOWN] = Select  [ENTER] = Choose  [ESC] = Back", 550)

  -- Scroll indicator
  if #self.heroes > visible_items then
    love.graphics.setColor(0.5, 0.5, 0.5)
    local scroll_text = string.format("(%d/%d)", self.selected_index, #self.heroes)
    love.graphics.print(scroll_text, 740, start_y)
  end
end

function HeroSelectState:keypressed(key)
  if key == "escape" then
    Game:goto("title")
    return
  end

  if key == "up" then
    self.selected_index = self.selected_index - 1
    if self.selected_index < 1 then
      self.selected_index = #self.heroes
      self.scroll_offset = math.max(0, #self.heroes - 7)
    elseif self.selected_index <= self.scroll_offset then
      self.scroll_offset = math.max(0, self.scroll_offset - 1)
    end
  end

  if key == "down" then
    self.selected_index = self.selected_index + 1
    if self.selected_index > #self.heroes then
      self.selected_index = 1
      self.scroll_offset = 0
    elseif self.selected_index > self.scroll_offset + 7 then
      self.scroll_offset = math.min(#self.heroes - 7, self.scroll_offset + 1)
    end
  end

  if key == "return" or key == "space" then
    local selected_hero = self.heroes[self.selected_index]
    Game:goto("battle", selected_hero.id)
  end
end

return HeroSelectState
