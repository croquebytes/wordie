Damage = {}

-- Returns: word_string, damage_number, effects_table
function Damage.compute(prefix, base, suffix, relics)
  -- Build word string (compatible with both old and new data formats)
  local word = ""

  if prefix then
    local prefix_text = prefix.text or prefix.key or prefix.id or "prefix"
    word = prefix_text .. (prefix.hyphen and "-" or "")
  end

  local base_text = base.text or base.key or base.id or "base"
  word = word .. base_text

  if suffix then
    local suffix_text = suffix.text or suffix.key or suffix.id or "suffix"
    word = word .. (suffix.hyphen and "-" or "") .. suffix_text
  end

  -- Get base damage (new format uses base_damage, old uses damage)
  local baseDmg = base.base_damage or base.damage or 5
  local mult = 1.0
  local flat = 0
  local effects = {}

  -- Process prefix modifiers
  if prefix then
    if prefix.mult then mult = mult * prefix.mult end
    if prefix.flat then flat = flat + prefix.flat end
    if prefix.effects then
      for k,v in pairs(prefix.effects) do effects[k] = (effects[k] or 0) + v end
    end
  end

  -- Process suffix modifiers
  if suffix then
    if suffix.mult then mult = mult * suffix.mult end
    if suffix.flat then flat = flat + suffix.flat end
    if suffix.effects then
      for k,v in pairs(suffix.effects) do effects[k] = (effects[k] or 0) + v end
    end
  end

  -- Extract effects from new data format (base_words.lua style)
  if base then
    if base.burn and base.burn > 0 then
      effects.burn = (effects.burn or 0) + base.burn
    end
    if base.heal and base.heal > 0 then
      effects.heal = (effects.heal or 0) + base.heal
    end
    if base.armor and base.armor > 0 then
      effects.armor = (effects.armor or 0) + base.armor
    end
    if base.lifesteal and base.lifesteal > 0 then
      effects.lifesteal = (effects.lifesteal or 0) + base.lifesteal
    end
  end

  local dmg = math.floor(baseDmg * mult + flat)

  return word, dmg, effects
end

return Damage
