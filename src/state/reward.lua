-- src/state/reward.lua
-- Reward screen after battle victory

RewardState = State:extend()

function RewardState:init()
  self.rewards = {}
  self.selected = 1
  self.player = nil
  self.gold_earned = 0
  self.souls_earned = 0
end

function RewardState:enter(player, gold, souls, card_rewards)
  self.player = player
  self.gold_earned = gold or 0
  self.souls_earned = souls or 0

  -- Generate card rewards if not provided
  if card_rewards then
    self.rewards = card_rewards
  else
    self.rewards = self:generateCardRewards()
  end

  self.selected = 1

  -- Auto-add gold and souls
  if self.player then
    self.player:addGold(self.gold_earned)
    self.player:addSouls(self.souls_earned)
  end
end

function RewardState:generateCardRewards()
  local rewards = {}

  -- Offer 3 random cards
  for i = 1, 3 do
    local rarity_roll = math.random(100)
    local rarity = "common"

    if rarity_roll > 90 then
      rarity = "rare"
    elseif rarity_roll > 70 then
      rarity = "uncommon"
    end

    -- Randomly choose prefix or suffix
    local card = nil
    if math.random() > 0.5 then
      card = CardFactory.drawRandomPrefix(rarity)
    else
      card = CardFactory.drawRandomSuffix(rarity)
    end

    if card then
      table.insert(rewards, card)
    end
  end

  -- Add "Skip" option
  table.insert(rewards, { id = "skip", type = "skip" })

  return rewards
end

function RewardState:update(dt)
end

function RewardState:draw()
  love.graphics.clear(0.15, 0.15, 0.2)

  -- Title
  Util.centerText("VICTORY!", 40, 32)

  -- Currency earned
  love.graphics.setColor(1, 0.84, 0)
  love.graphics.print(string.format("Gold: +%d (Total: %d)", self.gold_earned, self.player and self.player.gold or 0), 50, 90)

  love.graphics.setColor(0.7, 0.5, 1)
  love.graphics.print(string.format("Souls: +%d (Total: %d)", self.souls_earned, self.player and self.player.souls or 0), 50, 115)

  love.graphics.setColor(1, 1, 1)

  -- Reward text
  Util.centerText("Choose a Card Reward:", 160)

  -- Card rewards
  local start_x = 150
  local card_width = 120
  local card_height = 170
  local spacing = 20
  local y = 200

  for i, reward in ipairs(self.rewards) do
    local x = start_x + (i - 1) * (card_width + spacing)
    local is_selected = (i == self.selected)

    -- Draw card
    if reward.type == "skip" then
      -- Skip button
      if is_selected then
        love.graphics.setColor(0.4, 0.4, 0.6)
      else
        love.graphics.setColor(0.3, 0.3, 0.3)
      end
      love.graphics.rectangle("fill", x, y, card_width, card_height, 5)
      love.graphics.setColor(1, 1, 1)
      love.graphics.rectangle("line", x, y, card_width, card_height, 5)

      love.graphics.print("SKIP", x + 35, y + 75)
    else
      -- Regular card
      Assets:drawCard(reward, x, y, card_width, card_height, is_selected)

      -- Card name
      love.graphics.setColor(1, 1, 1)
      love.graphics.print(reward.id, x + 10, y + 10)

      -- Card type
      love.graphics.setColor(0.7, 0.7, 0.7)
      love.graphics.print(reward.type:upper(), x + 10, y + 30)

      -- Description
      if reward.data and reward.data.desc then
        love.graphics.printf(reward.data.desc, x + 5, y + 55, card_width - 10)
      end
    end

    love.graphics.setColor(1, 1, 1)
  end

  -- Instructions
  Util.centerText("[LEFT/RIGHT] or Click to Select  |  [ENTER] or Click to Choose", 520)
  Util.centerText("[ESC] Skip and Continue", 550)
end

function RewardState:keypressed(key)
  if key == "escape" then
    -- Skip rewards and continue
    self:continueGame()
    return
  end

  if key == "left" or key == "a" then
    self.selected = self.selected - 1
    if self.selected < 1 then
      self.selected = #self.rewards
    end
  end

  if key == "right" or key == "d" then
    self.selected = self.selected + 1
    if self.selected > #self.rewards then
      self.selected = 1
    end
  end

  if key == "return" or key == "space" then
    self:selectReward(self.selected)
  end
end

function RewardState:mousepressed(x, y, button)
  if button ~= 1 then return end

  -- Check if clicked on a card
  local start_x = 150
  local card_width = 120
  local card_height = 170
  local spacing = 20
  local card_y = 200

  for i, reward in ipairs(self.rewards) do
    local card_x = start_x + (i - 1) * (card_width + spacing)
    if x >= card_x and x <= card_x + card_width and
       y >= card_y and y <= card_y + card_height then
      self.selected = i
      self:selectReward(i)
      return
    end
  end
end

function RewardState:selectReward(index)
  local reward = self.rewards[index]

  if reward.type == "skip" then
    -- Skip reward
    self:continueGame()
    return
  end

  -- Add card to player's deck
  if self.player and self.player.deck then
    self.player.deck:addCard(reward)
    print("Added card to deck: " .. reward.id)
  end

  -- Continue to next screen
  self:continueGame()
end

function RewardState:continueGame()
  -- TODO: Go to map or next battle
  -- For now, return to battle with incremented floor
  if self.player then
    self.player:nextFloor()
  end
  Game:goto("battle", self.player)
end

return RewardState
