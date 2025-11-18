# WordBound Implementation Guide

This guide explains all the new features that have been implemented in your WordBound Love2D game.

## What's Been Implemented

### ✅ 1. Card Factory System
**Location:** `src/combat/cardfactory.lua`

The card factory creates proper card objects from your data files:

```lua
-- Create cards from IDs
local fireCard = CardFactory.makeCardFromBase("fire")
local reCard = CardFactory.makeCardFromPrefix("re")
local burstCard = CardFactory.makeCardFromSuffix("burst")

-- Build a complete starter deck for a hero
local deck = CardFactory.makeStarterDeck("pyra")

-- Draw random cards by rarity
local commonPrefix = CardFactory.drawRandomPrefix("common")
local rarePrefix = CardFactory.drawRandomPrefix("rare")
```

**Card Structure:**
- `type`: "prefix", "base", or "suffix"
- `id`: unique identifier
- `data`: reference to source data (from base_words.lua, prefix_pool.lua, suffix_pool.lua)
- `usage_count`: tracks how many times played (for evolution)
- `level`: for future upgrade system

### ✅ 2. Deck Management System
**Location:** `src/combat/deck.lua`

Manages the player's deck with proper draw/discard mechanics:

```lua
-- Create deck for a hero
local deck = Deck("pyra")

-- Draw a hand
deck:drawHand(3, 3, 3)  -- 3 prefixes, 3 bases, 3 suffixes

-- Play cards (tracks usage for evolution)
deck:playCards(prefix, base, suffix)

-- Discard and redraw
deck:discardHand()
deck:drawHand(3, 3, 3)

-- Check for evolutions
local evolvable = deck:getEvolvableBases()
if deck:checkEvolution(card) then
  deck:evolveCard(card)
end

-- Track wins
deck:recordBattleWin()
```

**Features:**
- Automatic reshuffling when draw pile is empty
- Usage count tracking on all base cards
- Battle win counter for evolution conditions
- Evolution checking and execution

### ✅ 3. Hero Selection Screen
**Location:** `src/state/heroselect.lua`

A proper hero selection screen that displays all 16 heroes:

**Controls:**
- `UP/DOWN`: Select hero
- `ENTER`: Choose hero and start battle
- `ESC`: Back to title

**Display:**
- Hero name and base word
- Playstyle description
- Evolution line preview
- Scrollable list (shows 7 at a time)

### ✅ 4. Evolution System
**Location:** Integrated into `Deck` and `BattleState`

Cards now properly track usage and can evolve based on conditions:

**Evolution Types:**
1. **Usage-based**: Card evolves after being played N times
2. **Battle wins**: Card evolves after winning N battles
3. **Event-based**: Card evolves through special events

**How it works:**
- Usage counts are tracked per card
- After each attack, system checks for eligible evolutions
- Player is prompted with evolution popup
- Press `E` to evolve or `N` to skip
- Evolution preserves usage count on new card

### ✅ 5. Improved Battle UI
**Location:** `src/state/battle.lua`

The battle screen now shows:
- Hero name at the top
- Card slots with visual indicators:
  - Color-coded by rarity (gray/green/blue/orange)
  - Selected cards have thick white borders
  - Base cards show usage count
  - Evolution-ready cards show "EVOLVE!" in yellow
  - Cards show evolution path (e.g., "→ ember")
- Combat log with recent actions
- Evolution popups when cards are ready

### ✅ 6. Asset & Sprite System
**Location:** `src/ui/assets.lua`

A comprehensive asset management system with placeholder support:

```lua
-- Initialize (called in Game:load())
Assets:init()

-- Draw sprites (with automatic placeholders)
Assets:drawHero("pyra", x, y, scale)
Assets:drawEnemy("slime", x, y, scale)
Assets:drawCard(card, x, y, width, height, isSelected)

-- Get element colors for effects
local fireColor = Assets:getElementColor("fire")
```

**Asset Directory Structure** (create these folders):
```
assets/
├── sprites/
│   ├── heroes/
│   │   ├── pyra.png
│   │   ├── mira.png
│   │   └── ... (all 16 heroes)
│   ├── enemies/
│   │   ├── slime.png
│   │   ├── goblin.png
│   │   └── ...
│   ├── ui/
│   │   ├── card_common.png
│   │   ├── card_uncommon.png
│   │   ├── card_rare.png
│   │   └── card_legendary.png
│   └── effects/
│       ├── fire.png
│       ├── ice.png
│       └── ...
├── fonts/
│   ├── title.ttf
│   └── body.ttf
└── sounds/
    └── ... (future)
```

**Features:**
- Graceful fallback to colored placeholders if sprites missing
- Element-based color coding
- Rarity-based card frames
- Easy to extend with new assets

### ✅ 7. Event System
**Location:** `src/state/event.lua` and `data/events.lua`

Special event encounters with choices:

**Available Events:**
1. **Etym Altar**: Evolve base words (cost: 30 gold)
2. **Word Forge**: Combine words into hybrids (cost: 20 gold)
3. **Runesmith**: Upgrade suffix rarity (cost: 25 gold)
4. **Shadow Lexicon**: Convert light/dark alignment (cost: 4 HP)
5. **Time Well**: Gain time-based prefixes (cost: 30-40 gold)

**How to trigger events:**
```lua
-- From another state (e.g., map or battle victory)
Game:goto("event", "etym_altar", playerDeck, callbackFunction)
```

**Event Structure:**
```lua
{
  id = "event_name",
  name = "Display Name",
  desc = "Description",
  flavor = "Flavor text",
  options = {
    { text = "Option 1", cost = "10 gold", effect = "effect_id", effect_desc = "What it does" },
    { text = "Option 2", cost = "Free", effect = "none" }
  }
}
```

