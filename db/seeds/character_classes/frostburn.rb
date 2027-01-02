# db/seeds/character_classes/frostburn.rb
frostburn_classes = [
  {
    name: "Cloud Anchorite",
    key: "cloud_anchorite",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      balance climb concentration craft diplomacy escape_artist hide jump
      knowledge_arcana knowledge_nature knowledge_religion listen move_silently
      perform profession sense_motive spot survival swim tumble
    ],
    prerequisites: "Any lawful alignment, Climb 8 ranks, Survival 4 ranks, Endurance, Improved Unarmed Strike, Still Mind class feature",
    description: "High-altitude monastic ascetic who stacks levels for monk unarmed strike, AC, and speed while gaining cold immunity, air walk, and ageless immortality.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Monk Abilities Stack & Acclimated (immune to altitude sickness & cold weather)", "name" => "Monk Stack & Acclimated" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Cold Resistance 10 & Slow Fall (+10 ft.)", "name" => "Cold Resistance 10 & Slow Fall" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Mountain Stride (ignore steep/icy terrain)", "name" => "Mountain Stride" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Breathless (no need to breathe)", "name" => "Breathless" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Cold Immunity & Ki Strike (Cold)", "name" => "Cold Immunity & Ki Strike (Cold)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Walk on the Clouds (Air Walk 10 min/level/day)", "name" => "Walk on the Clouds" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Empty Body (Etherealness)", "name" => "Empty Body" },
      { "level" => 10, "stat" => "specAbil", "value" => "Immortality (no aging penalties or death from old age)", "name" => "Immortality" }
    ]
  },
  {
    name: "Cryokineticist",
    key: "cryokineticist",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      climb concentration craft intimidate jump psicraft
    ],
    prerequisites: "Any chaotic alignment, Concentration 8 ranks, Craft (alchemy) 1 rank, Knowledge (psionics) 2 ranks, 1+ power point reserve, must have survived severe cold exposure",
    description: "Psionic ice-channeler who manifests a 15-ft. Frost Whip touch weapon, encases weapons and body in rime, glides over ice, and triggers Bone Chill.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Frost Whip (15-ft. ranged touch whip dealing 1d8 cold)", "name" => "Frost Whip" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Hand of Frost (+2d6 unarmed cold) & Cold Adaptation (Cold Resistance 10)", "name" => "Hand of Frost & Cold Adaptation" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Bolt of Cold (60-ft. ranged touch ray dealing 1d6/level cold)", "name" => "Bolt of Cold" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Weapon of Frost (+2d6 cold damage on any held weapon)", "name" => "Weapon of Frost" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Frostfell Aura (4d6 cold aura, +4 Cha, DR 5/magic)", "name" => "Frostfell Aura" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Icewalk (glide across ice/snow & Wall of Ice)", "name" => "Icewalk" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Fear No Cold (Cold Resistance 20 & +8 saves vs cold)", "name" => "Fear No Cold" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Greater Weapon of Frost (+4d6 cold damage)", "name" => "Greater Weapon of Frost" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Bone Chill (Fort save or die from flash-freezing)", "name" => "Bone Chill" },
      { "level" => 10, "stat" => "specAbil", "value" => "Frozen Nova (30-ft. burst dealing 15d6 cold + Bone Chill)", "name" => "Frozen Nova" }
    ]
  },
  {
    name: "Disciple of Thrym",
    key: "disciple_of_thrym",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      climb concentration craft diplomacy intimidate jump
      knowledge_religion profession spellcraft survival
    ],
    prerequisites: "Any chaotic or evil alignment, BAB +5, Knowledge (religion) 5 ranks, Speak Giant, Weapon Focus (greataxe), Patron: Thrym, ability to cast 2nd-level divine spells",
    description: "Frost-giant war-priest (5/10 divine spellcasting) with full BAB who channels giant strength, chills greataxes with frost, summons winter wolves, and gains Cold Immunity.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Cold Resistance 10 & Frost Weapon (+1d6 cold on greataxe)", "name" => "Cold Resistance 10 & Frost Weapon" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Smite Foe (1/day, +Cha attack, +class level damage)", "name" => "Smite Foe (1/day)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Ice Walk & Chill Metal (1/day)", "name" => "Ice Walk & Chill Metal" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Summon Winter Wolf (1/day)", "name" => "Summon Winter Wolf" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Cold Immunity & Giant's Strength (+2 Str)", "name" => "Cold Immunity & Giant's Strength" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Smite Foe (2/day) & Ice Storm (1/day)", "name" => "Smite Foe (2/day) & Ice Storm" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Summon Frost Giant (1/day)", "name" => "Summon Frost Giant" },
      { "level" => 10, "stat" => "specAbil", "value" => "Thrym's Fury (Righteous Might + Cone of Cold 1/day)", "name" => "Thrym's Fury" }
    ]
  },
  {
    name: "Frost Mage",
    key: "frost_mage",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft knowledge_arcana knowledge_nature profession spellcraft survival
    ],
    prerequisites: "Knowledge (arcana) 8 ranks, Knowledge (nature) 4 ranks, Snowcasting, Frozen Magic (or Energy Substitution [Cold]), ability to cast 3rd-level arcane spells",
    description: "Cryomancer archmage (10/10 arcane spellcasting) who boosts cold spell DCs and caster levels, pierces cold resistance and immunity with Piercing Cold, and gains natural ice armor.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Cold Focus (+1 DC cold spells) & Resistance to Cold 10", "name" => "Cold Focus (+1 DC) & Cold Resistance 10" },
      { "level" => 2,  "stat" => "natural_armor", "type" => "untyped", "value" => 2, "name" => "Natural Armor +2 (Rime Skin)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Piercing Cold (Bonus Metamagic Feat — bypass cold resistance/immunity)", "name" => "Piercing Cold" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Bonus Cold Spell (1st)", "name" => "Bonus Cold Spell (1st)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Resistance to Cold 20", "name" => "Resistance to Cold 20" },
      { "level" => 6,  "stat" => "natural_armor", "type" => "untyped", "value" => 2, "name" => "Natural Armor +4 & Greater Cold Focus (+2 DC)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Bonus Cold Spell (2nd)", "name" => "Bonus Cold Spell (2nd)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Summon Ice Paraelemental", "name" => "Summon Ice Paraelemental" },
      { "level" => 10, "stat" => "specAbil", "value" => "Cold Immunity & Ice Shape / Freeze (1/day)", "name" => "Cold Immunity & Freeze" }
    ]
  },
  {
    name: "Frostrager",
    key: "frostrager",
    category: "Prestige",
    hit_die: 12,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      climb intimidate jump listen survival swim
    ],
    prerequisites: "BAB +6, Frozen Berserker, Improved Unarmed Strike, Power Attack, Rage ability",
    description: "Glacial pit-brawler with d12 Hit Dice and full BAB who freezes into living ice during a rage, pummeling foes with One-Two Punch unarmed flurries and absorbing cold damage to heal.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Freezing Rage (+1d6 cold on unarmed strikes, +2 natural armor) & Unarmed Strike (1d8)", "name" => "Freezing Rage & Unarmed 1d8" },
      { "level" => 2, "stat" => "specAbil", "value" => "One-Two Punch (extra unarmed attack at -2 penalty)", "name" => "One-Two Punch" },
      { "level" => 3, "stat" => "specAbil", "value" => "Absorb Cold (heal 1 HP per 3 points of cold damage prevented)", "name" => "Absorb Cold" },
      { "level" => 4, "stat" => "specAbil", "value" => "Rimefire Strike (+1d8 cold/fire damage)", "name" => "Rimefire Strike" },
      { "level" => 5, "stat" => "specAbil", "value" => "Rend (+2d6 + 1.5x Str damage when hitting with both unarmed attacks)", "name" => "Rend" }
    ]
  },
  {
    name: "Knight of the Iron Glacier",
    key: "knight_of_the_iron_glacier",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      climb diplomacy handle_animal intimidate jump knowledge_nobility ride survival
    ],
    prerequisites: "Any lawful alignment, BAB +6, Handle Animal 5 ranks, Ride 8 ranks, Survival 2 ranks, Mounted Combat, Ride-By Attack, Spirited Charge, Weapon Focus (lance)",
    description: "Megaloceros-mounted polar cavalier with full BAB who bonds an Ice Beast / Megaloceros war-mount, charges across snow and ice effortlessly, and shatters foes with Glacial Charge.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Megaloceros Mount & Cold Endurance", "name" => "Megaloceros Mount & Cold Endurance" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Snow Stride (mount ignores snow/ice penalties) & Ride Bonus +2", "name" => "Snow Stride & Ride Bonus +2" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Glacial Charge (+2d6 cold damage on mounted charge)", "name" => "Glacial Charge (+2d6)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Cold Resistance 10 (rider and mount)", "name" => "Cold Resistance 10" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Trample (Bonus Feat)", "name" => "Trample" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Glacial Charge (+4d6 cold damage) & Ride Bonus +4", "name" => "Glacial Charge (+4d6)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Cold Resistance 20", "name" => "Cold Resistance 20" },
      { "level" => 10, "stat" => "specAbil", "value" => "Avalanche Charge (x4 lance damage + stun)", "name" => "Avalanche Charge" }
    ]
  },
  {
    name: "Primeval",
    key: "primeval",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      climb handle_animal hide intimidate jump knowledge_nature listen move_silently spot survival swim
    ],
    prerequisites: "BAB +8, Handle Animal 4 ranks, Knowledge (nature) 4 ranks, Survival 8 ranks, Endurance, Self-Sufficient, Toughness",
    description: "Prehistoric shapeshifter with full BAB who regresses into a terrifying Ice Age beast (Smilodon, Dire Bear, Megaraptor, or Mammoth), gaining massive physical stats and primal instincts.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Primeval Form (1/day — transform into chosen prehistoric beast) & Low-Light Vision", "name" => "Primeval Form (1/day)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Scent & Primal Instinct (+2 Initiative/Listen/Spot)", "name" => "Scent & Primal Instinct" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Primeval Form (2/day) & Regression (+2 Str/Con, -1 Int)", "name" => "Primeval Form (2/day) & Regression" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Primeval Form (3/day) & Fast Movement +10 ft.", "name" => "Primeval Form (3/day) & Fast Movement" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Primeval Form (4/day) & Damage Reduction 3/-", "name" => "Primeval Form (4/day) & DR 3/-" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Primeval Form (5/day)", "name" => "Primeval Form (5/day)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Primeval Apotheosis (at will Primeval Form & +4 Str/Con)", "name" => "Primeval Apotheosis" }
    ]
  },
  {
    name: "Rimefire Witch",
    key: "rimefire_witch",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      concentration craft diplomacy heal knowledge_arcana knowledge_nature
      knowledge_religion listen profession spellcraft spot survival
    ],
    prerequisites: "Any neutral alignment (NG, LN, N, CN, NE), Knowledge (nature) 8 ranks, Spellcraft 4 ranks, Snowcasting, ability to cast 2nd-level arcane or divine spells",
    description: "Aurora-channeling frost-witch (9/10 arcane or divine spellcasting) who weaves shimmering Rimefire flames that burn and freeze simultaneously, heals with cold fire, and calls polar spirits.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Rimefire Bolt (at will 1d6/2 levels half-cold/half-fire ray) & Cold Resistance 10", "name" => "Rimefire Bolt & Cold Resistance 10" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Aurora Borealis (1/day, Hypnotic Pattern / light aura)", "name" => "Aurora Borealis" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Rimefire Healing (cure wounds with soothing cold flame)", "name" => "Rimefire Healing" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Cold Immunity & Rimefire Spell (convert spell energy to rimefire)", "name" => "Cold Immunity & Rimefire Spell" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Summon Frostfolk / Ice Paraelemental", "name" => "Summon Polar Ally" },
      { "level" => 10, "stat" => "specAbil", "value" => "Avatar of Rimefire (incorporeal aurora form & 10d6 rimefire burst)", "name" => "Avatar of Rimefire" }
    ]
  },
  {
    name: "Stormsinger",
    key: "stormsinger",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      balance bluff climb concentration craft diplomacy escape_artist hide
      jump knowledge_arcana knowledge_nature listen move_silently perform
      profession sense_motive spellcraft spot survival swim tumble
    ],
    prerequisites: "Knowledge (nature) 4 ranks, Perform (sing or wind instruments) 8 ranks, Storm Magic, Bardic Music class feature",
    description: "Tempest-calling skald (9/10 arcane spellcasting) who stacks levels for Bardic Music and sings blizzards, lightning bolts, and Control Weather into existence.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Bardic Music Stack & Stormsong (Gust of Wind)", "name" => "Stormsong (Gust of Wind)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Cold & Electricity Resistance 5", "name" => "Cold & Electricity Resistance 5" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Thunderstrike (Call Lightning via Perform check)", "name" => "Thunderstrike (Call Lightning)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Winter's Ballad (Sleet Storm / Ice Storm via song)", "name" => "Winter's Ballad" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Cold & Electricity Resistance 10", "name" => "Cold & Electricity Resistance 10" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Great Thunderclap (sonic stun/deafen/knockdown burst)", "name" => "Great Thunderclap" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Control Weather (via Bardic Music)", "name" => "Control Weather" },
      { "level" => 10, "stat" => "specAbil", "value" => "Storm of Vengeance (1/day via Perform check)", "name" => "Storm of Vengeance" }
    ]
  },
  {
    name: "Winterhaunt of Iborighu",
    key: "winterhaunt_of_iborighu",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft diplomacy heal intimidate knowledge_arcana
      knowledge_nature knowledge_religion profession spellcraft survival
    ],
    prerequisites: "Any nongood alignment, Knowledge (nature) 4 ranks, Knowledge (religion) 8 ranks, Cold Endurance, Patron: Iborighu, ability to cast 3rd-level divine spells",
    description: "Glacial priest of the Frozen King (10/10 divine spellcasting) who radiates an aura of bitter cold, freezes foes solid, and transforms into an immortal Elemental of Ice.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Cold Aura (1d6 cold/round within 10 ft.) & Cold Resistance 10", "name" => "Cold Aura & Cold Resistance 10" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Piercing Cold (Bonus Metamagic Feat)", "name" => "Piercing Cold" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Snow Sight (see through snowfall/blizzards without penalty)", "name" => "Snow Sight" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Cold Immunity & Summon Ice Beast", "name" => "Cold Immunity & Summon Ice Beast" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Entomb (1/day, encase target in solid ice)", "name" => "Entomb" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Greater Cold Aura (2d6 cold/round within 20 ft.)", "name" => "Greater Cold Aura" },
      { "level" => 10, "stat" => "specAbil", "value" => "Elemental Apotheosis (Elemental Type [Cold], DR 10/magic, immune to crits/poison/paralysis)", "name" => "Elemental Apotheosis (Ice)" }
    ]
  },
  {
    name: "Frostfell Occultist",
    key: "frostfell_occultist",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      concentration craft decipher_script knowledge_arcana knowledge_history
      knowledge_nature knowledge_planes profession spellcraft survival
    ],
    prerequisites: "Knowledge (arcana) 8 ranks, Knowledge (history) 4 ranks, Survival 4 ranks, Snowcasting, ability to cast 3rd-level arcane spells",
    description: "Keeper of ancient glacial secrets (4/5 arcane spellcasting) who unlocks ancient Frostfell runes, preserves spells in ice crystals, and wields primordial cold magic.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Frostfell Lore & Glacial Spellbook (inscribe spells into everlasting ice)", "name" => "Frostfell Lore & Glacial Spellbook" },
      { "level" => 2, "stat" => "specAbil", "value" => "Cold Resistance 10 & Snowcasting Mastery (+1 CL in snow/ice)", "name" => "Cold Resistance 10 & Snowcasting Mastery" },
      { "level" => 3, "stat" => "specAbil", "value" => "Rune of Permafrost (inscribe permanent cold symbol)", "name" => "Rune of Permafrost" },
      { "level" => 4, "stat" => "specAbil", "value" => "Frozen Contingency (store spell in ice shard triggered on shatter)", "name" => "Frozen Contingency" },
      { "level" => 5, "stat" => "specAbil", "value" => "Ancient Glacial Secret (pierce cold immunity & +2 DC cold spells)", "name" => "Ancient Glacial Secret" }
    ]
  }
]

CharacterClassSeeder.seed_book("Frostburn", frostburn_classes)
