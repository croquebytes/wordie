-- src/state/battle_v2.lua
-- Updated battle state with mouse support, currency, and new systems

BattleStateV2 = State:extend()

function BattleStateV2:init()
  -- Initialized in enter()
  self.card_hitboxes = {
    prefixes = {},
    bases = {},
    suffixes = {},
  }
  self.attack_button = { x = 0, y = 0, w = 0, h = 0 }
end

function BattleStateV2:enter(player_or_hero_id)
  -- Accept either a Player object or hero_id string
  if type(player_or_hero_id) == "string" then
    -- Create new player from hero ID
    self.player = Player(player_or_hero_id)
  elseif player_or_hero_id and player_or_hero_id.hero_id then
    -- Existing player object
    self.player = player_or_hero_id
  else
    -- Fallback: create new Pyra player
    self.player = Player("pyra")
  end

  -- Draw initial hand
  self.player.deck:drawHand(3, 3, 3)

  -- Selection indices
  self.selection = { p = 1, b = 1, s = 1 }

  -- Load enemies extended system
  local EnemiesExt = require("src.data.enemies_extended")

  -- Create enemy based on floor
  self.enemy = EnemiesExt.random(self.player.floor)

  -- Battle state
  self.turn = "player"
  self.log = {
    string.format("%s (Floor %d)", self.player.hero_name, self.player.floor),
    "A wild "..self.enemy.name.." appears!"
  }

  -- Evolution notifications
  self.pending_evolutions = {}

  -- Reset card hitboxes
  self.card_hitboxes = { prefixes = {}, bases = {}, suffixes = {} }
end

function BattleStateV2:cycle(which, dir)
  local maxIdx = #self.player.deck.hand[which]
  if maxIdx == 0 then return end

  local key = ({prefixes="p", bases="b", suffixes="s"})[which]
  local idx = self.selection[key] + dir
  if idx < 1 then idx = maxIdx end
  if idx > maxIdx then idx = 1 end
  self.selection[key] = idx
end

function BattleStateV2:playerAttack()
  -- Validation
  if #self.player.deck.hand.bases == 0 then
    table.insert(self.log, "Cannot attack without a base word!")
    return
  end

  -- Get selected cards
  local prefix = self.player.deck.hand.prefixes[self.selection.p]
  local base = self.player.deck.hand.bases[self.selection.b]
  local suffix = self.player.deck.hand.suffixes[self.selection.s]

  -- Convert to damage format
  local p = prefix and prefix.data or nil
  local b = base and base.data or {}
  local s = suffix and suffix.data or nil

  -- Compute damage
  local word, dmg, effects = Damage.compute(p, b, s, self.player.relics)

  -- Apply damage
  self.enemy.hp = math.max(0, self.enemy.hp - dmg)
  table.insert(self.log, ("You cast '%s' for %d dmg!"):format(word, dmg))

  -- Apply effects
  if effects.burn and effects.burn > 0 then
    table.insert(self.log, ("Burn: +%d/turn"):format(effects.burn))
    self.enemy.burn = (self.enemy.burn or 0) + effects.burn
  end

  if effects.heal and effects.heal > 0 then
    self.player:heal(effects.heal)
    table.insert(self.log, ("Healed: +%d HP"):format(effects.heal))
  end

  -- Track card usage
  self.player.deck:playCards(prefix, base, suffix)

  -- Check evolutions
  self:checkEvolutions()

  -- Redraw hand
  self.player.deck:discardHand()
  self.player.deck:drawHand(3, 3, 3)
  self.selection = { p = 1, b = 1, s = 1 }

  self.turn = "enemy"
end

function BattleStateV2:enemyTurn()
  if self.enemy.hp <= 0 then
    -- Victory!
    self.player.deck:recordBattleWin()
    self.player.battles_won = self.player.battles_won + 1
    self.player.enemies_killed = self.player.enemies_killed + 1
    table.insert(self.log, "Victory!")
    return
  end

  local dmg = self.enemy.atk or 5

  -- Apply armor
  if self.enemy.armor and self.enemy.armor > 0 then
    dmg = math.max(1, dmg)  -- Armor doesn't reduce to 0
  end

  local dead = self.player:takeDamage(dmg)
  table.insert(self.log, ("%s attacks for %d!"):format(self.enemy.name, dmg))

  -- Burn tick
  if self.enemy.burn and self.enemy.burn > 0 then
    self.enemy.hp = math.max(0, self.enemy.hp - self.enemy.burn)
    table.insert(self.log, ("Burn ticks: %d dmg"):format(self.enemy.burn))
  end

  if dead then
    table.insert(self.log, "You have been defeated...")
  end

  self.turn = "player"
end

