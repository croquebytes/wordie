-- data/events.lua
return {
  {
    id = "etym_altar",
    name = "Etym Altar",
    type = "evolution",
    desc = "Ancient runes glow with power. This altar can evolve your base words.",
    flavor = "The etymology of power runs deep.",
    options = {
      { text = "Evolve a base word", cost = "30 gold", effect = "evolve_base", effect_desc = "Evolve one eligible base" },
      { text = "Leave", cost = "Free", effect = "none", effect_desc = "" },
    }
  },
  {
    id = "word_forge",
    name = "Word Forge",
    type = "fusion",
    desc = "A mystical forge where words can be combined into new forms.",
    flavor = "Two become one, stronger than before.",
    options = {
      { text = "Forge a hybrid word", cost = "20 gold", effect = "add_hybrid", effect_desc = "Combine two words" },
      { text = "Leave", cost = "Free", effect = "none", effect_desc = "" },
    }
  },
  {
    id = "runesmith",
    name = "Runesmith",
    type = "upgrade_suffix",
    desc = "An expert craftsman who can enhance your word endings.",
    flavor = "The right suffix makes all the difference.",
    options = {
      { text = "Upgrade a suffix", cost = "25 gold", effect = "upgrade_suffix", effect_desc = "Increase rarity" },
      { text = "Leave", cost = "Free", effect = "none", effect_desc = "" },
    }
  },
  {
    id = "shadow_lexicon",
    name = "Shadow Lexicon",
    type = "convert_alignment",
    desc = "A forbidden tome that can corrupt or purify your words.",
    flavor = "Light and dark are two sides of the same coin.",
    options = {
      { text = "Convert to darkness", cost = "4 HP", effect = "convert_dark", effect_desc = "Light → Dark" },
      { text = "Convert to light", cost = "4 HP", effect = "convert_light", effect_desc = "Dark → Light" },
      { text = "Leave", cost = "Free", effect = "none", effect_desc = "" },
    }
  },
  {
    id = "time_well",
    name = "Time Well",
    type = "special_prefix",
    desc = "Waters that flow backwards. Drink and gain power over time itself.",
    flavor = "Past, present, future - all one.",
    options = {
      { text = "Gain Chrono prefix", cost = "40 gold", effect = "add_card", card_id = "chrono", effect_desc = "Echo effect" },
      { text = "Gain Re prefix", cost = "30 gold", effect = "add_card", card_id = "re", effect_desc = "Recast effect" },
      { text = "Leave", cost = "Free", effect = "none", effect_desc = "" },
    }
  },
}
