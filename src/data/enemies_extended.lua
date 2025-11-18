-- src/data/enemies_extended.lua
-- Extended enemy roster with varied abilities

local EnemiesExt = {}

-- Enemy factory
function EnemiesExt.make(enemy_id, floor)
  floor = floor or 1
  local scaling = 1 + (floor - 1) * 0.15  -- 15% scaling per floor

  local enemies = {
    -- Tier 1: Common enemies (floors 1-2)
    slime = {
      id = "slime",
      name = "Slime",
      tier = 1,
      hp = math.floor(12 * scaling),
      maxhp = math.floor(12 * scaling),
      atk = math.floor(3 * scaling),
      gold = 8 + floor * 2,
      souls = 1,
      abilities = {},
    },

    goblin = {
      id = "goblin",
      name = "Goblin",
      tier = 1,
      hp = math.floor(16 * scaling),
      maxhp = math.floor(16 * scaling),
      atk = math.floor(5 * scaling),
      gold = 10 + floor * 2,
      souls = 1,
      abilities = { "quick" },  -- Attacks first
    },

    bat = {
      id = "bat",
      name = "Cave Bat",
      tier = 1,
      hp = math.floor(8 * scaling),
      maxhp = math.floor(8 * scaling),
      atk = math.floor(4 * scaling),
      gold = 6 + floor * 2,
      souls = 1,
      abilities = { "dodge_chance_25" },
    },

    -- Tier 2: Uncommon enemies (floors 2-4)
    skeleton = {
      id = "skeleton",
      name = "Skeleton Warrior",
      tier = 2,
      hp = math.floor(20 * scaling),
      maxhp = math.floor(20 * scaling),
      atk = math.floor(6 * scaling),
      armor = 2,
      gold = 15 + floor * 3,
      souls = 2,
      abilities = { "armor_regen" },  -- Regains 1 armor per turn
    },

    bandit = {
      id = "bandit",
      name = "Bandit",
      tier = 2,
      hp = math.floor(18 * scaling),
      maxhp = math.floor(18 * scaling),
      atk = math.floor(7 * scaling),
      gold = 20 + floor * 3,  -- Drops more gold
      souls = 2,
      abilities = { "steal_gold" },  -- May steal gold on hit
    },

    cultist = {
      id = "cultist",
      name = "Dark Cultist",
      tier = 2,
      hp = math.floor(15 * scaling),
      maxhp = math.floor(15 * scaling),
      atk = math.floor(5 * scaling),
      gold = 12 + floor * 3,
      souls = 3,
      abilities = { "curse" },  -- Applies debuff
    },

    -- Tier 3: Rare/Elite enemies (floors 3-5)
    orc_warrior = {
      id = "orc_warrior",
      name = "Orc Warrior",
      tier = 3,
      hp = math.floor(35 * scaling),
      maxhp = math.floor(35 * scaling),
      atk = math.floor(10 * scaling),
      armor = 3,
      gold = 25 + floor * 4,
      souls = 3,
      abilities = { "enrage" },  -- Gains attack when damaged
      elite = true,
    },

    necromancer = {
      id = "necromancer",
      name = "Necromancer",
      tier = 3,
      hp = math.floor(25 * scaling),
      maxhp = math.floor(25 * scaling),
      atk = math.floor(7 * scaling),
      gold = 30 + floor * 4,
      souls = 5,
      abilities = { "summon_skeleton" },  -- Summons minion
      elite = true,
    },

    fire_elemental = {
      id = "fire_elemental",
      name = "Fire Elemental",
      tier = 3,
      hp = math.floor(28 * scaling),
      maxhp = math.floor(28 * scaling),
      atk = math.floor(8 * scaling),
      gold = 28 + floor * 4,
      souls = 4,
      abilities = { "burn_aura" },  -- Applies burn to player
      elite = true,
    },

    -- Tier 4: Boss enemies (floors 5+)
    dragon = {
      id = "dragon",
      name = "Ancient Dragon",
      tier = 4,
      hp = math.floor(80 * scaling),
      maxhp = math.floor(80 * scaling),
      atk = math.floor(15 * scaling),
      armor = 5,
      gold = 100 + floor * 10,
      souls = 10,
      abilities = { "dragon_breath", "flight" },
      boss = true,
    },

    lich = {
      id = "lich",
      name = "Lich Lord",
      tier = 4,
      hp = math.floor(60 * scaling),
      maxhp = math.floor(60 * scaling),
      atk = math.floor(12 * scaling),
      gold = 100 + floor * 10,
      souls = 12,
      abilities = { "resurrect_once", "drain_life" },
      boss = true,
    },

    demon = {
      id = "demon",
      name = "Demon Prince",
      tier = 4,
      hp = math.floor(70 * scaling),
      maxhp = math.floor(70 * scaling),
      atk = math.floor(18 * scaling),
      gold = 120 + floor * 10,
      souls = 15,
      abilities = { "hellfire", "regenerate" },
      boss = true,
    },
  }

  local enemy = enemies[enemy_id]
  if not enemy then
    return enemies.slime  -- Fallback
  end

  -- Deep copy to avoid modifying template
  local instance = {}
  for k, v in pairs(enemy) do
    if type(v) == "table" then
      instance[k] = {}
      for i, val in ipairs(v) do
        table.insert(instance[k], val)
      end
    else
      instance[k] = v
    end
  end

  -- Initialize combat state
  instance.currenthp = instance.hp
  instance.burn = 0
  instance.poison = 0
  instance.buffs = {}
  instance.debuffs = {}

  return instance
end

-- Get random enemy for a floor
function EnemiesExt.random(floor)
  floor = floor or 1

  local pool = {}

  if floor <= 2 then
    -- Early floors: mostly common
    pool = { "slime", "slime", "goblin", "bat", "bat" }
  elseif floor <= 4 then
    -- Mid floors: mix of common and uncommon
    pool = { "goblin", "bat", "skeleton", "bandit", "cultist", "cultist" }
  elseif floor <= 6 then
    -- Late floors: uncommon and rare
    pool = { "skeleton", "bandit", "cultist", "orc_warrior", "necromancer", "fire_elemental" }
  else
    -- Very late: mostly elites
    pool = { "orc_warrior", "necromancer", "fire_elemental", "necromancer" }
  end

  local enemy_id = pool[math.random(#pool)]
  return EnemiesExt.make(enemy_id, floor)
end

-- Get boss for a floor
function EnemiesExt.boss(floor)
  local bosses = { "dragon", "lich", "demon" }
  local boss_id = bosses[math.random(#bosses)]
  return EnemiesExt.make(boss_id, floor)
end

-- Check if enemy has ability
function EnemiesExt.hasAbility(enemy, ability)
  if not enemy.abilities then return false end
  for _, a in ipairs(enemy.abilities) do
    if a == ability then return true end
  end
  return false
end

return EnemiesExt
