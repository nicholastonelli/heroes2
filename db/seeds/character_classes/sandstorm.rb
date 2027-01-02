# db/seeds/character_classes/sandstorm.rb
sandstorm_classes = [
  {
    name: "Ashworm Dragoon",
    key: "ashworm_dragoon",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      climb handle_animal intimidate jump knowledge_nature ride survival
    ],
    prerequisites: "BAB +5, Handle Animal 4 ranks, Ride 8 ranks, Mounted Combat, Ride-By Attack, Spirited Charge, Weapon Focus (lance)",
    description: "Dune-riding cavalier with full BAB who bonds an Ashworm war-mount, burrows beneath the desert sands for subterranean surprise charges, and strikes alongside their mount's venomous tail.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Ashworm Mount & Tremorsense 30 ft. (while mounted)", "name" => "Ashworm Mount & Tremorsense" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Sand Rider (+4 Ride on ashworm & ignore desert heat) & Full Mounted Attack", "name" => "Sand Rider & Full Mounted Attack" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Subterranean Charge (burrow and emerge to deliver mounted charge)", "name" => "Subterranean Charge" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Sting of the Ashworm (mount makes immediate sting attack after charge)", "name" => "Sting of the Ashworm" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Relentless Shield (+4 cover AC from ashworm)", "name" => "Relentless Shield" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Trample (Bonus Feat) & Ashworm Poison Immunity", "name" => "Trample & Poison Immunity" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Burrowing Escape (immediate burrow reaction to avoid attack)", "name" => "Burrowing Escape" },
      { "level" => 10, "stat" => "specAbil", "value" => "Dune Terror (x4 lance damage on subterranean charge + Frightful Presence)", "name" => "Dune Terror" }
    ]
  },
  {
    name: "Lord of Tides",
    key: "lord_of_tides",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      concentration craft diplomacy handle_animal heal knowledge_geography
      knowledge_nature knowledge_religion listen profession spellcraft spot survival swim
    ],
    prerequisites: "Knowledge (nature) 4 ranks, Knowledge (religion) 4 ranks, Survival 8 ranks, Heat Endurance, ability to cast 3rd-level divine spells",
    description: "Oasis keeper and water-bringer (10/10 divine spellcasting) who creates lifegiving springs in barren wastes, commands water elementals, and projects an aura of quenching rain.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Oasis Sense (detect water within 1 mile) & Water Mastery (+1 CL water spells)", "name" => "Oasis Sense & Water Mastery" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Create Spring (1/day, permanent freshwater oasis)", "name" => "Create Spring" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Rebuke/Command Water Creatures", "name" => "Command Water Creatures" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Quenching Aura (extinguish fires & negate heat hazards within 30 ft.)", "name" => "Quenching Aura" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Tidal Surge (Control Water 1/day & +2 CL water spells)", "name" => "Tidal Surge" },
      { "level" => 10, "stat" => "specAbil", "value" => "Living Oasis (immune to dehydration/fire & summon Elder Water Elemental 1/day)", "name" => "Living Oasis" }
    ]
  },
  {
    name: "Sand Shaper",
    key: "sand_shaper",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft knowledge_arcana knowledge_nature profession spellcraft survival
    ],
    prerequisites: "Knowledge (arcana) 8 ranks, Survival 4 ranks, Touchstone (City of the Dead), ability to cast 1st-level arcane spells",
    description: "Desert geomancer (8/10 arcane spellcasting) who adds dozens of Desert Insight spells directly to their spells known, sculpts weapons and armor from sand, and rises from dust upon death.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Desert Insight (add 40+ desert spells to spells known) & Dust Magic (+1 CL in sand/waste)", "name" => "Desert Insight & Dust Magic" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Sand Shape (sculpt masterwork weapons, shields, and tools from sand)", "name" => "Sand Shape" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Desert Adaptation (ignore severe heat & need quarter water)", "name" => "Desert Adaptation" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Sand Stride (Dimension Door between patches of sand)", "name" => "Sand Stride" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Summon Desert Ally (spontaneous sand-creature summoning)", "name" => "Summon Desert Ally" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Sandstorm (1/day, Control Weather / Haboob)", "name" => "Sandstorm" },
      { "level" => 10, "stat" => "specAbil", "value" => "Sand Form (1/week, dissolve into immortal dust cloud upon death and reform)", "name" => "Sand Form" }
    ]
  },
  {
    name: "Scion of Tem-Et-Nu",
    key: "scion_of_tem_et_nu",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy handle_animal heal intimidate
      knowledge_nature knowledge_religion ride swim
    ],
    prerequisites: "Any non-chaotic/non-evil or neutral alignment matching Tem-Et-Nu, BAB +5, Knowledge (religion) 4 ranks, Swim 4 ranks, Patron: Tem-Et-Nu, ability to turn/rebuke undead or cast 1st-level divine spells",
    description: "River-guardian paladin (5/10 divine spellcasting) with full BAB sworn to the hippopotamus river-goddess Tem-Et-Nu who commands river beasts, gains river blessings, and turns hippo-jaws upon despoilers.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "River's Blessing (Swim speed 30 ft. & hold breath) & Rebuke River Creatures", "name" => "River's Blessing & Rebuke River Creatures" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Smite Despoiler (1/day, +Cha attack, +class level damage)", "name" => "Smite Despoiler (1/day)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Hippopotamus Companion", "name" => "Hippopotamus Companion" },
      { "level" => 6,  "stat" => "specAbil", "value" => "River's Wrath (+2d6 damage when fighting in or near water)", "name" => "River's Wrath" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Smite Despoiler (2/day) & Control Water (1/day)", "name" => "Smite Despoiler (2/day) & Control Water" },
      { "level" => 10, "stat" => "specAbil", "value" => "Avatar of the River (Righteous Might + water immunity)", "name" => "Avatar of the River" }
    ]
  },
  {
    name: "Scorpion Heritor",
    key: "scorpion_heritor",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 6,
    class_skills: %w[
      balance climb craft disable_device escape_artist hide intimidate
      jump listen move_silently open_lock search sense_motive spot survival tumble
    ],
    prerequisites: "BAB +5, Hide 8 ranks, Move Silently 8 ranks, Survival 4 ranks, Improved Grapple (or Poison Use)",
    description: "Venomous desert assassin who gains natural chitinous armor, immunity to scorpion venom, debilitating Scorpion Strikes, and monstrous scorpion shapeshifting.",
    features: [
      { "level" => 1,  "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Chitinous Skin (+1 Natural Armor) & Poison Use" },
      { "level" => 2,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +1d6 & Scorpion Venom Immunity" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Scorpion's Grasp (Improved Grab on melee hit)", "name" => "Scorpion's Grasp" },
      { "level" => 4,  "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Chitinous Skin (+2 Natural Armor) & Sand Camouflage" },
      { "level" => 5,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6 & Envenom Blade (1/day)" },
      { "level" => 7,  "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Chitinous Skin (+3 Natural Armor) & Tremorsense 30 ft." },
      { "level" => 8,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +3d6" },
      { "level" => 10, "stat" => "specAbil", "value" => "Scorpion Form (transform into Large/Huge Monstrous Scorpion)", "name" => "Scorpion Form" }
    ]
  },
  {
    name: "Walker in the Waste",
    key: "walker_in_the_waste",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft heal intimidate knowledge_arcana knowledge_nature
      knowledge_religion profession spellcraft survival
    ],
    prerequisites: "Any nongood alignment, Knowledge (arcana) 4 ranks, Knowledge (religion) 8 ranks, Survival 4 ranks, Heat Endurance, Sand/Thirst/Sun domain (or ability to cast 3rd-level divine spells)",
    description: "Desiccating divine necromancer (8/10 divine spellcasting) who drains moisture with Desiccating Touch, creates Salt Mummies, and transforms into an immortal Dry Lich at 10th level.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Desiccating Touch (1d6 dehydration damage) & Local Drought", "name" => "Desiccating Touch & Local Drought" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Wither Toughness (+2 HP/level) & Heat Immunity", "name" => "Wither Toughness & Heat Immunity" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Pillar of Salt (1/day, turn target to salt)", "name" => "Pillar of Salt" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Greater Drought & Create Salt Mummy", "name" => "Greater Drought & Create Salt Mummy" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Sand Golem Creation & Desiccating Aura", "name" => "Sand Golem & Desiccating Aura" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Plague of Sand (Haboob 1/day)", "name" => "Plague of Sand" },
      { "level" => 10, "stat" => "specAbil", "value" => "Dry Lich Transformation (Undead type, Unholy Toughness [+Cha HP/HD], Canopic Jars, Desiccating Touch)", "name" => "Dry Lich Transformation" }
    ]
  }
]

CharacterClassSeeder.seed_book("Sandstorm", sandstorm_classes)
