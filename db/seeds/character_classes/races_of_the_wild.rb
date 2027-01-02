# db/seeds/character_classes/races_of_the_wild.rb
races_of_the_wild_classes = [
  {
    name: "Arcane Hierophant",
    key: "arcane_hierophant",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      concentration craft diplomacy handle_animal heal knowledge_arcana
      knowledge_nature listen profession ride spellcraft spot survival
    ],
    prerequisites: "Any nonlawful alignment, BAB +4, Knowledge (arcana) 8 ranks, Knowledge (nature) 8 ranks, Trackless Step class feature, ability to cast 2nd-level arcane spells and 2nd-level divine spells",
    description: "Druid-wizard/sorcerer theurge (10/10 arcane spellcasting AND 10/10 divine spellcasting progression) who stacks levels for Wild Shape, merges their familiar into their animal companion (Companion Familiar), and channels arcane spells through plants.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Dual Progression (Arcane + Divine), Companion Familiar, Ignore Arcane Spell Failure, & Wild Shape Stack", "name" => "Dual Casting, Companion Familiar & Wild Shape" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Channel Animal (deliver touch spells through Companion Familiar)", "name" => "Channel Animal" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Channel Plant (1/day, cast spells originating from any plant within range)", "name" => "Channel Plant (1/day)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Channel Plant (2/day)", "name" => "Channel Plant (2/day)" }
    ]
  },
  {
    name: "Champion of Corellon Larethian",
    key: "champion_of_corellon_larethian",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      climb concentration craft diplomacy handle_animal jump knowledge_religion ride swim
    ],
    prerequisites: "Elf or Half-Elf, Chaotic Good or Neutral Good, Patron: Corellon Larethian, BAB +7, Diplomacy 4 ranks, Knowledge (religion) 2 ranks, Combat Expertise, Dodge, Mounted Combat, Weapon Focus (longsword or rapier)",
    description: "Elven paladin-champion with full BAB and d10 Hit Dice who adds Dexterity to damage with elven blades (Elegant Strike), moves at full speed in heavy armor, and channels Corellon's Blessing.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Corellon's Blessing (Lay on Hands) & Bonus Feat (1st)", "name" => "Corellon's Blessing & Bonus Feat" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Elegant Strike (+Dex to damage with longsword, rapier, or elven thinblade/courtblade)", "name" => "Elegant Strike (+Dex Damage)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Unimpeded Movement (full speed in medium/heavy armor) & Bonus Feat (3rd)", "name" => "Unimpeded Movement" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Superior Defense (+1/+2/+3 max Dex bonus in armor)", "name" => "Superior Defense +1" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Corellon's Wrath (1/day, double damage melee strike)", "name" => "Corellon's Wrath (1/day)" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Bonus Feat (6th)", "name" => "Bonus Feat (6th)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Superior Defense (+2 max Dex bonus)", "name" => "Superior Defense +2" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Bonus Feat (9th)", "name" => "Bonus Feat (9th)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Corellon's Wrath (2/day) & Superior Defense (+3 max Dex bonus)", "name" => "Corellon's Wrath (2/day) & Superior Defense +3" }
    ]
  },
  {
    name: "Luckstealer",
    key: "luckstealer",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      appraise bluff concentration craft diplomacy escape_artist gather_information
      hide knowledge_arcana listen move_silently open_lock profession
      sense_motive sleight_of_hand spellcraft spot
    ],
    prerequisites: "Halfling, Bluff 4 ranks, Sleight of Hand 4 ranks, Spellcraft 8 ranks, ability to cast 3rd-level arcane spells",
    description: "Halfling fate-siphoner (9/10 arcane spellcasting) who drains luck points from cursed or dying enemies, steals d20 rolls, and grants allies dramatic surges of fortune.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Luck Pool & Curse of the Fatespinner (impose -2 luck penalty to siphon luck points)", "name" => "Luck Pool & Curse of the Fatespinner" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Fortune's Favor (spend luck points to reroll or boost own checks/saves)", "name" => "Fortune's Favor" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Curse of Misfortune (force enemy to reroll natural 20 or high roll)", "name" => "Curse of Misfortune" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Steal Luck (siphon luck points from nearby dying creatures)", "name" => "Steal Luck" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Share Luck (grant luck rerolls and bonuses to allies)", "name" => "Share Luck" },
      { "level" => 10, "stat" => "specAbil", "value" => "Master of Fate (double luck pool & automatic natural 20 1/day)", "name" => "Master of Fate" }
    ]
  },
  {
    name: "Ruathar",
    key: "ruathar",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      balance climb craft diplomacy hide jump knowledge_arcana knowledge_geography
      knowledge_history knowledge_nature listen move_silently perform profession
      search sense_motive spot survival swim
    ],
    prerequisites: "Non-elf, BAB +6 (or ability to cast 3rd-level spells, or 9 ranks in any skill), must have performed a great service for the elven people and been named an Elf-Friend",
    description: "Honored Elf-Friend (3/3 arcane or divine spellcasting) who receives an enchanted elven gift, gains Low-Light Vision, keen elven senses, and extended lifespan.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Gift of the Elves (masterwork elven item) & Low-Light Vision", "name" => "Gift of the Elves & Low-Light Vision" },
      { "level" => 2, "stat" => "specAbil", "value" => "Arvandor's Grace (+1 Dexterity or Wisdom check bonus) & Elfwise (+2 Listen/Search/Spot)", "name" => "Arvandor's Grace & Elfwise" },
      { "level" => 3, "stat" => "specAbil", "value" => "Starlight Vision (see clearly in starlight/moonlight) & Extended Lifespan (+50% max age)", "name" => "Starlight Vision & Extended Lifespan" }
    ]
  },
  {
    name: "Skypledged",
    key: "skypledged",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      balance concentration craft diplomacy heal jump knowledge_arcana
      knowledge_nature knowledge_religion listen profession ride spellcraft spot survival
    ],
    prerequisites: "Raptoran, Knowledge (nature) 4 ranks, Knowledge (religion) 4 ranks, Spellcraft 8 ranks, ability to cast 3rd-level divine spells",
    description: "Raptoran sky-priest (9/10 divine spellcasting) who draws upon the communal Divine Spellpool of the Skypledged, boosts aerial speed and maneuverability, and calls elemental air allies.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Divine Spellpool I (call 1st–3rd level druid/cleric air spells) & Faster Flight (+10 ft.)", "name" => "Divine Spellpool I & Faster Flight (+10 ft.)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Aerial Agility (+2 dodge AC while flying & good maneuverability)", "name" => "Aerial Agility" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Divine Spellpool II (call 4th–6th level spells)", "name" => "Divine Spellpool II" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Wind's Favor (Control Winds 1/day & +20 ft. fly speed)", "name" => "Wind's Favor (+20 ft. Flight)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Divine Spellpool III (call 7th–9th level spells)", "name" => "Divine Spellpool III" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Perfect Maneuverability (hover and fly effortlessly)", "name" => "Perfect Maneuverability" },
      { "level" => 10, "stat" => "specAbil", "value" => "Sky Avatar (Whirlwind 1/day & Electricity/Sonic Immunity)", "name" => "Sky Avatar" }
    ]
  },
  {
    name: "Stormtalon",
    key: "stormtalon",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[
      balance climb craft handle_animal intimidate jump listen ride spot survival tumble
    ],
    prerequisites: "Raptoran, BAB +5, Spot 8 ranks, Flyby Attack, Weapon Focus (footbow or talon)",
    description: "Aerial raptoran vanguard with full BAB and d10 Hit Dice who executes devastating Swoop Charges with footbows and talons, gains aerial Evasion, and rules the skies.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Agile Flyer (good maneuverability) & Swoop Attack (+1d6 charge damage)", "name" => "Agile Flyer & Swoop Attack (+1d6)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Faster Flight (+10 ft. fly speed)", "name" => "Faster Flight (+10 ft.)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Talon Strike (gain two natural talon attacks during aerial full attack)", "name" => "Talon Strike" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Aerial Evasion", "name" => "Aerial Evasion" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Swoop Attack (+2d6 charge damage) & Snatch (Bonus Feat)", "name" => "Swoop Attack (+2d6) & Snatch" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Faster Flight (+20 ft. fly speed)", "name" => "Faster Flight (+20 ft.)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Wingstorm (gust of wind buffet with wings)", "name" => "Wingstorm" },
      { "level" => 10, "stat" => "specAbil", "value" => "Perfect Flyer (perfect maneuverability & +3d6 Swoop Attack)", "name" => "Perfect Flyer & Swoop Attack (+3d6)" }
    ]
  },
  {
    name: "Whisperknife",
    key: "whisperknife",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise balance bluff climb craft disable_device disguise escape_artist
      hide jump listen move_silently open_lock search sense_motive
      sleight_of_hand spot swim tumble use_rope
    ],
    prerequisites: "Halfling, BAB +5, Hide 8 ranks, Move Silently 8 ranks, Point Blank Shot, Quick Draw, Two-Weapon Fighting, Weapon Finesse, Sneak Attack +1d6",
    description: "Silent halfling dagger-thrower with full BAB who fires thrown daggers in melee without provoking AoOs, flanks at range, stacks Sneak Attack, and vanishes after striking.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Close Defense (+2 dodge AC vs larger foes) & Rapid Shot (Bonus Feat)", "name" => "Close Defense & Rapid Shot" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Sneak Attack +1d6 & Uncanny Dodge", "name" => "Sneak Attack +1d6 & Uncanny Dodge" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Close-Range Sneak Attack (no AoO throwing daggers in melee) & Defensive Throw", "name" => "Close-Range Sneak Attack" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Ranged Flank (flank targets within 30 ft. with thrown daggers)", "name" => "Ranged Flank" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Sneak Attack +2d6 & Fast Movement (+10 ft. speed)", "name" => "Sneak Attack +2d6 & Fast Movement" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Superior Catch (snatch thrown weapons out of the air)", "name" => "Superior Catch" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Improved Uncanny Dodge", "name" => "Improved Uncanny Dodge" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Sneak Attack +3d6 & Poison Use", "name" => "Sneak Attack +3d6 & Poison Use" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Vengeful Strike (immediate thrown dagger counterattack)", "name" => "Vengeful Strike" },
      { "level" => 10, "stat" => "specAbil", "value" => "Ghostly Vanish (hide as free action after thrown attack)", "name" => "Ghostly Vanish" }
    ]
  },
  {
    name: "Wildrunner",
    key: "wildrunner",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 6,
    class_skills: %w[
      balance climb handle_animal hide jump knowledge_nature listen
      move_silently spot survival swim tumble
    ],
    prerequisites: "Elf or Half-Elf, Any nonlawful alignment, BAB +5, Hide 5 ranks, Knowledge (nature) 5 ranks, Move Silently 5 ranks, Survival 8 ranks, Endurance, Track",
    description: "Feral sylvan hunter with full BAB who channels Primal Scream (+2 Str, +6 Dex, bite attack, and frightful presence), gains Scent and Fast Movement, and moves unseen through forests.",
    features: [
      { "level" => 1,  "stat" => "speed", "type" => "enhancement", "value" => 10, "name" => "Fast Movement +10 ft. & Trackless Step" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Primal Scream (1/day — +2 Str, +6 Dex, 1d6 bite attack, 30-ft. fear aura)", "name" => "Primal Scream (1/day)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Scent & Woodland Stride", "name" => "Scent & Woodland Stride" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Wilderness Camouflage (+4 Hide in natural terrain)", "name" => "Wilderness Camouflage" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Primal Scream (2/day) & Swift Tracker", "name" => "Primal Scream (2/day) & Swift Tracker" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Unfettered Stride (Freedom of Movement in natural terrain)", "name" => "Unfettered Stride" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Primal Scream (3/day) & Hide in Plain Sight (Forest/Wilderness)", "name" => "Primal Scream (3/day) & Hide in Plain Sight" },
      { "level" => 10, "stat" => "specAbil", "value" => "Feywild Apotheosis (Fey type, DR 5/cold iron, tireless runner)", "name" => "Feywild Apotheosis" }
    ]
  }
]

CharacterClassSeeder.seed_book("Races of the Wild", races_of_the_wild_classes)
