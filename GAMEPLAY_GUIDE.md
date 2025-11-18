# WordBound - Gameplay Guide

## 🎮 New Features Implemented

Your game now has a complete roguelike system with mouse support, currency, multiple enemies, and progression!

---

## 🖱️ Mouse Support

**You can now play entirely with the mouse!**

### In Battle:
- **Click on cards** to select them (prefix, base, suffix)
- **Click the Attack button** to execute your attack
- Visual feedback shows selected cards with brighter colors

### In Menus:
- **Click menu options** to select and execute
- Works in:
  - Hero Selection
  - Options Menu
  - Reward Screen
  - Event Screens

---

## 💰 Currency System

### Gold (Yellow)
- **Starting amount:** 100 gold
- **Earn from:** Defeating enemies
- **Use for:**
  - Shop purchases
  - Event costs
  - Card removal
  - Upgrades

**Amount earned scales with enemy tier:**
- Common enemies: 6-10 gold
- Uncommon enemies: 12-20 gold
- Elite enemies: 25-30 gold
- Bosses: 100+ gold

### Souls (Purple)
- **Starting amount:** 0 souls
- **Earn from:** Defeating enemies
- **Use for:**
  - Powerful upgrades
  - Rare cards
  - Special unlocks

**Amount earned:**
- Common: 1 soul
- Uncommon: 2-3 souls
- Elite: 3-5 souls
- Bosses: 10-15 souls

---

## 👹 Enemy Roster (12+ Types!)

### Tier 1: Common (Floors 1-2)
**Slime**
- HP: 12
- Attack: 3
- Drops: 8 gold, 1 soul
- No special abilities

**Goblin**
- HP: 16
- Attack: 5
- Drops: 10 gold, 1 soul
- Ability: Quick (attacks first)

**Cave Bat**
- HP: 8
- Attack: 4
- Drops: 6 gold, 1 soul
- Ability: 25% dodge chance

### Tier 2: Uncommon (Floors 2-4)
**Skeleton Warrior**
- HP: 20
- Attack: 6
- Armor: 2
- Drops: 15 gold, 2 souls
- Ability: Armor regeneration (1/turn)

**Bandit**
- HP: 18
- Attack: 7
- Drops: 20 gold, 2 souls
- Ability: May steal gold on hit

**Dark Cultist**
- HP: 15
- Attack: 5
- Drops: 12 gold, 3 souls
- Ability: Applies curse debuff

### Tier 3: Elite (Floors 3-5)
**Orc Warrior** ⭐
- HP: 35
- Attack: 10
- Armor: 3
- Drops: 25 gold, 3 souls
- Ability: Enrage (gains attack when damaged)

**Necromancer** ⭐
- HP: 25
- Attack: 7
- Drops: 30 gold, 5 souls
- Ability: Summons skeleton minion

**Fire Elemental** ⭐
- HP: 28
- Attack: 8
- Drops: 28 gold, 4 souls
- Ability: Burn aura (applies burn to player)

### Tier 4: Bosses (Floors 5+)
**Ancient Dragon** 👑
- HP: 80
- Attack: 15
- Armor: 5
- Drops: 100+ gold, 10 souls
- Abilities: Dragon breath, Flight

**Lich Lord** 👑
- HP: 60
- Attack: 12
- Drops: 100+ gold, 12 souls
- Abilities: Resurrect once, Drain life

**Demon Prince** 👑
- HP: 70
- Attack: 18
- Drops: 120+ gold, 15 souls
- Abilities: Hellfire, Regenerate

**Enemy Scaling:**
- All enemies scale +15% per floor
- HP, attack, and gold scale automatically
- Creates natural difficulty curve

---

## 🎁 Reward System

After each victory, you get a reward screen!

### Automatic Rewards:
- **Gold** - Added immediately
- **Souls** - Added immediately

### Card Rewards:
Choose 1 of 3 random cards or skip:

**Rarity Distribution:**
- 70% chance: Common card
- 20% chance: Uncommon card
- 10% chance: Rare card

