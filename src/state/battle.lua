BattleState = State:extend()

function BattleState:init()
  -- Initialized in enter()
end

function BattleState:enter(hero_id)
  -- Default to pyra if no hero selected
  hero_id = hero_id or "pyra"

  -- Find hero data
  self.hero = nil
  for _, h in ipairs(Heroes) do
    if h.id == hero_id then
      self.hero = h
      break
    end
  end

  if not self.hero then
    self.hero = Heroes[1]  -- Fallback to first hero
  end

  -- Initialize player
  self.player = {
    hp = 50,
    maxhp = 50,
    relics = {},
    hero_id = self.hero.id,
    hero_name = self.hero.name
  }

  -- Create deck from hero
  self.deck = Deck(self.hero.id)

  -- Draw initial hand
  self.deck:drawHand(3, 3, 3)

  -- Selection indices
  self.selection = { p = 1, b = 1, s = 1 }

  -- Enemy
  self.enemy = Enemies.make("slime", 1)

  -- Battle state
  self.turn = "player"
  self.log = {
    string.format("%s begins the battle!", self.hero.name),
    "A wild "..self.enemy.name.." appears!"
  }

  -- Evolution notifications
  self.pending_evolutions = {}
end

function BattleState:cycle(which, dir)
  local maxIdx = #self.deck.hand[which]
  if maxIdx == 0 then return end  -- No cards to cycle

  local key = ({prefixes="p", bases="b", suffixes="s"})[which]
  local idx = self.selection[key] + dir
  if idx < 1 then idx = maxIdx end
  if idx > maxIdx then idx = 1 end
  self.selection[key] = idx
end

function BattleState:playerAttack()
  -- Validation: must have at least one base card
  if #self.deck.hand.bases == 0 then
    table.insert(self.log, "Cannot attack without a base word!")
    return
  end

  -- Get selected cards (allow nil for prefix/suffix)
  local prefix = self.deck.hand.prefixes[self.selection.p]
  local base = self.deck.hand.bases[self.selection.b]
  local suffix = self.deck.hand.suffixes[self.selection.s]

  -- Convert card objects to old format for Damage.compute
  local p = prefix and prefix.data or nil
  local b = base and base.data or {}
  local s = suffix and suffix.data or nil

  -- Compute damage
  local word, dmg, effects = Damage.compute(p, b, s, self.player.relics)

  -- Apply damage
  self.enemy.hp = math.max(0, self.enemy.hp - dmg)
  table.insert(self.log, ("You cast '%s' for %d dmg."):format(word, dmg))

  -- Apply effects
  if effects.burn and effects.burn > 0 then
    table.insert(self.log, ("Burn applied: %d/turn."):format(effects.burn))
    self.enemy.burn = (self.enemy.burn or 0) + effects.burn
  end

  -- Track card usage in deck
  self.deck:playCards(prefix, base, suffix)

  -- Check for evolutions after playing
  self:checkEvolutions()

  -- Redraw hand (discard + draw new)
  self.deck:discardHand()
  self.deck:drawHand(3, 3, 3)
  self.selection = { p = 1, b = 1, s = 1 }

  self.turn = "enemy"
end

function BattleState:enemyTurn()
  if self.enemy.hp <= 0 then
    -- Enemy defeated - record win
    self.deck:recordBattleWin()
    table.insert(self.log, "Victory! Battle won!")
    return
  end

  local dmg = self.enemy.atk
  self.player.hp = math.max(0, self.player.hp - dmg)
  table.insert(self.log, ("The %s hits you for %d."):format(self.enemy.name, dmg))

  -- burn tick
  if self.enemy.burn and self.enemy.burn > 0 then
    self.enemy.hp = math.max(0, self.enemy.hp - self.enemy.burn)
    table.insert(self.log, ("Burn ticks on %s for %d."):format(self.enemy.name, self.enemy.burn))
  end

  self.turn = "player"
end

function BattleState:checkEvolutions()
  local evolvable = self.deck:getEvolvableBases()
  for _, card in ipairs(evolvable) do
    table.insert(self.pending_evolutions, card)
  end
end

function BattleState:update(dt)
  if self.turn == "enemy" then
    Timer.after(0.3, function()
      self:enemyTurn()
    end)
    self.turn = "waiting"
  end
end

