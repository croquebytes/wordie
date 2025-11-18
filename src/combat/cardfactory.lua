-- src/combat/cardfactory.lua
-- Factory for creating card instances from data tables

local CardFactory = {}

-- Load data tables
local base_words = require("data.base_words")
local prefix_pool = require("data.prefix_pool")
local suffix_pool = require("data.suffix_pool")

-- Card instance structure
local function createCard(cardType, data, id)
  return {
    type = cardType,        -- "prefix", "base", or "suffix"
    id = id,                -- unique identifier
    data = data,            -- reference to the source data
    usage_count = 0,        -- track how many times this card has been played
    level = 1,              -- for future upgrade system

    -- Display helpers
    getDisplayName = function(self)
      if self.type == "base" then
        return self.id
      else
        return self.id
      end
    end,

    -- Get rarity color (for UI rendering)
    getRarityColor = function(self)
      if self.data.weight then
        if self.data.weight >= 7 then return {0.8, 0.8, 0.8}  -- common (gray)
        elseif self.data.weight >= 3 then return {0.2, 0.8, 0.2}  -- uncommon (green)
        elseif self.data.weight >= 2 then return {0.3, 0.5, 1.0}  -- rare (blue)
        else return {1.0, 0.6, 0.0} end  -- legendary (orange)
      end
      return {1.0, 1.0, 1.0}  -- default white
    end
  }
end

-- Create a base word card
function CardFactory.makeCardFromBase(base_id)
  local data = base_words[base_id]
  if not data then
    error("Unknown base word: " .. tostring(base_id))
  end
  return createCard("base", data, base_id)
end

-- Find prefix data from pools
local function findPrefixData(prefix_id)
  for rarity, pool in pairs(prefix_pool) do
    for _, prefix in ipairs(pool) do
      if prefix.id == prefix_id then
        return prefix
      end
    end
  end
  return nil
end

-- Create a prefix card
function CardFactory.makeCardFromPrefix(prefix_id)
  local data = findPrefixData(prefix_id)
  if not data then
    -- Create a basic prefix if not found in pools
    data = { id = prefix_id, desc = prefix_id, weight = 5 }
  end
  return createCard("prefix", data, prefix_id)
end

-- Find suffix data from pools
local function findSuffixData(suffix_id)
  for rarity, pool in pairs(suffix_pool) do
    for _, suffix in ipairs(pool) do
      if suffix.id == suffix_id then
        return suffix
      end
    end
  end
  return nil
end

-- Create a suffix card
function CardFactory.makeCardFromSuffix(suffix_id)
  local data = findSuffixData(suffix_id)
  if not data then
    -- Create a basic suffix if not found in pools
    data = { id = suffix_id, desc = suffix_id, weight = 5 }
  end
  return createCard("suffix", data, suffix_id)
end

-- Build a complete deck from starter deck definition
function CardFactory.makeStarterDeck(hero_id)
  local starter_decks = require("data.starter_decks")
  local deck_def = starter_decks[hero_id]

  if not deck_def then
    error("Unknown hero: " .. tostring(hero_id))
  end

  local deck = {
    bases = {},
    prefixes = {},
    suffixes = {}
  }

  -- Create base cards
  for _, base_id in ipairs(deck_def.bases) do
    table.insert(deck.bases, CardFactory.makeCardFromBase(base_id))
  end

  -- Create prefix cards
  for _, prefix_id in ipairs(deck_def.prefixes) do
    table.insert(deck.prefixes, CardFactory.makeCardFromPrefix(prefix_id))
  end

  -- Create suffix cards
  for _, suffix_id in ipairs(deck_def.suffixes) do
    table.insert(deck.suffixes, CardFactory.makeCardFromSuffix(suffix_id))
  end

  return deck
end

-- Get a random card from a rarity pool
function CardFactory.drawRandomPrefix(rarity)
  rarity = rarity or "common"
  local pool = prefix_pool[rarity]
  if not pool or #pool == 0 then return nil end

  local total_weight = 0
  for _, prefix in ipairs(pool) do
    total_weight = total_weight + prefix.weight
  end

  local roll = math.random() * total_weight
  local current = 0
  for _, prefix in ipairs(pool) do
    current = current + prefix.weight
    if roll <= current then
      return CardFactory.makeCardFromPrefix(prefix.id)
    end
  end

  return CardFactory.makeCardFromPrefix(pool[1].id)
end

function CardFactory.drawRandomSuffix(rarity)
  rarity = rarity or "common"
  local pool = suffix_pool[rarity]
  if not pool or #pool == 0 then return nil end

  local total_weight = 0
  for _, suffix in ipairs(pool) do
    total_weight = total_weight + suffix.weight
  end

  local roll = math.random() * total_weight
  local current = 0
  for _, suffix in ipairs(pool) do
    current = current + suffix.weight
    if roll <= current then
      return CardFactory.makeCardFromSuffix(suffix.id)
    end
  end

  return CardFactory.makeCardFromSuffix(pool[1].id)
end

return CardFactory