**Card Types:**
- Prefixes (50% chance)
- Suffixes (50% chance)

**Options:**
- Click/select a card to add it to your deck
- Click "SKIP" to take no card
- Press ESC to skip

Cards are immediately added to your deck's draw pile!

---

## ⚙️ Options Menu (ESC)

Press **ESC** during battle to open options:

### Available Options:
1. **Resume Game** - Return to battle
2. **Return to Title** - Abandon run, go to title screen
3. **Quit Game** - Exit application

**Controls:**
- UP/DOWN arrows or Click to navigate
- ENTER or Click to select
- ESC to resume

---

## 🎯 Complete Control Scheme

### Keyboard Controls:

**Title Screen:**
- `ENTER` - Start game

**Hero Selection:**
- `UP/DOWN` - Browse heroes
- `ENTER` - Select hero
- `ESC` - Back to title

**Battle:**
- `Q/W` - Cycle prefix cards
- `A/S` - Cycle base cards
- `Z/X` - Cycle suffix cards
- `SPACE` - Attack with selected cards
- `ESC` - Open options menu
- `E` - Evolve card (when prompted)
- `N` - Skip evolution
- `ENTER` - Continue (after victory/defeat)

**Reward Screen:**
- `LEFT/RIGHT` - Browse card rewards
- `ENTER` - Choose selected card
- `ESC` - Skip rewards

**Options Menu:**
- `UP/DOWN` - Navigate
- `ENTER` - Select
- `ESC` - Resume

### Mouse Controls:

**Battle:**
- Click cards to select them
- Click "ATTACK" button to attack
- All menus are fully clickable

**Reward Screen:**
- Click cards to select and choose
- Click "SKIP" to skip reward

**All Menus:**
- Click any option to select and execute

---

## 📈 Progression System

### Per-Run Progression:
- **Floor counter** - Increases after each victory
- **Battle wins** - Tracks wins (used for evolution)
- **Enemies killed** - Tracks total kills
- **Gold accumulation** - Spend or save
- **Soul collection** - Rare currency
- **Deck building** - Add cards from rewards

### Card Evolution:
Three ways cards evolve:

1. **Usage-based** - Play card X times
   - Example: Fire evolves after 6 uses
2. **Battle wins** - Win X battles
   - Example: Ember evolves after 3 wins
3. **Event-based** - Visit special events
   - Example: Blaze → Inferno at Etym Altar

### Player Stats Tracked:
```
Hero: Pyra
Floor: 3
HP: 45/60
Gold: 157
Souls: 8
Battles Won: 5
Enemies Killed: 7
```

---

## 🎲 Game Flow

### Current Flow:
```
Title Screen
    ↓
Hero Select (16 heroes)
    ↓
Battle (random enemy for floor)
    ↓
Victory → Reward Screen
    ↓
Battle (floor +1)
    ↓
(Repeat)
```

### Enemy Selection:
- **Floors 1-2:** Mostly common enemies
- **Floors 3-4:** Mix of common/uncommon
- **Floors 5-6:** Uncommon/elite
- **Floors 7+:** Mostly elites
- **Boss encounters:** Random bosses

---

## 💡 Strategy Tips

### Early Game (Floors 1-3):
- Focus on building a consistent deck
- Save gold for shops (future feature)
- Skip cards that don't synergize
- Evolve your starting base word quickly

### Mid Game (Floors 4-6):
- Start focusing on synergies
- Balance offense and defense
- Watch for elite enemies
- Consider healing cards

### Late Game (Floors 7+):
- Maximize damage combos
- Use evolution wisely
- Boss fights require preparation
- Souls become very valuable

### Deck Building:
- **Good starter:** 2-3 strong prefixes, 3-4 bases, 2-3 suffixes
- **Avoid bloat:** Don't take every card
- **Synergy matters:** Fire + Burst, Shadow + Lifesteal, etc.
- **Evolution priority:** Focus on evolving 1-2 main bases

