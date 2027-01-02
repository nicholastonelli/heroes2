# db/seeds/character_classes/stormwrack.rb
stormwrack_classes = [
  {
    name: "Knight of the Pearl",
    key: "knight_of_the_pearl",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[concentration diplomacy handle_animal heal knowledge_nobility knowledge_religion profession ride swim],
    prerequisites: "Lawful Good, BAB +5, Knowledge (religion) 5 ranks, Extra Turning, Turn Undead, proficiency with at least one martial weapon and heavy armor, membership in the Order of the Pearl",
    description: "Aquatic paladin-knight sworn to Aventernus and the aventi kings, capable of buoying heavy armor underwater and channeling positive energy into pearl blades.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Lay on Hands & Blessed Soul (stacks for Turn Undead)", "name" => "Lay on Hands & Blessed Soul" },
      { "level" => 2, "stat" => "specAbil", "value" => "Buoyant Armor", "name" => "Buoyant Armor" },
      { "level" => 3, "stat" => "specAbil", "value" => "Pearl's Blessing (+2d6 underwater / +1d6 on land)", "name" => "Pearl's Blessing" },
      { "level" => 4, "stat" => "specAbil", "value" => "Pearl Blade (bypass DR/magic and hardness)", "name" => "Pearl Blade" },
      { "level" => 5, "stat" => "specAbil", "value" => "Water's Blessing (+4d6 underwater / +2d6 on land)", "name" => "Water's Blessing" }
    ]
  },
  {
    name: "Legendary Captain",
    key: "legendary_captain",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[appraise balance bluff climb diplomacy gather_information intimidate knowledge_geography knowledge_nature listen profession sense_motive spot swim use_rope],
    prerequisites: "BAB +4, Knowledge (geography) 5 ranks, Profession (sailor) 8 ranks, Leadership, must be the captain or master of a ship",
    description: "Master mariner and naval tactician who commands fanatically loyal crews, seizes the weather gauge, accelerates siege reload rates, and coordinates entire fleets.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Greater Captain", "name" => "Greater Captain" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Leadership +2 & Weather Gauge (+4 Sailor, +2 crew/siege, +2 ship dodge AC)", "name" => "Leadership +2 & Weather Gauge" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Luck of the Wind (1/day) & Uncanny Navigation", "name" => "Luck of the Wind (1/day) & Uncanny Navigation" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Leadership +4 & Wind at Your Back", "name" => "Leadership +4 & Wind at Your Back" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Accelerated Firing & Steady Stance", "name" => "Accelerated Firing & Steady Stance" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Leadership +6 & Rake", "name" => "Leadership +6 & Rake" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Luck of the Wind (2/day) & Legendary Helm", "name" => "Luck of the Wind (2/day) & Legendary Helm" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Leadership +8 & Misdirect", "name" => "Leadership +8 & Misdirect" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Splice the Main Brace", "name" => "Splice the Main Brace" },
      { "level" => 10, "stat" => "specAbil", "value" => "Leadership +10 & Fleet Admiral", "name" => "Leadership +10 & Fleet Admiral" }
    ]
  },
  {
    name: "Leviathan Hunter",
    key: "leviathan_hunter",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[climb craft gather_information hide jump knowledge_arcana knowledge_dungeoneering knowledge_nature listen move_silently profession spot survival swim],
    prerequisites: "BAB +5, Knowledge (nature) 4 ranks, Iron Will, Track, Favored Enemy (aberrations, animals, dragons, or magical beasts)",
    description: "Deep-sea monster slayer who harvests trophies from Huge or larger leviathans for competence bonuses to AC and saves while dealing extra damage to colossal beasts.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Hunter's Insight & Trophy (+2 competence AC/saves vs trophy type)", "name" => "Hunter's Insight & Trophy +2" },
      { "level" => 2, "stat" => "specAbil", "value" => "Fell the Leviathan +1d6 (vs Huge+ creatures)", "name" => "Fell the Leviathan +1d6" },
      { "level" => 3, "stat" => "specAbil", "value" => "Clever Wrestling (Bonus Feat)", "name" => "Clever Wrestling" },
      { "level" => 4, "stat" => "specAbil", "value" => "Fell the Leviathan +2d6 (vs Huge+ creatures)", "name" => "Fell the Leviathan +2d6" },
      { "level" => 5, "stat" => "specAbil", "value" => "Immunity to Fear & Trophy (+4 competence AC/saves)", "name" => "Immunity to Fear & Trophy +4" }
    ]
  },
  {
    name: "Scarlet Corsair",
    key: "scarlet_corsair",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[appraise balance bluff climb diplomacy escape_artist gather_information intimidate jump listen profession sense_motive spot swim tumble use_rope],
    prerequisites: "Any nonlawful alignment, BAB +5, Bluff 8 ranks, Intimidate 8 ranks, Profession (sailor) 4 ranks, Sneak Attack +1d6, reputation as a fearsome pirate",
    description: "Swashbuckling pirate lord who feints as a free/swift action, fights with nimble rigging footwork, demoralizes entire decks at once, and advances Sneak Attack.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Improved Feint (Bonus Feat)", "name" => "Improved Feint" },
      { "level" => 2,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +1d6" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Corsair's Feint (1/2d4 rounds)", "name" => "Corsair's Feint (1/2d4 rounds)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Sailor's Step (+2 dodge AC aboard ship)", "name" => "Sailor's Step +2" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Scourge of the Seas (30-ft. AoE demoralize)", "name" => "Scourge of the Seas" },
      { "level" => 6,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Corsair's Feint (1/1d4 rounds)", "name" => "Corsair's Feint (1/1d4 rounds)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Sailor's Step (+4 dodge AC aboard ship)", "name" => "Sailor's Step +4" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Frightening Lunge (sacrifice 2d6 sneak attack to shake foe)", "name" => "Frightening Lunge" },
      { "level" => 10, "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +3d6" }
    ]
  },
  {
    name: "Sea Witch",
    key: "sea_witch",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[bluff concentration craft decipher_script intimidate knowledge_arcana knowledge_nature profession spellcraft swim],
    prerequisites: "Any chaotic alignment, Speak Aquan, ability to cast Control Water, Control Weather, or Favorable Wind, plus Summon Monster III (or Summon Nature's Ally III)",
    description: "Dread oceanic spellcaster who lays marine curses upon rival crews, summons abyssal horrors, conjures maelstroms, and calls phantom ships.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Curse of the Sea Witch (1/day)", "name" => "Curse of the Sea Witch (1/day)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Call Maelstrom (whirlpool)", "name" => "Call Maelstrom" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Briny Deep Summoning", "name" => "Briny Deep Summoning" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Curse of the Sea Witch (2/day)", "name" => "Curse of the Sea Witch (2/day)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Curse of the Albatross", "name" => "Curse of the Albatross" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Call Major Maelstrom", "name" => "Call Major Maelstrom" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Curse of the Sea Witch (3/day)", "name" => "Curse of the Sea Witch (3/day)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Greater Briny Deep Summoning", "name" => "Greater Briny Deep Summoning" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Call Phantom Ship", "name" => "Call Phantom Ship" },
      { "level" => 10, "stat" => "specAbil", "value" => "Call Greater Maelstrom & Curse (4/day)", "name" => "Call Greater Maelstrom" }
    ]
  },
  {
    name: "Stormcaster",
    key: "stormcaster",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[concentration craft intimidate knowledge_arcana knowledge_nature profession spellcraft swim],
    prerequisites: "Any nonlawful alignment, Knowledge (arcana) 4 ranks, Knowledge (nature) 4 ranks, ability to cast Gust of Wind and either Lightning Bolt or Call Lightning",
    description: "Tempest-channeling mage (9/10 spellcasting) who boosts air, water, electricity, and sonic spells, deflects arrows with wind, and commands storms.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Storm Spell Power (+2 CL air/electricity/sonic/water) & Thunderclap", "name" => "Storm Spell Power & Thunderclap" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Resistance to Electricity 10", "name" => "Resistance to Electricity 10" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Shield of Winds", "name" => "Shield of Winds" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Eye of the Storm", "name" => "Eye of the Storm" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Thunderbolt (spells stun targets)", "name" => "Thunderbolt" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Resistance to Sonic 10", "name" => "Resistance to Sonic 10" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Call Storm (30-ft. Eye of the Storm)", "name" => "Call Storm" },
      { "level" => 10, "stat" => "specAbil", "value" => "Lord of the Storm (immunity to electricity/sonic)", "name" => "Lord of the Storm" }
    ]
  },
  {
    name: "Wavekeeper",
    key: "wavekeeper",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[concentration craft diplomacy handle_animal heal knowledge_nature listen profession ride spellcraft spot survival swim],
    prerequisites: "Any neutral alignment (NG, LN, N, CN, NE), BAB +4, Survival 8 ranks, Swim 5 ranks, ability to cast 1st-level divine spells, animal companion with a swim speed or aquatic subtype",
    description: "Primal guardian of the deep seas (9/10 divine spellcasting) who gains a swim speed, domain mysteries, water breathing, water elemental wild shape, and tidal control.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Masterful Swimmer (+10 ft. swim), Mysteries of the Sea & Beast of the Sea", "name" => "Masterful Swimmer & Mysteries of the Sea" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Wave Master (water jet bludgeon/push)", "name" => "Wave Master" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Mastery of Breath (Amphibious)", "name" => "Mastery of Breath" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Water Breathing (1/day)", "name" => "Water Breathing (1/day)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Current Mastery (control currents and ship speed)", "name" => "Current Mastery" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Wave Form (Small/Medium/Large Water Elemental Wild Shape)", "name" => "Wave Form" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Masterful Swimmer (+20 ft. swim) & Huge Wave Form", "name" => "Greater Masterful Swimmer & Huge Wave Form" },
      { "level" => 10, "stat" => "specAbil", "value" => "Call of the Abyss (summon Elder Water Elemental 1/day)", "name" => "Call of the Abyss" }
    ]
  }
]

CharacterClassSeeder.seed_book("Stormwrack", stormwrack_classes)
