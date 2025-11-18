# CLAUDE.md - AI Assistant Guide for WordBound

This document provides comprehensive guidance for AI assistants (like Claude) working with the WordBound codebase.

## Table of Contents
1. [Project Overview](#project-overview)
2. [Architecture](#architecture)
3. [Codebase Structure](#codebase-structure)
4. [Key Conventions](#key-conventions)
5. [Development Workflows](#development-workflows)
6. [Common Tasks](#common-tasks)
7. [Testing & Debugging](#testing--debugging)
8. [Important Gotchas](#important-gotchas)
9. [Extension Guide](#extension-guide)

---

## Project Overview

**WordBound** is a roguelike deck-building game built with Love2D (Lua game framework) where players craft attacks by combining word components:
- **Prefix** (modifiers like "re-", "mega-")
- **Base** (core words like "fire", "bolt", "heal")
- **Suffix** (endings like "-burst", "-flare")

### Tech Stack
- **Engine:** Love2D 11.5 (Lua-based game framework)
- **Language:** Lua
- **Resolution:** 960x540 pixels
- **Target:** Desktop (cross-platform via Love2D)

### Current State
- ~2,554 lines of Lua code
- 16 playable heroes with unique evolution paths
- 12+ enemy types with scaling difficulty
- Full deck-building roguelike loop
- Mouse + keyboard controls
- Currency system (gold + souls)
- Evolution and reward systems

---

## Architecture

### Game Loop Flow
```
main.lua (entry point)
  └→ src/init.lua (loads all modules)
      └→ src/game.lua (game state manager)
          └→ States (title, heroselect, battle, reward, options, event)
```

### State Machine Pattern
The game uses a simple state machine (`Game:goto(state_name, ...)`):

```lua
-- State transitions
Title → HeroSelect → Battle → Reward → Battle (loop)
                         ↓
                      Options (ESC menu)
                         ↓
                       Event (special encounters)
```

### Core Systems

1. **Card System** (`src/combat/cardfactory.lua`, `src/combat/deck.lua`)
   - Card objects with type, rarity, usage tracking
   - Deck with draw/discard piles
   - Automatic reshuffling
   - Evolution checking

2. **Combat System** (`src/combat/combat.lua`, `src/combat/damage.lua`)
   - Word combination logic
   - Damage calculation from prefix+base+suffix
   - Status effects and special abilities

3. **Player Management** (`src/core/player.lua`)
   - HP, gold, souls
   - Deck ownership
   - Stats tracking (battles won, enemies killed, floor)

4. **Asset System** (`src/ui/assets.lua`)
   - Sprite loading with graceful fallbacks
   - Placeholder generation if assets missing
   - Element color management

5. **Data-Driven Design** (`data/` folder)
   - All content in Lua tables
   - Easy to extend without code changes
   - Heroes, cards, enemies, events all data-driven

---

## Codebase Structure

```
wordie/
├── main.lua                    # Entry point (Love2D callbacks)
├── conf.lua                    # Love2D configuration
├── src/
│   ├── init.lua                # Module loader (require all files)
│   ├── game.lua                # State manager + main game object
│   ├── core/                   # Core utilities
│   │   ├── util.lua            # Helper functions
│   │   ├── event.lua           # Event system
│   │   ├── timer.lua           # Timer/tween system
│   │   ├── rng.lua             # Random number generation
│   │   └── player.lua          # Player state management
│   ├── state/                  # Game states (screens)
│   │   ├── state.lua           # Base state class
│   │   ├── title.lua           # Title screen
│   │   ├── heroselect.lua      # Hero selection
│   │   ├── battle.lua          # Old battle (legacy)
│   │   ├── battle_v2.lua       # Current battle system
│   │   ├── reward.lua          # Post-battle rewards
│   │   ├── options.lua         # ESC menu
│   │   └── event.lua           # Special encounters
│   ├── ui/                     # UI components
│   │   ├── components.lua      # Reusable UI elements
│   │   ├── hud.lua             # Heads-up display
│   │   ├── wordhand.lua        # Card hand display
│   │   └── assets.lua          # Asset/sprite management
│   ├── combat/                 # Combat logic
│   │   ├── cardfactory.lua     # Card object creation
│   │   ├── deck.lua            # Deck management
│   │   ├── wordgen.lua         # Word generation
│   │   ├── damage.lua          # Damage calculation
│   │   └── combat.lua          # Combat manager
│   └── data/                   # Old data format (legacy)
│       ├── prefixes.lua
│       ├── bases.lua
│       ├── suffixes.lua
│       ├── enemies.lua
│       └── relics.lua
├── data/                       # New data format (current)
│   ├── heroes.lua              # 16 hero definitions
│   ├── base_words.lua          # All base words + evolutions
│   ├── prefix_pool.lua         # Prefix cards by rarity
│   ├── suffix_pool.lua         # Suffix cards by rarity
│   ├── starter_decks.lua       # Starting decks per hero
│   ├── enemies_extended.lua    # Enemy definitions (loaded in init.lua as EnemiesExt)
│   └── events.lua              # Event encounters
├── lib/                        # Third-party libraries
│   ├── class.lua               # OOP class system
│   └── inspect.lua             # Debug pretty-printing
├── assets/                     # NOT CREATED YET (optional)
│   └── sprites/                # Place sprites here
│       ├── heroes/
│       ├── enemies/
│       ├── ui/
│       └── effects/
└── *.md                        # Documentation files
```

### File Naming Conventions
- Snake_case for files: `hero_select.lua`, `card_factory.lua`
- PascalCase for classes/modules: `CardFactory`, `BattleStateV2`
- Lowercase for data tables: `heroes`, `base_words`

---

## Key Conventions

### Lua Patterns Used

#### 1. Class-based OOP
```lua
-- Using lib/class.lua
MyClass = Class("MyClass")

function MyClass:init(arg)
  self.value = arg
end

function MyClass:method()
  return self.value
end

-- Usage
local obj = MyClass(10)
```

#### 2. Module Pattern
```lua
-- In a file like src/foo.lua
local Foo = {}

function Foo.doSomething()
  -- implementation
end

return Foo  -- Export module
```

#### 3. Global Tables
Some systems are global (accessible everywhere):
- `Game` - Main game state manager
- `Player` - Current player state (created in battle)
- `Assets` - Asset management system
- `Heroes`, `BaseWords`, `PrefixPool`, etc. - Data tables

#### 4. State Class Pattern
```lua
MyState = Class("MyState", State)

function MyState:enter(...)
  -- Called when entering state
end

function MyState:update(dt)
  -- Called every frame
end

function MyState:draw()
  -- Render
end

function MyState:keypressed(key)
  -- Handle input
end
```

### Data Format Conventions

#### Card Data Structure
```lua
-- In data files
{
  id = "fire",           -- Unique identifier
  name = "Fire",         -- Display name
  element = "fire",      -- Element type
  type = "spell",        -- Type (spell/summon/technique)
  rarity = "common",     -- Rarity tier
  base_damage = 7,       -- Base damage value
  evolves_to = "ember",  -- Evolution target
  evolve_via = {         -- Evolution condition
    type = "usage",      -- usage | battle_wins | event
    count = 6
  }
}
```

#### Enemy Data Structure
```lua
{
  id = "slime",
  name = "Slime",
  tier = 1,              -- 1=common, 2=uncommon, 3=elite, 4=boss
  base_hp = 12,
  base_attack = 3,
  armor = 0,
  gold_drop = {6, 10},   -- Min, max
  soul_drop = 1,
  abilities = {}         -- Optional special abilities
}
```

#### Hero Data Structure
```lua
{
  id = "pyra",
  name = "Pyra",
  base_word = "fire",                    -- Starting base card
  evolutions = {"fire","ember","blaze","inferno"},
  affinity_prefixes = {"re","mega"},     -- Preferred prefixes
  affinity_suffixes = {"burst","flare"}, -- Preferred suffixes
  playstyle = "aggressive_striker"
}
```

### Naming Conventions

#### Variables
- `camelCase` for local variables: `localVar`, `playerHp`
- `snake_case` for data fields: `base_damage`, `evolve_via`
- `SCREAMING_CASE` for constants: `MAX_HAND_SIZE`, `DEFAULT_HP`

#### Functions
- `camelCase` for functions: `calculateDamage()`, `drawCard()`
- Colon `:` for methods: `obj:method()`
- Dot `.` for static functions: `Module.function()`

---

## Development Workflows

### Running the Game

```bash
# Standard way
love .

# Or specify path
love /path/to/wordie

# With console (useful for debugging)
# Already enabled in conf.lua (t.console = true)
```

### Debug Workflow

#### 1. Print Debugging
```lua
-- Use inspect for tables
print(inspect(myTable))

-- Simple values
print("Value:", value)
```

#### 2. Love2D Console
- Console window appears automatically (see conf.lua)
- All print statements appear there
- Lua errors show with stack traces

#### 3. Hot Code Reloading
Love2D doesn't support hot reload by default. To test changes:
1. Save file
2. Restart game (close and reopen)
3. Navigate to relevant screen

**Tip:** Comment out state transitions temporarily to skip to the state you're testing.

### Git Workflow

When making changes:

```bash
# Create feature branch (following the pattern)
git checkout -b claude/feature-name-SESSION_ID

# Make changes
# Commit frequently with clear messages
git add .
git commit -m "Add new enemy type: Ice Golem"

# Push to remote
git push -u origin claude/feature-name-SESSION_ID
```

**Important:** Branch names must start with `claude/` and end with session ID for push to succeed.

---

## Common Tasks

### Adding a New Hero

**Files to modify:**
1. `data/heroes.lua` - Add hero definition
2. `data/base_words.lua` - Add evolution line
3. `data/starter_decks.lua` - Add starter deck
4. (Optional) `assets/sprites/heroes/` - Add sprite

**Steps:**

1. Define the hero in `data/heroes.lua`:
```lua
{
  id = "newhero",
  name = "New Hero",
  base_word = "newbase",
  evolutions = {"newbase", "form2", "form3", "finalform"},
  affinity_prefixes = {"re", "mega"},
  affinity_suffixes = {"burst"},
  playstyle = "balanced_caster"
}
```

2. Add evolution line in `data/base_words.lua`:
```lua
newbase = {
  id = "newbase",
  name = "Newbase",
  element = "fire",
  type = "spell",
  rarity = "common",
  base_damage = 6,
  evolves_to = "form2",
  evolve_via = { type = "usage", count = 5 }
},
form2 = {
  id = "form2",
  name = "Form Two",
  element = "fire",
  type = "spell",
  rarity = "uncommon",
  base_damage = 10,
  evolves_to = "form3",
  evolve_via = { type = "battle_wins", count = 3 }
},
-- ... continue chain
```

3. Add starter deck in `data/starter_decks.lua`:
```lua
newhero = {
  bases = {"newbase", "newbase"},
  prefixes = {"re"},
  suffixes = {"burst"}
}
```

4. Test: Run game, select new hero, verify it works.

**Location references:**
- Hero selection: `src/state/heroselect.lua:20-50`
- Deck creation: `src/combat/cardfactory.lua:80-100`

### Adding a New Enemy

**File to modify:** `data/enemies_extended.lua` (loaded as `EnemiesExt` global)

**Steps:**

1. Add enemy definition:
```lua
{
  id = "ice_golem",
  name = "Ice Golem",
  tier = 3,              -- Elite enemy
  base_hp = 40,
  base_attack = 12,
  armor = 5,
  gold_drop = {30, 40},
  soul_drop = 4,
  abilities = {"freeze", "ice_armor"}
}
```

2. Enemy will automatically appear in battles at appropriate floors.

3. To add special abilities, modify `src/state/battle_v2.lua:300-400` combat resolution logic.

**Location reference:**
- Enemy creation: `src/state/battle_v2.lua:50-80`

### Adding New Cards

#### Prefix or Suffix

**Files:**
- `data/prefix_pool.lua` for prefixes
- `data/suffix_pool.lua` for suffixes

**Format:**
```lua
{
  id = "newprefix",
  name = "New",
  rarity = "uncommon",
  effect = {
    damage_mult = 1.3,
    -- or heal_mult, or armor_mult, etc.
    special = "recast_on_kill"
  }
}
```

#### Base Word

**File:** `data/base_words.lua`

Follow the evolution chain pattern shown in "Adding a New Hero" above.

### Modifying Combat Logic

**Key file:** `src/combat/damage.lua`

The `Damage.compute(prefix, base, suffix)` function calculates final damage.

**Example modification:**
```lua
-- In src/combat/damage.lua around line 30
function Damage.compute(prefix, base, suffix)
  local dmg = base.base_damage or 5

  -- Apply prefix multiplier
  if prefix and prefix.effect and prefix.effect.damage_mult then
    dmg = dmg * prefix.effect.damage_mult
  end

  -- YOUR NEW LOGIC HERE
  if someCondition then
    dmg = dmg * 2  -- Double damage
  end

  return dmg
end
```

### Adding a New Game State (Screen)

1. Create file: `src/state/mystate.lua`

```lua
MyState = Class("MyState", State)

function MyState:enter(param1, param2)
  self.data = param1
end

function MyState:update(dt)
  -- Update logic
end

function MyState:draw()
  love.graphics.print("My State", 100, 100)
end

function MyState:keypressed(key)
  if key == "return" then
    Game:goto("title")  -- Transition
  end
end

function MyState:mousepressed(x, y, button)
  -- Handle mouse clicks
end
```

2. Register in `src/init.lua`:
```lua
require("src.state.mystate")
```

3. Register in `src/game.lua:15-20`:
```lua
self.states["mystate"] = MyState()
```

4. Transition to it:
```lua
Game:goto("mystate", arg1, arg2)
```

---

## Testing & Debugging

### Manual Testing Checklist

When making changes, test:

1. **Basic Flow**
   - Title → Hero Select → Battle → Reward
   - ESC menu works
   - Return to title

2. **Combat**
   - Card selection (keyboard + mouse)
   - Attack execution
   - Damage calculation
   - Enemy AI/behavior

3. **Evolution**
   - Play base card multiple times
   - Evolution popup appears
   - Evolution executes correctly

4. **Rewards**
   - Cards offered correctly
   - Can select/skip
   - Cards added to deck

5. **Currency**
   - Gold/souls increase correctly
   - Display updates

### Common Debug Points

#### Check Player State
```lua
-- In any state
print("Player HP:", Player.hp)
print("Player Gold:", Player.gold)
print("Deck size:", #Player.deck.draw_pile + #Player.deck.discard_pile)
```

#### Check Card State
```lua
-- In battle
print("Hand:", inspect(deck.hand_prefixes))
print("Selected base:", inspect(selected_base))
```

#### Check Combat Calculation
```lua
-- In src/combat/damage.lua
print("Computing damage:")
print("  Prefix:", inspect(prefix))
print("  Base:", inspect(base))
print("  Suffix:", inspect(suffix))
print("  Result:", dmg)
```

### Automated Testing

Currently, the project has no automated tests. When adding them:

1. Use a Lua testing framework (busted, luaunit)
2. Focus on:
   - Damage calculations
   - Card evolution logic
   - Deck management
   - State transitions

---

## Important Gotchas

### 1. Two Data Systems Coexist

**Legacy:** `src/data/` - Old format (prefixes.lua, bases.lua, etc.)
**Current:** `data/` - New format (base_words.lua, prefix_pool.lua, etc.)

The new system (`data/`) is used for cards and heroes.
The old system (`src/data/`) is used for some combat calculations (compatibility layer exists).

**When adding content:** Use the `data/` folder (new system).

### 2. Global State

Several things are global:
- `Game` - Game state manager
- `Player` - Player object (created in battle_v2.lua)
- `Assets` - Asset manager
- All data tables (Heroes, BaseWords, etc.)

Be careful not to accidentally overwrite these.

### 3. State Lifecycle

States persist between transitions. If you store data in a state:
```lua
function BattleState:enter()
  self.turn = 1  -- This persists!
end
```

**Solution:** Reset state in `enter()` method.

### 4. Love2D Coordinates

Origin (0,0) is **top-left**.
- Positive X → right
- Positive Y → down

### 5. require() Caching

Lua caches `require()` calls. If you modify a data file, you must restart the game.

### 6. Card vs Card Data

**Card object** (created by CardFactory):
```lua
{
  type = "base",
  id = "fire",
  data = { ... },      -- Reference to BaseWords["fire"]
  usage_count = 0,
  level = 1
}
```

**Card data** (in data files):
```lua
BaseWords["fire"] = {
  id = "fire",
  name = "Fire",
  base_damage = 7,
  -- ...
}
```

Don't confuse the two!

### 7. Evolution State

Evolution is tracked in the **card object**, not the data.
When a card evolves, `CardFactory.evolveCard()` creates a NEW card object pointing to different data.

### 8. Mouse Click Detection

Mouse coordinates are in screen space (0-960 width, 0-540 height).
For clickable regions, define rectangles and check:
```lua
function isInside(mx, my, x, y, w, h)
  return mx >= x and mx <= x+w and my >= y and my <= y+h
end
```

---

## Extension Guide

### Adding New Game Mechanics

#### Status Effects

1. Define in data:
```lua
-- In a card's effect
effect = {
  apply_status = "burn",
  status_duration = 3
}
```

2. Track on enemy/player:
```lua
-- In battle state
enemy.statuses = {
  burn = { duration = 3, damage = 5 }
}
```

3. Process in combat:
```lua
-- In battle update or end-turn
for status, data in pairs(enemy.statuses) do
  if status == "burn" then
    enemy.hp = enemy.hp - data.damage
  end
  data.duration = data.duration - 1
end
```

#### Relics (Passive Items)

1. Define in `data/relics.lua` (or create if needed)
```lua
relics = {
  flame_charm = {
    id = "flame_charm",
    name = "Flame Charm",
    desc = "+20% fire damage",
    effect = {
      element_boost = { fire = 1.2 }
    }
  }
}
```

2. Add to Player:
```lua
Player.relics = {}
table.insert(Player.relics, relics.flame_charm)
```

3. Apply in damage calculation:
```lua
-- In src/combat/damage.lua
for _, relic in ipairs(Player.relics) do
  if relic.effect.element_boost and relic.effect.element_boost[element] then
    dmg = dmg * relic.effect.element_boost[element]
  end
end
```

#### Shop System

1. Create state: `src/state/shop.lua`
2. Define shop items in `data/shop.lua`
3. Use Player.gold to purchase
4. Add cards via `deck:addCard(card)`

Example shop state structure:
```lua
ShopState = Class("ShopState", State)

function ShopState:enter()
  self.items = {
    { type = "card", card = CardFactory.makeCardFromBase("heal"), cost = 50 },
    { type = "remove", cost = 75 },
    { type = "relic", relic = relics.flame_charm, cost = 100 }
  }
  self.selected = 1
end

function ShopState:keypressed(key)
  if key == "return" then
    local item = self.items[self.selected]
    if Player.gold >= item.cost then
      Player.gold = Player.gold - item.cost
      -- Add item to player
    end
  end
end
```

### Improving UI/UX

#### Adding Animations

Love2D doesn't have built-in tweening. Use `src/core/timer.lua` or add a tweening library.

Example simple animation:
```lua
-- In state
self.anim_progress = 0

function State:update(dt)
  self.anim_progress = math.min(1, self.anim_progress + dt * 2)
end

function State:draw()
  local x = 100 + self.anim_progress * 200  -- Slide in
  love.graphics.rectangle("fill", x, 100, 50, 50)
end
```

#### Adding Particle Effects

```lua
-- In init or asset loading
explosionPS = love.graphics.newParticleSystem(image, 100)
explosionPS:setParticleLifetime(0.5, 1)
explosionPS:setEmissionRate(100)
-- ... configure more properties

-- In battle when dealing damage
explosionPS:setPosition(enemyX, enemyY)
explosionPS:emit(20)

-- In update
explosionPS:update(dt)

-- In draw
love.graphics.draw(explosionPS)
```

### Performance Optimization

#### Reduce Allocations

```lua
-- Bad: Creates new table every frame
function State:draw()
  local colors = {1, 0, 0}
  love.graphics.setColor(colors)
end

-- Good: Reuse table
local RED = {1, 0, 0}
function State:draw()
  love.graphics.setColor(RED)
end
```

#### Batch Drawing

```lua
-- Instead of many draw calls
for i, card in ipairs(cards) do
  love.graphics.draw(cardSprite, x + i*50, y)
end

-- Use SpriteBatch (advanced)
batch = love.graphics.newSpriteBatch(cardSprite, 100)
for i, card in ipairs(cards) do
  batch:add(x + i*50, y)
end
love.graphics.draw(batch)
```

---

## AI Assistant Guidelines

### When Working on This Codebase

1. **Always check existing documentation first:**
   - IMPLEMENTATION_GUIDE.md - Technical details
   - GAMEPLAY_GUIDE.md - Game mechanics
   - TODO_Wordbound_NextSteps.md - Planned features
   - This file (CLAUDE.md) - Development guide

2. **Understand the dual data system:**
   - Use `data/` folder for new content
   - Maintain compatibility with `src/data/` legacy system

3. **Test thoroughly:**
   - Run the game after changes
   - Test keyboard AND mouse controls
   - Verify state transitions work
   - Check that data changes appear in-game

4. **Follow existing patterns:**
   - Match coding style (see Key Conventions)
   - Use the Class system for OOP
   - Follow state lifecycle patterns
   - Use consistent naming

5. **Document your changes:**
   - Update relevant .md files
   - Add comments to complex code
   - Update this file if adding new systems

6. **Handle errors gracefully:**
   - Use `assert()` for critical checks
   - Provide fallbacks for missing assets
   - Print helpful error messages

7. **Version control best practices:**
   - Branch names: `claude/feature-name-SESSION_ID`
   - Clear commit messages
   - Commit logical units of work
   - Push to correct branch

### Common Requests and How to Handle Them

**"Add a new hero"**
→ Follow "Adding a New Hero" in Common Tasks section

**"Add a new enemy"**
→ Edit `data/enemies_extended.lua`, follow pattern

**"Change damage calculation"**
→ Edit `src/combat/damage.lua:20-50`

**"Add new card type"**
→ Edit relevant pool in `data/prefix_pool.lua` or `data/suffix_pool.lua`

**"Make UI better"**
→ Edit state draw() methods, consider `src/ui/components.lua` for reusable elements

**"Add shop"**
→ Create new state, use Player.gold for purchases

**"Fix bug in battle"**
→ Check `src/state/battle_v2.lua`, add debug prints, test thoroughly

**"Add sound effects"**
→ Extend `src/ui/assets.lua` with sound loading, play in appropriate states

---

## Quick Reference

### Key Files by Purpose

| Purpose | File | Line Range |
|---------|------|------------|
| Entry point | main.lua | 1-22 |
| State manager | src/game.lua | 1-50 |
| Battle logic | src/state/battle_v2.lua | 1-600 |
| Damage calc | src/combat/damage.lua | 1-100 |
| Card creation | src/combat/cardfactory.lua | 1-150 |
| Deck management | src/combat/deck.lua | 1-200 |
| Hero data | data/heroes.lua | 1-200 |
| Base word data | data/base_words.lua | 1-500 |
| Enemy data | data/enemies_extended.lua | 1-300 |

### Love2D Quick Reference

```lua
-- Drawing
love.graphics.rectangle(mode, x, y, width, height)
love.graphics.circle(mode, x, y, radius)
love.graphics.print(text, x, y)
love.graphics.setColor(r, g, b, a)  -- 0-1 range
love.graphics.draw(image, x, y, rotation, scaleX, scaleY)

-- Input
love.keyboard.isDown(key)
love.mouse.getPosition()

-- Timing
dt = delta time in seconds (in update function)

-- Math
love.math.random(min, max)
```

### Lua Quick Reference

```lua
-- Tables (arrays start at 1!)
local t = {1, 2, 3}
t[1]  -- Returns 1
#t    -- Length: 3
table.insert(t, value)
table.remove(t, index)

-- Iteration
for i, v in ipairs(t) do  -- Array iteration
  print(i, v)
end

for k, v in pairs(t) do   -- Key-value iteration
  print(k, v)
end

-- Strings
string.format("%s: %d", "HP", 50)
string.sub(str, start, end)
string.find(str, pattern)

-- Classes (using lib/class.lua)
MyClass = Class("MyClass")
function MyClass:init() end
local obj = MyClass()
```

---

## Conclusion

This guide should provide everything needed to work effectively with the WordBound codebase. When in doubt:

1. Check the existing code for patterns
2. Refer to Love2D documentation: https://love2d.org/wiki/
3. Test changes immediately
4. Update documentation when adding features

Happy coding!

---

**Document Version:** 1.0
**Last Updated:** 2025-11-18
**Codebase Version:** ~2,554 lines, 16 heroes, 12+ enemies, full roguelike loop
