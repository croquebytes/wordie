# WordBound • Love2D Prototype

A tiny, working scaffold of the **WordBound** idea (turn-based roguelike where you craft attacks by combining **prefix + base + suffix**).

## Run
1. Install Love2D 11.x (https://love2d.org/)
2. Download and unzip this project.
3. Drag the folder onto the Love2D app OR run:

   love path/to/wordbound-love2d

## Controls
- ENTER — start demo battle / return to title
- Q / W — cycle prefix choices
- A / S — cycle base choices
- Z / X — cycle suffix choices
- SPACE — attack (plays the combined word)

## Structure
wordbound-love2d/
├── conf.lua
├── main.lua
├── README.md
├── lib/
│   ├── class.lua
│   └── inspect.lua
├── src/
│   ├── init.lua
│   ├── game.lua
│   ├── core/ (util, event, timer, rng)
│   ├── state/ (state base, title, battle)
│   ├── ui/ (components, hud, wordhand)
│   ├── combat/ (wordgen, damage, combat manager)
│   └── data/ (prefixes, bases, suffixes, enemies, relics)
└── assets/ (place sprites, fonts, sfx here)

## Notes
- Damage is computed from `prefix`, `base`, and `suffix` via `src/combat/damage.lua`.
- Demo battle is text + panels only (no sprites yet), to focus on the word mechanic.
- Add sprites later under `assets/` and render them in `BattleState:draw()`.

## Next Steps
- Status effects (repeat_on_kill, chill, smite) resolution
- Relics that hook into `Damage.compute` or battle phases
- Map state with branching nodes
- Shops and word pack rewards
- Save meta-progression (unlocked word families)
