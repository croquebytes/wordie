-- src/state/event.lua
-- Event screen system for special encounters

EventState = State:extend()

function EventState:init()
  self.events = require("data.events")
  self.current_event = nil
  self.selected_option = 1
  self.callback = nil
end

function EventState:enter(event_id, deck, callback)
  -- Find event by ID
  self.current_event = nil
  for _, event in ipairs(self.events) do
    if event.id == event_id then
      self.current_event = event
      break
    end
  end

  if not self.current_event then
    print("Warning: Unknown event: " .. tostring(event_id))
    if callback then callback() end
    Game:goto("battle")
    return
  end

  self.deck = deck
  self.callback = callback or function() end
  self.selected_option = 1
end

function EventState:update(dt)
end

function EventState:draw()
  love.graphics.clear(0.1, 0.1, 0.15)

  if not self.current_event then
    Util.centerText("Loading event...", 300)
    return
  end

  -- Event title
  Util.centerText(self.current_event.name, 60, 24)

  -- Event description
  love.graphics.setColor(0.8, 0.8, 0.8)
  Util.centerText(self.current_event.desc, 120)

  -- Flavor text
  if self.current_event.flavor then
    love.graphics.setColor(0.6, 0.6, 0.7)
    Util.centerText(self.current_event.flavor, 160, 14)
  end

  love.graphics.setColor(1, 1, 1)

  -- Options
  local start_y = 250
  local option_height = 60

  if self.current_event.options then
    for i, option in ipairs(self.current_event.options) do
      local y = start_y + (i - 1) * option_height
      local is_selected = (i == self.selected_option)

      -- Highlight selected
      if is_selected then
        love.graphics.setColor(0.3, 0.3, 0.5, 0.5)
        love.graphics.rectangle("fill", 100, y - 5, 600, option_height - 10, 5)
      end

      love.graphics.setColor(1, 1, 1)
      love.graphics.print(string.format("%d. %s", i, option.text), 120, y)

      -- Cost/effect preview
      if option.cost then
        love.graphics.setColor(1, 0.5, 0.5)
        love.graphics.print(string.format("Cost: %s", option.cost), 120, y + 20)
      end

      if option.effect_desc then
        love.graphics.setColor(0.5, 1, 0.5)
        love.graphics.print(option.effect_desc, 120, y + 36)
      end

      love.graphics.setColor(1, 1, 1)
    end
  end

  -- Instructions
  Util.centerText("[UP/DOWN] = Select  [ENTER] = Choose  [ESC] = Skip", 550)
end

function EventState:keypressed(key)
  if key == "escape" then
    if self.callback then self.callback() end
    Game:goto("battle")
    return
  end

  if not self.current_event or not self.current_event.options then return end

  if key == "up" then
    self.selected_option = self.selected_option - 1
    if self.selected_option < 1 then
      self.selected_option = #self.current_event.options
    end
  end

  if key == "down" then
    self.selected_option = self.selected_option + 1
    if self.selected_option > #self.current_event.options then
      self.selected_option = 1
    end
  end

  if key == "return" or key == "space" then
    local option = self.current_event.options[self.selected_option]
    if option then
      self:executeOption(option)
    end
  end
end

function EventState:executeOption(option)
  -- Handle event effects
  if option.effect == "evolve_base" and self.deck then
    -- Offer evolution for all eligible bases
    local evolvable = self.deck:getEvolvableBases()
    if #evolvable > 0 then
      -- Auto-evolve the first eligible base
      self.deck:evolveCard(evolvable[1])
      print("Evolved: " .. evolvable[1].id .. " -> " .. evolvable[1].data.evolves_to)
    end
  elseif option.effect == "add_card" then
    -- Would add a new card to deck
    print("Would add card: " .. (option.card_id or "random"))
  elseif option.effect == "upgrade_suffix" then
    -- Would upgrade a suffix
    print("Would upgrade a random suffix")
  elseif option.effect == "gain_gold" then
    -- Would give player gold
    print("Would gain gold: " .. (option.amount or 0))
  end

  -- Return to battle or callback
  if self.callback then self.callback() end
  Game:goto("battle")
end

return EventState
