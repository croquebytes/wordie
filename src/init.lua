Class = require("lib.class")
inspect = require("lib.inspect")

require("src.core.util")
require("src.core.event")
require("src.core.timer")
require("src.core.rng")
Player = require("src.core.player")

require("src.game")
require("src.state.state")
require("src.state.title")
require("src.state.heroselect")
require("src.state.options")
require("src.state.reward")
require("src.state.event")
require("src.state.battle")
BattleStateV2 = require("src.state.battle_v2")

require("src.ui.components")
require("src.ui.hud")
require("src.ui.wordhand")
Assets = require("src.ui.assets")

require("src.combat.wordgen")
require("src.combat.damage")
require("src.combat.combat")

CardFactory = require("src.combat.cardfactory")
Deck = require("src.combat.deck")

Prefixes = require("src.data.prefixes")
Bases    = require("src.data.bases")
Suffixes = require("src.data.suffixes")
Enemies  = require("src.data.enemies")
Relics   = require("src.data.relics")

-- Load new data files
Heroes = require("data.heroes")
BaseWords = require("data.base_words")
PrefixPool = require("data.prefix_pool")
SuffixPool = require("data.suffix_pool")
StarterDecks = require("data.starter_decks")
