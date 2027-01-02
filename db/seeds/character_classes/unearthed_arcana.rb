# db/seeds/character_classes/unearthed_arcana.rb
unearthed_arcana_classes = [
  {
    name: "Expert (Generic)",
    key: "generic_expert",
    category: "Base",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise balance bluff climb concentration craft decipher_script diplomacy
      disable_device disguise escape_artist forgery gather_information handle_animal
      heal hide intimidate jump knowledge_arcana knowledge_dungeoneering
      knowledge_history knowledge_local knowledge_nature knowledge_religion
      knowledge_planes listen move_silently open_lock perform profession ride
      search sense_motive sleight_of_hand spellcraft spot survival swim tumble
      use_magic_device use_rope
    ],
    prerequisites: nil,
    description: "Customizable generic skill-specialist who chooses any 12 skills as class skills, selects one good saving throw, and gains 7 bonus feats (selected from general feats or rogue/ranger-style class abilities like Sneak Attack, Evasion, and Uncanny Dodge).",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Any 12 Class Skills, 1 Good Save, & Bonus Feat (1st)", "name" => "Generic Customization & Bonus Feat (1st)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Bonus Feat (2nd)", "name" => "Bonus Feat (2nd)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Bonus Feat (4th)", "name" => "Bonus Feat (4th)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Bonus Feat (8th)", "name" => "Bonus Feat (8th)" },
      { "level" => 12, "stat" => "specAbil", "value" => "Bonus Feat (12th)", "name" => "Bonus Feat (12th)" },
      { "level" => 16, "stat" => "specAbil", "value" => "Bonus Feat (16th)", "name" => "Bonus Feat (16th)" },
      { "level" => 20, "stat" => "specAbil", "value" => "Bonus Feat (20th)", "name" => "Bonus Feat (20th)" }
    ]
  },
  {
    name: "Spellcaster (Generic)",
    key: "generic_spellcaster",
    category: "Base",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft decipher_script heal intimidate knowledge_arcana
      knowledge_nature knowledge_religion knowledge_planes profession
      sense_motive speak_language spellcraft swim
    ],
    prerequisites: nil,
    description: "Customizable generic spontaneous caster (Int, Wis, or Cha-based; arcane or divine) who chooses any 6 class skills, selects one good saving throw, learns spells from any class list (sorcerer/wizard, cleric, or druid), and gains 5 bonus feats.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Spontaneous Casting (Arcane or Divine; Int, Wis, or Cha) & Bonus Feat (1st)", "name" => "Spontaneous Casting & Bonus Feat (1st)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Bonus Feat (5th)", "name" => "Bonus Feat (5th)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Bonus Feat (10th)", "name" => "Bonus Feat (10th)" },
      { "level" => 15, "stat" => "specAbil", "value" => "Bonus Feat (15th)", "name" => "Bonus Feat (15th)" },
      { "level" => 20, "stat" => "specAbil", "value" => "Bonus Feat (20th)", "name" => "Bonus Feat (20th)" }
    ]
  },
  {
    name: "Warrior (Generic)",
    key: "generic_warrior",
    category: "Base",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      climb craft handle_animal intimidate jump ride swim
    ],
    prerequisites: nil,
    description: "Customizable generic combatant with full BAB and d10 Hit Dice who chooses any 6 class skills, selects one good saving throw, and gains 11 bonus feats (chosen from fighter feats or barbarian/monk/paladin/ranger class features).",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Any 6 Class Skills, 1 Good Save, & Bonus Feat (1st)", "name" => "Generic Customization & Bonus Feat (1st)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Bonus Feat (2nd)", "name" => "Bonus Feat (2nd)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Bonus Feat (4th)", "name" => "Bonus Feat (4th)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Bonus Feat (6th)", "name" => "Bonus Feat (6th)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Bonus Feat (8th)", "name" => "Bonus Feat (8th)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Bonus Feat (10th)", "name" => "Bonus Feat (10th)" },
      { "level" => 12, "stat" => "specAbil", "value" => "Bonus Feat (12th)", "name" => "Bonus Feat (12th)" },
      { "level" => 14, "stat" => "specAbil", "value" => "Bonus Feat (14th)", "name" => "Bonus Feat (14th)" },
      { "level" => 16, "stat" => "specAbil", "value" => "Bonus Feat (16th)", "name" => "Bonus Feat (16th)" },
      { "level" => 18, "stat" => "specAbil", "value" => "Bonus Feat (18th)", "name" => "Bonus Feat (18th)" },
      { "level" => 20, "stat" => "specAbil", "value" => "Bonus Feat (20th)", "name" => "Bonus Feat (20th)" }
    ]
  },
  {
    name: "Prestige Bard",
    key: "prestige_bard",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise balance bluff climb concentration craft decipher_script diplomacy
      disguise escape_artist gather_information hide jump knowledge_arcana
      knowledge_architecture knowledge_dungeoneering knowledge_geography
      knowledge_history knowledge_local knowledge_nature knowledge_nobility
      knowledge_religion knowledge_planes listen move_silently perform profession
      sense_motive sleight_of_hand speak_language spellcraft swim tumble use_magic_device
    ],
    prerequisites: "Any nonlawful alignment, Knowledge (arcana) 4 ranks, Knowledge (history) 4 ranks, Perform (any) 8 ranks, ability to cast 1st-level arcane spells (at least one divination, one enchantment, and one illusion)",
    description: "Prestige variant of the Bard (8/15 arcane spellcasting) who unlocks Bardic Knowledge, Bardic Music (Inspire Courage through Mass Suggestion), and adds classic bard spells to their existing arcane spell list.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Bardic Knowledge, Bardic Music (Inspire Courage +1, Countersong, Fascinate), & Bard Spell Access", "name" => "Bardic Knowledge & Inspire Courage +1" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Inspire Competence", "name" => "Inspire Competence" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Inspire Courage +2", "name" => "Inspire Courage +2" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Suggestion", "name" => "Suggestion" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Inspire Greatness", "name" => "Inspire Greatness" },
      { "level" => 11, "stat" => "specAbil", "value" => "Inspire Courage +3 & Song of Freedom", "name" => "Inspire Courage +3 & Song of Freedom" },
      { "level" => 14, "stat" => "specAbil", "value" => "Inspire Heroics", "name" => "Inspire Heroics" },
      { "level" => 15, "stat" => "specAbil", "value" => "Mass Suggestion", "name" => "Mass Suggestion" }
    ]
  },
  {
    name: "Prestige Paladin",
    key: "prestige_paladin",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy handle_animal heal knowledge_nobility
      knowledge_religion profession ride sense_motive
    ],
    prerequisites: "Lawful Good, BAB +4, Knowledge (religion) 2 ranks, Ride 4 ranks, Mounted Combat, ability to turn undead, ability to cast Protection from Evil as a divine spell",
    description: "Prestige variant of the Paladin (8/15 divine spellcasting) with full BAB and d10 Hit Dice who grants Divine Grace, Lay on Hands, Aura of Courage, Smite Evil, Special Mount, and paladin spell access to warrior-clerics.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Aura of Good, Detect Evil, Smite Evil (1/day), Turn Undead Stack, & Paladin Spell Access", "name" => "Detect Evil, Smite Evil (1/day) & Paladin Spells" },
      { "level" => 2,  "stat" => "divine_grace", "value" => 1, "name" => "Divine Grace (+Cha to Saves) & Lay on Hands" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Aura of Courage & Divine Health", "name" => "Aura of Courage & Divine Health" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Special Mount", "name" => "Special Mount" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Smite Evil (2/day)", "name" => "Smite Evil (2/day)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Remove Disease (1/week)", "name" => "Remove Disease (1/week)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Smite Evil (3/day)", "name" => "Smite Evil (3/day)" },
      { "level" => 15, "stat" => "specAbil", "value" => "Smite Evil (4/day) & Remove Disease (4/week)", "name" => "Smite Evil (4/day)" }
    ]
  },
  {
    name: "Prestige Ranger",
    key: "prestige_ranger",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 6,
    class_skills: %w[
      climb concentration craft handle_animal heal hide jump
      knowledge_dungeoneering knowledge_geography knowledge_nature
      listen move_silently profession ride search spot survival swim use_rope
    ],
    prerequisites: "BAB +4, Knowledge (nature) 2 ranks, Survival 4 ranks, Endurance, Track, ability to cast Calm Animals as a divine spell",
    description: "Prestige variant of the Ranger (8/15 divine spellcasting) with full BAB who unlocks Favored Enemy, Combat Style feats, Animal Companion, Woodland Stride, Swift Tracker, Camouflage, and Hide in Plain Sight.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Favored Enemy (1st), Wild Empathy, & Ranger Spell Access", "name" => "Favored Enemy (1st) & Wild Empathy" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Combat Style (Archery or Two-Weapon Combat)", "name" => "Combat Style" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Animal Companion", "name" => "Animal Companion" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Favored Enemy (2nd) & Improved Combat Style", "name" => "Favored Enemy (2nd) & Improved Combat Style" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Woodland Stride", "name" => "Woodland Stride" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Swift Tracker", "name" => "Swift Tracker" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Evasion", "name" => "Evasion" },
      { "level" => 10, "stat" => "specAbil", "value" => "Favored Enemy (3rd) & Combat Style Mastery", "name" => "Favored Enemy (3rd) & Combat Style Mastery" },
      { "level" => 12, "stat" => "specAbil", "value" => "Camouflage", "name" => "Camouflage" },
      { "level" => 15, "stat" => "specAbil", "value" => "Favored Enemy (4th) & Hide in Plain Sight", "name" => "Favored Enemy (4th) & Hide in Plain Sight" }
    ]
  }
]

CharacterClassSeeder.seed_book("Unearthed Arcana", unearthed_arcana_classes)
