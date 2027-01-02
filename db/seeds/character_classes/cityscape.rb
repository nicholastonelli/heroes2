# db/seeds/character_classes/cityscape.rb
cityscape_classes = [
  {
    name: "Aerial Avenger",
    key: "aerial_avenger",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[
      balance climb gather_information hide intimidate jump knowledge_local
      listen move_silently spot survival tumble
    ],
    prerequisites: "BAB +5, Hide 4 ranks, Knowledge (local) 4 ranks, Move Silently 4 ranks, Spot 4 ranks, Flyby Attack, natural fly speed",
    description: "Rooftop vigilante with full BAB who patrols city skylines, dives from spires with Swooping Strike, hides in urban shadows, and strikes crime lords from above.",
    features: [
      { "level" => 1, "stat" => "specAbil", "value" => "Urban Predator (+2 Gather Info/Hide/Knowledge [local]/Move Silently/Spot) & Swooping Strike (+1d6 dive damage)", "name" => "Urban Predator & Swooping Strike (+1d6)" },
      { "level" => 2, "stat" => "specAbil", "value" => "Rooftop Camouflage (+4 Hide on rooftops/spires) & Aerial Dodge (+2 AC vs ranged attacks)", "name" => "Rooftop Camouflage & Aerial Dodge" },
      { "level" => 3, "stat" => "specAbil", "value" => "Swooping Strike (+2d6 dive damage) & Swift Dive (double fly speed when diving)", "name" => "Swooping Strike (+2d6) & Swift Dive" },
      { "level" => 4, "stat" => "specAbil", "value" => "Hide in Plain Sight (Urban Skylines)", "name" => "Hide in Plain Sight" },
      { "level" => 5, "stat" => "specAbil", "value" => "Swooping Strike (+3d6 dive damage) & Terror from Above (demoralize foes on dive)", "name" => "Swooping Strike (+3d6) & Terror from Above" }
    ]
  },
  {
    name: "Capricious Sneak",
    key: "capricious_sneak",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 8,
    class_skills: %w[
      appraise balance bluff climb craft disable_device disguise escape_artist
      gather_information hide jump knowledge_local listen move_silently
      open_lock perform profession search sense_motive sleight_of_hand spot
      swim tumble use_magic_device use_rope
    ],
    prerequisites: "Any chaotic alignment, Bluff 8 ranks, Hide 8 ranks, Move Silently 8 ranks, Tumble 8 ranks, Improved Feint, Sneak Attack +2d6",
    description: "Unpredictable street-rogue and urban trickster who stacks Sneak Attack, slips through crowds with Crowd-Walker, feints effortlessly, and leaves foes flat-footed with Capricious Strike.",
    features: [
      { "level" => 1, "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Crowd-Walker & Sneak Attack +1d6" },
      { "level" => 2, "stat" => "specAbil", "value" => "Capricious Feint (feint as swift action)", "name" => "Capricious Feint" },
      { "level" => 3, "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6 & Slippery Step (5-ft. step as immediate action)" },
      { "level" => 4, "stat" => "specAbil", "value" => "Misdirection (redirect missed melee attack onto adjacent enemy)", "name" => "Misdirection" },
      { "level" => 5, "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +3d6 & Unpredictable Strike" }
    ]
  },
  {
    name: "Ebonmar Infiltrator",
    key: "ebonmar_infiltrator",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 8,
    class_skills: %w[
      appraise balance bluff climb decipher_script diplomacy disable_device
      disguise escape_artist forgery gather_information hide intimidate
      jump knowledge_local knowledge_nobility listen move_silently
      open_lock profession search sense_motive sleight_of_hand spot
      swim tumble use_magic_device use_rope
    ],
    prerequisites: "Bluff 8 ranks, Disguise 8 ranks, Gather Information 6 ranks, Hide 6 ranks, Move Silently 6 ranks, Sense Motive 4 ranks, Deceitful (or Investigator)",
    description: "Master espionage operative of the Ebonmar Thieves' Guild who infiltrates noble courts with forged identities, bypasses wards, and strikes with covert Sneak Attacks.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Cover Identity (+4 Bluff/Disguise/Forgery) & Trapfinding", "name" => "Cover Identity & Trapfinding" },
      { "level" => 2,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +1d6" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Poison Use & Undetectable Alignment (constant)", "name" => "Poison Use & Undetectable Alignment" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Slippery Mind", "name" => "Slippery Mind" },
      { "level" => 5,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Nondetection (constant)", "name" => "Nondetection" },
      { "level" => 8,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +3d6 & Hide in Plain Sight (Urban)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Master of Shadows (Mind Blank vs scrying/divinations)", "name" => "Master of Shadows" }
    ]
  },
  {
    name: "Urban Savant",
    key: "urban_savant",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise bluff concentration craft decipher_script diplomacy
      gather_information knowledge_arcana knowledge_architecture
      knowledge_history knowledge_local knowledge_nobility knowledge_religion
      listen profession search sense_motive speak_language spellcraft spot
    ],
    prerequisites: "Gather Information 4 ranks, Knowledge (architecture and engineering) 4 ranks, Knowledge (local) 8 ranks, Sense Motive 4 ranks, Urban Tracking (or Bardic Knowledge), ability to cast 2nd-level arcane or divine spells",
    description: "Cosmopolitan street-scholar (9/10 arcane or divine spellcasting) who channels Urban Lore to analyze enemies' weaknesses, exploits city terrain, and rallies urban allies.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Urban Lore (identify creature weaknesses via Knowledge [local]) & City Sense (+2 Gather Info/Sense Motive)", "name" => "Urban Lore & City Sense" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Streetwise Casting (+1 CL in urban environments) & Favor (1st Guild/Noble Contact)", "name" => "Streetwise Casting & Favor (1st)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Urban Lore (Tactical Weak Spot — grant allies +2 attack/damage vs analyzed foe)", "name" => "Tactical Weak Spot" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Crowd Blending (move & cast unnoticed in crowds) & Favor (2nd Contact)", "name" => "Crowd Blending & Favor (2nd)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Urban Lore (Defenses — grant allies +2 AC & saves vs analyzed foe)", "name" => "Urban Lore (Defenses)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Streetwise Casting (+2 CL in urban environments) & Favor (3rd Contact)", "name" => "Streetwise Casting (+2 CL)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Master of the Metropolis (Commune with City at will)", "name" => "Master of the Metropolis" }
    ]
  }
]

CharacterClassSeeder.seed_book("Cityscape", cityscape_classes)
