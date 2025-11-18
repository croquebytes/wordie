# Wordbound – Next Steps / TODO

## 1. Core Combat Loop (Love2D)
- [ ] Implement draw phase (pull N cards: mix of prefixes, bases, suffixes)
- [ ] Implement validation: must contain **1 base** to cast
- [ ] Implement merge logic:
  - prefix: may change element, add mult, add recast
  - base: provides core dmg/heal/armor
  - suffix: may add AoE, DoT, lifesteal, or persistence
- [ ] Implement enemy HP and damage resolution
- [ ] Implement basic win/lose screen

## 2. Evolution & Events
- [ ] Track per-card **usage counts**
- [ ] Track per-run **battle wins**
- [ ] On meeting an evolve condition, **offer** evolution (don’t auto-evolve yet)
- [ ] Implement event screens for:
  - [ ] `etym_altar` (evolve base → next)
  - [ ] `word_forge` (combine 2 known → new word)
  - [ ] `runesmith` (upgrade suffix)
  - [ ] `time_well` (add chrono/echo)
- [ ] Add costs (gold / HP) and simple currency tracker

## 3. Data → Cards
- [ ] Make a factory: `makeCardFromBase(base_id)` that reads from `data/base_words.lua`
- [ ] Make a factory: `makeCardFromPrefix(prefix_id)` and `makeCardFromSuffix(suffix_id)`
- [ ] Add rarity weights when generating rewards

## 4. UI / UX (Prototype-level)
- [ ] Simple card rectangles with 3 colors for type: prefix/base/suffix
- [ ] Show combined word at top when selecting
- [ ] Show evolution popups as modal windows
- [ ] Add debug panel to print current deck and usages

## 5. Balancing / Content
- [ ] Tune base damages (right now: fire/bolt/slash a bit higher than support)
- [ ] Tune costs on final evolutions (most are cost 3)
- [ ] Add hybrid evolutions:
  - [ ] fire + slash → flameslash
  - [ ] aqua + rune → watersong
  - [ ] time + bolt → chronobolt
- [ ] Add “corrupted” versions in `shadow_lexicon`

## 6. LLM / Agent Use
- [ ] Pass this folder to the agent as context
- [ ] Ask it to "add 10 more prefixes following current rarity scheme"
- [ ] Ask it to "add 6 hybrid words using existing bases"
- [ ] Ask it to "create encounter tables that drop element-weighted rewards"

## 7. Stretch / Future
- [ ] Meta-progression (unlock new bases on successful runs)
- [ ] Save/load run state
- [ ] Animate card plays and enemy hits
- [ ] Add enemy resistances (fire-resist, ice-resist) to make word choice matter
