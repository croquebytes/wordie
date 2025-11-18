-- src/core/player.lua
-- Player state and currency management

local Player = Class:extend()

function Player:init(hero_id)
  -- Find hero data
  self.hero = nil
  for _, h in ipairs(Heroes) do
    if h.id == hero_id then
      self.hero = h
      break
    end
  end

  if not self.hero then
    self.hero = Heroes[1]  -- Fallback
  end

  -- Stats
  self.hp = 60
  self.maxhp = 60
  self.hero_id = self.hero.id
  self.hero_name = self.hero.name

  -- Currency
  self.gold = 100  -- Starting gold
  self.souls = 0   -- Souls collected from enemies

  -- Deck
  self.deck = Deck(self.hero.id)

  -- Relics
  self.relics = {}

  -- Run stats
  self.battles_won = 0
  self.enemies_killed = 0
  self.floor = 1
end

function Player:addGold(amount)
  self.gold = self.gold + amount
  return self.gold
end

function Player:spendGold(amount)
  if self.gold >= amount then
    self.gold = self.gold - amount
    return true
  end
  return false
end

function Player:addSouls(amount)
  self.souls = self.souls + amount
  return self.souls
end

function Player:spendSouls(amount)
  if self.souls >= amount then
    self.souls = self.souls - amount
    return true
  end
  return false
end

function Player:addRelic(relic)
  table.insert(self.relics, relic)
end

function Player:hasRelic(relic_id)
  for _, relic in ipairs(self.relics) do
    if relic.id == relic_id then
      return true
    end
  end
  return false
end

function Player:heal(amount)
  self.hp = math.min(self.maxhp, self.hp + amount)
end

function Player:takeDamage(amount)
  self.hp = math.max(0, self.hp - amount)
  return self.hp <= 0  -- returns true if dead
end

function Player:increaseMaxHP(amount)
  self.maxhp = self.maxhp + amount
  self.hp = self.hp + amount  -- Also heal
end

function Player:nextFloor()
  self.floor = self.floor + 1
end

return Player