function BattleStateV2:checkEvolutions()
  local evolvable = self.player.deck:getEvolvableBases()
  for _, card in ipairs(evolvable) do
    -- Check if not already in pending
    local already_pending = false
    for _, pending in ipairs(self.pending_evolutions) do
      if pending == card then
        already_pending = true
        break
      end
    end
    if not already_pending then
      table.insert(self.pending_evolutions, card)
    end
  end
end

function BattleStateV2:update(dt)
  if self.turn == "enemy" then
    Timer.after(0.5, function()
      self:enemyTurn()
    end)
    self.turn = "waiting"
  end
end

function BattleStateV2:draw()
  love.graphics.clear(0.1, 0.1, 0.15)

  -- Header
  self:drawHeader()

  -- Hand display
  self:drawHand(40, 100)

  -- Combat log
  self:drawLog()

  -- Evolution popup
  if #self.pending_evolutions > 0 then
    self:drawEvolutionPopup()
  end

  -- Status messages
  self:drawStatus()
end

function BattleStateV2:drawHeader()
  local y = 10

  -- Hero info
  love.graphics.setColor(1, 1, 1)
  love.graphics.print(string.format("%s | Floor %d", self.player.hero_name, self.player.floor), 20, y)

  -- HP
  love.graphics.setColor(1, 0.3, 0.3)
  love.graphics.print(string.format("HP: %d/%d", self.player.hp, self.player.maxhp), 20, y + 22)

  -- Gold
  love.graphics.setColor(1, 0.84, 0)
  love.graphics.print(string.format("Gold: %d", self.player.gold), 200, y)

  -- Souls
  love.graphics.setColor(0.7, 0.5, 1)
  love.graphics.print(string.format("Souls: %d", self.player.souls), 200, y + 22)

  -- Enemy
  love.graphics.setColor(1, 1, 1)
  love.graphics.print(string.format("Enemy: %s", self.enemy.name), 500, y)

  love.graphics.setColor(1, 0.5, 0.5)
  love.graphics.print(string.format("HP: %d/%d", self.enemy.hp, self.enemy.maxhp), 500, y + 22)

  if self.enemy.armor and self.enemy.armor > 0 then
    love.graphics.setColor(0.7, 0.7, 0.9)
    love.graphics.print(string.format("Armor: %d", self.enemy.armor), 650, y + 22)
  end

  love.graphics.setColor(1, 1, 1)
end

function BattleStateV2:drawHand(x, y)
  local function drawCardSlot(cx, cy, card, isSelected, cardType, index)
    local card_w = 100
    local card_h = 60

    -- Store hitbox for mouse
    if not self.card_hitboxes[cardType] then
      self.card_hitboxes[cardType] = {}
    end
    self.card_hitboxes[cardType][index] = {x = cx, y = cy, w = card_w, h = card_h}

    -- Card background
    local color = {0.2, 0.2, 0.2}
    if isSelected then
      color = {0.5, 0.5, 0.7}
    end

    if card then
      color = card:getRarityColor()
      if isSelected then
        color[1] = math.min(1, color[1] + 0.2)
        color[2] = math.min(1, color[2] + 0.2)
        color[3] = math.min(1, color[3] + 0.2)
      end
    end

    love.graphics.setColor(color[1], color[2], color[3], 0.5)
    love.graphics.rectangle("fill", cx, cy, card_w, card_h, 5)

    -- Border
    love.graphics.setColor(1, 1, 1)
    if isSelected then
      love.graphics.setLineWidth(3)
    else
      love.graphics.setLineWidth(1)
    end
    love.graphics.rectangle("line", cx, cy, card_w, card_h, 5)
    love.graphics.setLineWidth(1)

    -- Card content
    if card then
      love.graphics.setColor(1, 1, 1)
      love.graphics.print(card:getDisplayName(), cx + 5, cy + 5)

      if card.type == "base" and card.usage_count > 0 then
        love.graphics.setColor(0.7, 0.7, 0.7)
        love.graphics.print("Uses: " .. card.usage_count, cx + 5, cy + 45)
      end

      if card.type == "base" and card.data.evolves_to then
        if self.player.deck:checkEvolution(card) then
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
  for i, card in ipairs(self.player.deck.hand.prefixes) do
    local isSelected = (i == self.selection.p)
    drawCardSlot(x + (i - 1) * 110, y + 20, card, isSelected, "prefixes", i)
  end

  -- Draw bases
  love.graphics.print("BASE WORDS:", x, y + 90)
  for i, card in ipairs(self.player.deck.hand.bases) do
    local isSelected = (i == self.selection.b)
    drawCardSlot(x + (i - 1) * 110, y + 110, card, isSelected, "bases", i)
  end

  -- Draw suffixes
  love.graphics.print("SUFFIXES:", x, y + 180)
  for i, card in ipairs(self.player.deck.hand.suffixes) do
    local isSelected = (i == self.selection.s)
    drawCardSlot(x + (i - 1) * 110, y + 200, card, isSelected, "suffixes", i)
  end

  -- Attack button
  local btn_x = 640
  local btn_y = y + 240
  local btn_w = 120
  local btn_h = 40

  self.attack_button = {x = btn_x, y = btn_y, w = btn_w, h = btn_h}

  if self.turn == "player" and self.enemy.hp > 0 and self.player.hp > 0 then
    love.graphics.setColor(0.3, 0.7, 0.3)
  else
    love.graphics.setColor(0.3, 0.3, 0.3)
  end
  love.graphics.rectangle("fill", btn_x, btn_y, btn_w, btn_h, 5)
  love.graphics.setColor(1, 1, 1)
  love.graphics.rectangle("line", btn_x, btn_y, btn_w, btn_h, 5)
  love.graphics.print("ATTACK", btn_x + 25, btn_y + 12)