### Currency Management:
- **Gold:** Will be used for shops/events
- **Souls:** Save for powerful upgrades
- **Don't hoard:** Spending gold is worth it
- **Farm elites:** Best gold/soul ratio

---

## 🔮 Upcoming Features

Features ready to implement next:

### Shop System
- Buy common/uncommon/rare cards
- Remove cards from deck
- Purchase relics
- Health potions

### Relic System
- Permanent power-ups
- Modify gameplay
- Stack effects
- Find in battles or buy in shops

### Map System
- Choose your path
- Combat nodes
- Event nodes
- Shop nodes
- Rest sites
- Elite encounters
- Boss fights

### More Content:
- Additional enemies
- More card types
- Special events
- Meta-progression
- Unlockable heroes
- Daily runs

---

## 🎨 Visual Feedback

### Card Highlighting:
- **Gray** - Common cards
- **Green** - Uncommon cards
- **Blue** - Rare cards
- **Orange** - Legendary cards
- **Bright glow** - Selected cards
- **Yellow "EVOLVE!"** - Ready to evolve

### UI Colors:
- **Red** - HP
- **Gold** - Currency gold
- **Purple** - Soul currency
- **Green** - Attack button (active)
- **Gray** - Attack button (disabled)

---

## 🐛 Tips & Troubleshooting

**Can't attack?**
- Make sure you have at least 1 base card
- Check if it's your turn (not "waiting")
- Enemy must be alive

**Cards not evolving?**
- Check usage count on card
- Some need battle wins (see top of screen)
- Some need special events

**Mouse not working?**
- Click directly on cards/buttons
- Make sure you're in battle screen
- Try keyboard as backup

**Game too hard/easy?**
- Difficulty scales with floors
- Early floors are easier
- Elites appear more often later
- Boss fights scale significantly

---

## 📊 Enemy Reference Table

| Enemy | Tier | HP | ATK | Gold | Souls | Special |
|-------|------|----|----|------|-------|---------|
| Slime | 1 | 12 | 3 | 8 | 1 | None |
| Goblin | 1 | 16 | 5 | 10 | 1 | Quick |
| Cave Bat | 1 | 8 | 4 | 6 | 1 | Dodge 25% |
| Skeleton | 2 | 20 | 6 | 15 | 2 | Armor Regen |
| Bandit | 2 | 18 | 7 | 20 | 2 | Steal Gold |
| Cultist | 2 | 15 | 5 | 12 | 3 | Curse |
| Orc | 3 | 35 | 10 | 25 | 3 | Enrage |
| Necromancer | 3 | 25 | 7 | 30 | 5 | Summon |
| Fire Elem | 3 | 28 | 8 | 28 | 4 | Burn Aura |
| Dragon | 4 | 80 | 15 | 100+ | 10 | Breath/Flight |
| Lich | 4 | 60 | 12 | 100+ | 12 | Resurrect |
| Demon | 4 | 70 | 18 | 120+ | 15 | Hellfire/Regen |

*(All values are base - scale +15% per floor)*

---

## 🎉 What's Different From Before?

### Major Additions:
✅ Full mouse support everywhere
✅ Gold & souls currency system
✅ 12 enemy types (was 1!)
✅ Enemy scaling per floor
✅ Reward screen after battles
✅ Options menu (ESC)
✅ Proper Player class with stats
✅ Card rewards with rarity system
✅ Floor progression
✅ Enhanced battle UI with currency display
✅ Clickable attack button

### Quality of Life:
- Can now click cards instead of just keyboard
- ESC no longer quits, opens options
- Currency displayed prominently
- Floor number shown
- Enemy variety keeps game fresh
- Scaling difficulty
- Reward choices matter

---

## 🚀 Have Fun!

Your game is now a fully-featured roguelike card battler! The core gameplay loop is complete and polished. Next steps are adding shops, relics, and a map system for even more depth.

Enjoy building powerful word combos and defeating tougher enemies! 🎮✨