function BattleState:draw()
  -- Header
  love.graphics.print(string.format("Hero: %s", self.player.hero_name), 40, 10)
  love.graphics.print(("Enemy: %s  HP: %d/%d"):format(self.enemy.name, self.enemy.hp, self.enemy.maxhp), 40, 30)
  love.graphics.print(("Player HP: %d/%d"):format(self.player.hp, self.player.maxhp), 40, 50)
  love.graphics.print(("Battles Won: %d"):format(self.deck.battle_wins), 600, 10)

  -- Hand display
  self:drawHand(40, 100)

  -- Log
  love.graphics.print("Combat Log:", 40, 350)
  local y = 370
  for i = math.max(1, #self.log-5), #self.log do
    love.graphics.print(self.log[i], 40, y)
    y = y + 18
  end

  -- Evolution notifications
  if #self.pending_evolutions > 0 then
    self:drawEvolutionPopup()
  end

  if self.enemy.hp <= 0 then
    Util.centerText("Victory! Press [ENTER] to Hero Select.", 520)
  elseif self.player.hp <= 0 then
    Util.centerText("Defeat... Press [ENTER] to Hero Select.", 520)
  else
    Util.centerText("SPACE = Attack  |  Q/W/A/S/Z/X = Select Cards", 520)
  end
end

function BattleState:drawHand(x, y)
  local function drawCardSlot(cx, cy, card, isSelected, cardType)
    -- Card background
    local color = {0.2, 0.2, 0.2}
    if isSelected then
      color = {0.4, 0.4, 0.6}
    end

    if card then
      color = card:getRarityColor()
    end

    love.graphics.setColor(color[1], color[2], color[3], 0.5)
    love.graphics.rectangle("fill", cx, cy, 100, 60, 5)

    -- Border
    love.graphics.setColor(1, 1, 1)
    if isSelected then
      love.graphics.setLineWidth(3)
    else
      love.graphics.setLineWidth(1)
    end
    love.graphics.rectangle("line", cx, cy, 100, 60, 5)
    love.graphics.setLineWidth(1)

    -- Card text
    if card then
      love.graphics.setColor(1, 1, 1)
      love.graphics.print(card:getDisplayName(), cx + 5, cy + 5)

      -- Usage count for bases
      if card.type == "base" and card.usage_count > 0 then
        love.graphics.setColor(0.7, 0.7, 0.7)
        love.graphics.print("Uses: " .. card.usage_count, cx + 5, cy + 45)
      end

      -- Evolve indicator
      if card.type == "base" and card.data.evolves_to then
        if self.deck:checkEvolution(card) then
          love.graphics.setColor(1, 1, 0)
          love.graphics.print("EVOLVE!", cx + 5, cy + 25)
        else
          love.graphics.setColor(0.5, 0.8, 0.5)
          love.graphics.print("→ " .. card.data.evolves_to, cx + 5, cy + 25)
        end
      end
    else
      love.graphics.setColor(0.5, 0.5, 0.5)
      love.graphics.print("Empty", cx + 5, cy + 25)
    end

    love.graphics.setColor(1, 1, 1)
  end

  -- Draw prefixes
  love.graphics.print("PREFIXES:", x, y)
  for i, card in ipairs(self.deck.hand.prefixes) do
    local isSelected = (i == self.selection.p)
    drawCardSlot(x + (i - 1) * 110, y + 20, card, isSelected, "prefix")
  end

  -- Draw bases
  love.graphics.print("BASE WORDS:", x, y + 90)
  for i, card in ipairs(self.deck.hand.bases) do
    local isSelected = (i == self.selection.b)
    drawCardSlot(x + (i - 1) * 110, y + 110, card, isSelected, "base")
  end

  -- Draw suffixes
  love.graphics.print("SUFFIXES:", x, y + 180)
  for i, card in ipairs(self.deck.hand.suffixes) do
    local isSelected = (i == self.selection.s)
    drawCardSlot(x + (i - 1) * 110, y + 200, card, isSelected, "suffix")
  end
end

function BattleState:drawEvolutionPopup()
  -- Semi-transparent overlay
  love.graphics.setColor(0, 0, 0, 0.7)
  love.graphics.rectangle("fill", 0, 0, 800, 600)

  -- Popup box
  love.graphics.setColor(0.2, 0.2, 0.3)
  love.graphics.rectangle("fill", 150, 150, 500, 300, 10)
  love.graphics.setColor(1, 1, 1)
  love.graphics.rectangle("line", 150, 150, 500, 300, 10)

  -- Title
  Util.centerText("EVOLUTION AVAILABLE!", 180, 20)

  local card = self.pending_evolutions[1]
  if card then
    local text = string.format("'%s' can evolve to '%s'!", card.id, card.data.evolves_to)
    Util.centerText(text, 220)
    Util.centerText("Press [E] to Evolve  |  [N] to Skip", 380)
  end
end

function BattleState:keypressed(key)
  -- Handle evolution popup
  if #self.pending_evolutions > 0 then
    if key == "e" then
      local card = table.remove(self.pending_evolutions, 1)
      if self.deck:evolveCard(card) then
        table.insert(self.log, string.format("'%s' evolved to '%s'!", card.id, card.data.evolves_to))
      end
    elseif key == "n" then
      table.remove(self.pending_evolutions, 1)
    end
    return
  end

  if key == "return" then
    Game:goto("heroselect")
    return
  end

  if self.enemy.hp <= 0 or self.player.hp <= 0 then return end

  if key == "q" then self:cycle("prefixes", -1) end
  if key == "w" then self:cycle("prefixes",  1) end
  if key == "a" then self:cycle("bases", -1) end
  if key == "s" then self:cycle("bases",  1) end
  if key == "z" then self:cycle("suffixes", -1) end
  if key == "x" then self:cycle("suffixes",  1) end
  if key == "space" and self.turn == "player" then self:playerAttack() end
end

return BattleState