end

function BattleStateV2:drawLog()
  love.graphics.setColor(1, 1, 1)
  love.graphics.print("Combat Log:", 40, 350)
  local y = 370
  for i = math.max(1, #self.log - 5), #self.log do
    love.graphics.print(self.log[i], 40, y)
    y = y + 18
  end
end

function BattleStateV2:drawEvolutionPopup()
  love.graphics.setColor(0, 0, 0, 0.7)
  love.graphics.rectangle("fill", 0, 0, 800, 600)

  love.graphics.setColor(0.2, 0.2, 0.3)
  love.graphics.rectangle("fill", 150, 150, 500, 300, 10)
  love.graphics.setColor(1, 1, 1)
  love.graphics.rectangle("line", 150, 150, 500, 300, 10)

  Util.centerText("EVOLUTION AVAILABLE!", 180, 20)

  local card = self.pending_evolutions[1]
  if card then
    local text = string.format("'%s' can evolve to '%s'!", card.id, card.data.evolves_to)
    Util.centerText(text, 220)
    Util.centerText("Press [E] to Evolve  |  [N] to Skip", 380)
  end
end

function BattleStateV2:drawStatus()
  if self.enemy.hp <= 0 then
    Util.centerText("VICTORY! Press [ENTER] to Continue", 520)
  elseif self.player.hp <= 0 then
    Util.centerText("DEFEAT... Press [ENTER] to Return", 520)
  else
    Util.centerText("[SPACE] or Click Attack  |  [ESC] Options", 520)
  end
end

function BattleStateV2:keypressed(key)
  -- Evolution popup
  if #self.pending_evolutions > 0 then
    if key == "e" then
      local card = table.remove(self.pending_evolutions, 1)
      if self.player.deck:evolveCard(card) then
        table.insert(self.log, string.format("'%s' evolved to '%s'!", card.id, card.data.evolves_to))
      end
    elseif key == "n" then
      table.remove(self.pending_evolutions, 1)
    end
    return
  end

  -- Options menu
  if key == "escape" then
    Game:goto("options", "battle")
    return
  end

  -- End screen
  if key == "return" then
    if self.enemy.hp <= 0 then
      -- Victory - go to rewards
      local gold = self.enemy.gold or 10
      local souls = self.enemy.souls or 1
      Game:goto("reward", self.player, gold, souls)
    else
      -- Defeat - return to hero select
      Game:goto("heroselect")
    end
    return
  end

  if self.enemy.hp <= 0 or self.player.hp <= 0 then return end

  -- Card selection
  if key == "q" then self:cycle("prefixes", -1) end
  if key == "w" then self:cycle("prefixes", 1) end
  if key == "a" then self:cycle("bases", -1) end
  if key == "s" then self:cycle("bases", 1) end
  if key == "z" then self:cycle("suffixes", -1) end
  if key == "x" then self:cycle("suffixes", 1) end

  -- Attack
  if key == "space" and self.turn == "player" then
    self:playerAttack()
  end
end

function BattleStateV2:mousepressed(x, y, button)
  if button ~= 1 then return end

  -- Check card clicks
  for cardType, hitboxes in pairs(self.card_hitboxes) do
    for i, box in ipairs(hitboxes) do
      if x >= box.x and x <= box.x + box.w and
         y >= box.y and y <= box.y + box.h then
        local key = ({prefixes="p", bases="b", suffixes="s"})[cardType]
        self.selection[key] = i
        return
      end
    end
  end

  -- Check attack button
  if x >= self.attack_button.x and x <= self.attack_button.x + self.attack_button.w and
     y >= self.attack_button.y and y <= self.attack_button.y + self.attack_button.h then
    if self.turn == "player" and self.enemy.hp > 0 and self.player.hp > 0 then
      self:playerAttack()
    end
  end
end

return BattleStateV2
