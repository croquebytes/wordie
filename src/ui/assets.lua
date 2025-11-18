-- src/ui/assets.lua
-- Asset and sprite management system

local Assets = {}

Assets.sprites = {}
Assets.fonts = {}
Assets.sounds = {}

-- Configuration
Assets.config = {
  sprite_base_path = "assets/sprites/",
  font_base_path = "assets/fonts/",
  sound_base_path = "assets/sounds/",

  -- Default placeholder colors for missing sprites
  card_colors = {
    prefix = {0.4, 0.6, 1.0},  -- Blue
    base = {1.0, 0.6, 0.4},    -- Orange
    suffix = {0.6, 1.0, 0.4},  -- Green
  },

  element_colors = {
    fire = {1.0, 0.3, 0.1},
    water = {0.2, 0.5, 1.0},
    earth = {0.5, 0.8, 0.3},
    lightning = {1.0, 1.0, 0.3},
    ice = {0.6, 0.9, 1.0},
    dark = {0.4, 0.2, 0.5},
    light = {1.0, 1.0, 0.8},
    arcane = {0.8, 0.3, 1.0},
    physical = {0.7, 0.7, 0.7},
    poison = {0.5, 1.0, 0.3},
    protection = {0.8, 0.8, 0.4},
    time = {0.6, 0.8, 0.9},
    air = {0.9, 1.0, 1.0},
  }
}

-- Load a sprite (with fallback to placeholder)
function Assets:loadSprite(name, filepath)
  local success, img = pcall(love.graphics.newImage, filepath)
  if success then
    self.sprites[name] = img
    return img
  else
    print("Warning: Could not load sprite: " .. filepath)
    return nil
  end
end

-- Get a sprite (returns nil if not found, for manual placeholder handling)
function Assets:getSprite(name)
  return self.sprites[name]
end

-- Load a font
function Assets:loadFont(name, filepath, size)
  local success, font = pcall(love.graphics.newFont, filepath, size)
  if success then
    self.fonts[name] = font
    return font
  else
    -- Fallback to default font
    self.fonts[name] = love.graphics.newFont(size or 16)
    return self.fonts[name]
  end
end

-- Get a font
function Assets:getFont(name)
  return self.fonts[name] or love.graphics.getFont()
end

-- Initialize and load all assets
function Assets:init()
  print("Initializing Assets...")

  -- Create assets directory structure if it doesn't exist
  -- (Note: Love2D can't create directories, this is just documentation)

  -- Try to load hero sprites
  local hero_ids = {"pyra", "mira", "thorne", "kael", "vex", "solara", "arcan", "brann",
                    "glacia", "rook", "sable", "zeph", "lyra", "toxin", "aegis", "chrona"}

  for _, id in ipairs(hero_ids) do
    self:loadSprite("hero_" .. id, self.config.sprite_base_path .. "heroes/" .. id .. ".png")
  end

  -- Try to load enemy sprites
  local enemy_types = {"slime", "goblin", "skeleton", "dragon"}
  for _, enemy in ipairs(enemy_types) do
    self:loadSprite("enemy_" .. enemy, self.config.sprite_base_path .. "enemies/" .. enemy .. ".png")
  end

  -- Try to load card frame sprites
  self:loadSprite("card_frame_common", self.config.sprite_base_path .. "ui/card_common.png")
  self:loadSprite("card_frame_uncommon", self.config.sprite_base_path .. "ui/card_uncommon.png")
  self:loadSprite("card_frame_rare", self.config.sprite_base_path .. "ui/card_rare.png")
  self:loadSprite("card_frame_legendary", self.config.sprite_base_path .. "ui/card_legendary.png")

  -- Try to load effect sprites
  self:loadSprite("fx_fire", self.config.sprite_base_path .. "effects/fire.png")
  self:loadSprite("fx_ice", self.config.sprite_base_path .. "effects/ice.png")
  self:loadSprite("fx_lightning", self.config.sprite_base_path .. "effects/lightning.png")
  self:loadSprite("fx_heal", self.config.sprite_base_path .. "effects/heal.png")

  -- Load fonts (with fallback to default)
  self:loadFont("title", self.config.font_base_path .. "title.ttf", 32)
  self:loadFont("body", self.config.font_base_path .. "body.ttf", 16)
  self:loadFont("small", self.config.font_base_path .. "body.ttf", 12)

  print("Assets initialized.")
end

-- Draw a hero sprite (or placeholder)
function Assets:drawHero(hero_id, x, y, scale)
  scale = scale or 1
  local sprite = self:getSprite("hero_" .. hero_id)

  if sprite then
    love.graphics.draw(sprite, x, y, 0, scale, scale)
  else
    -- Placeholder: colored circle
    love.graphics.setColor(0.8, 0.6, 0.4)
    love.graphics.circle("fill", x + 32 * scale, y + 32 * scale, 32 * scale)
    love.graphics.setColor(1, 1, 1)
    love.graphics.circle("line", x + 32 * scale, y + 32 * scale, 32 * scale)
  end
end

-- Draw an enemy sprite (or placeholder)
function Assets:drawEnemy(enemy_type, x, y, scale)
  scale = scale or 1
  local sprite = self:getSprite("enemy_" .. enemy_type)

  if sprite then
    love.graphics.draw(sprite, x, y, 0, scale, scale)
  else
    -- Placeholder: colored square
    love.graphics.setColor(0.8, 0.3, 0.3)
    love.graphics.rectangle("fill", x, y, 64 * scale, 64 * scale)
    love.graphics.setColor(1, 1, 1)
    love.graphics.rectangle("line", x, y, 64 * scale, 64 * scale)
  end
end

-- Draw a card with sprite or placeholder
function Assets:drawCard(card, x, y, w, h, isSelected)
  w = w or 100
  h = h or 140

  -- Determine card rarity for frame
  local rarity_name = "common"
  if card and card.data and card.data.weight then
    if card.data.weight >= 7 then rarity_name = "common"
    elseif card.data.weight >= 3 then rarity_name = "uncommon"
    elseif card.data.weight >= 2 then rarity_name = "rare"
    else rarity_name = "legendary" end
  end

  local frame = self:getSprite("card_frame_" .. rarity_name)

  if frame then
    love.graphics.setColor(1, 1, 1)
    love.graphics.draw(frame, x, y, 0, w / frame:getWidth(), h / frame:getHeight())
  else
    -- Placeholder card background
    local color = self.config.card_colors[card and card.type or "base"] or {0.5, 0.5, 0.5}

    if isSelected then
      love.graphics.setColor(color[1] + 0.2, color[2] + 0.2, color[3] + 0.2, 0.8)
    else
      love.graphics.setColor(color[1], color[2], color[3], 0.6)
    end

    love.graphics.rectangle("fill", x, y, w, h, 5)

    -- Border
    love.graphics.setColor(1, 1, 1)
    if isSelected then
      love.graphics.setLineWidth(3)
    else
      love.graphics.setLineWidth(1)
    end
    love.graphics.rectangle("line", x, y, w, h, 5)
    love.graphics.setLineWidth(1)
  end

  love.graphics.setColor(1, 1, 1)
end

-- Get element color
function Assets:getElementColor(element)
  return self.config.element_colors[element] or {1, 1, 1}
end

return Assets
