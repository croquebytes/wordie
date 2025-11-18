-- data/suffix_pool.lua
return {
  common = {
    { id = "ing", effect = "dot_small", desc = "Apply small DoT.", weight = 10 },
    { id = "burst", effect = "aoe_small", desc = "Hit all enemies.", weight = 9 },
    { id = "form", effect = "gain_block_1", desc = "Gain 1 block.", weight = 7 },
    { id = "blade", effect = "phys_tag", desc = "Turns into a weapon-like attack.", weight = 6 },
  },
  uncommon = {
    { id = "core", effect = "summon_orb", desc = "Summon a persistent orb.", weight = 4 },
    { id = "heart", effect = "lifesteal_2", desc = "Heal for 2 on hit.", weight = 4 },
    { id = "ward", effect = "add_shield", desc = "Add shield to self or ally.", weight = 3 },
    { id = "song", effect = "team_buff", desc = "Buff allies slightly.", weight = 3 },
  },
  rare = {
    { id = "flare", effect = "aoe_burn", desc = "Apply burn to all.", weight = 2 },
    { id = "prison", effect = "stun_or_root", desc = "Root enemy briefly.", weight = 2 },
    { id = "aura", effect = "persistent_effect", desc = "Lasts 2 turns.", weight = 2 },
  },
  legendary = {
    { id = "soul", effect = "gain_resource_on_kill", desc = "Generate resource on kill.", weight = 1 },
    { id = "echo", effect = "repeat_next_turn", desc = "Cast again next turn.", weight = 1 },
    { id = "loop", effect = "loop_1", desc = "Low chance to return to hand.", weight = 1 },
  },
}
