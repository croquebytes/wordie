-- data/prefix_pool.lua
return {
  common = {
    { id = "re", effect = "recast_last", desc = "Replay your last base spell.", weight = 10 },
    { id = "over", effect = "power_plus_2", desc = "Small flat boost.", weight = 8 },
    { id = "swift", effect = "lower_cost", desc = "Reduce mana cost by 1 (min 0).", weight = 7 },
    { id = "aero", element = "air", desc = "Convert to air-type.", weight = 5 },
  },
  uncommon = {
    { id = "holy", element = "light", desc = "Add holy tag; bonus vs undead.", weight = 4 },
    { id = "shadow", element = "dark", desc = "Add lifesteal 1.", weight = 4 },
    { id = "geo", element = "earth", desc = "Add 1 armor on cast.", weight = 3 },
    { id = "cryo", element = "ice", desc = "Add slow/freeze tag.", weight = 3 },
  },
  rare = {
    { id = "mega", mult = 1.5, desc = "x1.5 damage.", weight = 2 },
    { id = "chrono", effect = "echo", desc = "Cast again for 50% dmg.", weight = 2 },
    { id = "spell", effect = "scale_with_mana", desc = "Scales with your mana engine.", weight = 2 },
    { id = "divine", element = "light", effect = "heal_self_2", weight = 1 },
  },
  legendary = {
    { id = "meta", effect = "upgrade_random_suffix", desc = "Upgrades a suffix on this word.", weight = 1 },
    { id = "omega", effect = "max_power", desc = "Sets base to highest tier this run.", weight = 1 },
  },
}