## How to Add Sprites

### Adding Hero Sprites

1. Create PNG images (recommended 64x64 or 128x128)
2. Name them after hero IDs: `pyra.png`, `mira.png`, etc.
3. Place in `assets/sprites/heroes/`
4. They'll automatically load and display!

**Hero IDs:**
- pyra, mira, thorne, kael, vex, solara, arcan, brann
- glacia, rook, sable, zeph, lyra, toxin, aegis, chrona

### Adding Card Art

Create card frame sprites in different rarities:
- `assets/sprites/ui/card_common.png`
- `assets/sprites/ui/card_uncommon.png`
- `assets/sprites/ui/card_rare.png`
- `assets/sprites/ui/card_legendary.png`

The system will automatically use these for card rendering.

### Adding Effect Animations

Place effect sprites in `assets/sprites/effects/`:
- `fire.png`, `ice.png`, `lightning.png`, `heal.png`, etc.

You can then draw them in battle:
```lua
local fx = Assets:getSprite("fx_fire")
if fx then
  love.graphics.draw(fx, x, y)
end
```

## Next Steps (Not Yet Implemented)

### 1. Map/Node Progression System
Create a Slay the Spire-style map where players choose paths:
- Combat nodes
- Event nodes (trigger the event system)
- Shop nodes
- Rest nodes

**Recommended location:** `src/state/map.lua`

### 2. Reward System
After battle victories, offer:
- New cards (draw from prefix/suffix pools by rarity)
- Gold
- Relics
- Random events

### 3. Shop System
Allow players to spend gold on:
- Common/uncommon cards
- Card removal
- Card upgrades
- Health potions

### 4. Meta-Progression
Track unlocks across runs:
- New hero unlocks
- New base word families
- New prefixes/suffixes
- Achievement system

### 5. Sound Effects
The asset system is ready for sounds:
```lua
Assets:loadSound("attack", "assets/sounds/attack.wav")
local sound = Assets:getSound("attack")
sound:play()
```

## Game Flow

Current flow:
```
Title Screen
    ↓
Hero Select (choose from 16 heroes)
    ↓
Battle (fight enemy, evolve cards)
    ↓
Back to Hero Select
```

Recommended future flow:
```
Title Screen
    ↓
Hero Select
    ↓
Map (choose path)
    ↓
Combat / Event / Shop / Rest
    ↓
Rewards
    ↓
Map (continue)
    ↓
Boss Fight
    ↓
Victory / Defeat
```

## Testing Your Implementation

1. Run the game: `love .`
2. Test hero selection - all 16 heroes should be selectable
3. Choose a hero and enter battle
4. Play cards by:
   - Q/W to cycle prefixes
   - A/S to cycle bases
   - Z/X to cycle suffixes
   - SPACE to attack
5. Watch for evolution indicators on base cards
6. After 6 uses of "fire", you should see "EVOLVE!" indicator
7. Press E to evolve when prompted

## Adding More Heroes

To add a new hero:

1. **Add to** `data/heroes.lua`:
```lua
{
  id = "newhero",
  name = "New Hero",
  base_word = "newbase",
  evolutions = { "form1", "form2", "form3" },
  affinity_prefixes = { "re", "mega" },
  affinity_suffixes = { "burst", "flare" },
  playstyle = "unique_style",
}
```

2. **Add evolution line to** `data/base_words.lua`:
```lua
newbase = {
  id = "newbase",
  element = "element_type",
  type = "spell",
  base_damage = 5,
  evolves_to = "form1",
  evolve_via = { type = "usage", count = 5 },
},
form1 = { --[[ evolution 1 ]] },
form2 = { --[[ evolution 2 ]] },
form3 = { --[[ final form ]] },
```

3. **Add starter deck to** `data/starter_decks.lua`:
```lua
newhero = {
  bases = { "newbase", "newbase" },
  prefixes = { "re" },
  suffixes = { "burst" },
},
```

4. **Add sprite** (optional): `assets/sprites/heroes/newhero.png`

## Troubleshooting

**"Unknown hero" error:**
- Check that hero ID matches in all 3 data files
- Ensure starter deck uses valid card IDs

**Cards not evolving:**
- Check `evolve_via` conditions in base_words.lua
- Verify usage count is incrementing (visible on cards)
- Check battle_wins counter (shown at top of battle screen)

**Sprites not loading:**
- Ensure file paths are correct
- Check that PNG files are valid
- Game will show colored placeholders if sprites missing (this is OK for prototyping!)

**Event screen crashes:**
- Verify event ID exists in data/events.lua
- Check that event has `options` table

## File Reference

**New Files Created:**
- `src/combat/cardfactory.lua` - Card object creation
- `src/combat/deck.lua` - Deck management
- `src/state/heroselect.lua` - Hero selection screen
- `src/state/event.lua` - Event encounter screen
- `src/ui/assets.lua` - Asset/sprite management

**Modified Files:**
- `src/init.lua` - Added new requires
- `src/game.lua` - Added Assets init and event state
- `src/state/title.lua` - Updated to go to hero select
- `src/state/battle.lua` - Complete rewrite with deck system
- `data/events.lua` - Added event options and descriptions

**Data Files (already existed):**
- `data/heroes.lua` - 16 hero definitions
- `data/base_words.lua` - All evolution lines
- `data/prefix_pool.lua` - Prefix cards by rarity
- `data/suffix_pool.lua` - Suffix cards by rarity
- `data/starter_decks.lua` - Starting cards per hero

Enjoy your enhanced WordBound game! 🎮✨
