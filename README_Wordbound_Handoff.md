# Wordbound – Handoff (Love2D Prototype)

## What this is
This package is a **data-first** setup for a Balatro-like, round-based, fantasy word–combat roguelite built in **LÖVE (Love2D)**.

The core idea:
- Player has a *hand* of cards that are **prefixes**, **base words**, and **suffixes**.
- On their turn they **combine** them to form an attack word.
- The attack word’s stats are derived from the base word, then modified by prefix/suffix.
- Combat resolves vs enemy HP instead of poker score.

We’re also treating **base words** as **starter characters**. Each base has a 3-step evolution and a “lane” of content available to it.

## What’s included
- `data/heroes.lua` – 16 playable archetypes (fire, water, root, lightning, curse, light, arcane, physical, frost, earth, dark, air, runic, poison, defense, time)
- `data/base_words.lua` – **fully populated** evolution lines for all 16 bases, with evolve triggers
- `data/prefix_pool.lua` – prefixes by rarity
- `data/suffix_pool.lua` – suffixes by rarity
- `data/starter_decks.lua` – what each hero starts with
- `data/events.lua` – the map/event nodes used to unlock higher evolutions and rare affixes
- `TODO_Wordbound_NextSteps.md` – the current dev checklist

## Design goals
1. **Composable words**: everything should work with `re-`, `mega-`, `-ing`, `-burst` as often as possible.
2. **Fair evolution access**: every hero has an evolution path, but the *last step* is always gated by an **event** so that Pyra doesn’t outscale Mira just because “fire” is sexy.
3. **LLM-friendly**: data is in flat Lua tables so an LLM can safely extend it.
4. **Prototype-first**: UI is not defined here; this is for *logic prototyping* and *card generation*.

## Love2D integration outline
1. **Load data**:
   ```lua
   heroes = require("data.heroes")
   base_words = require("data.base_words")
   prefixes = require("data.prefix_pool")
   suffixes = require("data.suffix_pool")
   starter_decks = require("data.starter_decks")
   events = require("data.events")
   ```
2. **On hero select**: pull their starter deck from `starter_decks[hero_id]`.
3. **On draw**: pick from player’s combined pool of prefix/base/suffix cards.
4. **On combine**: validate at least **one** base word; merge stats from prefix + base + suffix.
5. **On victory**: roll reward table (common → uncommon → rare) and sometimes roll `events` for evolution.
6. **On event**: mutate `base_words` entry in the player’s deck to its `evolves_to`.

## Where we left off
- All 16 hero lines are defined.
- All evolution trigger types are represented: `usage`, `battle_wins`, `event`.
- Events needed to finish evolution are defined.
- Prefix/suffix rarities are stubbed but good enough for an MVP.

## Next
See `TODO_Wordbound_NextSteps.md` for actual steps.
