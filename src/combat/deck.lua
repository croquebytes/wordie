-- src/combat/deck.lua
-- Manages player's deck, draw pile, discard pile, and hand

local CardFactory = require("src.combat.cardfactory")

local Deck = Class:extend()

function Deck:init(hero_id)
  -- Build starter deck
  local starter = CardFactory.makeStarterDeck(hero_id)

  -- Initialize piles
  self.draw_pile = {
    bases = self:copyTable(starter.bases),
    prefixes = self:copyTable(starter.prefixes),
    suffixes = self:copyTable(starter.suffixes)
  }

  self.discard_pile = {
    bases = {},
    prefixes = {},
    suffixes = {}
  }

  self.hand = {
    bases = {},
    prefixes = {},
    suffixes = {}
  }

  -- Shuffle each pile
  self:shuffle("bases")
  self:shuffle("prefixes")
  self:shuffle("suffixes")

  -- Stats tracking
  self.cards_played = 0
  self.battle_wins = 0
end

function Deck:copyTable(t)
  local copy = {}
  for i, v in ipairs(t) do
    table.insert(copy, v)
  end
  return copy
end

function Deck:shuffle(cardType)
  local pile = self.draw_pile[cardType]
  for i = #pile, 2, -1 do
    local j = math.random(i)
    pile[i], pile[j] = pile[j], pile[i]
  end
end

-- Draw N cards of a specific type
function Deck:draw(cardType, count)
  local drawn = {}

  for i = 1, count do
    -- If draw pile is empty, shuffle discard into draw
    if #self.draw_pile[cardType] == 0 then
      self.draw_pile[cardType] = self:copyTable(self.discard_pile[cardType])
      self.discard_pile[cardType] = {}
      self:shuffle(cardType)
    end

    -- Draw a card
    if #self.draw_pile[cardType] > 0 then
      local card = table.remove(self.draw_pile[cardType])
      table.insert(drawn, card)
    end
  end

  return drawn
end

-- Draw a new hand
function Deck:drawHand(prefixCount, baseCount, suffixCount)
  prefixCount = prefixCount or 3
  baseCount = baseCount or 3
  suffixCount = suffixCount or 3

  self.hand.prefixes = self:draw("prefixes", prefixCount)
  self.hand.bases = self:draw("bases", baseCount)
  self.hand.suffixes = self:draw("suffixes", suffixCount)
end

-- Discard current hand
function Deck:discardHand()
  for _, card in ipairs(self.hand.prefixes) do
    table.insert(self.discard_pile.prefixes, card)
  end
  for _, card in ipairs(self.hand.bases) do
    table.insert(self.discard_pile.bases, card)
  end
  for _, card in ipairs(self.hand.suffixes) do
    table.insert(self.discard_pile.suffixes, card)
  end

  self.hand = {
    prefixes = {},
    bases = {},
    suffixes = {}
  }
end

-- Play a card (move specific cards to discard)
function Deck:playCards(prefix, base, suffix)
  -- Track usage on the base card for evolution
  if base and base.data then
    base.usage_count = base.usage_count + 1
  end

  -- Discard the played cards
  if prefix then table.insert(self.discard_pile.prefixes, prefix) end
  if base then table.insert(self.discard_pile.bases, base) end
  if suffix then table.insert(self.discard_pile.suffixes, suffix) end

  self.cards_played = self.cards_played + 1
end

-- Add a new card to the deck (rewards)
function Deck:addCard(card)
  if card.type == "prefix" then
    table.insert(self.draw_pile.prefixes, card)
  elseif card.type == "base" then
    table.insert(self.draw_pile.bases, card)
  elseif card.type == "suffix" then
    table.insert(self.draw_pile.suffixes, card)
  end
end

-- Check if a base card is ready to evolve
function Deck:checkEvolution(card)
  if card.type ~= "base" then return false end

  local data = card.data
  if not data.evolves_to then return false end

  local evolve_via = data.evolve_via
  if not evolve_via then return false end

  if evolve_via.type == "usage" then
    return card.usage_count >= evolve_via.count
  elseif evolve_via.type == "battle_wins" then
    return self.battle_wins >= evolve_via.count
  elseif evolve_via.type == "event" then
    return false  -- Events must be triggered externally
  end

  return false
end

-- Evolve a base card to its next form
function Deck:evolveCard(card)
  if card.type ~= "base" then return false end

  local data = card.data
  if not data.evolves_to then return false end

  -- Create the evolved card
  local evolved = CardFactory.makeCardFromBase(data.evolves_to)
  evolved.usage_count = card.usage_count  -- Preserve usage count

  -- Find and replace the card in all piles
  local function replaceInPile(pile)
    for i, c in ipairs(pile) do
      if c == card then
        pile[i] = evolved
        return true
      end
    end
    return false
  end

  if replaceInPile(self.hand.bases) then return true end
  if replaceInPile(self.draw_pile.bases) then return true end
  if replaceInPile(self.discard_pile.bases) then return true end

  return false
end

-- Get all base cards that can evolve
function Deck:getEvolvableBases()
  local evolvable = {}

  local function checkPile(pile)
    for _, card in ipairs(pile) do
      if self:checkEvolution(card) then
        table.insert(evolvable, card)
      end
    end
  end

  checkPile(self.hand.bases)
  checkPile(self.draw_pile.bases)
  checkPile(self.discard_pile.bases)

  return evolvable
end

-- Increment battle win counter
function Deck:recordBattleWin()
  self.battle_wins = self.battle_wins + 1
end

return Deck
